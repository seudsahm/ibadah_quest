import 'dart:io';
import 'dart:convert';

void main() async {
  final file = File('assets/data/quran.sql');
  if (!await file.exists()) {
    print('File not found: ${file.path}');
    return;
  }

  print('Scanning ${file.path} for CREATE TABLE statements...');

  final lines =
      file.openRead().transform(utf8.decoder).transform(LineSplitter());

  bool insideCreateTable = false;

  await for (final line in lines) {
    if (line.toUpperCase().contains('CREATE TABLE')) {
      print('\nFound Table Definition:');
      print(line);
      insideCreateTable = true;
    } else if (insideCreateTable) {
      print(line);
      if (line.trim().endsWith(';')) {
        insideCreateTable = false;
        print('----------------------------------------');
      }
    }
  }
  print('Scan complete.');
}
