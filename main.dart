import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CRUD Contacts App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ContactsPage(),
    );
  }
}

class ContactsPage extends StatefulWidget {
  @override
  _ContactsPageState createState() => _ContactsPageState();
}

class _ContactsPageState extends State<ContactsPage> {
  // List of contacts (Map with name + phone)
  List<Map<String, String>> contacts = [
    {"name": "Ranjith", "phone": "9876543210"},
    {"name": "Arun", "phone": "9123456789"},
  ];

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  // CREATE
  void addContact() {
    setState(() {
      contacts.add({
        "name": nameController.text,
        "phone": phoneController.text,
      });
    });
    nameController.clear();
    phoneController.clear();
  }

  // UPDATE (replace name with "Edited")
  void updateContact(int index) {
    setState(() {
      contacts[index]["name"] = contacts[index]["name"]! + " (Edited)";
    });
  }

  // DELETE
  void deleteContact(int index) {
    setState(() {
      contacts.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Contacts CRUD")),
      body: Column(
        children: [
          // Input fields
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Name"),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: phoneController,
              decoration: InputDecoration(labelText: "Phone"),
              keyboardType: TextInputType.phone,
            ),
          ),
          ElevatedButton(
            onPressed: addContact,
            child: Text("Add Contact"),
          ),
          Divider(),
          // List of contacts
          Expanded(
            child: ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(child: Text(contacts[index]["name"]![0])),
                  title: Text(contacts[index]["name"]!),
                  subtitle: Text(contacts[index]["phone"]!),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit, color: Colors.orange),
                        onPressed: () => updateContact(index),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () => deleteContact(index),
                      ),
                    ],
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
