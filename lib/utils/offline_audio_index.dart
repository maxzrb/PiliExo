/// 计算离线听音频时首个播放的分 P 索引。
abstract final class OfflineAudioIndex {
  /// [cids] 为缓存列表按顺序排列的分 P cid。
  ///
  /// 优先使用调用方传入的 [index] 并裁剪到合法范围；
  /// 未指定 [index] 时按 [cid] 查找对应分 P，找不到则回到 0。
  static int resolve(
    List<int> cids, {
    int? cid,
    int? index,
  }) {
    if (cids.isEmpty) return 0;
    if (index != null) {
      return index.clamp(0, cids.length - 1);
    }
    if (cid == null) return 0;
    final found = cids.indexOf(cid);
    return found < 0 ? 0 : found;
  }
}
