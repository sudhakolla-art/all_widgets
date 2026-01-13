import 'package:flutter/material.dart';

class DatetimeRangeDemo extends StatefulWidget {
  const DatetimeRangeDemo({super.key});

  @override
  State<DatetimeRangeDemo> createState() => _DatetimeRangeDemoState();
}

class _DatetimeRangeDemoState extends State<DatetimeRangeDemo> {
  DateTimeRange selectedRange = DateTimeRange(
    start: DateTime.now(),
    end: DateTime.now(),
  );

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text("${selectedRange.duration.inDays}"),
          ElevatedButton(
            onPressed: () async {
              final DateTimeRange? dateTimeRange = await showDateRangePicker(
                context: context,
                firstDate: DateTime(2000),
                lastDate: DateTime(2100),
                initialDateRange: selectedRange,
              );
              if (dateTimeRange != null) {
                setState(() {
                  selectedRange = dateTimeRange;
                });
              }
            },
            child: const Text('Choose Date Range'),
          ),
        ],
      ),
    );
  }
}
