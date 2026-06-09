import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class ExerciseSelectorScreen extends StatefulWidget {
  const ExerciseSelectorScreen({super.key});

  @override
  State<ExerciseSelectorScreen> createState() => _ExerciseSelectorScreenState();
}

class _ExerciseSelectorScreenState extends State<ExerciseSelectorScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedMuscleGroup = 'Todos';
  final List<Map<String, dynamic>> _selectedExercises = [];

  final List<Map<String, dynamic>> _allExercises = [
    {'name': 'Sentadilla', 'muscle': 'Piernas', 'equipment': 'Barra'},
    {'name': 'Press de Banca', 'muscle': 'Pecho', 'equipment': 'Barra'},
    {'name': 'Peso Muerto', 'muscle': 'Espalda', 'equipment': 'Barra'},
    {'name': 'Press Militar', 'muscle': 'Hombros', 'equipment': 'Barra'},
    {'name': 'Dominadas', 'muscle': 'Espalda', 'equipment': 'Corporal'},
    {'name': 'Curl de Bíceps', 'muscle': 'Brazos', 'equipment': 'Mancuernas'},
    {'name': 'Extensión de Tríceps', 'muscle': 'Brazos', 'equipment': 'Polea'},
    {'name': 'Zancadas', 'muscle': 'Piernas', 'equipment': 'Mancuernas'},
    {'name': 'Plancha', 'muscle': 'Core', 'equipment': 'Corporal'},
    {'name': 'Crunch', 'muscle': 'Core', 'equipment': 'Corporal'},
  ];

  List<String> get _muscleGroups => ['Todos', 'Pecho', 'Espalda', 'Piernas', 'Hombros', 'Brazos', 'Core'];

  List<Map<String, dynamic>> get _filteredExercises {
    return _allExercises.where((exercise) {
      final matchesSearch = exercise['name'].toLowerCase().contains(_searchController.text.toLowerCase());
      final matchesMuscle = _selectedMuscleGroup == 'Todos' || exercise['muscle'] == _selectedMuscleGroup;
      return matchesSearch && matchesMuscle;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleExercise(Map<String, dynamic> exercise) {
    setState(() {
      final index = _selectedExercises.indexWhere((e) => e['name'] == exercise['name']);
      if (index >= 0) {
        _selectedExercises.removeAt(index);
      } else {
        _selectedExercises.add({...exercise, 'sets': 3, 'reps': 10, 'weight': 0.0});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Seleccionar Ejercicios'),
        actions: [
          if (_selectedExercises.isNotEmpty)
            TextButton(
              onPressed: () => Navigator.pop(context, _selectedExercises),
              child: Text(
                'Agregar (${_selectedExercises.length})',
                style: const TextStyle(color: AppColors.primary),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          // Búsqueda
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Buscar ejercicio...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () => setState(() => _searchController.clear()),
                      )
                    : null,
              ),
              onChanged: (value) => setState(() {}),
            ),
          ),

          // Filtros de grupo muscular
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: _muscleGroups.map((group) {
                final isSelected = _selectedMuscleGroup == group;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(group),
                    selected: isSelected,
                    onSelected: (selected) => setState(() => _selectedMuscleGroup = group),
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.black : AppColors.textPrimary,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          const Divider(),

          // Lista de ejercicios
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _filteredExercises.length,
              itemBuilder: (context, index) {
                final exercise = _filteredExercises[index];
                final isSelected = _selectedExercises.any((e) => e['name'] == exercise['name']);
                return _buildExerciseTile(exercise, isSelected);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseTile(Map<String, dynamic> exercise, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary.withOpacity(0.1) : AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? AppColors.primary : AppColors.border,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.fitness_center, color: AppColors.primary),
        ),
        title: Text(
          exercise['name'],
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          '${exercise['muscle']} • ${exercise['equipment']}',
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
        ),
        trailing: isSelected
            ? const Icon(Icons.check_circle, color: AppColors.primary)
            : const Icon(Icons.add_circle_outline, color: AppColors.textTertiary),
        onTap: () => _toggleExercise(exercise),
      ),
    );
  }
}