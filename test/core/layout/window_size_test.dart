import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_kisah/app/theme/app_text_styles.dart';
import 'package:jelajah_kisah/core/layout/window_size.dart';

void main() {
  test('M0: kelas layar dari lebar', () {
    expect(windowSizeForWidth(360), WindowSize.compact);
    expect(windowSizeForWidth(599.9), WindowSize.compact);
    expect(windowSizeForWidth(600), WindowSize.medium);
    expect(windowSizeForWidth(839), WindowSize.medium);
    expect(windowSizeForWidth(840), WindowSize.expanded);
    expect(windowSizeForWidth(1280), WindowSize.expanded);
  });

  test('M0: ukuran teks cerita per jenjang dikali fontScale, tinggi baris 1,5', () {
    expect(AppTextStyles.story(StoryTextLevel.a).fontSize, 28);
    expect(AppTextStyles.story(StoryTextLevel.b).fontSize, 24);
    expect(AppTextStyles.story(StoryTextLevel.c).fontSize, 20);
    expect(AppTextStyles.story(StoryTextLevel.b, fontScale: 1.4).fontSize,
        closeTo(33.6, 0.001));
    expect(AppTextStyles.story(StoryTextLevel.c).height, 1.5);
    expect(AppTextStyles.story(StoryTextLevel.c).fontFamily, 'Andika');
  });
}
