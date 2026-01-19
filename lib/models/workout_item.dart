// AI-ASSISTED: สร้าง Model Class สำหรับเก็บข้อมูลท่าออกกำลังกาย
class WorkoutItem {
  String id;
  String name;
  int sets;
  double weight;
  bool completed;
  DateTime? completedDate;

  WorkoutItem({
    required this.id,
    required this.name,
    required this.sets,
    required this.weight,
    this.completed = false,
    this.completedDate,
  });
}