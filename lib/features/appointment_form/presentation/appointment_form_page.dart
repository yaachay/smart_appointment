import 'package:easy_localization/easy_localization.dart';
import 'package:flextras/flextras.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/appointment_form/presentation/components/components.dart';
import 'package:smart_appointment/features/appointments/domain/models/models.dart';

class AppointmentFormPage extends HookConsumerWidget {
  const AppointmentFormPage({super.key, this.appointment});
  final Appointment? appointment;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useMemoized(() => GlobalKey<FormState>());
    final nameController = useTextEditingController();
    final customerAvator = useState<String?>(null);
    final phoneController = useTextEditingController();
    final selectedGender = useState<Gender?>(null);
    final customerDOB = useState<DateTime?>(null);
    final appointmentDate = useState<DateTime?>(null);
    final addressController = useTextEditingController();

    useEffect(() {
      nameController.text = appointment?.customerName ?? '';
      phoneController.text = appointment?.customerPhone ?? '';
      customerAvator.value = appointment?.customerAvator;
      selectedGender.value = appointment?.customerGender;
      customerDOB.value = appointment?.customerDOB;
      appointmentDate.value = appointment?.appointmentDate;
      addressController.text = appointment?.address ?? '';
      return null;
    }, [appointment]);

    Future<void> submit() async {
      if (!(formKey.currentState?.validate() ?? false)) return;

      final now = DateTime.now().toUtc();
      final result = Appointment(
        appointmentId: appointment?.appointmentId ?? UuidService.generate(),
        customerName: nameController.text.trim(),
        customerPhone: phoneController.text.trim(),
        customerGender: selectedGender.value!,
        customerAvator: customerAvator.value,
        customerDOB: customerDOB.value,
        appointmentDate: appointmentDate.value ?? DateTime.now().toUtc(),
        address: addressController.text.trim(),
        createdAt: appointment?.createdAt ?? now,
        updatedAt: now,
      );
      context.pop(result);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          appointment == null ? 'newAppointment'.tr() : 'editAppointment'.tr(),
        ),
        actions: [
          if (appointment != null)
            IconButton(
              onPressed: () => _deleteAppointment(context),
              icon: const Icon(Icons.delete_rounded),
              color: Colors.red,
              tooltip: 'delete'.tr(),
            ),
        ],
      ),
      body: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0, 10, 0, 50),
            child: FormComponent(
              nameController: nameController,
              phoneController: phoneController,
              selectedGender: selectedGender,
              customerAvator: customerAvator,
              customerDOB: customerDOB,
              appointmentDate: appointmentDate,
              addressController: addressController,
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        child: LoadingBtn(
          onPressed: submit,
          tooltip: appointment == null ? 'addAppointment'.tr() : 'update'.tr(),
          color: AppColors.primary,
          child: SeparatedRow(
            separatorBuilder: () => 10.hGap,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_rounded, color: Colors.white),
              Text(appointment == null ? 'addAppointment'.tr() : 'update'.tr()),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _deleteAppointment(BuildContext context) async {
    final confirm = await showConfirmDialog(
      context: context,
      title: 'deleteAppointmentConfirmation'.tr(),
      description: 'deleteAppointmentDescription'.tr(),
      confirmText: 'delete'.tr(),
      cancelText: 'cancel'.tr(),
    );
    if (confirm ?? false) {
      //TODO: delete appointment logic here
    }
  }
}
