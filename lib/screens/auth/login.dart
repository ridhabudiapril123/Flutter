void handleLogin() async {
  final data = {
    'email': emailController.text,
    'password': passwordController.text,
  };

  try {
    final result = await API().postRequest(route: '/login', data: data);
    final response = jsonDecode(result.body);

    if (result.statusCode == 200) {
      // 1. Simpan token ke SharedPreferences
      SharedPreferences preferences = await SharedPreferences.getInstance();
      await preferences.setString('token', response['access_token']);
      await preferences.setString('email', response['user']['email']);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Login berhasil')),
        );

        // 2. Pindah ke halaman Home
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const Home()),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response['message'] ?? 'Login gagal')),
        );
      }
    }
  } catch (e) {
    print("Error login: $e");
  }
}