import 'package:fav_app/provider/fav_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late ProviderContainer container;
  late FavNotifier notifier;

  setUp(() {
    container = ProviderContainer();
    notifier = container.read(favProvider.notifier);
    notifier.addItems([]);
  });

  tearDown(() => container.dispose());

  test('search matches item names regardless of capitalization', () {
    notifier.filterList('mAcBoOk');
    final items = container.read(favProvider).favfiltered;
    expect(items.map((item) => item.name), ['MacBook Pro']);
  });

  test('favorite filter returns only marked items', () {
    notifier.filterList('true');
    final items = container.read(favProvider).favfiltered;
    expect(items, isNotEmpty);
    expect(items.every((item) => item.fav), isTrue);
  });

  test('toggle updates the full and visible lists', () {
    notifier.filterList('MacBook');
    notifier.toggleFav(1);
    final state = container.read(favProvider);
    expect(state.allItems.firstWhere((item) => item.id == 1).fav, isTrue);
    expect(state.favfiltered.single.fav, isTrue);
    notifier.toggleFav(1);
    expect(container.read(favProvider).favfiltered.single.fav, isFalse);
  });
}
