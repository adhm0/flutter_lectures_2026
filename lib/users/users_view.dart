import 'package:flutter/material.dart';
import 'package:flutter_lectures/users/users_controller.dart';
import 'package:provider/provider.dart';

class UsersView extends StatelessWidget {
  UsersView({super.key});

  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => UsersController(),
      child: Scaffold(
        appBar: AppBar(
          title: Text('Users Page'),
          backgroundColor: Colors.grey.shade200,
          actions: [
            Container(
              child: IconButton(onPressed: () {}, icon: Icon(Icons.search)),
            ),
          ],
        ),

        body: Consumer<UsersController>(
          builder: (context, value, child) {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsetsGeometry.all(8),
                    child: Text(
                      'Users List',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsGeometry.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width * 0.7,
                          child: TextField(
                            controller: value.userField,
                            decoration: InputDecoration(
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.blue),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () {
                            if (value.userField.text != '')
                              value.add(value.userField.text);
                          },
                          child: Text('Add'),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  value.isLoading
                      ?
                        // Loading Widget
                        Center(child: CircularProgressIndicator())
                      : value.isEmpty()
                      ? Center(
                          child: Column(
                            children: [
                              Icon(
                                Icons.error_outline_sharp,
                                color: Colors.red,
                                size: 40,
                              ),
                              Text('NO Users Found '),
                            ],
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: value.users.length,
                          itemBuilder: (context, index) {
                            return ListTile(
                              leading: Icon(Icons.person, color: Colors.blue),
                              subtitle: Text(value.users[index]),
                              trailing: IconButton(
                                onPressed: () {
                                  value.remove(value.users[index]);
                                },
                                icon: Icon(
                                  Icons.person_remove_alt_1,
                                  color: Colors.red,
                                ),
                              ),
                              onTap: () {},
                              title: Text(value.users[index]),
                            );
                          },
                        ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// class UsersView extends StatelessWidget {
//   UsersView({super.key});

//   TextEditingController userField = TextEditingController();

//   bool isLoading = false;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Users Page'),
//         backgroundColor: Colors.grey.shade200,
//         actions: [
//           Container(
//             child: IconButton(onPressed: () {}, icon: Icon(Icons.search)),
//           ),
//         ],
//       ),

//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//               padding: EdgeInsetsGeometry.all(8),
//               child: Text('Users List'),
//             ),
//             SizedBox(height: 10),
//             Padding(
//               padding: EdgeInsetsGeometry.all(16),
//               child: Row(
//                 children: [
//                   Container(
//                     width: MediaQuery.of(context).size.width * 0.7,
//                     child: TextField(
//                       controller: userField,
//                       decoration: InputDecoration(
//                         focusedBorder: OutlineInputBorder(
//                           borderSide: BorderSide(color: Colors.blue),
//                         ),
//                         enabledBorder: OutlineInputBorder(
//                           borderSide: BorderSide(color: Colors.grey),
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 10),
//                   ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blue,
//                       foregroundColor: Colors.white,
//                     ),
//                     onPressed: () {},
//                     child: Text('Add'),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 10),
//             ListView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemCount: 5,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   leading: Icon(Icons.person, color: Colors.blue),
//                   subtitle: Text('temporary user'),
//                   trailing: IconButton(
//                     onPressed: () {},
//                     icon: Icon(Icons.delete, color: Colors.red),
//                   ),
//                   onTap: () {},
//                   title: Text(''),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
