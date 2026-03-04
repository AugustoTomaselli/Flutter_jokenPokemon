import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MaterialApp(
    home: PokemonJokenpo(),
    debugShowCheckedModeBanner: false,
  ));
}

// 1. Criar modelo Pokemon (Requisito 1)
class Pokemon {
  final String name;
  final String imagePath;
  Pokemon({required this.name, required this.imagePath});
}

class PokemonJokenpo extends StatefulWidget {
  const PokemonJokenpo({super.key});

  @override
  State<PokemonJokenpo> createState() => _PokemonJokenpoState();
}

class _PokemonJokenpoState extends State<PokemonJokenpo> {
  // Lista de opções baseada nas suas imagens
  final List<Pokemon> options = [
    Pokemon(name: 'Charmander', imagePath: 'assets/charmander.png'),
    Pokemon(name: 'Bulbasaur', imagePath: 'assets/bulbassaur.png'),
    Pokemon(name: 'Squirtle', imagePath: 'assets/squirtle.png'),
  ];

  Pokemon? playerChoice;
  Pokemon? computerChoice;
  String result = "Faça sua jogada de mestre";

  // 5. Calcular o resultado da rodada (Requisito 5)
  void play(Pokemon choice) {
    setState(() {
      playerChoice = choice;
      computerChoice = options[Random().nextInt(3)];

      if (playerChoice!.name == computerChoice!.name) {
        result = "Empate!";
      } else if ((playerChoice!.name == 'Charmander' && computerChoice!.name == 'Bulbasaur') ||
          (playerChoice!.name == 'Bulbasaur' && computerChoice!.name == 'Squirtle') ||
          (playerChoice!.name == 'Squirtle' && computerChoice!.name == 'Charmander')) {
        result = "Você venceu!";
      } else {
        result = "Você perdeu!";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // 2. Exibir logo no topo (Requisito 2)
            Image.asset('assets/logo_pokemon.png', height: 100),
            
            // 3. Área de batalha (Requisito 3 e 7)
            BattleArena(player: playerChoice, computer: computerChoice),
            
            // 6. Exibir resultado (Requisito 6)
            BattleResult(message: result),
            
            const Spacer(),
            
            // 4. Botões de escolha (Requisito 4)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: options.map((p) => PokemonOption(
                pokemon: p, 
                isSelected: playerChoice?.name == p.name,
                onTap: () => play(p),
              )).toList(),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

// Widget Reutilizável: Opção de Pokemon (Requisito 7)
class PokemonOption extends StatelessWidget {
  final Pokemon pokemon;
  final bool isSelected;
  final VoidCallback onTap;

  const PokemonOption({super.key, required this.pokemon, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(pokemon.name, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          // Lógica da Pokébola (Requisito 4)
          Image.asset(
            isSelected ? 'assets/pokeball_selected.png' : 'assets/pokeball_unselected.png',
            height: 50,
          ),
        ],
      ),
    );
  }
}

// Widget Reutilizável: Arena de Batalha (Requisito 7)
class BattleArena extends StatelessWidget {
  final Pokemon? player;
  final Pokemon? computer;
  const BattleArena({super.key, this.player, this.computer});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          PokemonCard(label: "Você", pokemon: player),
          const Text("VS", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.red)),
          PokemonCard(label: "Computador", pokemon: computer),
        ],
      ),
    );
  }
}

// Widget Reutilizável: Card do Pokemon (Requisito 7)
class PokemonCard extends StatelessWidget {
  final String label;
  final Pokemon? pokemon;
  const PokemonCard({super.key, required this.label, this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label),
        const SizedBox(height: 10),
        Container(
          width: 120, height: 120,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(10),
          ),
          child: pokemon != null 
            ? Image.asset(pokemon!.imagePath) 
            : Image.asset('assets/trainner.png', opacity: const AlwaysStoppedAnimation(0.3)),
        ),
      ],
    );
  }
}

// Widget Reutilizável: Resultado (Requisito 7)
class BattleResult extends StatelessWidget {
  final String message;
  const BattleResult({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Text(
      message,
      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blueGrey),
    );
  }
}