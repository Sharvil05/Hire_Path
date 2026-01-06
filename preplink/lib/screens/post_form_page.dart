import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:path/path.dart' as path;
import 'package:preplink/models/postmodel.dart';

class PostFormPage extends StatefulWidget {
  @override
  _PostFormPageState createState() => _PostFormPageState();
}

class _PostFormPageState extends State<PostFormPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _companyController = TextEditingController();
  final _packageController = TextEditingController();
  final _descController = TextEditingController();
  List<TextEditingController> _techControllers = [TextEditingController()];
  List<TextEditingController> _hrControllers = [TextEditingController()];
  List<TextEditingController> _aptitudeControllers = [TextEditingController()];

  File? _pickedPdf;
  List<File> _pickedImages = [];

  /// Pick PDF
  Future<void> _pickPdf() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    if (result != null) {
      setState(() {
        _pickedPdf = File(result.files.single.path!);
      });
    }
  }

  /// Pick Images
  Future<void> _pickImages() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile> images = await picker.pickMultiImage();
    if (images.isNotEmpty) {
      setState(() {
        _pickedImages.addAll(images.map((e) => File(e.path)));
      });
    }
  }


  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      try {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => const Center(child: CircularProgressIndicator()),
        );

        final storage = FirebaseStorage.instance;
        final firestore = FirebaseFirestore.instance;
        final user = FirebaseAuth.instance.currentUser; // 👈 get current user

        // Upload PDF
        String? pdfUrl;
        if (_pickedPdf != null) {
          final pdfName =
              "pdfs/${DateTime.now().millisecondsSinceEpoch}_${path.basename(_pickedPdf!.path)}";
          final pdfRef = storage.ref().child(pdfName);
          await pdfRef.putFile(_pickedPdf!);
          pdfUrl = await pdfRef.getDownloadURL();
        }

        // Upload Images
        List<String> imageUrls = [];
        for (var img in _pickedImages) {
          final imgName =
              "images/${DateTime.now().millisecondsSinceEpoch}_${path.basename(img.path)}";
          final imgRef = storage.ref().child(imgName);
          await imgRef.putFile(img);
          final url = await imgRef.getDownloadURL();
          imageUrls.add(url);
        }

        // ✅ Create PostModel with user UID
        final post = PostModel(
          uid: user?.uid, // 👈 Added safely
          company: _companyController.text,
          package: _packageController.text,
          description: _descController.text,
          technical:
              _techControllers
                  .map((c) => c.text)
                  .where((e) => e.isNotEmpty)
                  .toList(),
          hr:
              _hrControllers
                  .map((c) => c.text)
                  .where((e) => e.isNotEmpty)
                  .toList(),
          aptitude:
              _aptitudeControllers
                  .map((c) => c.text)
                  .where((e) => e.isNotEmpty)
                  .toList(),
          pdfPath: pdfUrl,
          images: imageUrls,
          timestamp: Timestamp.now()
        );

        // ✅ Save to Firestore
        await firestore.collection("posts").add(post.toMap());

        Navigator.pop(context); // Close loading dialog
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Post uploaded successfully!")),
        );

        setState(() {
          _companyController.clear();
          _packageController.clear();
          _descController.clear();
          _techControllers = [TextEditingController()];
          _hrControllers = [TextEditingController()];
          _aptitudeControllers = [TextEditingController()];
          _pickedPdf = null;
          _pickedImages.clear();
        });
      } catch (e) {
        Navigator.pop(context);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    }
  }

  Widget _buildDynamicField(
    String label,
    List<TextEditingController> controllers,
  ) {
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
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                suffixIcon:
                    index > 0
                        ? IconButton(
                          icon: Icon(Icons.remove_circle, color: Colors.red),
                          onPressed: () {
                            setState(() => controllers.removeAt(index));
                          },
                        )
                        : null,
              ),
            ),
          );
        }),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            icon: Icon(Icons.add),
            label: Text("Add $label"),
            onPressed: () {
              setState(() {
                controllers.add(TextEditingController());
              });
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Post Interview Experience"),
        backgroundColor: Color(0xFF00897B),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Company Name
              TextFormField(
                controller: _companyController,
                decoration: InputDecoration(
                  labelText: "Company Name",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: Icon(Icons.business),
                ),
                validator:
                    (value) => value!.isEmpty ? "Enter company name" : null,
              ),
              SizedBox(height: 12),

              // Package
              TextFormField(
                controller: _packageController,
                decoration: InputDecoration(
                  labelText: "Package Offered (LPA)",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: Icon(Icons.monetization_on),
                ),
                validator: (value) => value!.isEmpty ? "Enter package" : null,
              ),
              SizedBox(height: 12),

              // Description
              TextFormField(
                controller: _descController,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: "Description",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: Icon(Icons.description),
                ),
                validator:
                    (value) => value!.isEmpty ? "Enter description" : null,
              ),
              SizedBox(height: 20),

              // Technical Questions
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Technical Questions",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
              _buildDynamicField("Technical Question", _techControllers),
              SizedBox(height: 16),

              // HR Questions
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "HR Questions",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
              _buildDynamicField("HR Question", _hrControllers),
              SizedBox(height: 16),

              // Aptitude Questions
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Aptitude Questions",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
              _buildDynamicField("Aptitude Question", _aptitudeControllers),
              SizedBox(height: 16),

              // Upload PDF
              ElevatedButton.icon(
                icon: Icon(Icons.picture_as_pdf),
                label: Text("Upload PDF"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF00897B),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                ),
                onPressed: _pickPdf,
              ),
              if (_pickedPdf != null)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    "Selected PDF: ${_pickedPdf!.path.split('/').last}",
                  ),
                ),

              SizedBox(height: 12),

              // Upload Images
              ElevatedButton.icon(
                icon: Icon(Icons.image),
                label: Text("Upload Images"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF00897B),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                ),
                onPressed: _pickImages,
              ),
              if (_pickedImages.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children:
                        _pickedImages
                            .map(
                              (img) => ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.file(
                                  img,
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            )
                            .toList(),
                  ),
                ),

              SizedBox(height: 20),

              // Submit Button
              ElevatedButton.icon(
                icon: Icon(Icons.send),
                label: Text("Post"),
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF00897B),
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 15, horizontal: 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
