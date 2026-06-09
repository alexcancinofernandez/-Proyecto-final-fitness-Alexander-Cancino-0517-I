import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchType = 'usuarios';
  final List<String> _recentSearches = ['Kelly pdz', 'rutina push', 'pierna'];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buscar'),
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Buscar usuarios, rutinas, ejercicios...',
                hintStyle: const TextStyle(color: AppColors.textTertiary),
                prefixIcon: const Icon(Icons.search, color: AppColors.textTertiary),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: AppColors.textTertiary),
                        onPressed: () => setState(() => _searchController.clear()),
                      )
                    : null,
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) => setState(() {}),
            ),
          ),

          // Tabs de tipo de búsqueda
          Row(
            children: [
              _buildSearchTab('usuarios'),
              _buildSearchTab('rutinas'),
              _buildSearchTab('ejercicios'),
            ],
          ),

          const Divider(),

          // Contenido
          Expanded(
            child: _searchController.text.isEmpty
                ? _buildRecentSearches()
                : _buildSearchResults(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchTab(String type) {
    final isSelected = _searchType == type;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _searchType = type),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected ? AppColors.primary : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            type.toUpperCase(),
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? AppColors.primary : AppColors.textSecondary,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRecentSearches() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Búsquedas Recientes',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        ..._recentSearches.map((search) => ListTile(
              leading: const Icon(Icons.history, color: AppColors.textTertiary),
              title: Text(search, style: const TextStyle(color: AppColors.textPrimary)),
              trailing: IconButton(
                icon: const Icon(Icons.close, color: AppColors.textTertiary, size: 20),
                onPressed: () {
                  setState(() {
                    _recentSearches.remove(search);
                  });
                },
              ),
              onTap: () {
                _searchController.text = search;
                setState(() {});
              },
            )),
      ],
    );
  }

  Widget _buildSearchResults() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildUserResult('Kelly pdz', 'kelly@example.com', 'K'),
        _buildUserResult('Carlos Fit', 'carlos@example.com', 'C'),
        _buildUserResult('Ana Power', 'ana@example.com', 'A'),
      ],
    );
  }

  Widget _buildUserResult(String name, String email, String initial) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.primary,
            child: Text(initial, style: const TextStyle(color: Colors.black)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                )),
                Text(email, style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                )),
              ],
            ),
          ),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primary,
              side: const BorderSide(color: AppColors.primary),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            ),
            child: const Text('Seguir', style: TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }
}