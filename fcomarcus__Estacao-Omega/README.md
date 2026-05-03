# Estação Ômega – Projeto Godot 4

Este é o pacote completo do jogo Estação Ômega, desenvolvido no estilo adventure narrativo com comandos de texto, para uso no Godot 4.

## Conteúdo do projeto

- `minimapa_estacao_omega.tscn`: Cena do minimapa com botões para cada fase.
- `minimapa_estacao_omega.gd`: Script que gerencia os botões e navegação.
- `mapa_estacao_omega_corrigido.json`: Dados estruturados do mapa com posições e conexões.
- `estado_jogador.json`: Estado atual do jogador (fase, saúde, inventário, progresso).
- `phase_01_icon.png` a `phase_15_icon.png`: Ícones visuais personalizados para cada fase.

## Como usar

1. Importe todos os arquivos no seu projeto Godot 4.
2. Adicione a cena `minimapa_estacao_omega.tscn` ao seu projeto principal.
3. Certifique-se de que os ícones estejam no caminho correto (`res://`).
4. Conecte os botões do minimapa às cenas jogáveis de cada fase.
5. Use o arquivo `estado_jogador.json` para salvar e carregar o progresso do jogador.

## Requisitos

- Godot Engine 4.x
- Pasta de ícones: certifique-se de que os ícones estejam acessíveis em `res://phase_icons/` ou ajuste os caminhos no script.

## Licença

Este projeto é original e inédito, criado por Francisco com apoio do Copilot. Livre para uso e modificação com atribuição.


Estacao-Omega/
├── assets/
│   ├── icons/                  # Ícones das fases
│   ├── sounds/                 # Efeitos sonoros e trilha
│   └── images/                 # Imagens de fundo, sprites
├── scenes/
│   ├── fase01_hangar.tscn      # Cena da Fase 1
│   ├── fase02_corredor.tscn    # Cena da Fase 2
│   └── ...                     # Demais fases
├── scripts/
│   ├── fase01.gd               # Script da Fase 1
│   ├── player.gd               # Script do jogador
│   └── ...                     # Outros scripts
├── ui/
│   ├── menu.tscn               # Menu principal
│   ├── hud.tscn                # Interface de jogo
│   └── dialogs/                # Diálogos ramificados
├── data/
│   ├── inventario.json         # Itens coletados
│   ├── eventos.json            # Eventos aleatórios
│   └── config.cfg              # Configurações do jogo
├── docs/
│   └── DOCUMENTACAO_TECNICA.md # Documentação do projeto
├── project.godot               # Arquivo principal do Godot
└── README.md                   # Descrição do projeto
