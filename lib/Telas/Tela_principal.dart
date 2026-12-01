import 'package:flutter/material.dart';

import 'Teladecadastro.dart';

class Telaprincipal extends StatefulWidget {
  const Telaprincipal({super.key});

  @override
  State<Telaprincipal> createState() => _TelaprincipalState();
}

class _TelaprincipalState extends State<Telaprincipal> {
  double _fontScale = 1.0;
  bool _highContrast = false;

  @override
  Widget build(BuildContext context) {
    const goldColor = Color(0xFFE5B83B);
    final bgColor = _highContrast ? Colors.black : const Color(0xFF141414);

    return MaterialApp(
      title: 'Barber Shop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bgColor,
        primaryColor: goldColor,
        colorScheme: ColorScheme.dark(
          primary: goldColor,
          secondary: goldColor,
          surface: _highContrast
              ? const Color(0xFF0A0A0A)
              : const Color(0xFF222222),
        ),
        fontFamily: 'Roboto',
      ),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(_fontScale)),
          child: child!,
        );
      },
      home: MainHomeScreen(
        fontScale: _fontScale,
        highContrast: _highContrast,
        onAccessibilityChanged: (double fontScale, bool highContrast) {
          setState(() {
            _fontScale = fontScale;
            _highContrast = highContrast;
          });
        },
      ),
    );
  }
}

class MainHomeScreen extends StatefulWidget {
  final double fontScale;
  final bool highContrast;
  final Function(double, bool) onAccessibilityChanged;

  const MainHomeScreen({
    super.key,
    required this.fontScale,
    required this.highContrast,
    required this.onAccessibilityChanged,
  });

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _selectedIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // Dados do Cliente Logado
  final String _clientName = 'Carlos Silva';
  final String _clientEmail = 'carlos.silva@email.com';
  final int _selectedAvatarIndex = 0;

  final List<String> _avatarOptions = [
    'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&q=80',
    'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200&q=80',
    'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200&q=80',
    'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=200&q=80',
  ];

  // Lista de Agendamentos Ativos
  final List<Map<String, String>> _agendamentosAtivos = [
    {
      'service': 'Corte Degradê',
      'barber': 'Barbeiro Marcos',
      'date': '27 Nov 2026',
      'time': '15:00',
      'price': 'R\$ 60,00',
      'status': 'Confirmado',
    },
    {
      'service': 'Barba Completa',
      'barber': 'Barbeiro André',
      'date': '30 Nov 2026',
      'time': '11:00',
      'price': 'R\$ 35,00',
      'status': 'Confirmado',
    },
  ];

  // Possíveis Agendamentos Futuros (Sugestões inteligentes)
  final List<Map<String, String>> _agendamentosSugeridos = [
    {
      'title': 'Manutenção do Corte (15 dias)',
      'suggestedDate': '11 Dez • Sexta-feira',
      'suggestedTime': '16:00 (Horário tranquilo)',
      'service': 'Corte Degradê',
    },
    {
      'title': 'Pacote Fim de Ano',
      'suggestedDate': '23 Dez • Quarta-feira',
      'suggestedTime': '09:30 (Alta procura)',
      'service': 'Corte + Barba + Hidratação',
    },
  ];

  // Histórico de Pedidos
  final List<Map<String, String>> _historicoDePedidos = [
    {
      'service': 'Corte Degradê + Barba',
      'date': '10 Nov 2026',
      'barber': 'Barbeiro Marcos',
      'price': 'R\$ 75,00',
      'rating': '5.0 ★',
    },
    {
      'service': 'Corte Tesoura + Pomada Modeladora',
      'date': '22 Out 2026',
      'barber': 'Barbeiro Lucas',
      'price': 'R\$ 90,00',
      'rating': '5.0 ★',
    },
    {
      'service': 'Barba Completa',
      'date': '05 Out 2026',
      'barber': 'Barbeiro Marcos',
      'price': 'R\$ 35,00',
      'rating': '4.8 ★',
    },
  ];

  void portaDeAgendamentos({String? preselectedService}) {
    String selectedService = preselectedService ?? 'Corte Degradê';
    String selectedBarber = 'Barbeiro Marcos';
    String selectedDay = 'Sexta, 27 Nov';
    String selectedTime = '15:00';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E1E1E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 24,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey[700],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Row(
                    children: [
                      Icon(Icons.content_cut, color: Color(0xFFE5B83B)),
                      SizedBox(width: 10),
                      Text(
                        'NOVO AGENDAMENTO',
                        style: TextStyle(
                          color: Color(0xFFE5B83B),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Escolha o Serviço',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    initialValue: selectedService,
                    dropdownColor: const Color(0xFF2A2A2A),
                    decoration: _inputDecoration(),
                    items:
                        [
                              'Corte Degradê',
                              'Corte Degradê + Barba Terapia',
                              'Barba Completa',
                              'Corte + Barba + Hidratação',
                            ]
                            .map(
                              (s) => DropdownMenuItem(value: s, child: Text(s)),
                            )
                            .toList(),
                    onChanged: (val) =>
                        setModalState(() => selectedService = val!),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Profissional',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    initialValue: selectedBarber,
                    dropdownColor: const Color(0xFF2A2A2A),
                    decoration: _inputDecoration(),
                    items:
                        ['Barbeiro Marcos', 'Barbeiro André', 'Barbeiro Lucas']
                            .map(
                              (b) => DropdownMenuItem(value: b, child: Text(b)),
                            )
                            .toList(),
                    onChanged: (val) =>
                        setModalState(() => selectedBarber = val!),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Data',
                              style: TextStyle(color: Colors.grey),
                            ),
                            const SizedBox(height: 8),
                            DropdownButtonFormField<String>(
                              initialValue: selectedDay,
                              dropdownColor: const Color(0xFF2A2A2A),
                              decoration: _inputDecoration(),
                              items:
                                  [
                                        'Sexta, 27 Nov',
                                        'Sábado, 28 Nov',
                                        'Terça, 01 Dez',
                                      ]
                                      .map(
                                        (d) => DropdownMenuItem(
                                          value: d,
                                          child: Text(d),
                                        ),
                                      )
                                      .toList(),
                              onChanged: (val) =>
                                  setModalState(() => selectedDay = val!),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Horário',
                              style: TextStyle(color: Colors.grey),
                            ),
                            const SizedBox(height: 8),
                            DropdownButtonFormField<String>(
                              initialValue: selectedTime,
                              dropdownColor: const Color(0xFF2A2A2A),
                              decoration: _inputDecoration(),
                              items: ['09:30', '11:00', '15:00', '17:30']
                                  .map(
                                    (t) => DropdownMenuItem(
                                      value: t,
                                      child: Text(t),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (val) =>
                                  setModalState(() => selectedTime = val!),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE5B83B),
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          _agendamentosAtivos.insert(0, {
                            'service': selectedService,
                            'barber': selectedBarber,
                            'date': selectedDay,
                            'time': selectedTime,
                            'price': 'R\$ 60,00',
                            'status': 'Confirmado',
                          });
                        });
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Horário agendado com sucesso!'),
                            backgroundColor: Color(0xFFE5B83B),
                          ),
                        );
                      },
                      child: const Text(
                        'CONFIRMAR AGENDAMENTO',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  InputDecoration _inputDecoration() {
    return InputDecoration(
      filled: true,
      fillColor: const Color(0xFF2A2A2A),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const goldColor = Color(0xFFE5B83B);

    return Scaffold(
      key: _scaffoldKey,
      drawer: _buildAccessibilityDrawer(goldColor),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              'https://images.unsplash.com/photo-1585747860715-2ba37e788b70?w=1200&q=80',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  Container(color: const Color(0xFF141414)),
            ),
          ),
          Positioned.fill(
            child: Container(
              color: Colors.black.withValues(
                alpha: widget.highContrast ? 0.92 : 0.84,
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildTopBar(goldColor),
                Expanded(child: _buildHomeTab(goldColor)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // BARRA SUPERIOR
  // ===========================================================================
  Widget _buildTopBar(Color goldColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () => _scaffoldKey.currentState?.openDrawer(),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: goldColor.withValues(alpha: 0.3)),
              ),
            ),
          ),
          Row(
            children: [
              Icon(Icons.content_cut, color: goldColor, size: 22),
              const SizedBox(width: 8),
              Text(
                'BARBER SHOP',
                style: TextStyle(
                  color: goldColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: () => setState(() => _selectedIndex = 4),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: goldColor.withValues(alpha: 0.5)),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        _clientName.split(' ').first,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        'Online',
                        style: TextStyle(color: goldColor, fontSize: 10),
                      ),
                    ],
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: goldColor,
                    backgroundImage: NetworkImage(
                      _avatarOptions[_selectedAvatarIndex],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // MENU DRAWER DE ACESSIBILIDADE E CONFIGURAÇÕES
  // ===========================================================================
  Widget _buildAccessibilityDrawer(Color goldColor) {
    bool notificationsEnabled = true;

    return Drawer(
      backgroundColor: const Color(0xFF1A1A1A),
      child: StatefulBuilder(
        builder: (context, setDrawerState) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.accessibility_new, color: goldColor, size: 28),
                      const SizedBox(width: 12),
                      const Text(
                        'Acessibilidade &\nConfigurações',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Divider(color: Colors.white24, height: 32),
                  Text(
                    'Tamanho do Texto (\${(widget.fontScale * 100).round()}%)',
                    style: TextStyle(
                      color: goldColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Slider(
                    value: widget.fontScale.clamp(0.85, 1.35),
                    min: 0.85,
                    max: 1.35,
                    divisions: 5,
                    activeColor: goldColor,
                    inactiveColor: Colors.grey[800],
                    onChanged: (val) {
                      widget.onAccessibilityChanged(val, widget.highContrast);
                    },
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: goldColor,
                    title: const Text(
                      'Modo Alto Contraste',
                      style: TextStyle(color: Colors.white),
                    ),
                    subtitle: const Text(
                      'Escurece o fundo para facilitar a leitura',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    value: widget.highContrast,
                    onChanged: (val) {
                      widget.onAccessibilityChanged(widget.fontScale, val);
                    },
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: goldColor,
                    title: const Text(
                      'Lembretes de Horário',
                      style: TextStyle(color: Colors.white),
                    ),
                    subtitle: const Text(
                      'Avisar 1h antes do corte',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    value: notificationsEnabled,
                    onChanged: (val) {
                      setDrawerState(() => notificationsEnabled = val);
                    },
                  ),
                  const Spacer(),
                  const Divider(color: Colors.white24),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.logout, color: Colors.redAccent),
                    title: const Text(
                      'Sair da Conta',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Sessão encerrada (Simulação)'),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ===========================================================================
  // CONTEÚDO DAS ABAS
  // ===========================================================================

  // 1. TELA PRINCIPAL
  Widget _buildHomeTab(Color goldColor) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Olá, \${_clientName.split('
            ').first}!',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Estilo e tradição em cada corte.',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'SEUS AGENDAMENTOS',
                style: TextStyle(
                  color: goldColor,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.1,
                  fontSize: 13,
                ),
              ),
              Text(
                '\${_agendamentosAtivos.length} ativo(s)',
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'Baseado na sua frequência de corte a cada 15 dias',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildAppointmentCard(Map<String, String> item, Color goldColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF222222).withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: goldColor.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  item['service']!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: goldColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  item['status']!,
                  style: TextStyle(
                    color: goldColor,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.person_outline, size: 16, color: goldColor),
              const SizedBox(width: 6),
              Text(
                item['barber']!,
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
              const Spacer(),
              Text(
                item['price']!,
                style: TextStyle(
                  color: goldColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const Divider(color: Colors.white12, height: 20),
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 15, color: Colors.grey),
              const SizedBox(width: 6),
              Text(
                item['date']!,
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
              const SizedBox(width: 16),
              const Icon(Icons.access_time, size: 15, color: Colors.grey),
              const SizedBox(width: 6),
              Text(
                item['time']!,
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
