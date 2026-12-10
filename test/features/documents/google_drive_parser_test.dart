import 'package:flutter_test/flutter_test.dart';
import 'package:tiny_streak/core/utils/google_drive_url_parser.dart';

void main() {
  test('parses standard Drive file share URL', () {
    final parsed = GoogleDriveUrlParser.parse(
      'https://drive.google.com/file/d/1-JLYW-EHNaAYIFBNEbjZe8Wwd1hHZ56Q/view?usp=drive_link',
    );
    expect(parsed.kind, GoogleDriveLinkKind.file);
    expect(parsed.id, '1-JLYW-EHNaAYIFBNEbjZe8Wwd1hHZ56Q');
  });

  test('parses Drive folder URL', () {
    final parsed = GoogleDriveUrlParser.parse(
      'https://drive.google.com/drive/folders/1AbCdEfGhIjKlMnOpQrStUvWxYz?usp=sharing',
    );
    expect(parsed.kind, GoogleDriveLinkKind.folder);
    expect(parsed.id, '1AbCdEfGhIjKlMnOpQrStUvWxYz');
  });

  test('parses Drive uc?id= URL with resourcekey', () {
    final parsed = GoogleDriveUrlParser.parse(
      'https://drive.google.com/uc?id=FILE123&resourcekey=RK999',
    );
    expect(parsed.kind, GoogleDriveLinkKind.file);
    expect(parsed.id, 'FILE123');
    expect(parsed.resourceKey, 'RK999');
  });
}
