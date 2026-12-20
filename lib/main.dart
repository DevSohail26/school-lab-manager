import 'package:flutter/material.dart';
void main() {
  runApp(const SchoolLabManagerApp());
}
/// School Lab Manager — an unpublished portfolio app for tracking computer
/// lab inventory, issue/return status and fault reports in a school lab.
/// Sample data only, in-memory state, no backend.
class SchoolLabManagerApp extends StatefulWidget {
  const SchoolLabManagerApp({super.key});
  @override
  State<SchoolLabManagerApp> createState() => _SchoolLabManagerAppState();
}
class _SchoolLabManagerAppState extends State<SchoolLabManagerApp> {
  ThemeMode _themeMode = ThemeMode.system;
  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp( title: 'School Lab Manager',
      debugShowCheckedModeBanner: false, themeMode: _themeMode,
      theme: ThemeData( useMaterial3: true,
        colorScheme: ColorScheme.fromSeed( seedColor: Colors.teal,
          brightness: Brightness.light,
        ),
      ), darkTheme: ThemeData(
        useMaterial3: true, colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal, brightness: Brightness.dark,
        ),
      ), home: LabHomePage(onToggleTheme: _toggleTheme),
    );
  }
}
class LabItem {
  LabItem({
    required this.id, required this.name,
    required this.category, required this.labRoom,
    required this.status, required this.assignedTo,
    required this.quantity, required this.notes,
  });
  final int id;
  String name;
  String category;
  String labRoom;
  String status; // Available, Issued, Faulty, Maintenance
  String assignedTo;
  int quantity;
  String notes;
}
const List<String> kCategories = <String>[
  'Computer', 'Monitor',
  'Printer', 'Network',
  'Projector', 'Accessory',
  'Furniture',
];
const List<String> kStatuses = <String>[
  'Available', 'Issued',
  'Faulty', 'Maintenance',
];
class LabHomePage extends StatefulWidget {
  const LabHomePage({super.key, required this.onToggleTheme});
  final VoidCallback onToggleTheme;
  @override
  State<LabHomePage> createState() => _LabHomePageState();
}
class _LabHomePageState extends State<LabHomePage> {
  final List<LabItem> _items = <LabItem>[
    LabItem( id: 1,
      name: 'Dell OptiPlex Desktop PC', category: 'Computer',
      labRoom: 'Computer Lab 1', status: 'Available',
      assignedTo: 'Lab stock', quantity: 24,
      notes: 'Core i5, 8 GB RAM. Used for Grades 6-10 ICT practicals.',
    ), LabItem(
      id: 2, name: 'HP LaserJet Printer',
      category: 'Printer', labRoom: 'Computer Lab 1',
      status: 'Faulty', assignedTo: 'Lab In-Charge',
      quantity: 1, notes: 'Paper jam on every second page. Roller cleaning required.',
    ), LabItem(
      id: 3, name: 'Epson Multimedia Projector',
      category: 'Projector', labRoom: 'Computer Lab 2',
      status: 'Issued', assignedTo: 'Grade 9 - ICT period',
      quantity: 1, notes: 'Issued for the morning ICT periods, return by 1:30 PM.',
    ), LabItem(
      id: 4, name: 'TP-Link 24-Port Switch',
      category: 'Network', labRoom: 'Computer Lab 1',
      status: 'Available', assignedTo: 'Lab stock',
      quantity: 2, notes: 'One in use, one spare in the store cupboard.',
    ), LabItem(
      id: 5, name: 'Logitech USB Mouse',
      category: 'Accessory', labRoom: 'Store Room',
      status: 'Available', assignedTo: 'Lab stock',
      quantity: 18, notes: 'Spare mice for practical classes.',
    ), LabItem(
      id: 6, name: 'Samsung 22-inch Monitor',
      category: 'Monitor', labRoom: 'Computer Lab 2',
      status: 'Maintenance', assignedTo: 'Technician - Sargodha city',
      quantity: 3, notes: 'Sent for backlight repair, expected back this week.',
    ), LabItem(
      id: 7, name: 'Computer Chairs (set)',
      category: 'Furniture', labRoom: 'Computer Lab 2',
      status: 'Available', assignedTo: 'Lab stock',
      quantity: 30, notes: 'Four chairs need wheel replacement.',
    ), LabItem(
      id: 8, name: 'Canon Inkjet Printer',
      category: 'Printer', labRoom: 'Staff Room',
      status: 'Issued', assignedTo: 'Examination Cell',
      quantity: 1, notes: 'Issued for printing date sheets and result cards.',
    ),
  ];
  String _searchQuery = '';
  String _filter = 'All';
  int _nextId = 9;
  List<LabItem> get _filteredItems {
    final query = _searchQuery.trim().toLowerCase();
    return _items.where((item) {
      final matchesFilter = _filter == 'All' || item.status == _filter;
      final matchesSearch = query.isEmpty || item.name.toLowerCase().contains(query) ||
          item.category.toLowerCase().contains(query) ||
          item.labRoom.toLowerCase().contains(query) ||
          item.assignedTo.toLowerCase().contains(query);
      return matchesFilter && matchesSearch;
    }).toList();
  }
  int _countByStatus(String status) =>
      _items.where((item) => item.status == status).length;
  Color _statusColor(BuildContext context, String status) {
    final scheme = Theme.of(context).colorScheme;
    switch (status) {
      case 'Available': return Colors.green;
      case 'Issued': return scheme.primary;
      case 'Faulty': return scheme.error;
      case 'Maintenance': return Colors.orange;
      default: return scheme.outline;
    }
  }
  IconData _categoryIcon(String category) {
    switch (category) {
      case 'Computer': return Icons.computer;
      case 'Monitor': return Icons.monitor;
      case 'Printer': return Icons.print;
      case 'Network': return Icons.router;
      case 'Projector': return Icons.cast_for_education;
      case 'Furniture': return Icons.chair;
      default: return Icons.mouse;
    }
  }
  void _setStatus(LabItem item, String status) {
    setState(() {
      item.status = status;
      if (status == 'Available') {
        item.assignedTo = 'Lab stock';
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${item.name} marked $status')),
    );
  }
  Future<void> _confirmDelete(LabItem item) async {
    final confirmed = await showDialog<bool>( context: context,
      builder: (dialogContext) => AlertDialog( title: const Text('Delete lab item?'),
        content: Text( 'Remove "${item.name}" from the lab inventory? '
          'This cannot be undone.',
        ), actions: [
          TextButton( onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ), FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true), child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      setState(() => _items.removeWhere((entry) => entry.id == item.id));
    }
  }
  void _showDetails(LabItem item) {
    showModalBottomSheet<void>( context: context,
      showDragHandle: true, builder: (sheetContext) {
        return Padding( padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          child: Column( mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row( children: [
                  Icon(_categoryIcon(item.category), size: 32), const SizedBox(width: 12),
                  Expanded( child: Text(
                      item.name, style: Theme.of(sheetContext).textTheme.titleLarge,
                    ),
                  ), Chip(
                    label: Text(item.status),
                    backgroundColor: _statusColor(sheetContext, item.status)
                        .withValues(alpha: 0.15),
                  ),
                ],
              ), const SizedBox(height: 16),
              _detailRow(sheetContext, Icons.category, 'Category', item.category),
              _detailRow(sheetContext, Icons.meeting_room, 'Lab room', item.labRoom),
              _detailRow(sheetContext, Icons.person, 'Assigned to', item.assignedTo),
              _detailRow(sheetContext, Icons.inventory_2, 'Quantity', '${item.quantity}'),
              _detailRow( sheetContext, Icons.notes, 'Notes', item.notes),
              const SizedBox(height: 20), Wrap(
                spacing: 8, runSpacing: 8,
                children: [
                  if (item.status != 'Issued')
                    FilledButton.icon( onPressed: () {
                        Navigator.of(sheetContext).pop();
                        _setStatus(item, 'Issued');
                      }, icon: const Icon(Icons.output),
                      label: const Text('Issue item'),
                    ), if (item.status != 'Available')
                    FilledButton.tonalIcon( onPressed: () {
                        Navigator.of(sheetContext).pop();
                        _setStatus(item, 'Available');
                      }, icon: const Icon(Icons.input),
                      label: const Text('Return to lab'),
                    ), if (item.status != 'Faulty')
                    OutlinedButton.icon( onPressed: () {
                        Navigator.of(sheetContext).pop();
                        _setStatus(item, 'Faulty');
                      }, icon: const Icon(Icons.report_problem),
                      label: const Text('Report fault'),
                    ), OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(sheetContext).pop();
                      _openEditor(item);
                    }, icon: const Icon(Icons.edit),
                    label: const Text('Edit'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
  Widget _detailRow(
      BuildContext context, IconData icon, String label, String value) {
    return Padding( padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row( crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20), const SizedBox(width: 12),
          SizedBox( width: 110,
            child: Text( label,
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ), Expanded(child: Text(value)),
        ],
      ),
    );
  }
  Future<void> _openEditor([LabItem? existing]) async {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController(text: existing?.name ?? '');
    final roomController = TextEditingController(text: existing?.labRoom ?? 'Computer Lab 1');
    final assignedController = TextEditingController(text: existing?.assignedTo ?? 'Lab stock');
    final quantityController = TextEditingController(text: '${existing?.quantity ?? 1}');
    final notesController = TextEditingController(text: existing?.notes ?? '');
    var category = existing?.category ?? kCategories.first;
    var status = existing?.status ?? kStatuses.first;
    final saved = await showDialog<bool>( context: context,
      builder: (dialogContext) {
        return StatefulBuilder( builder: (context, setDialogState) {
            return AlertDialog( title:
                  Text(existing == null ? 'Add lab item' : 'Edit lab item'),
              content: SingleChildScrollView( child: Form(
                  key: formKey, child: Column(
                    mainAxisSize: MainAxisSize.min, children: [
                      TextFormField( controller: nameController,
                        decoration: const InputDecoration( labelText: 'Item name',
                          hintText: 'e.g. Dell Desktop PC',
                        ), validator: (value) =>
                            value == null || value.trim().isEmpty
                                ? 'Item name is required'
                                : null,
                      ), const SizedBox(height: 12),
                      DropdownButtonFormField<String>( value: category,
                        decoration: const InputDecoration(labelText: 'Category'),
                        items: kCategories
                            .map((entry) => DropdownMenuItem<String>( value: entry,
                                  child: Text(entry),
                                ))
                            .toList(), onChanged: (value) =>
                            setDialogState(() => category = value ?? category),
                      ), const SizedBox(height: 12),
                      TextFormField( controller: roomController,
                        decoration: const InputDecoration(labelText: 'Lab room'),
                        validator: (value) => value == null || value.trim().isEmpty
                                ? 'Lab room is required'
                                : null,
                      ), const SizedBox(height: 12),
                      DropdownButtonFormField<String>( value: status,
                        decoration: const InputDecoration(labelText: 'Status'),
                        items: kStatuses
                            .map((entry) => DropdownMenuItem<String>( value: entry,
                                  child: Text(entry),
                                ))
                            .toList(), onChanged: (value) =>
                            setDialogState(() => status = value ?? status),
                      ), const SizedBox(height: 12),
                      TextFormField( controller: assignedController,
                        decoration: const InputDecoration( labelText: 'Assigned to',
                          hintText: 'Teacher, class or Lab stock',
                        ),
                      ), const SizedBox(height: 12),
                      TextFormField( controller: quantityController,
                        keyboardType: TextInputType.number, decoration:
                            const InputDecoration(labelText: 'Quantity'), validator: (value) {
                          final parsed = int.tryParse(value ?? '');
                          if (parsed == null || parsed < 1) {
                            return 'Enter a quantity of at least 1';
                          }
                          return null;
                        },
                      ), const SizedBox(height: 12),
                      TextFormField( controller: notesController,
                        maxLines: 3, decoration: const InputDecoration(
                          labelText: 'Notes / fault detail',
                        ),
                      ),
                    ],
                  ),
                ),
              ), actions: [
                TextButton( onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: const Text('Cancel'),
                ), FilledButton(
                  onPressed: () {
                    if (formKey.currentState?.validate() ?? false) {
                      Navigator.of(dialogContext).pop(true);
                    }
                  }, child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
    if (saved != true) {
      return;
    }
    setState(() {
      if (existing == null) {
        _items.add( LabItem(
            id: _nextId++, name: nameController.text.trim(),
            category: category, labRoom: roomController.text.trim(),
            status: status, assignedTo: assignedController.text.trim().isEmpty
                ? 'Lab stock'
                : assignedController.text.trim(),
            quantity: int.parse(quantityController.text.trim()), notes: notesController.text.trim(),
          ),
        );
      } else {
        existing.name = nameController.text.trim();
        existing.category = category;
        existing.labRoom = roomController.text.trim();
        existing.status = status;
        existing.assignedTo = assignedController.text.trim().isEmpty
            ? 'Lab stock'
            : assignedController.text.trim();
        existing.quantity = int.parse(quantityController.text.trim());
        existing.notes = notesController.text.trim();
      }
    });
  }
  Widget _statCard(String label, int value, IconData icon, Color color) {
    return Expanded( child: Card(
        child: Padding( padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Column( children: [
              Icon(icon, color: color), const SizedBox(height: 6),
              Text( '$value',
                style: Theme.of(context).textTheme.titleLarge,
              ), Text(
                label, style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final visibleItems = _filteredItems;
    return Scaffold( appBar: AppBar(
        title: const Text('School Lab Manager'), actions: [
          IconButton( tooltip: 'Toggle dark mode',
            onPressed: widget.onToggleTheme, icon: const Icon(Icons.brightness_6),
          ),
        ],
      ), floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openEditor(), icon: const Icon(Icons.add),
        label: const Text('Add item'),
      ), body: Column(
        children: [
          Padding( padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column( crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text( 'Computer Lab Inventory',
                  style: Theme.of(context).textTheme.headlineSmall,
                ), const SizedBox(height: 4),
                Text( 'Sample data for a school lab in Sargodha. '
                  'Tap an item to issue, return or report a fault.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ), const SizedBox(height: 12),
                Row( children: [
                    _statCard('Total items', _items.length, Icons.inventory_2, scheme.primary),
                    const SizedBox(width: 8), _statCard('Available', _countByStatus('Available'),
                        Icons.check_circle, Colors.green), const SizedBox(width: 8),
                    _statCard('Issued', _countByStatus('Issued'), Icons.output, scheme.primary),
                    const SizedBox(width: 8), _statCard('Faulty', _countByStatus('Faulty'),
                        Icons.report_problem, scheme.error),
                  ],
                ), const SizedBox(height: 12),
                SearchBar( hintText: 'Search item, room, category or teacher',
                  leading: const Icon(Icons.search), onChanged: (value) =>
                      setState(() => _searchQuery = value),
                ), const SizedBox(height: 12),
                SingleChildScrollView( scrollDirection: Axis.horizontal,
                  child: Row( children: [
                      for (final filter in <String>['All', ...kStatuses])
                        Padding( padding: const EdgeInsets.only(right: 8),
                          child: FilterChip( label: Text(filter),
                            selected: _filter == filter, onSelected: (_) =>
                                setState(() => _filter = filter),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ), Expanded(
            child: visibleItems.isEmpty
                ? Center( child: Padding(
                      padding: const EdgeInsets.all(32), child: Column(
                        mainAxisSize: MainAxisSize.min, children: [
                          Icon( Icons.search_off,
                            size: 56, color: scheme.outline,
                          ), const SizedBox(height: 12),
                          Text( 'No lab items found',
                            style: Theme.of(context).textTheme.titleMedium,
                          ), const SizedBox(height: 4),
                          const Text( 'Try a different search or filter, '
                            'or add a new item.', textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder( padding: const EdgeInsets.fromLTRB(16, 4, 16, 96),
                    itemCount: visibleItems.length, itemBuilder: (context, index) {
                      final item = visibleItems[index];
                      return Card( child: ListTile(
                          leading: CircleAvatar( backgroundColor: _statusColor(context, item.status)
                                .withValues(alpha: 0.15), child: Icon(
                              _categoryIcon(item.category),
                              color: _statusColor(context, item.status),
                            ),
                          ), title: Text(item.name),
                          subtitle: Text( '${item.labRoom} • Qty ${item.quantity}\n'
                            'Assigned: ${item.assignedTo}',
                          ), isThreeLine: true,
                          trailing: Chip( label: Text(item.status),
                            visualDensity: VisualDensity.compact,
                          ), onTap: () => _showDetails(item),
                          onLongPress: () => _confirmDelete(item),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
