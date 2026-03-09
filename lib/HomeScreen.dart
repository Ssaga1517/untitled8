import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (val) {
            setState(() {
              selectedIndex = val;
            });
          },
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ],
        ),
        appBar: AppBar(
          iconTheme: IconThemeData(color: Colors.white),
          title: Text("Flutter Advanced UI", style: TextStyle(fontSize: 20,fontStyle: .italic)),
          bottom: TabBar(
            labelColor: Colors.white,
            indicatorColor: Colors.grey,
            tabs: [
              Tab(
                icon: Icon(Icons.touch_app_outlined, color: Colors.white),
                text: 'pop_ups',
              ),
              Tab(
                icon: Icon(Icons.info, color: Colors.white),
                text: 'Info',
              ),
            ],
          ),
        ),
        drawer: Drawer(
          child: Column(
            children: [
              Container(
                width: .infinity,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 30, left: 20),
                  child: Column(
                    mainAxisAlignment: .start,
                    crossAxisAlignment: .start,
                    children: [
                      // SizedBox(h),
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Icon(
                          Icons.person,
                          size: 50,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Welcome User",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: .bold,
                          fontStyle: .italic,
                          color: Colors.redAccent[700],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Row(
                  children: [
                    Icon(Icons.home, color: Colors.redAccent[700]),
                    SizedBox(width: 10),
                    Text(
                      "Home",
                      style: TextStyle(
                        fontWeight: .bold,
                        color: Colors.redAccent[700],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        body: IndexedStack(
          index: selectedIndex,
          children: [
            TabBarView(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 80, right: 80),
                    child: Column(
                      mainAxisAlignment: .center,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            final mySnackBar = SnackBar(
                              content: const Text(
                                'This is the snackBar',
                                style: TextStyle(
                                  fontWeight: .bold,
                                  fontSize: 15,
                                ),
                              ),
                              backgroundColor: Colors.grey,
                              duration: const Duration(seconds: 1),
                              action: SnackBarAction(
                                label: 'Undo',
                                textColor: Colors.white,
                                onPressed: () {},
                              ),
                            );
                            ScaffoldMessenger.of(
                              context,
                            ).showSnackBar(mySnackBar);
                          },
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(100),
                            ),
                            backgroundColor: Colors.redAccent[700],
                          ),
                          child: Row(
                            mainAxisAlignment: .center,
                            children: [
                              Icon(Icons.message_outlined, color: Colors.grey),
                              SizedBox(width: 10),
                              Text(
                                "Show SnackBar",
                                style: TextStyle(
                                  fontWeight: .bold,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 10),

                        ElevatedButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text(
                                  'Alert Dialog',
                                  style: TextStyle(fontWeight: .bold),
                                ),
                                content: const Text(
                                  'Are you sure you want to proceed?',
                                ),
                                actions: [
                                  Row(
                                    mainAxisAlignment: .end,
                                    children: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                        child: Text(
                                          'Cancel',
                                          style: TextStyle(color: Colors.grey),
                                        ),
                                      ),

                                      SizedBox(width: 10),

                                      ElevatedButton(
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.red[900],
                                        ),
                                        child: Text(
                                          'Yes',
                                          style: TextStyle(color: Colors.grey),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(100),
                            ),
                            backgroundColor: Colors.redAccent[700],
                          ),
                          child: Row(
                            mainAxisAlignment: .center,
                            children: [
                              Icon(Icons.warning, color: Colors.grey),
                              SizedBox(width: 10),
                              Text(
                                "Show AlertDialog",
                                style: TextStyle(
                                  fontWeight: .bold,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 10),

                        ElevatedButton(
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              builder: (context) {
                                return Container(
                                  width: .infinity,
                                  height: 250,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                      left: 15,
                                      top: 25,
                                    ),
                                    child: Column(
                                      crossAxisAlignment: .start,
                                      children: [
                                        const Text(
                                          'Modal BottomSheet',
                                          style: TextStyle(
                                            fontWeight: .bold,
                                            fontSize: 20,
                                            color: Color(0xFFB71C1C),
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        const Text(
                                          'This is a bottom sheet that blocks the rest of the screen until closed',
                                          style: TextStyle(color: Colors.grey),
                                        ),
                                        SizedBox(height: 80),
                                        Center(
                                          child: ElevatedButton(
                                            onPressed: () {
                                              Navigator.of(context).pop();
                                            },
                                            child: Text(
                                              'Close',
                                              style: TextStyle(
                                                color: Colors.grey,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(100),
                            ),
                            backgroundColor: Colors.redAccent[700],
                          ),
                          child: Row(
                            mainAxisAlignment: .center,
                            children: [
                              Icon(
                                Icons.arrow_upward_outlined,
                                color: Colors.grey,
                              ),
                              SizedBox(width: 10),
                              Text(
                                "Show BottonSheet",
                                style: TextStyle(
                                  fontWeight: .bold,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Center(
                  child: Text(
                    'This is the information tab',
                    style: TextStyle(
                      fontWeight: .bold,
                      fontSize: 18,
                      color: Colors.grey,
                      fontStyle: .italic,
                    ),
                  ),
                ),
              ],
            ),
            const Center(
              child: Text(
                'Profile Screen',
                style: TextStyle(
                  fontWeight: .bold,
                  fontSize: 20,
                  color: Colors.grey,
                  fontStyle: .italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
