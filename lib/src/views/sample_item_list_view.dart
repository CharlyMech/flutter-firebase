import 'package:flutter/material.dart';

import '../models/sample_item.dart';
import '../services/sample_items_service.dart';
import 'sample_item_details_view.dart';

/// Displays a list of SampleItems.
class SampleItemListView extends StatefulWidget {
  const SampleItemListView({
    super.key,
    this.service = const SampleItemsService(),
  });

  static const routeName = '/';

  final SampleItemsService service;

  @override
  State<SampleItemListView> createState() => _SampleItemListViewState();
}

class _SampleItemListViewState extends State<SampleItemListView> {
  late Future<List<SampleItem>> _itemsFuture;

  @override
  void initState() {
    super.initState();
    _itemsFuture = widget.service.getItems();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sample Items'),
      ),
      body: FutureBuilder<List<SampleItem>>(
        future: _itemsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('No items found'),
            );
          }

          final items = snapshot.data!;

          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return ListTile(
                title: Text(item.title),
                subtitle: Text(item.description),
                leading: CircleAvatar(
                  child: Text('${item.id}'),
                ),
                onTap: () {
                  // Navigate to the details page
                  Navigator.pushNamed(
                    context,
                    SampleItemDetailsView.routeName,
                    arguments: item,
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
