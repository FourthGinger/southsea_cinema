import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/cart_item.dart';
import 'package:southsea_cinema/repositories/cart_repository.dart';
import 'package:southsea_cinema/repositories/movie_repository.dart';
import 'package:southsea_cinema/views/basket_view.dart';
import 'package:southsea_cinema/database/cinema_db.dart';
import 'package:southsea_cinema/models/booking.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUp(() async {
    CartRepository.instance.clear();

    sqfliteFfiInit();

    final Database database = await databaseFactoryFfiNoIsolate.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: CinemaDatabase.instance.createTables,
      ),
    );

    CinemaDatabase.instance.setDatabase(database);
  });

  tearDown(() async {
    await CinemaDatabase.instance.close();
  });

  testWidgets('BasketView displays empty message', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: BasketView()),
    );

    await tester.pumpAndSettle();

    expect(find.text('Your basket is empty'), findsOneWidget);
    expect(find.text('BUY TICKETS'), findsNothing);
  });

  testWidgets('BasketView displays and removes tickets', (tester) async {
    final movie = MovieRepository().getMovies().first;

    CartRepository.instance.addItem(
      CartItem(movie: movie, quantity: 2),
    );

    await tester.pumpWidget(
      const MaterialApp(home: BasketView()),
    );

    await tester.pumpAndSettle();

    expect(find.text('MY ORDER'), findsOneWidget);
    expect(find.text('2 Tickets'), findsOneWidget);
    expect(find.text('£12.00'), findsOneWidget);
    expect(find.text('£4.00'), findsOneWidget);
    expect(find.text('£16.00'), findsOneWidget);
    expect(find.text('UPDATE ORDER'), findsOneWidget);
    expect(find.text('BUY TICKETS'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pump();

    expect(find.text('Your basket is empty'), findsOneWidget);
    expect(CartRepository.instance.getItems(), isEmpty);
  });

  testWidgets('BasketView displays empty booking history', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: BasketView()),
    );

    await tester.pumpAndSettle();

    expect(find.text('PAST BOOKINGS'), findsOneWidget);
    expect(find.text('No past bookings'), findsOneWidget);
  });

  testWidgets('BasketView displays past bookings', (tester) async {
    const Booking booking = Booking(
      bookingNumber: 1001,
      summary: '2 x Kubo and the two strings',
      total: 16.00,
      date: '03/12/2026 14:30',
    );

    await CinemaDatabase.instance.insertBooking(booking);

    await tester.pumpWidget(
      const MaterialApp(home: BasketView()),
    );

    await tester.pumpAndSettle();

    expect(find.text('PAST BOOKINGS'), findsOneWidget);
    expect(find.text('Booking #1001'), findsOneWidget);
    expect(find.text('2 x Kubo and the two strings'), findsOneWidget);
    expect(find.text('£16.00'), findsOneWidget);
    expect(find.text('03/12/2026 14:30'), findsOneWidget);
    expect(find.text('No past bookings'), findsNothing);
  });

  testWidgets('Checkout saves booking and clears basket', (tester) async {
    final movie = MovieRepository().getMovies().first;

    CartRepository.instance.addItem(
      CartItem(movie: movie, quantity: 2),
    );

    await tester.pumpWidget(
      const MaterialApp(home: BasketView()),
    );

    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('BUY TICKETS'));
    await tester.tap(find.text('BUY TICKETS'));
    await tester.pumpAndSettle();

    expect(
      find.text('Order placed successfully. Booking #1001'),
      findsOneWidget,
    );

    expect(CartRepository.instance.getItems(), isEmpty);

    expect(find.text('Booking #1001'), findsOneWidget);
    expect(find.text('2 x ${movie.title}'), findsOneWidget);
    expect(find.text('£16.00'), findsOneWidget);
    expect(find.text('BUY TICKETS'), findsNothing);

    final List<Booking> bookings =
        await CinemaDatabase.instance.getAllBookings();

    expect(bookings.length, 1);
    expect(bookings.first.bookingNumber, 1001);
    expect(bookings.first.total, 16.00);
  });
}
