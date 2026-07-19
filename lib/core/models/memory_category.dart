enum MemoryCategory {
  event,
  project,
  reminder,
  coupon,
  wishlist,
  note,
  document,
  subscription,
  // Future-proofing categories
  secureItem,
  apiKey,
  id,
  card,
  wifi,
  other,
}

extension MemoryCategoryExtension on MemoryCategory {
  String get name {
    switch (this) {
      case MemoryCategory.event:
        return 'Event';
      case MemoryCategory.project:
        return 'Project';
      case MemoryCategory.reminder:
        return 'Reminder';
      case MemoryCategory.coupon:
        return 'Coupon';
      case MemoryCategory.wishlist:
        return 'Wishlist';
      case MemoryCategory.note:
        return 'Note';
      case MemoryCategory.document:
        return 'Document';
      case MemoryCategory.subscription:
        return 'Subscription';
      case MemoryCategory.secureItem:
        return 'Secure Item';
      case MemoryCategory.apiKey:
        return 'API Key';
      case MemoryCategory.id:
        return 'ID';
      case MemoryCategory.card:
        return 'Card';
      case MemoryCategory.wifi:
        return 'Wi-Fi';
      case MemoryCategory.other:
        return 'Other';
    }
  }
}
