import 'package:flutter/material.dart';

class CustomEditDialog extends StatefulWidget {
  final String title;
  final TextEditingController moviecontroller;
  final TextEditingController descriptionController;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  const CustomEditDialog({
    super.key,
    required this.title,
    required this.moviecontroller,
    required this.descriptionController,
    required this.onSave,
    required this.onCancel,
  });

  @override
  State<CustomEditDialog> createState() => _CustomEditDialogState();
}

class _CustomEditDialogState extends State<CustomEditDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: widget.moviecontroller,
              decoration: const InputDecoration(
                labelText: 'Movie name',
                hintText: 'Enter the movie name',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: widget.descriptionController,
              decoration: const InputDecoration(
                labelText: 'How you know about the movie',
                hintText: 'Eg:Refered by friend',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          style: TextButton.styleFrom(backgroundColor: Colors.green),
          onPressed: widget.onSave,
          child: const Text('Edit', style: TextStyle(color: Colors.white)),
        ),
        TextButton(
          style: TextButton.styleFrom(backgroundColor: Colors.red),
          onPressed: widget.onCancel,
          child: const Text('Cancel', style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}


class DeleteConfirmationDialog extends StatefulWidget {
  final String title;
  final VoidCallback onDelete;
  final VoidCallback onCancel;

  const DeleteConfirmationDialog({
    super.key,
    required this.title,
    required this.onDelete,
    required this.onCancel,
  });

  @override
  State<DeleteConfirmationDialog> createState() =>
      _DeleteConfirmationDialogState();
}

class _DeleteConfirmationDialogState extends State<DeleteConfirmationDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      actions: <Widget>[
        TextButton(
          style: TextButton.styleFrom(backgroundColor: Colors.green),
          onPressed: widget.onDelete,
          child: const Text("Delete", style: TextStyle(color: Colors.white)),
        ),
        TextButton(
          style: TextButton.styleFrom(backgroundColor: Colors.red),
          onPressed: widget.onCancel,
          child: const Text("Cancel", style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}

