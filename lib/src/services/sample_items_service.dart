import '../models/sample_item.dart';

/// A service that provides sample items.
///
/// In a real application, this would typically fetch data from a remote API
/// or local database. For this sample, we're using hardcoded data.
class SampleItemsService {
  const SampleItemsService();
  /// Get a list of sample items.
  Future<List<SampleItem>> getItems() async {
    // Simulate a network delay
    await Future.delayed(const Duration(milliseconds: 300));

    return const [
      SampleItem(1, 'Item 1', 'This is the first sample item'),
      SampleItem(2, 'Item 2', 'This is the second sample item'),
      SampleItem(3, 'Item 3', 'This is the third sample item'),
      SampleItem(4, 'Item 4', 'This is the fourth sample item'),
      SampleItem(5, 'Item 5', 'This is the fifth sample item'),
      SampleItem(6, 'Item 6', 'This is the sixth sample item'),
      SampleItem(7, 'Item 7', 'This is the seventh sample item'),
      SampleItem(8, 'Item 8', 'This is the eighth sample item'),
      SampleItem(9, 'Item 9', 'This is the ninth sample item'),
      SampleItem(10, 'Item 10', 'This is the tenth sample item'),
    ];
  }

  /// Get a single item by ID.
  Future<SampleItem?> getItem(int id) async {
    final items = await getItems();
    try {
      return items.firstWhere((item) => item.id == id);
    } catch (e) {
      return null;
    }
  }
}
