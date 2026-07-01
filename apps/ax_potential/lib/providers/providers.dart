// ignore_for_file: prefer-static-class

import 'package:ax_potential/models/major_model.dart';
import 'package:ax_potential/models/university_model.dart';
import 'package:ax_potential/repositories/database_repository.dart';
import 'package:ax_potential/repositories/plans_repository.dart';
import 'package:ax_ui/ax_ui.dart';
import 'package:fuzzy/data/result.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:fuzzy/fuzzy.dart';

final codeProivder = StateProvider.autoDispose<String>((ref) => '');

// Gets plan watching the code provider.
final planProvider = FutureProvider.autoDispose<PlanModel?>((ref) {
  final code = ref.watch(codeProivder);
  return Future(() async {
    final data = await PlansRepository.getPlan(code);
    if (data != null) {
      return PlanModel.fromJson(data);
    }
    return null;
  });
});

final majorsProvider = FutureProvider<List<MajorModel>>((ref) {
  return Future(() async {
    final data = await DatabaseRepository.getMajors();
    if (data.isNotEmpty) {
      return data.map((item) => MajorModel.fromJson(item)).toList();
    }
    return [];
  });
});

final universitiesProvider = FutureProvider<List<UniversityModel>>((ref) {
  return Future(() async {
    final data = await DatabaseRepository.getUniversities();
    if (data.isNotEmpty) {
      return data.map((item) => UniversityModel.fromJson(item)).toList();
    }
    return [];
  });
});

final universityFilterProvider = StateProvider<String>((ref) => 'Any');
final majorFilterProvider = StateProvider<String>((ref) => 'Any');

final searchPlanProvider = StateProvider.autoDispose<String>((ref) => '');

final filteredServerPlansProvider = FutureProvider.autoDispose((ref) async {
  final universityFilter = ref.watch(universityFilterProvider);
  final majorFilter = ref.watch(majorFilterProvider);
  final List filteredPlans = await PlansRepository.getFilteredPlans(
    universityFilter,
    majorFilter,
  );
  return filteredPlans.map((plan) => PlanModel.fromJson(plan)).toList();
});

final searchedPlansProvider = FutureProvider.autoDispose((ref) async {
  final filteredPlans = await ref.watch(filteredServerPlansProvider.future);
  final searchProvider = ref.watch(searchPlanProvider);
  final filteredPlansTitles = filteredPlans.map((e) => e.title).toList();
  final fuse = Fuzzy(filteredPlansTitles);
  final fuzzyResults = fuse.search(searchProvider).toList();
  final planObjects = [];
  for (Result<String?> result in fuzzyResults) {
    for (PlanModel plan in filteredPlans) {
      if (plan.title == result.item) {
        planObjects.add(plan);
        break;
      }
    }
  }
  return planObjects;
});
