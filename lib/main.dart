import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:table_calendar/table_calendar.dart';

const Color _kBackgroundColor = Color(0xFF0A0F1F);
const Color _kCalendarSurfaceColor = Color(0x502F4B8F);
const Color _kPrimaryTextColor = Color(0xFFFFFFFF);
const Color _kSubtleTextColor = Color(0xFFB0B0B0);
const Color _kButtonGradientStart = Color(0xFF4080FF);
const Color _kButtonGradientEnd = Color(0xFF70B0FF);
// ---------------------------------------

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Booking Screen',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.transparent, // make scaffold transparent
      ),
      home: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              _kBackgroundColor,    // start color
              Color(0xFF495B88), // center (low opacity)
              _kBackgroundColor,    // end color
            ],
            stops: [0.0, 0.5, 1.0], // center at 50%
          ),
        ),
        child: const Scaffold(
          backgroundColor: Colors.transparent, // transparent so gradient shows
          body: DateBookingScreen(),
        ),
      ),
    );

  }
}

class DateBookingScreen extends StatefulWidget {
  const DateBookingScreen({super.key});

  @override
  State<DateBookingScreen> createState() => _DateBookingScreenState();
}

class _DateBookingScreenState extends State<DateBookingScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay = DateTime.now(); // Select current date by default

  List<String> _weekdays = ["", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
  List<String> _months = ["", "Jan", "Feb", "Mar", "Apr", "May", "Jun",
    "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];

  String formatDateRange(DateTime startDate) {
    final endDate = startDate.add(const Duration(days: 2)); // 3-day range
    return "${_weekdays[startDate.weekday]}, ${_months[startDate.month]} ${startDate.day} - "
        "${_weekdays[endDate.weekday]}, ${_months[endDate.month]} ${endDate.day}";
  }
  String formatDate(DateTime startDate) {
    final endDate = startDate.add(const Duration(days: 2)); // 3-day range
    return "${_weekdays[startDate.weekday]}, ${_months[startDate.month]} ${startDate.day}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '2 night stay',
                    style: TextStyle(
                      color: _kPrimaryTextColor,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),

                  // Selected date range text
                  Text(
                    _selectedDay == null
                        ? 'Pick a date'
                        : formatDateRange(_selectedDay!),
                    style: const TextStyle(
                      color: _kSubtleTextColor,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 10),
                  Expanded(child: _buildCalendarBox()),
                ],
              ),
            ),
          ),
          _buildBottomBar(),
        ],
      ),
    );
  }

  // -------------------- HEADER --------------------
  Widget _buildHeader(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.only(top: 8, left: 10, right: 16),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: _kPrimaryTextColor),
              onPressed: () {},
            ),
            const Spacer(),
            TextButton(
              onPressed: () {},
              child: const Text('Cancel Date', style: TextStyle(color: _kSubtleTextColor)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCalendarBox() {
    return SizedBox(
      height: 250, // set desired card height
      child: Card(
        color: Colors.white.withOpacity(0.05),
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 6), // smaller padding
          child: TableCalendar(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2050, 12, 31),
            focusedDay: _focusedDay,
            availableCalendarFormats: const { CalendarFormat.month: "Month" },
            calendarFormat: CalendarFormat.month,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selected, focused) {
              setState(() {
                _selectedDay = selected;
                _focusedDay = focused;
              });
            },

            headerStyle: const HeaderStyle(
              titleCentered: true,
              formatButtonVisible: false,
              titleTextStyle: TextStyle(
                color: _kPrimaryTextColor,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
              leftChevronIcon: Icon(Icons.arrow_back_ios_new, color: _kSubtleTextColor, size: 16),
              rightChevronIcon: Icon(Icons.arrow_forward_ios, color: _kSubtleTextColor, size: 16),
              headerPadding: EdgeInsets.symmetric(vertical: 2),
            ),

            calendarStyle: CalendarStyle(
              defaultTextStyle: TextStyle(color: _kPrimaryTextColor, fontSize: 12),
              weekendTextStyle: TextStyle(color: _kSubtleTextColor, fontSize: 12),
              todayDecoration: BoxDecoration(
                color: _kButtonGradientEnd.withOpacity(0.4),
                shape: BoxShape.circle,
              ),
              selectedDecoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [_kButtonGradientStart, _kButtonGradientEnd],
                ),
                shape: BoxShape.circle,
              ),
              cellMargin: EdgeInsets.all(1),
              cellPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 0),

            ),

            daysOfWeekStyle: const DaysOfWeekStyle(
              weekdayStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
              weekendStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
        ),
      ),
    );
  }








  Widget _buildBottomBar() {
    return Container(
      height: 100,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            _kBackgroundColor,   // start
            _kBackgroundColor,   // center
            _kBackgroundColor,   // end
          ],
          stops: [0.0, 0.5, 1.0],
        ),
        border: Border(top: BorderSide(color: Color(0x30FFFFFF), width: 0.5)),
      ),
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  '\$200 CAD/night',
                  style: TextStyle(
                    color: _kPrimaryTextColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),

                Text(
                  _selectedDay == null
                      ? 'No date selected'
                      : formatDate(_selectedDay!),
                  style: const TextStyle(color: _kSubtleTextColor, fontSize: 14),
                ),
              ],
            ),
          ),

          Container(
            height: 60,
            width: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              gradient: const LinearGradient(
                colors: [_kButtonGradientStart, _kButtonGradientEnd],
              ),
            ),
            child: const Center(
              child: Text(
                'BOOK NOW',
                style: TextStyle(
                  color: _kPrimaryTextColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
