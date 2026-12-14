import 'package:birdbreeder/services/transfer/transfer_links.dart';
import 'package:flutter_test/flutter_test.dart';

const _site = 'https://birdbreeder.example';

String? read(String input) => transferCodeFrom(input, website: _site);

void main() {
  group('transfer codes from scans and links', () {
    test('a bare code, typed or scanned, in any spelling', () {
      expect(read('ABCDEFGHJK'), 'ABCDEFGHJK');
      expect(read(' abcde-fghjk '), 'ABCDEFGHJK');
    });

    test('the app scheme', () {
      expect(read('birdbreeder://t/ABCDEFGHJK'), 'ABCDEFGHJK');
      expect(read('birdbreeder://t/abcde-fghjk'), 'ABCDEFGHJK');
    });

    test('the website link, also with a trailing slash or other case', () {
      expect(read('$_site/t/ABCDEFGHJK'), 'ABCDEFGHJK');
      expect(read('https://BirdBreeder.example/t/ABCDEFGHJK/'), 'ABCDEFGHJK');
    });

    test('nothing from other hosts, schemes or paths', () {
      expect(read('https://evil.example/t/ABCDEFGHJK'), isNull);
      expect(read('http://birdbreeder.example/t/ABCDEFGHJK'), isNull);
      expect(read('$_site/x/ABCDEFGHJK'), isNull);
      expect(read('$_site/t/ABCDEFGHJK/download'), isNull);
      expect(read('birdbreeder://other/ABCDEFGHJK'), isNull);
    });

    test('nothing that is not a code', () {
      expect(read('HELLO'), isNull);
      expect(read('ABCDEFGHJ1'), isNull, reason: '1 is never issued');
      expect(read('$_site/t/SHORT'), isNull);
      expect(read(''), isNull);
    });

    // Tests build without BIRDBREEDER_WEB_URL, like the app before 3.6.
    test('website links only once a website is configured', () {
      expect(
        transferCodeFrom('$_site/t/ABCDEFGHJK'),
        isNull,
      );
    });
  });

  test('the web app address of "Accept in the browser"', () {
    expect(
      transferCodeFromWebAddress(
        Uri.parse('https://app.example/transfer/ABCDEFGHJK'),
      ),
      'ABCDEFGHJK',
    );
    expect(
      transferCodeFromWebAddress(Uri.parse('https://app.example/')),
      isNull,
    );
    expect(
      transferCodeFromWebAddress(
        Uri.parse('https://app.example/transfer/nonsense'),
      ),
      isNull,
    );
  });
}
