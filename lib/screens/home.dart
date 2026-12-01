import 'dart:convert';

import 'package:testing/helper/constant.dart';
import 'package:testing/methods/api.dart';
import 'package:testing/screens/auth/login.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late SharedPreferences preferences;
  bool isLoading = false;
  int _selectedIndex = 0;

  List<dynamic> users = [];

  // Controller untuk tambah/edit
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    getUserData();
    getAllUsers();
  }

  void getUserData() async {
    preferences = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {});
  }

  void logout() {
    preferences.clear();
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (context) => const Login()));
  }

  // ===== CRUD FUNCTION =====

  // 🔸 Get all users
  void getAllUsers() async {
    setState(() => isLoading = true);
    final result = await API().postRequest(route: '/getuser', data: {});
    final response = jsonDecode(result.body);
    if (response['status'] == 200) {
      setState(() {
        users = response['data'];
        isLoading = false;
      });
    }
  }

  // 🔸 Add or Update user
  void saveUser({int? id}) async {
    String route = id == null ? '/adduser' : '/updateuser/$id';
    final data = {
      'name': nameController.text,
      'email': emailController.text,
      'password': passwordController.text,
    };

    // Gunakan PUT untuk edit, POST untuk tambah
    final result = id == null
        ? await API().postRequest(route: route, data: data)
        : await API().postRequest(route: route, data: data);

    final response = jsonDecode(result.body);
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(response['message'].toString())));
    getAllUsers();
    Navigator.pop(context);
  }

  // 🔸 Delete user
  void deleteUser(int id) async {
    final result = await API().postRequest(route: '/deleteuser/$id', data: {});
    final response = jsonDecode(result.body);
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(response['message'].toString())));
    getAllUsers();
  }

  // 🔸 Dialog tambah/edit
  void showUserDialog({Map? user}) {
    if (user != null) {
      nameController.text = user['name'];
      emailController.text = user['email'];
      passwordController.text = '';
    } else {
      nameController.clear();
      emailController.clear();
      passwordController.clear();
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(user == null ? 'Add User' : 'Edit User'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              TextField(
                controller: passwordController,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => saveUser(id: user?['id']),
            style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  // ====== BAGIAN 2 (UI + build) DITEMPEL DI BAWAH GARIS INI ======
  // ====== UI SECTIONS ======

  // 🔸 Halaman Home (profil user yang login)
  Widget buildHomePage(double width, double height) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [primaryColor, secondaryColor],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Welcome Back!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'ID User: ${preferences.getInt('user_id') ?? ''}',
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
              Text(
                'Name: ${preferences.getString('name') ?? ''}',
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
              Text(
                'Email: ${preferences.getString('email') ?? ''}',
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
              Text(
                'Token: ${preferences.getString('token') ?? ''}',
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
              const SizedBox(height: 30),
              Center(
                child: ElevatedButton(
                  onPressed: logout,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: primaryColor,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text('Logout'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔸 Halaman Manage Users (CRUD)
  Widget buildCrudPage(double width, double height) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [primaryColor, secondaryColor],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Manage Users',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  FloatingActionButton(
                    backgroundColor: Colors.white,
                    onPressed: () => showUserDialog(),
                    child: Icon(Icons.add, color: primaryColor),
                  ),
                ],
              ),
            ),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      itemCount: users.length,
                      itemBuilder: (context, index) {
                        final user = users[index];
                        return Card(
                          color: Colors.white.withValues(alpha: 0.9),
                          margin: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 8,
                          ),
                          child: ListTile(
                            title: Text(user['name']),
                            subtitle: Text(user['email']),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Colors.blueAccent,
                                  ),
                                  onPressed: () => showUserDialog(user: user),
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  onPressed: () => deleteUser(user['id']),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== BUILD =====
  @override
  Widget build(BuildContext context) {
    double width = deviceWidth(context);
    double height = deviceHeight(context);

    return Scaffold(
      body: _selectedIndex == 0
          ? buildHomePage(width, height)
          : buildCrudPage(width, height),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Users'),
        ],
      ),
    );
  }
}