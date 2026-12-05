

import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  final Function(String) onSearch;
  const SearchBarWidget({required this.onSearch, super.key});
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        decoration: const InputDecoration(
          labelText: 'Nome do Herói',
          hintText: 'Ex: Superman, Batman',
          suffixIcon: Icon(Icons.search),
          border: OutlineInputBorder(),
        ),
        // Chama a função onSearch (que por sua vez chama o cubit.searchHero)
        onSubmitted: onSearch, 
      ),
    );
  }
}