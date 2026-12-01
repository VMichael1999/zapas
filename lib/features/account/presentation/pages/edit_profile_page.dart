import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/widgets/z_button.dart';
import 'package:zapas/core/widgets/z_dark_field.dart';
import 'package:zapas/core/widgets/z_icons.dart';
import 'package:zapas/core/widgets/z_scaffold.dart';
import 'package:zapas/core/widgets/z_toast.dart';
import 'package:zapas/core/widgets/z_top_bar.dart';
import 'package:zapas/features/account/domain/entities/account_entities.dart';
import 'package:zapas/features/account/presentation/bloc/account_bloc.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _sizeController;
  late final TextEditingController _widthController;

  @override
  void initState() {
    super.initState();
    final profile = context.read<AccountBloc>().state.data?.profile;
    _nameController = TextEditingController(text: profile?.name ?? 'Michael Dev');
    _emailController =
        TextEditingController(text: profile?.email ?? 'michaeldev@gmail.com');
    _phoneController =
        TextEditingController(text: profile?.phone ?? '+51 987 654 321');
    _sizeController =
        TextEditingController(text: '${profile?.shoeSizeEu ?? 42}');
    _widthController =
        TextEditingController(text: profile?.footWidth ?? 'Estándar');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _sizeController.dispose();
    _widthController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final profile = context.watch<AccountBloc>().state.data?.profile;

    return ZScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 60),
        child: Column(
          children: [
            ZTopBar(title: l10n.editProfileTitle),
            const SizedBox(height: 22),
            Container(
              width: 86,
              height: 86,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [ZColors.acc2, ZColors.acc],
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                profile?.initials ?? 'MD',
                style: ZTypography.inter(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () => ZToast.show(context, l10n.changePhotoPendingToast),
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  l10n.changePhoto,
                  style: ZTypography.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: ZColors.acc2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  ZDarkField(
                    label: l10n.nameLabel,
                    icon: ZIconName.user,
                    controller: _nameController,
                  ),
                  ZDarkField(
                    label: l10n.emailLabel,
                    icon: ZIconName.mail,
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  ZDarkField(
                    label: l10n.phoneLabel,
                    icon: ZIconName.bell,
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: ZDarkField(
                          label: l10n.sizeEuLabel,
                          icon: ZIconName.ruler,
                          controller: _sizeController,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: ZDarkField(
                          label: l10n.widthLabel,
                          icon: ZIconName.ruler,
                          controller: _widthController,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ZButton(
                    label: l10n.saveChanges,
                    onPressed: () {
                      final updated = UserProfile(
                        name: _nameController.text.trim().isEmpty
                            ? 'Michael Dev'
                            : _nameController.text.trim(),
                        email: _emailController.text.trim().isEmpty
                            ? 'michaeldev@gmail.com'
                            : _emailController.text.trim(),
                        phone: _phoneController.text.trim(),
                        shoeSizeEu: int.tryParse(_sizeController.text.trim()) ??
                            42,
                        footWidth: _widthController.text.trim().isEmpty
                            ? 'Estándar'
                            : _widthController.text.trim(),
                      );
                      context
                          .read<AccountBloc>()
                          .add(AccountProfileSaved(updated));
                      ZToast.show(context, l10n.profileUpdatedToast);
                      context.pop();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
