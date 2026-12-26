#include <stdio.h>
#include <string.h>

#include "piliexo_audio_clock.h"
#include "piliexo_codec_rate.h"
#include "piliexo_decode_budget.h"

enum { AV_CODEC_ID_H264, AV_CODEC_ID_HEVC, AV_PKT_FLAG_KEY = 1 };
enum { AV_PKT_DATA_NEW_EXTRADATA };
typedef struct {
    uint8_t *extradata;
    int extradata_size;
} AVCodecParameters;
typedef struct {
    AVCodecParameters *par_out;
} AVBSFContext;
typedef struct {
    AVBSFContext *bsf;
} AVCodecInternal;
typedef struct {
    int codec_id;
    AVCodecInternal *internal;
    uint8_t *extradata;
    int extradata_size;
} AVCodecContext;
typedef struct {
    uint8_t *data;
    int size, flags, extradata;
} AVPacket;

static const uint8_t *av_packet_get_side_data(const AVPacket *pkt, int type,
                                             void *size)
{
    (void)type;
    (void)size;
    return pkt->extradata ? pkt->data : NULL;
}

#include "piliexo_nonref_au.h"

static int parse_hex(const char *hex, uint8_t *data)
{
    int size = 0;
    for (size_t i = 0; hex[i]; i += 2) {
        unsigned byte;
        if (strlen(hex + i) < 2 || sscanf(hex + i, "%2x", &byte) != 1)
            return -1;
        data[size++] = byte;
    }
    return size;
}

struct test_clock {
    double queued_media, video_speed;
};

static double buffered_audio_media_duration(struct test_clock *mpctx)
{
    return mpctx->queued_media;
}

static double frame_wait(struct test_clock *mpctx, double delay)
{
#include "video_delay.inc"
    return buffered_audio - delay / mpctx->video_speed;
}

int main(void)
{
    char operation, name[80];
    while (scanf(" %c %79s", &operation, name) == 2) {
        if (operation == 'r') {
            int mode, recovering;
            double fps, speed, lag, wait;
            if (scanf("%lf %lf %d %d %lf %lf", &fps, &speed, &mode,
                      &recovering, &lag, &wait) != 6)
                return 1;
            int rate = piliexo_codec_operating_rate(fps, speed);
            printf("%s backlog=%d pending=%d\n", name,
                   piliexo_texture_backlog(rate, mode, recovering, lag),
                   piliexo_texture_deadline_pending(wait, fps));
        } else if (operation == 'v') {
            double fps, speed;
            int late, samples, elapsed_ms;
            char frames[80];
            if (scanf("%lf %lf %d %d %d %79s", &fps, &speed, &late,
                      &samples, &elapsed_ms, frames) != 6)
                return 1;

            struct piliexo_decode_budget budget = {0};
            int demand = piliexo_codec_operating_rate(fps, speed);
            const int64_t started = 1000000;
            const int64_t elapsed = (int64_t)elapsed_ms * 1000;
            piliexo_decode_budget_measure(&budget, demand, started, late, false);
            for (int n = 1; n <= samples; n++)
                piliexo_decode_budget_measure(&budget, demand,
                                              started + elapsed * n / samples,
                                              late, true);
            piliexo_decode_budget_measure(&budget, demand, started + elapsed,
                                          late, false);

            printf("%s demand=%d drop=%.1f%% ", name, demand,
                   piliexo_decode_drop_fraction(&budget, 0) * 100);
            for (const char *frame = frames; *frame; frame++) {
                if (piliexo_decode_budget_due(&budget, 0) && *frame == 'N') {
                    piliexo_decode_budget_drop(&budget);
                    putchar('D');
                } else {
                    putchar(*frame);
                }
            }
            piliexo_decode_budget_measure(&budget, -demand, started + elapsed + 1,
                                          true, false);
            printf(" release=%.1f%%\n", piliexo_decode_drop_fraction(&budget, 0) * 100);
        } else if (operation == 'c') {
            int demand, capacity, backlog;
            if (scanf("%d %d %d", &demand, &capacity, &backlog) != 3)
                return 1;
            struct piliexo_decode_budget budget = {.demand = demand};
            piliexo_decode_budget_measure(&budget, demand, 1000000, true, false);
            for (int n = 1; n <= capacity; n++)
                piliexo_decode_budget_measure(&budget, demand, 1000000 + n * 1000000 / capacity,
                                              true, true);
            printf("%s drop=%.1f%%\n", name,
                   piliexo_decode_drop_fraction(&budget, backlog) * 100);
        } else if (operation == 'a') {
            struct piliexo_audio_clock audio = {0};
            double old_ms, old_rate, new_ms, new_rate, queued_ms, written_ms;
            if (scanf("%lf %lf %lf %lf %lf %lf", &old_ms, &old_rate, &new_ms,
                      &new_rate, &queued_ms, &written_ms) != 6)
                return 1;

            piliexo_audio_clock_write(&audio, old_ms / 1000, old_rate);
            piliexo_audio_clock_write(&audio, new_ms / 1000, new_rate);
            double remaining = piliexo_audio_clock_delay(&audio, queued_ms / 1000,
                                                         new_rate);
            printf("%s queued-media=%.0fms playing-pts=%.0fms\n",
                   name, remaining * 1000, written_ms - remaining * 1000);
        } else if (operation == 't') {
            struct piliexo_audio_clock audio = {0};
            double old_ms, old_rate, new_ms, new_rate, delay_ms;
            if (scanf("%lf %lf %lf %lf %lf", &old_ms, &old_rate, &new_ms,
                      &new_rate, &delay_ms) != 5)
                return 1;

            // 样本中旧段和新段均在设备队列内，delay 是写入末尾与目标画面的媒体时差。
            piliexo_audio_clock_write(&audio, old_ms, old_rate);
            piliexo_audio_clock_write(&audio, new_ms, new_rate);
            struct test_clock clock = {
                .queued_media = piliexo_audio_clock_delay(&audio, old_ms + new_ms, new_rate),
                .video_speed = new_rate,
            };
            printf("%s frame-wait=%.0fms\n", name, frame_wait(&clock, delay_ms));
        } else if (operation == 'n') {
            char codec[5], hex[120];
            uint8_t data[60];
            AVPacket pkt = {.data = data};
            if (scanf("%4s %d %d %119s", codec, &pkt.flags, &pkt.extradata, hex)
                != 4 || (pkt.size = parse_hex(hex, data)) < 0)
                return 1;
            AVCodecContext ctx = {
                .codec_id = !strcmp(codec, "hevc") ? AV_CODEC_ID_HEVC : AV_CODEC_ID_H264,
            };
            printf("%s %s\n", name,
                   piliexo_should_drop_nonref_au(&ctx, &pkt) ? "eligible" : "keep");
        } else if (operation == 'x' || operation == 'b') {
            char codec[5], hex[120];
            int length_size, flags;
            uint8_t data[60];
            uint8_t extradata[22] = {1};
            int extradata_size;
            AVPacket pkt = {.data = data};
            if (scanf("%4s %d %d %119s", codec, &length_size, &flags, hex) != 4 ||
                length_size < 1 || length_size > 4 ||
                (pkt.size = parse_hex(hex, data)) < 0)
                return 1;
            pkt.flags = flags;
            int hevc = !strcmp(codec, "hevc");
            if (hevc) {
                extradata_size = 22;
                extradata[21] = 0xfc | (length_size - 1);
            } else {
                extradata_size = 5;
                extradata[4] = 0xfc | (length_size - 1);
            }
            // b 样本保留 MP4 配置，但包和过滤器输出参数已是 Annex B。
            uint8_t annexb[] = {0, 0, 0, 1};
            AVCodecParameters output = {
                .extradata = operation == 'b' ? annexb : extradata,
                .extradata_size = operation == 'b' ? 4 : extradata_size,
            };
            AVBSFContext filter = {.par_out = &output};
            AVCodecInternal internal = {.bsf = &filter};
            AVCodecContext ctx = {
                .internal = &internal,
                .codec_id = hevc ? AV_CODEC_ID_HEVC : AV_CODEC_ID_H264,
                .extradata = extradata,
                .extradata_size = extradata_size,
            };
            printf("%s %s\n", name,
                   piliexo_should_drop_nonref_au(&ctx, &pkt) ? "eligible" : "keep");
        } else {
            return 1;
        }
    }
    return ferror(stdin) || !feof(stdin);
}
