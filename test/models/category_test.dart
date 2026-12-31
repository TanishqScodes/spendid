import 'package:flutter_test/flutter_test.dart';
import 'package:spendid/models/category.dart';

void main() {
  test('fromMap creates a correct Category object', () {
    final map = {
      'id': 1,
      'name': 'Food & Dining',
      'type': 'expense',
      'is_custom': 0,
      'is_active': 1,
    };

    final category = Category.fromMap(map);

    expect(category.id, 1);
    expect(category.name, 'Food & Dining');
    expect(category.type, 'expense');
    expect(category.isCustom, false);
    expect(category.isActive, true);
  });
  test('toMap converts Category into a database record', () {
    const category = Category(
      id: 2,
      name: 'Shopping',
      type: 'expense',
      isCustom: true,
      isActive: false,
    );

    final map = category.toMap();

    expect(map['id'], 2);
    expect(map['name'], 'Shopping');
    expect(map['type'], 'expense');
    expect(map['is_custom'], 1);
    expect(map['is_active'], 0);
  });
  test('Category uses correct default values', () {
    const category = Category(name: 'Education', type: 'expense');

    expect(category.id, isNull);
    expect(category.isCustom, false);
    expect(category.isActive, true);
  });
  test('toMap excludes ID for a new category', () {
    const category = Category(name: 'Gym', type: 'expense', isCustom: true);

    final map = category.toMap();

    expect(map.containsKey('id'), false);
  });
}
