import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/widgets/option_tile.dart';
import 'package:zapas/core/widgets/z_button.dart';
import 'package:zapas/core/widgets/z_dark_field.dart';
import 'package:zapas/core/widgets/z_icons.dart';
import 'package:zapas/core/widgets/z_scaffold.dart';
import 'package:zapas/core/widgets/z_toast.dart';
import 'package:zapas/core/widgets/z_top_bar.dart';
import 'package:zapas/features/account/presentation/bloc/account_bloc.dart';

class NewAddressPage extends StatefulWidget {
  const NewAddressPage({super.key});

  @override
  State<NewAddressPage> createState() => _NewAddressPageState();
}

class _NewAddressPageState extends State<NewAddressPage> {
  final _nameController = TextEditingController(text: 'Casa de mis papás');
  final _streetController = TextEditingController(text: 'Av. Benavides 2155');
  final _aptController = TextEditingController(text: '301');
  final _districtController = TextEditingController(text: 'Surco');
  final _refController =
      TextEditingController(text: 'Frente al parque, reja negra');
  bool _makeDefault = true;

  @override
  void dispose() {
    _nameController.dispose();
    _streetController.dispose();
    _aptController.dispose();
    _districtController.dispose();
    _refController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ZScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 60),
        child: Column(
          children: [
            ZTopBar(title: l10n.newAddressTitle),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
              child: Column(
                children: [
                  ZDarkField(
                    label: l10n.addressNameLabel,
                    icon: ZIconName.pin,
                    controller: _nameController,
                  ),
                  ZDarkField(
                    label: l10n.streetNumberLabel,
                    icon: ZIconName.pin,
                    controller: _streetController,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: ZDarkField(
                          label: l10n.aptInteriorLabel,
                          icon: ZIconName.box,
                          controller: _aptController,
                        ),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: ZDarkField(
                          label: l10n.districtLabel,
                          icon: ZIconName.pin,
                          controller: _districtController,
                        ),
                      ),
                    ],
                  ),
                  ZDarkField(
                    label: l10n.referenceLabel,
                    icon: ZIconName.edit,
                    controller: _refController,
                  ),
                  const SizedBox(height: 4),
                  OptionTile(
                    icon: ZIconName.check,
                    title: l10n.setAsDefaultTitle,
                    subtitle: l10n.setAsDefaultDesc,
                    selected: _makeDefault,
                    onTap: () => setState(() => _makeDefault = !_makeDefault),
                  ),
                  const SizedBox(height: 12),
                  ZButton(
                    label: l10n.saveAddress,
                    onPressed: () {
                      context.read<AccountBloc>().add(
                            AccountAddressAdded(
                              label: _nameController.text,
                              street: _streetController.text,
                              apt: _aptController.text,
                              district: _districtController.text,
                              makeDefault: _makeDefault,
                            ),
                          );
                      ZToast.show(context, l10n.addressSavedToast);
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
