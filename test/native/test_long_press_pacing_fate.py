"""从正式补丁编译原生策略，逐字比较固定输入的标准输出。"""
from pathlib import Path
import os
import shutil
import subprocess
import tempfile
import unittest


class LongPressPacingFateTest(unittest.TestCase):
    def test_fixed_samples(self):
        compiler = shutil.which('cc') or shutil.which('gcc') or shutil.which('clang')
        if not compiler:
            self.skipTest('需要本机 C 编译器运行固定样本')
        root = Path(__file__).resolve().parents[2]
        fixtures = root / 'test/fixtures/mpv_frame_drop_policy'
        patches = root / 'patches/mpv'
        mpv = (patches / 'mpv-0.42.0-piliexo-adaptation.patch').read_text(encoding='utf-8')
        ffmpeg = (patches / 'ffmpeg-android-dynamic-hdr.patch').read_text(encoding='utf-8')
        headers = {
            'player/piliexo_audio_clock.h': mpv,
            'player/piliexo_codec_rate.h': mpv,
            'libavcodec/piliexo_decode_budget.h': ffmpeg,
        }
        with tempfile.TemporaryDirectory(prefix='piliexo-fate-') as work:
            directory = Path(work)
            for header, diff in headers.items():
                addition = diff.split(f'+++ b/{header}\n', 1)[1].split('\ndiff --git ', 1)[0]
                addition = addition.split('\n--- ', 1)[0]
                code = '\n'.join(line[1:] for line in addition.splitlines()
                                 if line.startswith('+'))
                (directory / Path(header).name).write_text(code + '\n', encoding='utf-8')
            # 编译正式补丁中视频调度使用的表达式，防止只测音频 PTS 而漏掉倍速换算。
            sync = mpv.split('@@ static void update_avsync_before_frame(', 1)[1].split('\n@@', 1)[0]
            start = sync.index('buffered_audio = buffered_audio_media_duration(mpctx)')
            assignment = sync[start:sync.index(';', start) + 1]
            (directory / 'video_delay.inc').write_text('double ' + assignment + '\n', encoding='utf-8')
            start = ffmpeg.index('+static const uint8_t *piliexo_annexb_start_code')
            end = ffmpeg.index('+static int piliexo_receive_and_measure', start)
            parser = '\n'.join(line[1:] for line in ffmpeg[start:end].splitlines()
                               if line.startswith('+'))
            (directory / 'piliexo_nonref_au.h').write_text(parser + '\n', encoding='utf-8')
            binary = directory / ('fate.exe' if os.name == 'nt' else 'fate')
            subprocess.run(
                [compiler, '-std=c11', '-Wall', '-Wextra', '-Werror',
                 '-I', str(directory), str(root / 'test/native/long_press_pacing_fate.c'),
                 '-lm', '-o', str(binary)], check=True,
            )
            actual = subprocess.check_output(
                [str(binary)], text=True, encoding='utf-8',
                input=(fixtures / 'long-press-pacing.txt').read_text(encoding='utf-8'),
            )
        reference = (root / 'test/ref/fate/mpv-long-press-pacing').read_text(encoding='utf-8')
        self.assertMultiLineEqual(reference, actual)
