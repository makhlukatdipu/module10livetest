import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController phoneController = TextEditingController();


    final ValueNotifier<List<Map<String, String>>> contacts =
    ValueNotifier<List<Map<String, String>>>([]);

    return Scaffold(
      appBar: AppBar(
        title:  Text('Contact List'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Padding(
        padding:  EdgeInsets.all(10),
        child: Column(
          children: [
            SizedBox(height: 20),


            TextFormField(
              controller: nameController,
              keyboardType: TextInputType.name,
              decoration: InputDecoration(
                hintText: 'Name',
                labelText: 'Your name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
            ),

            SizedBox(height: 10),


            TextFormField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                hintText: 'Your Phone Number',
                labelText: 'Phone Number',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
            ),

            SizedBox(height: 10),


            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                textStyle:  TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onPressed: (){
                String name = nameController.text.trim();
                String phone = phoneController.text.trim();

                if (name.isNotEmpty && phone.isNotEmpty) {
                  contacts.value = [
                    ...contacts.value,
                    {'name': name, 'phone': phone}
                  ];
                  nameController.clear();
                  phoneController.clear();
                }

              },
              child:  Text('Add'),
            ),

            SizedBox(height: 10),

            // Contact List — ValueListenableBuilder দিয়ে UI আপডেট হবে
            Expanded(
              child: ValueListenableBuilder<List<Map<String, String>>>(
                valueListenable: contacts,
                builder: (context, contactList, _) {
                  return ListView.builder(
                    itemCount: contactList.length,
                    itemBuilder: (context, index) {
                      final contact = contactList[index];
                      return Card(

                        margin:  EdgeInsets.symmetric(vertical: 6),
                        child: ListTile(
                          leading:
                          Icon(Icons.person, color: Colors.brown),
                          title: Text(
                            contact['name']!,
                            style:  TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.redAccent,
                            ),
                          ),
                          subtitle: Text(contact['phone']!),
                          trailing:
                          Icon(Icons.phone, color: Colors.blue),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
