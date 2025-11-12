import 'package:evently/core/FireStoreHandler.dart';
import 'package:evently/model/Event.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../event widget.dart';

class AllEvents extends StatelessWidget {
  const AllEvents({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FireStoreHandler.getAllEventsStream(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
         return Center(child: CircularProgressIndicator(),);
        } else if (snapshot.hasError) {
          return Text(snapshot.error!.toString());
        } else {
          List<Event> events = snapshot.data ?? [];
          return events.isEmpty
              ?const Center(child: Text("There is no events"))
              :ListView.separated(itemBuilder: (context, index) =>
              EventWidget(event: events[index],),
              separatorBuilder: (context, index) => Gap(16),
              itemCount: events.length
          );
        }
      },
    );
  }

}
