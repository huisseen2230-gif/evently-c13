import 'package:evently/core/constants.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../core/FireStoreHandler.dart';
import '../../../../../model/Event.dart';
import '../event widget.dart';

class SportEvents extends StatelessWidget {
  const SportEvents({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FireStoreHandler.getEventsByCategoryStream(sportCategory),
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
