enum CacheStatus {
  fresh,
  aging,
  stale,
}

class CachePolicy {
  static CacheStatus getStatus(DateTime lastUpdated) {
    final diff = DateTime.now().difference(lastUpdated);

    if (diff.inMinutes < 15) {
      return CacheStatus.fresh;
    }

    if (diff.inMinutes < 60) {
      return CacheStatus.aging;
    }

    return CacheStatus.stale;
  }
}