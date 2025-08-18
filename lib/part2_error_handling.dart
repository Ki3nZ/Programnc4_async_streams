Future<String> errorAfterDelay() async {
  return await Future.delayed(
    Duration(seconds: 2),
    () {
      throw Exception('Something went wrong after 2 seconds!');
    },
  );
}

Future<void> main() async {
  try {
    String result = await errorAfterDelay();
    print(result);
  } catch (e) {
    print('Caught an error: $e');
  }
}
