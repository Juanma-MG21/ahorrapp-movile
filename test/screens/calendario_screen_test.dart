import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:table_calendar/table_calendar.dart';

// Cambia "ahorrapp" por el valor de "name:" en tu pubspec.yaml.
import '../../lib/screens/calendario/calendario_screen.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es_ES');
  });

  group('Pruebas de CalendarioScreen', () {
    // CP-CAL-01: Verificar el indicador de carga.
    testWidgets('Debe mostrar el indicador mientras carga los movimientos',
        (WidgetTester tester) async {
      final completer = Completer<Map<DateTime, List<String>>>();

      await tester.pumpWidget(
        MaterialApp(
          home: CalendarioScreen(
            cargarMovimientos: () => completer.future,
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      completer.complete({});
      await tester.pumpAndSettle();
    });

    // CP-CAL-02: Verificar que se muestre el calendario.
    testWidgets('Debe mostrar el calendario después de cargar los datos',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: CalendarioScreen(
            cargarMovimientos: () async => {},
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Calendario'), findsOneWidget);
      expect(
       find.byWidgetPredicate((widget) => widget is TableCalendar),
       findsOneWidget,
      );
      expect(find.text('Actividad del mes'), findsOneWidget);
    });

    // CP-CAL-03: Verificar la leyenda de movimientos.
    testWidgets('Debe mostrar los seis tipos de movimientos en la leyenda',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: CalendarioScreen(
            cargarMovimientos: () async => {},
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('¿Qué significa cada color?'), findsOneWidget);
      expect(find.text('Ingreso registrado'), findsOneWidget);
      expect(find.text('Gasto registrado'), findsOneWidget);
      expect(find.text('Imprevisto registrado'), findsOneWidget);
      expect(find.text('Abono a una meta de ahorro'), findsOneWidget);
      expect(find.text('Inicio de una deuda'), findsOneWidget);
      expect(
        find.text('Aporte o retiro del fondo de emergencia'),
        findsOneWidget,
      );
    });

    // CP-CAL-04: Verificar el resumen mensual.
    testWidgets('Debe mostrar el resumen de movimientos del mes',
        (WidgetTester tester) async {
      final hoy = DateTime.now();

      final movimientos = {
        DateTime(hoy.year, hoy.month, hoy.day): [
          'ingreso',
          'gasto',
          'ahorro',
          'imprevisto',
        ],
      };

      await tester.pumpWidget(
        MaterialApp(
          home: CalendarioScreen(
            cargarMovimientos: () async => movimientos,
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(
        find.text('1 ingresos, 1 gastos, 1 ahorros, 1 imprevistos'),
        findsOneWidget,
      );
    });

    // CP-CAL-05: Calendario sin movimientos registrados.
    testWidgets('Debe mostrar el calendario cuando no hay movimientos',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: CalendarioScreen(
            cargarMovimientos: () async => {},
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(
        find.byWidgetPredicate((widget) => widget is TableCalendar),
        findsOneWidget,
      );
      expect(
        find.byWidgetPredicate((widget) => widget is TableCalendar),
        findsOneWidget,
      );
    });
  });
}