
import 'package:flutter/material.dart';

void main() {
  runApp(const DalsheApp());
}

const Color primaryGreen = Color(0xFF3E7B67);
const Color darkGreen = Color(0xFF18332B);
const Color lightBackground = Color(0xFFF7F8F6);

// ============================================================
// ПРИЛОЖЕНИЕ
// ============================================================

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
        scaffoldBackgroundColor: lightBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryGreen,
          brightness: Brightness.light,
        ),
      ),
      home: const MainNavigation(),
    );
  }
}

// ============================================================
// ГЛАВНАЯ НАВИГАЦИЯ
// ============================================================

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int selectedIndex = 0;

  void openTab(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  late final List<Widget> screens = [
    HomeScreen(onOpenTab: openTab),
    const MyPathScreen(),
    const SupportScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: openTab,
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFDCEDE5),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Главная',
          ),
          NavigationDestination(
            icon: Icon(Icons.footprint_outlined),
            selectedIcon: Icon(Icons.footprint_rounded),
            label: 'Мой путь',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border_rounded),
            selectedIcon: Icon(Icons.favorite_rounded),
            label: 'Поддержка',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Профиль',
          ),
        ],
      ),
    );
  }
}

// ============================================================
// ОБЩИЕ ЭЛЕМЕНТЫ
// ============================================================

Widget pageTitle(String title, String subtitle) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w800,
          color: darkGreen,
        ),
      ),
      const SizedBox(height: 7),
      Text(
        subtitle,
        style: const TextStyle(
          fontSize: 15,
          height: 1.4,
          color: Color(0xFF718079),
        ),
      ),
    ],
  );
}

Widget sectionTitle(String title) {
  return Text(
    title,
    style: const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w750,
      color: darkGreen,
    ),
  );
}

Widget whiteCard({
  required Widget child,
  EdgeInsets padding = const EdgeInsets.all(18),
}) {
  return Container(
    width: double.infinity,
    padding: padding,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
    ),
    child: child,
  );
}

// ============================================================
// ГЛАВНАЯ
// ============================================================

class HomeScreen extends StatelessWidget {
  final Function(int) onOpenTab;

  const HomeScreen({
    super.key,
    required this.onOpenTab,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _Header(
                  onSettings: () => onOpenTab(3),
                ),
                const SizedBox(height: 24),
                const _WelcomeCard(),
                const SizedBox(height: 22),
                const Text(
                  'Чем я могу помочь?',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: darkGreen,
                  ),
                ),
                const SizedBox(height: 14),
                _ActionGrid(onOpenTab: onOpenTab),
                const SizedBox(height: 22),
                _SupportButton(
                  onTap: () => onOpenTab(2),
                ),
                const SizedBox(height: 22),
                const _ProgressCard(),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final VoidCallback onSettings;

  const _Header({required this.onSettings});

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
            color: primaryGreen,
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
              color: darkGreen,
            ),
          ),
        ),
        IconButton(
          tooltip: 'Профиль и настройки',
          onPressed: onSettings,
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
          colors: [
            Color(0xFFE8F3EE),
            Color(0xFFDCEDE5),
          ],
        ),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ты не один.',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                    color: darkGreen,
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
              color: primaryGreen,
              size: 32,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// КАРТОЧКИ ГЛАВНОЙ
// ============================================================

class _ActionGrid extends StatelessWidget {
  final Function(int) onOpenTab;

  const _ActionGrid({required this.onOpenTab});

  @override
  Widget build(BuildContext context) {
    final items = [
      _ActionItem(
        icon: Icons.menu_book_rounded,
        title: 'Научиться',
        subtitle: 'Быт, деньги, работа',
        color: const Color(0xFFE9E4F7),
        iconColor: const Color(0xFF66548E),
        onTap: () => onOpenTab(1),
      ),
      _ActionItem(
        icon: Icons.psychology_alt_rounded,
        title: 'Помочь себе',
        subtitle: 'Дневник и упражнения',
        color: const Color(0xFFF5E8D8),
        iconColor: const Color(0xFF9A6A35),
        onTap: () => onOpenTab(2),
      ),
      _ActionItem(
        icon: Icons.person_search_rounded,
        title: 'Специалист',
        subtitle: 'Найти помощь рядом',
        color: const Color(0xFFDCEAF4),
        iconColor: const Color(0xFF3B6D8D),
        onTap: () => onOpenTab(2),
      ),
      _ActionItem(
        icon: Icons.emoji_events_rounded,
        title: 'Мои достижения',
        subtitle: 'Смотреть свой прогресс',
        color: const Color(0xFFE7EED8),
        iconColor: const Color(0xFF5D773B),
        onTap: () => onOpenTab(1),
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
  final VoidCallback onTap;

  const _ActionItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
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
                  fontWeight: FontWeight.w700,
                  color: darkGreen,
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

// ============================================================
// КНОПКА ПОДДЕРЖКИ НА ГЛАВНОЙ
// ============================================================

class _SupportButton extends StatelessWidget {
  final VoidCallback onTap;

  const _SupportButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFB84C4C),
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 17,
          ),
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
                      'Открыть раздел помощи',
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
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard();

  @override
  Widget build(BuildContext context) {
    return whiteCard(
      child: const Row(
        children: [
          Icon(
            Icons.eco_rounded,
            color: primaryGreen,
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

// ============================================================
// МОЙ ПУТЬ
// ============================================================

class MyPathScreen extends StatefulWidget {
  const MyPathScreen({super.key});

  @override
  State<MyPathScreen> createState() => _MyPathScreenState();
}

class _MyPathScreenState extends State<MyPathScreen> {
  final List<String> goals = [
    'Позаботиться о своём сне',
    'Прогуляться на свежем воздухе',
    'Выделить время для себя',
    'Сделать небольшой шаг к своей цели',
  ];

  final Set<int> completedGoals = {};

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
        children: [
          pageTitle(
            'Мой путь',
            'Твой путь не обязан быть идеальным. Главное — продолжать.',
          ),
          const SizedBox(height: 24),

          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F3EE),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.flag_rounded,
                  color: primaryGreen,
                  size: 32,
                ),
                const SizedBox(height: 14),
                const Text(
                  'Маленькие шаги имеют значение',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    color: darkGreen,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Не нужно менять всю жизнь за один день. '
                  'Начни с того, что сейчас тебе по силам.',
                  style: TextStyle(
                    height: 1.4,
                    fontSize: 15,
                    color: Color(0xFF46665B),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 26),
          sectionTitle('Мои небольшие цели'),
          const SizedBox(height: 6),
          Text(
            'Выполнено: ${completedGoals.length} из ${goals.length}',
            style: const TextStyle(color: Color(0xFF718079)),
          ),
          const SizedBox(height: 14),

          whiteCard(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: List.generate(goals.length, (index) {
                return CheckboxListTile(
                  value: completedGoals.contains(index),
                  activeColor: primaryGreen,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    goals[index],
                    style: TextStyle(
                      fontSize: 14,
                      color: darkGreen,
                      decoration: completedGoals.contains(index)
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      if (value == true) {
                        completedGoals.add(index);
                      } else {
                        completedGoals.remove(index);
                      }
                    });
                  },
                );
              }),
            ),
          ),

          const SizedBox(height: 26),
          sectionTitle('Мои достижения'),
          const SizedBox(height: 14),

          whiteCard(
            child: Column(
              children: [
                const Icon(
                  Icons.emoji_events_rounded,
                  color: Color(0xFFB18A3D),
                  size: 42,
                ),
                const SizedBox(height: 10),
                const Text(
                  'Каждое усилие имеет значение',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 17,
                    color: darkGreen,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Ты уже отметил ${completedGoals.length} '
                  'небольших ${completedGoals.length == 1 ? 'шага' : 'шагов'}.',
                  style: const TextStyle(
                    color: Color(0xFF718079),
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// ПОДДЕРЖКА
// ============================================================

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  void showInfo(BuildContext context, String title, String message) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Понятно'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
        children: [
          pageTitle(
            'Поддержка',
            'Здесь можно остановиться, выдохнуть и подумать о следующем шаге.',
          ),
          const SizedBox(height: 24),

          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFFF5E5E5),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.favorite_rounded,
                  color: Color(0xFFB84C4C),
                  size: 34,
                ),
                SizedBox(height: 12),
                Text(
                  'Тебе не обязательно справляться в одиночку.',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF713A3A),
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Просить о помощи — нормально. '
                  'Ты заслуживаешь заботы и поддержки.',
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.4,
                    color: Color(0xFF815555),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 26),
          sectionTitle('Что можно сделать сейчас?'),
          const SizedBox(height: 14),

          _SupportOption(
            icon: Icons.air_rounded,
            title: 'Немного подышать',
            subtitle: 'Попробовать простое дыхательное упражнение',
            color: const Color(0xFFE8F3EE),
            onTap: () => showInfo(
              context,
              'Небольшая пауза',
              'Устройся поудобнее. '
                  'Попробуй спокойно вдохнуть и мягко выдохнуть. '
                  'Не нужно задерживать дыхание или заставлять себя. '
                  'Повтори несколько раз в комфортном темпе.',
            ),
          ),

          const SizedBox(height: 12),

          _SupportOption(
            icon: Icons.edit_note_rounded,
            title: 'Записать свои мысли',
            subtitle: 'Разобраться в том, что сейчас происходит',
            color: const Color(0xFFF5E8D8),
            onTap: () => showInfo(
              context,
              'Запись мыслей',
              'Попробуй ответить себе на три вопроса:\n\n'
                  '1. Что я сейчас чувствую?\n\n'
                  '2. Что могло вызвать это состояние?\n\n'
                  '3. Что может помочь мне в ближайшие минуты?',
            ),
          ),

          const SizedBox(height: 12),

          _SupportOption(
            icon: Icons.people_alt_outlined,
            title: 'Обратиться к близкому',
            subtitle: 'Подумать, кому можно довериться',
            color: const Color(0xFFDCEAF4),
            onTap: () => showInfo(
              context,
              'Ты можешь попросить о помощи',
              'Иногда достаточно написать человеку, которому доверяешь: '
                  '«Мне сейчас непросто. Можешь немного побыть со мной?»',
            ),
          ),

          const SizedBox(height: 12),

          _SupportOption(
            icon: Icons.medical_services_outlined,
            title: 'Найти профессиональную помощь',
            subtitle: 'Возможность обратиться к специалисту',
            color: const Color(0xFFE9E4F7),
            onTap: () => showInfo(
              context,
              'Профессиональная помощь',
              'Этот раздел пока находится в разработке. '
                  'В будущем здесь появится каталог специалистов '
                  'и организаций помощи.',
            ),
          ),

          const SizedBox(height: 24),

          whiteCard(
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  color: primaryGreen,
                  size: 28,
                ),
                SizedBox(height: 10),
                Text(
                  'Если есть непосредственная опасность',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: darkGreen,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'При угрозе жизни, передозировке или тяжёлом '
                  'физическом состоянии не жди ответа приложения. '
                  'Обратись в местную экстренную службу или ближайшее '
                  'отделение неотложной помощи.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.4,
                    color: Color(0xFF718079),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SupportOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _SupportOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  icon,
                  color: primaryGreen,
                  size: 25,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        color: darkGreen,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF718079),
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: Color(0xFF9BA8A1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// ПРОФИЛЬ
// ============================================================

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool notificationsEnabled = true;
  bool anonymousMode = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
        children: [
          pageTitle(
            'Профиль',
            'Твоё личное пространство в приложении «Дальше».',
          ),
          const SizedBox(height: 26),

          whiteCard(
            child: Column(
              children: [
                Container(
                  width: 82,
                  height: 82,
                  decoration: const BoxDecoration(
                    color: Color(0xFFDCEDE5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person_rounded,
                    color: primaryGreen,
                    size: 46,
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Мой профиль',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    color: darkGreen,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Здесь начинается твой путь',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF718079),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 26),
          sectionTitle('Настройки'),
          const SizedBox(height: 12),

          whiteCard(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: [
                SwitchListTile(
                  value: notificationsEnabled,
                  activeColor: primaryGreen,
                  title: const Text(
                    'Уведомления',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: darkGreen,
                    ),
                  ),
                  subtitle: const Text(
                    'Настройка уведомлений приложения',
                    style: TextStyle(fontSize: 12),
                  ),
                  onChanged: (value) {
                    setState(() {
                      notificationsEnabled = value;
                    });
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  value: anonymousMode,
                  activeColor: primaryGreen,
                  title: const Text(
                    'Анонимный режим',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: darkGreen,
                    ),
                  ),
                  subtitle: const Text(
                    'Демонстрационная настройка интерфейса',
                    style: TextStyle(fontSize: 12),
                  ),
                  onChanged: (value) {
                    setState(() {
                      anonymousMode = value;
                    });
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 26),
          sectionTitle('О приложении'),
          const SizedBox(height: 12),

          whiteCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(
                      Icons.spa_rounded,
                      color: primaryGreen,
                      size: 28,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Дальше',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: darkGreen,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Приложение, созданное для поддержки людей '
                  'на пути к восстановлению и самостоятельной жизни.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: Color(0xFF718079),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Версия 0.2.0',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF9BA8A1),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Твои данные пока не отправляются на сервер. '
            'Настройки существуют только во время работы приложения '
            'и сбрасываются после его перезапуска.',
            style: TextStyle(
              fontSize: 12,
              height: 1.4,
              color: Color(0xFF89958F),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
