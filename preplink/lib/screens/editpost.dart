

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:preplink/models/postmodel.dart';

class EditPostPage extends StatefulWidget {
  final String postId;
  final PostModel post;

  const EditPostPage({super.key, required this.postId, required this.post});

  @override
  State<EditPostPage> createState() => _EditPostPageState();
}

class _EditPostPageState extends State<EditPostPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController companyController;
  late TextEditingController packageController;
  late TextEditingController descriptionController;

  late List<TextEditingController> _techControllers;
  late List<TextEditingController> _hrControllers;
  late List<TextEditingController> _aptitudeControllers;

  File? _pickedPdf;
  List<File> _pickedImages = [];
  List<String> _existingImages = [];
  String? _existingPdf;
  bool _pdfDeleted = false;

  @override
  void initState() {
    super.initState();
    companyController = TextEditingController(text: widget.post.company);
    packageController = TextEditingController(text: widget.post.package);
    descriptionController = TextEditingController(text: widget.post.description);

    _techControllers = widget.post.technical.map((q) => TextEditingController(text: q)).toList();
    if (_techControllers.isEmpty) _techControllers.add(TextEditingController());

    _hrControllers = widget.post.hr.map((q) => TextEditingController(text: q)).toList();
    if (_hrControllers.isEmpty) _hrControllers.add(TextEditingController());

    _aptitudeControllers = widget.post.aptitude.map((q) => TextEditingController(text: q)).toList();
    if (_aptitudeControllers.isEmpty) _aptitudeControllers.add(TextEditingController());

    _existingImages = List<String>.from(widget.post.images);
    _existingPdf = widget.post.pdfPath;
  }

  @override
  void dispose() {
    companyController.dispose();
    packageController.dispose();
    descriptionController.dispose();
    _techControllers.forEach((c) => c.dispose());
    _hrControllers.forEach((c) => c.dispose());
    _aptitudeControllers.forEach((c) => c.dispose());
    super.dispose();
  }

  Future<void> _pickImages() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile> images = await picker.pickMultiImage();
    if (images.isNotEmpty) {
      setState(() {
        _pickedImages.addAll(images.map((e) => File(e.path)));
      });
    }
  }

  Future<void> _pickPdf() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pdf = await picker.pickImage(source: ImageSource.gallery);
    if (pdf != null) {
      setState(() {
        _pickedPdf = File(pdf.path);
        _pdfDeleted = false;
      });
    }
  }

  void _removeExistingPdf() {
    setState(() {
      _existingPdf = null;
      _pdfDeleted = true;
      _pickedPdf = null;
    });
  }

  void _removeExistingImage(int index) {
    setState(() {
      _existingImages.removeAt(index);
    });
  }

  Widget _buildDynamicField(String label, List<TextEditingController> controllers) {
    return Column(
      children: [
        ...controllers.asMap().entries.map((entry) {
          int index = entry.key;
          TextEditingController controller = entry.value;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: TextFormField(
              controller: controller,
              decoration: InputDecoration(
                labelText: "$label ${index + 1}",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                suffixIcon: index > 0
                    ? IconButton(
                        icon: const Icon(Icons.remove_circle, color: Colors.red),
                        onPressed: () => setState(() => controllers.removeAt(index)),
                      )
                    : null,
              ),
            ),
          );
        }),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            icon: const Icon(Icons.add),
            label: Text("Add $label"),
            onPressed: () => setState(() => controllers.add(TextEditingController())),
          ),
        ),
      ],
    );
  }

  void updatePost() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(child: CircularProgressIndicator()),
      );

      final storage = FirebaseStorage.instance;
      final firestore = FirebaseFirestore.instance;

      String? pdfUrl = _existingPdf;

      // ✅ If user deleted PDF
      if (_pdfDeleted) {
        pdfUrl = null;
      }

      // ✅ Upload new PDF if picked
      if (_pickedPdf != null) {
        final pdfName = "pdfs/${DateTime.now().millisecondsSinceEpoch}_${path.basename(_pickedPdf!.path)}";
        final pdfRef = storage.ref().child(pdfName);
        await pdfRef.putFile(_pickedPdf!);
        pdfUrl = await pdfRef.getDownloadURL();
      }

      List<String> imageUrls = List.from(_existingImages);
      for (var img in _pickedImages) {
        final imgName = "images/${DateTime.now().millisecondsSinceEpoch}_${path.basename(img.path)}";
        final imgRef = storage.ref().child(imgName);
        await imgRef.putFile(img);
        final url = await imgRef.getDownloadURL();
        imageUrls.add(url);
      }

      await firestore.collection('posts').doc(widget.postId).update({
        'company': companyController.text,
        'package': packageController.text,
        'description': descriptionController.text,
        'technical': _techControllers.map((c) => c.text).where((t) => t.isNotEmpty).toList(),
        'hr': _hrControllers.map((c) => c.text).where((t) => t.isNotEmpty).toList(),
        'aptitude': _aptitudeControllers.map((c) => c.text).where((t) => t.isNotEmpty).toList(),
        'pdfPath': pdfUrl,
        'images': imageUrls,
      });

      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Post updated successfully!")),
      );
      Navigator.pop(context);
    } catch (e) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Post"), backgroundColor: Colors.teal),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              TextFormField(
                controller: companyController,
                decoration: const InputDecoration(labelText: "Company Name", border: OutlineInputBorder()),
                validator: (value) => value!.isEmpty ? "Enter company name" : null,
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: packageController,
                decoration: const InputDecoration(labelText: "Package", border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: descriptionController,
                maxLines: 4,
                decoration: const InputDecoration(labelText: "Description", border: OutlineInputBorder()),
                validator: (value) => value!.isEmpty ? "Enter description" : null,
              ),
              const SizedBox(height: 20),

              _buildDynamicField("Technical Question", _techControllers),
              const SizedBox(height: 16),
              _buildDynamicField("HR Question", _hrControllers),
              const SizedBox(height: 16),
              _buildDynamicField("Aptitude Question", _aptitudeControllers),
              const SizedBox(height: 16),

              if (_existingImages.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Existing Images:"),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _existingImages.asMap().entries.map((entry) {
                        int idx = entry.key;
                        String imgUrl = entry.value;
                        return Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(imgUrl, width: 80, height: 80, fit: BoxFit.cover),
                            ),
                            Positioned(
                              top: -5,
                              right: -5,
                              child: IconButton(
                                icon: const Icon(Icons.cancel, color: Colors.red),
                                onPressed: () => _removeExistingImage(idx),
                              ),
                            )
                          ],
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),

              ElevatedButton.icon(
                onPressed: _pickImages,
                icon: const Icon(Icons.image),
                label: const Text("Add Images", style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              ),
              const SizedBox(height: 16),

              // ✅ PDF management UI
              if (_existingPdf != null && !_pdfDeleted)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Current PDF: ${_existingPdf!.split('/').last}"),
                    TextButton.icon(
                      onPressed: _removeExistingPdf,
                      icon: const Icon(Icons.delete, color: Colors.red),
                      label: const Text("Delete PDF", style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),

              if (_pickedPdf != null)
                Text("Selected PDF: ${path.basename(_pickedPdf!.path)}"),

              ElevatedButton.icon(
                onPressed: _pickPdf,
                icon: const Icon(Icons.picture_as_pdf),
                label: const Text("Add / Replace PDF", style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: updatePost,
                child: const Text("Update Post", style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 50)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
