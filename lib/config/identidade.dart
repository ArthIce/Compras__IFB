
import 'package:flutter/material.dart';

class Integrante {
  const Integrante({
    required this.nome,
    required this.matricula,
  });

  final String nome;
  final String matricula;
}

abstract final class Identidade {
  static const nomeDoApp = 'Compras IFB';

  static const descricao =
      'Lista de compras com armazenamento local em SQLite e envio posterior ao servidor.';

  static const turma = '5º período';

  static const integrantes = [
    Integrante(
      nome: 'Arthur Espindula',
      matricula: '242016600028',
    ),
  ];

  static const corSemente = Color(0xFF2E7D32);

  static const categorias = [
    'Hortifrúti',
    'Mercearia',
    'Limpeza',
    'Higiene',
  ];
}
