import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/features/profile/data/models/visit_model.dart';

class IVisitedScreen extends StatefulWidget {
  const IVisitedScreen({super.key});

  @override
  State<IVisitedScreen> createState() => _IVisitedScreenState();
}

class _IVisitedScreenState extends State<IVisitedScreen> {
  List<VisitModel> visitdata = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("بروفايلات زرتها")),
      body: FutureBuilder<List<VisitModel>>(
        future: _fetchMyVisits(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("حدث خطأ"));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("لم تقم بزيارة أي بروفايل بعد"));
          }

          final visits = snapshot.data!;

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: visits.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, index) {
              final visit = visits[index];

              return ListTile(
                leading: CircleAvatar(
                  radius: 28,
                  backgroundImage: NetworkImage(EndPoint.images + visit.image),
                ),

                title: Text(
                  visit.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),

                subtitle: Text("آخر زيارة: ${visit.time}"),
              );
            },
          );
        },
      ),
    );
  }

  Future<List<VisitModel>> _fetchMyVisits() async {
    final response = await sl<ApiConsumer>().get(EndPoint.whoIvisited);

    Logger().i(response);

    final result = List<VisitModel>.from(
      response.map((e) => VisitModel.fromJson(e)),
    );

    Logger().i(result);

    return result;
  }
}
