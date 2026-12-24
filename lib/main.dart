import 'package:flutter/material.dart';

void main() {
  runApp(const DalsheApp());
}

class DalsheApp extends StatelessWidget {
  const DalsheApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Дальше',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
        scaffoldBackgroundColor: const Color(0xFFF7F8F6),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3E7B67),
          brightness: Brightness.light,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  const _Header(),
                  const SizedBox(height: 24),
                  const _WelcomeCard(),
                  const SizedBox(height: 22),
                  const Text(
                    'Чем я могу помочь?',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF18332B),
                    ),
                  ),
                  const SizedBox(height: 14),
                  _ActionGrid(),
                  const SizedBox(height: 22),
                  const _SupportButton(),
                  const SizedBox(height: 22),
                  const _ProgressCard(),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFFDCEDE5),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(
            Icons.spa_rounded,
            color: Color(0xFF3E7B67),
            size: 28,
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Text(
            'Дальше',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
              color: Color(0xFF18332B),
            ),
          ),
        ),
        IconButton(
          tooltip: 'Настройки',
          onPressed: () {},
          icon: const Icon(Icons.settings_outlined),
        ),
      ],
    );
  }
}

class _WelcomeCard extends StatelessWidget {
  const _WelcomeCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFE8F3EE), Color(0xFFDCEDE5)],
        ),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Ты не один.',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF18332B),
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Шаг за шагом. Сегодня — ещё один шаг дальше.',
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.35,
                    color: Color(0xFF46665B),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.72),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_forward_rounded,
              color: Color(0xFF3E7B67),
              size: 32,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionGrid extends StatelessWidget {
  const _ActionGrid();

  @override
  Widget build(BuildContext context) {
    final items = [
      _ActionItem(
        icon: Icons.menu_book_rounded,
        title: 'Научиться',
        subtitle: 'Быт, деньги, работа',
        color: const Color(0xFFE9E4F7),
        iconColor: const Color(0xFF66548E),
      ),
      _ActionItem(
        icon: Icons.psychology_alt_rounded,
        title: 'Помочь себе',
        subtitle: 'Дневник и упражнения',
        color: const Color(0xFFF5E8D8),
        iconColor: const Color(0xFF9A6A35),
      ),
      _ActionItem(
        icon: Icons.person_search_rounded,
        title: 'Специалист',
        subtitle: 'Найти помощь рядом',
        color: const Color(0xFFDCEAF4),
        iconColor: const Color(0xFF3B6D8D),
      ),
      _ActionItem(
        icon: Icons.emoji_events_rounded,
        title: 'Мои достижения',
        subtitle: 'Смотреть свой прогресс',
        color: const Color(0xFFE7EED8),
        iconColor: const Color(0xFF5D773B),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: .98,
      ),
      itemBuilder: (_, index) => items[index],
    );
  }
}

class _ActionItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final Color iconColor;

  const _ActionItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(17),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: iconColor, size: 27),
              ),
              const Spacer(),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w750,
                  color: Color(0xFF18332B),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.25,
                  color: Color(0xFF718079),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SupportButton extends StatelessWidget {
  const _SupportButton();

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFB84C4C),
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () => _showSupportDialog(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 17),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.16),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.phone_in_talk_rounded,
                  color: Colors.white,
                  size: 27,
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Мне сейчас нужна поддержка',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Связаться со специалистом',
                      style: TextStyle(
                        color: Color(0xFFFFE9E9),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: Colors.white,
                size: 30,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSupportDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Ты не один'),
        content: const Text(
          'Мы можем передать запрос специалисту, который свяжется с тобой. '
          'В реальном приложении здесь будет подтверждение отправки обращения.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Позвать специалиста'),
          ),
        ],
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.eco_rounded,
            color: Color(0xFF3E7B67),
            size: 30,
          ),
          SizedBox(width: 13),
          Expanded(
            child: Text(
              'Каждый день — это движение вперёд.',
              style: TextStyle(
                fontSize: 15,
                height: 1.3,
                fontWeight: FontWeight.w600,
                color: Color(0xFF35534A),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
