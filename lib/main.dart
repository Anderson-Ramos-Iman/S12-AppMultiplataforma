import 'dart:ui';

import 'package:flutter/cupertino.dart';

void main() {
  runApp(const MyApp());
}

class Persona {
  final String nombre;
  final String apellidos;
  final String dni;
  final String fechaNacimiento;
  final String correo;

  const Persona({
    required this.nombre,
    required this.apellidos,
    required this.dni,
    required this.fechaNacimiento,
    required this.correo,
  });
}

final List<Persona> listaPersonas = [];
String? currentUserEmail;

const Color kBlue = Color(0xFF0A84FF);
const Color kBlueSoft = Color(0xFFDCEEFF);
const Color kBg = Color(0xFFF2F2F7);
const Color kCard = Color(0xFFFFFFFF);
const Color kText = Color(0xFF111111);
const Color kSubtext = Color(0xFF8E8E93);

Route<T> _noAnimationRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionDuration: Duration.zero,
    reverseTransitionDuration: Duration.zero,
  );
}

CupertinoNavigationBar iosNavBar(String title) {
  return CupertinoNavigationBar(
    backgroundColor: const Color(0x66F2F2F7),
    border: null,
    middle: Text(title),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestion de Personas',
      theme: const CupertinoThemeData(
        brightness: Brightness.light,
        primaryColor: kBlue,
        scaffoldBackgroundColor: kBg,
        barBackgroundColor: Color(0xCCF2F2F7),
        textTheme: CupertinoTextThemeData(
          textStyle: TextStyle(
            color: kText,
            fontSize: 16,
          ),
          navTitleTextStyle: TextStyle(
            color: kText,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

class AppBackground extends StatelessWidget {
  final Widget child;

  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFEAF3FF),
                kBg,
                kBg,
              ],
            ),
          ),
          child: SizedBox.expand(),
        ),
        Positioned(
          top: -30,
          left: -40,
          child: _GlowBlob(
            size: 180,
            colors: [Color(0x66B6D9FF), Color(0x00B6D9FF)],
          ),
        ),
        Positioned(
          bottom: 60,
          right: -50,
          child: _GlowBlob(
            size: 220,
            colors: [Color(0x66C6E4FF), Color(0x00C6E4FF)],
          ),
        ),
        child,
      ],
    );
  }
}

class _GlowBlob extends StatelessWidget {
  final double size;
  final List<Color> colors;

  const _GlowBlob({
    required this.size,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: colors),
      ),
    );
  }
}

Future<void> showIOSAlert(
  BuildContext context, {
  required String title,
  required String message,
}) {
  return showCupertinoDialog<void>(
    context: context,
    builder: (dialogContext) => CupertinoAlertDialog(
      title: Text(title),
      content: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(message),
      ),
      actions: [
        CupertinoDialogAction(
          isDefaultAction: true,
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}

void _goTo(BuildContext context, Widget page) {
  Navigator.of(context).push(_noAnimationRoute(page));
}

void _replaceWith(BuildContext context, Widget page) {
  Navigator.of(context).pushReplacement(_noAnimationRoute(page));
}

Widget iosPrimaryButton(String text, VoidCallback onPressed) {
  return Container(
    decoration: BoxDecoration(
      color: kBlue,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: const Color(0x330A84FF)),
      boxShadow: const [
        BoxShadow(
          color: Color(0x260A84FF),
          blurRadius: 18,
          offset: Offset(0, 10),
        ),
      ],
    ),
    child: CupertinoButton(
      padding: const EdgeInsets.symmetric(vertical: 14),
      minimumSize: Size.zero,
      borderRadius: BorderRadius.circular(18),
      onPressed: onPressed,
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          color: CupertinoColors.white,
        ),
      ),
    ),
  );
}

Widget iosGhostButton(String text, VoidCallback onPressed) {
  return Container(
    decoration: BoxDecoration(
      color: CupertinoColors.white.withValues(alpha: 0.56),
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: CupertinoColors.white.withValues(alpha: 0.72)),
    ),
    child: CupertinoButton(
      padding: const EdgeInsets.symmetric(vertical: 14),
      minimumSize: Size.zero,
      borderRadius: BorderRadius.circular(18),
      onPressed: onPressed,
      child: Text(
        text,
        style: const TextStyle(
          color: kBlue,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}

Widget iosSectionTitle(String title, {String? subtitle}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: kText,
        ),
      ),
      if (subtitle != null) ...[
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: const TextStyle(
            color: kSubtext,
            height: 1.35,
          ),
        ),
      ],
    ],
  );
}

Widget iosCard({required Widget child, EdgeInsetsGeometry padding = const EdgeInsets.all(16)}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(28),
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: CupertinoColors.white.withValues(alpha: 0.34),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: CupertinoColors.white.withValues(alpha: 0.66)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1A000000),
              blurRadius: 28,
              offset: Offset(0, 14),
            ),
          ],
        ),
        child: child,
      ),
    ),
  );
}

Widget iosField({
  required TextEditingController controller,
  required String placeholder,
  required IconData icon,
  TextInputType keyboardType = TextInputType.text,
  bool obscureText = false,
  Widget? suffix,
}) {
  return CupertinoTextField(
    controller: controller,
    keyboardType: keyboardType,
    obscureText: obscureText,
    placeholder: placeholder,
    placeholderStyle: const TextStyle(color: kSubtext),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
    decoration: BoxDecoration(
      color: CupertinoColors.white.withValues(alpha: 0.78),
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: const Color(0xFFD8D8DF)),
    ),
    prefix: Padding(
      padding: const EdgeInsets.only(left: 14, right: 10),
      child: Icon(icon, color: kBlue, size: 20),
    ),
    suffix: suffix == null
        ? null
        : Padding(
            padding: const EdgeInsets.only(right: 6),
            child: suffix,
          ),
  );
}

Widget groupedRow({
  required IconData icon,
  required String label,
  required String value,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    child: Row(
      children: [
        _IconBadge(icon: icon),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: kSubtext,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: kText,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget glassMetric({
  required IconData icon,
  required String text,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    decoration: BoxDecoration(
      color: CupertinoColors.white.withValues(alpha: 0.28),
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: CupertinoColors.white.withValues(alpha: 0.48)),
    ),
    child: Row(
      children: [
        _IconBadge(icon: icon),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: kText,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    ),
  );
}

class _IconBadge extends StatelessWidget {
  final IconData icon;

  const _IconBadge({required this.icon});

  @override
  Widget build(BuildContext context) {
  return Container(
    width: 34,
    height: 34,
    decoration: BoxDecoration(
      color: CupertinoColors.white.withValues(alpha: 0.46),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: CupertinoColors.white.withValues(alpha: 0.6)),
    ),
      child: Icon(icon, color: kBlue, size: 18),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    final email = _emailCtrl.text.trim();
    final pass = _passCtrl.text.trim();

    if (email.isEmpty || pass.isEmpty) {
      await showIOSAlert(
        context,
        title: 'Campos incompletos',
        message: 'Completa tu correo y tu contrasena para continuar.',
      );
      return;
    }

    currentUserEmail = email;
    if (!mounted) return;

    _replaceWith(context, const MenuScreen());
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: iosNavBar('Iniciar sesion'),
      child: AppBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    Container(
                      width: 92,
                      height: 92,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [Color(0xFF9FD0FF), Color(0xFF0A84FF)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x260A84FF),
                            blurRadius: 24,
                            offset: Offset(0, 12),
                          ),
                        ],
                      ),
                      child: const Icon(
                        CupertinoIcons.person_crop_circle_fill,
                        size: 60,
                        color: CupertinoColors.white,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Bienvenido',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: kText,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Ingresa tu correo y contraseña.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: kSubtext,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 24),
                    iosCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          iosField(
                            controller: _emailCtrl,
                            placeholder: 'Correo',
                            icon: CupertinoIcons.mail_solid,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          const SizedBox(height: 12),
                          iosField(
                            controller: _passCtrl,
                            placeholder: 'Contrasena',
                            icon: CupertinoIcons.lock_fill,
                            obscureText: _obscure,
                            suffix: CupertinoButton(
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              onPressed: () => setState(() => _obscure = !_obscure),
                              child: Icon(
                                _obscure ? CupertinoIcons.eye_slash : CupertinoIcons.eye,
                                color: kSubtext,
                                size: 20,
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          iosPrimaryButton('Entrar', _login),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final options = [
      _MenuOption(
        icon: CupertinoIcons.person_badge_plus_fill,
        label: 'Registrar persona',
        subtitle: 'Nuevo contacto con estilo iOS',
        onTap: () => _goTo(context, const RegistrarPersonaScreen()),
      ),
      _MenuOption(
        icon: CupertinoIcons.list_bullet,
        label: 'Listado de personas',
        subtitle: 'Revisa los registros guardados',
        onTap: () => _goTo(context, const ListadoPersonasScreen()),
      ),
      _MenuOption(
        icon: CupertinoIcons.person_circle_fill,
        label: 'Perfil',
        subtitle: 'Tu tarjeta de usuario',
        onTap: () => _goTo(context, const ProfileScreen()),
      ),
      _MenuOption(
        icon: CupertinoIcons.square_arrow_right,
        label: 'Cerrar sesion',
        subtitle: 'Salir de la cuenta actual',
        onTap: () {
          currentUserEmail = null;
          _replaceWith(context, const LoginScreen());
        },
      ),
    ];

    return CupertinoPageScaffold(
      navigationBar: iosNavBar('Menu'),
      child: AppBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
            children: [
              iosCard(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Gestion de Personas',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: kText,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Hecho con look iOS: limpio, suave y con jerarquia visual mas elegante.',
                      style: TextStyle(
                        color: kSubtext.withValues(alpha: 0.95),
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 16),
                    glassMetric(
                      icon: CupertinoIcons.sparkles,
                      text: currentUserEmail != null
                          ? 'Sesion activa: $currentUserEmail'
                          : 'Sesion no iniciada',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Acciones',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: kSubtext,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 10),
              ...options.map(
                (option) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _MenuTile(option: option),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuOption {
  final IconData icon;
  final String label;
  final String subtitle;
  final VoidCallback onTap;

  const _MenuOption({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.onTap,
  });
}

class _MenuTile extends StatelessWidget {
  final _MenuOption option;

  const _MenuTile({required this.option});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: option.onTap,
      child: iosCard(
        child: Row(
          children: [
            _IconBadge(icon: option.icon),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    option.label,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: kText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    option.subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: kSubtext,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              CupertinoIcons.chevron_forward,
              color: kSubtext,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}

class RegistrarPersonaScreen extends StatefulWidget {
  const RegistrarPersonaScreen({super.key});

  @override
  State<RegistrarPersonaScreen> createState() => _RegistrarPersonaScreenState();
}

class _RegistrarPersonaScreenState extends State<RegistrarPersonaScreen> {
  final _nombreCtrl = TextEditingController();
  final _apellidosCtrl = TextEditingController();
  final _dniCtrl = TextEditingController();
  final _fechaCtrl = TextEditingController();
  final _correoCtrl = TextEditingController();
  DateTime? _fechaSeleccionada;

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _apellidosCtrl.dispose();
    _dniCtrl.dispose();
    _fechaCtrl.dispose();
    _correoCtrl.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    final nombre = _nombreCtrl.text.trim();
    final apellidos = _apellidosCtrl.text.trim();
    final dni = _dniCtrl.text.trim();
    final fecha = _fechaCtrl.text.trim();
    final correo = _correoCtrl.text.trim();

    if ([nombre, apellidos, dni, fecha, correo].any((v) => v.isEmpty)) {
      await showIOSAlert(
        context,
        title: 'Faltan datos',
        message: 'Completa todos los campos y selecciona la fecha para registrar la persona.',
      );
      return;
    }

    listaPersonas.add(
      Persona(
        nombre: nombre,
        apellidos: apellidos,
        dni: dni,
        fechaNacimiento: fecha,
        correo: correo,
      ),
    );

    if (!mounted) return;

    await showIOSAlert(
      context,
      title: 'Guardado',
      message: 'La persona se registro correctamente.',
    );
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  Future<void> _seleccionarFecha() async {
    final now = DateTime.now();
    final initialDate = _fechaSeleccionada ?? DateTime(now.year - 18, now.month, now.day);
    DateTime tempDate = initialDate;

    await showCupertinoModalPopup<void>(
      context: context,
      builder: (popupContext) {
        return GestureDetector(
          onTap: () => Navigator.of(popupContext).pop(),
          child: Container(
            color: const Color(0x33000000),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                    child: Container(
                      height: 352,
                      decoration: BoxDecoration(
                        color: CupertinoColors.white.withValues(alpha: 0.72),
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                          color: CupertinoColors.white.withValues(alpha: 0.7),
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x33000000),
                            blurRadius: 28,
                            offset: Offset(0, 18),
                          ),
                        ],
                      ),
                      child: SafeArea(
                        top: false,
                        child: Column(
                          children: [
                            Container(
                              height: 54,
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              decoration: BoxDecoration(
                                color: CupertinoColors.white.withValues(alpha: 0.56),
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(28),
                                ),
                                border: const Border(
                                  bottom: BorderSide(
                                    color: Color(0x22A0A0A0),
                                    width: 0.5,
                                  ),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  CupertinoButton(
                                    padding: EdgeInsets.zero,
                                    onPressed: () => Navigator.of(popupContext).pop(),
                                    child: const Text('Cancelar'),
                                  ),
                                  const Text(
                                    'Selecciona fecha',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: kText,
                                    ),
                                  ),
                                  CupertinoButton(
                                    padding: EdgeInsets.zero,
                                    onPressed: () {
                                      if (mounted) {
                                        setState(() {
                                          _fechaSeleccionada = tempDate;
                                          _fechaCtrl.text = _formatDate(tempDate);
                                        });
                                      }
                                      Navigator.of(popupContext).pop();
                                    },
                                    child: const Text('Listo'),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: CupertinoDatePicker(
                                mode: CupertinoDatePickerMode.date,
                                initialDateTime: initialDate,
                                maximumDate: now,
                                minimumDate: DateTime(1900),
                                onDateTimeChanged: (value) {
                                  tempDate = value;
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    String twoDigits(int value) => value.toString().padLeft(2, '0');
    return '${twoDigits(date.day)}/${twoDigits(date.month)}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: iosNavBar('Registrar persona'),
      child: AppBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
            children: [
              iosSectionTitle(
                'Nuevo registro',
                subtitle: 'Un formulario tipo iPhone con tarjetas agrupadas y campos suaves.',
              ),
              const SizedBox(height: 18),
              iosCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _FormRow(
                      label: 'Nombre',
                      controller: _nombreCtrl,
                      icon: CupertinoIcons.person_fill,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                    ),
                    const _Separator(),
                    _FormRow(
                      label: 'Apellidos',
                      controller: _apellidosCtrl,
                      icon: CupertinoIcons.person_2_fill,
                    ),
                    const _Separator(),
                    _FormRow(
                      label: 'DNI',
                      controller: _dniCtrl,
                      icon: CupertinoIcons.creditcard_fill,
                      keyboardType: TextInputType.number,
                    ),
                    const _Separator(),
                    _FormRow(
                      label: 'Fecha de nacimiento',
                      controller: _fechaCtrl,
                      value: _fechaCtrl.text.isEmpty ? 'Seleccionar fecha' : _fechaCtrl.text,
                      icon: CupertinoIcons.calendar,
                      isInteractive: true,
                      onTap: _seleccionarFecha,
                      isHighlighted: _fechaCtrl.text.isEmpty,
                    ),
                    const _Separator(),
                    _FormRow(
                      label: 'Correo',
                      controller: _correoCtrl,
                      icon: CupertinoIcons.mail_solid,
                      keyboardType: TextInputType.emailAddress,
                      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              iosPrimaryButton('Guardar', _guardar),
            ],
          ),
        ),
      ),
    );
  }
}

class _FormRow extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? value;
  final IconData icon;
  final TextInputType keyboardType;
  final BorderRadius borderRadius;
  final bool isInteractive;
  final VoidCallback? onTap;
  final bool isHighlighted;

  const _FormRow({
    required this.label,
    required this.controller,
    required this.icon,
    this.value,
    this.keyboardType = TextInputType.text,
    this.borderRadius = BorderRadius.zero,
    this.isInteractive = false,
    this.onTap,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveValue = value ?? controller.text;
    if (isInteractive) {
      return CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: kCard.withValues(alpha: 0.95),
            borderRadius: borderRadius,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                _IconBadge(icon: icon),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: const TextStyle(
                          fontSize: 12,
                          color: kSubtext,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        effectiveValue.isEmpty ? label : effectiveValue,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isHighlighted ? kSubtext : kText,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  CupertinoIcons.chevron_forward,
                  color: kSubtext,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: kCard.withValues(alpha: 0.95),
        borderRadius: borderRadius,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            _IconBadge(icon: icon),
            const SizedBox(width: 12),
            Expanded(
              child: CupertinoTextField(
                controller: controller,
                keyboardType: keyboardType,
                placeholder: label,
                placeholderStyle: const TextStyle(color: kSubtext),
                padding: EdgeInsets.zero,
                decoration: const BoxDecoration(color: CupertinoColors.transparent),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Separator extends StatelessWidget {
  const _Separator();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 62),
      height: 0.5,
      color: const Color(0xFFE5E5EA),
    );
  }
}

class ListadoPersonasScreen extends StatelessWidget {
  const ListadoPersonasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: iosNavBar('Listado de personas'),
      child: AppBackground(
        child: SafeArea(
          child: listaPersonas.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _IconBadge(icon: CupertinoIcons.person_2_square_stack),
                        SizedBox(height: 12),
                        Text(
                          'Aun no hay personas registradas.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: kSubtext,
                            fontSize: 16,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
                  itemCount: listaPersonas.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final persona = listaPersonas[index];
                    final initial = persona.nombre.isNotEmpty
                        ? persona.nombre[0].toUpperCase()
                        : '?';

                    return iosCard(
                      child: Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: [Color(0xFFB6D9FF), Color(0xFF0A84FF)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              initial,
                              style: const TextStyle(
                                color: CupertinoColors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${persona.nombre} ${persona.apellidos}',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: kText,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  persona.correo,
                                  style: const TextStyle(
                                    color: kSubtext,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'DNI ${persona.dni}',
                            style: const TextStyle(
                              color: kSubtext,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final email = currentUserEmail ?? '';
    final persona = listaPersonas.cast<Persona?>().firstWhere(
          (p) => p!.correo.toLowerCase() == email.toLowerCase(),
          orElse: () => null,
        );

    final nombre = persona?.nombre ?? 'No registrado';
    final apellidos = persona?.apellidos ?? 'No registrado';
    final fecha = persona?.fechaNacimiento ?? 'No registrado';
    final avatarLetter = persona != null && persona.nombre.isNotEmpty
        ? persona.nombre[0].toUpperCase()
        : email.isNotEmpty
            ? email[0].toUpperCase()
            : '?';

    return CupertinoPageScaffold(
      navigationBar: iosNavBar('Perfil'),
      child: AppBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
            children: [
              iosCard(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [Color(0xFFB6D9FF), Color(0xFF0A84FF)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x260A84FF),
                            blurRadius: 24,
                            offset: Offset(0, 12),
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        avatarLetter,
                        style: const TextStyle(
                          color: CupertinoColors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      persona != null ? '${persona.nombre} ${persona.apellidos}' : 'Usuario activo',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: kText,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      email.isNotEmpty ? email : 'Aun no hay sesion iniciada',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: kSubtext,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Informacion',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: kSubtext,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 10),
              iosCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    groupedRow(
                      icon: CupertinoIcons.person_fill,
                      label: 'Nombre',
                      value: nombre,
                    ),
                    const _Separator(),
                    groupedRow(
                      icon: CupertinoIcons.person_2_fill,
                      label: 'Apellidos',
                      value: apellidos,
                    ),
                    const _Separator(),
                    groupedRow(
                      icon: CupertinoIcons.calendar,
                      label: 'Fecha de nacimiento',
                      value: fecha,
                    ),
                    const _Separator(),
                    groupedRow(
                      icon: CupertinoIcons.mail_solid,
                      label: 'Correo',
                      value: email.isNotEmpty ? email : 'No registrado',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
