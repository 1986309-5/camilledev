import 'package:camille_teste_1/app/galery/widgets/character_list_widget.dart';
import 'package:camille_teste_1/app/galery/widgets/header_section_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:camille_teste_1/app/galery/provider/character_provider.dart'; // Ajuste o caminho para seu provider

class CharactersScreen extends StatefulWidget {
  const CharactersScreen({super.key});

  @override
  _CharactersScreenState createState() => _CharactersScreenState();
}

class _CharactersScreenState extends State<CharactersScreen> {
  late ScrollController _scrollController;
  bool _isVisible = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<CharacterProvider>(context, listen: false);
      provider.loadCharacters();
    });

    _scrollController.addListener(() {
      if (_scrollController.offset > 200) {
        setState(() => _isVisible = true);
      } else {
        setState(() => _isVisible = false);
      }

      if (_scrollController.position.atEdge &&
          _scrollController.position.pixels != 0) {
        final provider = Provider.of<CharacterProvider>(context, listen: false);
        provider.loadMoreCharacters();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CharacterProvider>(context);
    final characters = provider.characters;
    final isLoading = provider.isLoading;

    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.black87,
        centerTitle: true,
        title: const Text('Personagens Marvel'),
      ),
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverToBoxAdapter(child: HeaderSection(characters: characters, isLoading: isLoading,)),
          CharacterList(
            characters: characters,
            isLoading: isLoading,
            controller: _scrollController,
          ),
        ],
      ),
      floatingActionButton: _isVisible
          ? FloatingActionButton(
              onPressed: () {
                _scrollController.animateTo(
                  0,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              },
              backgroundColor: Colors.red,
              child: const Icon(
                Icons.arrow_upward,
                color: Colors.lightGreenAccent,
              ),
            )
          : null,
    );
  }
}
