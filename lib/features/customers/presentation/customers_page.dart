import 'package:easy_localization/easy_localization.dart';
import 'package:flextras/flextras.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';
import 'package:smart_appointment/features/appointments/application/services/appointment_services.dart';
import 'package:smart_appointment/features/customers/domain/models/customer_filter_data.dart';
import 'package:smart_appointment/features/customers/presentation/components/components.dart';
import 'package:smart_appointment/features/customers/presentation/widgets/widgets.dart';

class CustomersPage extends HookConsumerWidget {
  const CustomersPage({super.key, this.initialDate});
  final DateTime? initialDate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchController = useTextEditingController();
    useListenable(searchController);
    final selectedFilter = useState<CustomerFilterData?>(
      CustomerFilterData(gender: null, appointmentDate: initialDate),
    );
    final appointmentsState = ref.watch(appointmentServicesProvider);
    final selectedGender = Gender.values
        .where((gender) => gender.name == selectedFilter.value?.gender)
        .firstOrNull;
    final selectedAppointmentDate = selectedFilter.value?.appointmentDate;
    final hasActiveFilter =
        selectedGender != null || selectedAppointmentDate != null;

    return Scaffold(
      appBar: AppBar(title: Text('customers'.tr())),
      body: appointmentsState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => _LoadError(
          error: error,
          onRetry: () =>
              ref.read(appointmentServicesProvider.notifier).refresh(),
        ),
        data: (customers) {
          final visibleCustomers = ref
              .read(appointmentServicesProvider.notifier)
              .queryAppointments(
                customers,
                query: searchController.text,
                gender: selectedGender,
                appointmentDate: selectedAppointmentDate,
              );
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(15, 14, 15, 10),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(AppStyles.radiusMd),
                      ),
                      child: const Icon(
                        Icons.people_alt_outlined,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'totalCustomers'.tr(),
                        style: AppStyles.titleMedium,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(AppStyles.radiusXl),
                      ),
                      child: Text(
                        'customerCountLabel'.tr(
                          namedArgs: {'count': customers.length.toString()},
                        ),
                        style: AppStyles.labelMedium.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              ColoredBox(
                color: AppColors.cardColor,
                child: SeparatedRow(
                  separatorBuilder: () => 10.hGap,
                  padding: const EdgeInsets.fromLTRB(15, 10, 15, 5),
                  children: [
                    Expanded(
                      child: TextField(
                        controller: searchController,
                        decoration: InputDecoration(
                          hintText: 'searchCustomers'.tr(),
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 8,
                          ),
                          prefixIconColor: AppColors.primary,
                          prefixIconConstraints: const BoxConstraints(
                            minWidth: 44,
                            minHeight: 44,
                          ),
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: searchController.text.isEmpty
                              ? null
                              : IconButton(
                                  tooltip: 'clear'.tr(),
                                  onPressed: searchController.clear,
                                  icon: const Icon(Icons.close_rounded),
                                  color: AppColors.primary,
                                  visualDensity: VisualDensity.compact,
                                  constraints: const BoxConstraints.tightFor(
                                    width: 40,
                                    height: 40,
                                  ),
                                  padding: EdgeInsets.zero,
                                ),
                          border: OutlineInputBorder(
                            borderRadius: AppStyles.borderRadiusMd,
                            borderSide: BorderSide(
                              color: AppColors.primary.withValues(alpha: 0.6),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: AppStyles.borderRadiusMd,
                            borderSide: BorderSide(
                              color: AppColors.primary.withValues(alpha: 0.6),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: AppStyles.borderRadiusMd,
                            borderSide: const BorderSide(
                              color: AppColors.primary,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'filterCustomers'.tr(),
                      onPressed: () async {
                        final result = await showCustomerFilterDialog(
                          context,
                          initialData: selectedFilter.value,
                        );
                        if (result != null) {
                          selectedFilter.value =
                              result.gender == null &&
                                  result.appointmentDate == null
                              ? null
                              : result;
                        }
                      },
                      style: IconButton.styleFrom(
                        foregroundColor: hasActiveFilter
                            ? AppColors.primary
                            : Colors.white,
                        backgroundColor: hasActiveFilter
                            ? AppColors.primaryContainer
                            : AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppStyles.radiusMd,
                          ),
                        ),
                      ),
                      icon: const Icon(Icons.filter_list_rounded),
                    ),
                  ],
                ),
              ),
              if (hasActiveFilter)
                Padding(
                  padding: const EdgeInsets.fromLTRB(15, 8, 15, 0),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      if (selectedGender != null)
                        Chip(
                          avatar: const Icon(
                            Icons.wc_outlined,
                            size: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                          label: Text(
                            selectedGender.toString(),
                            style: AppStyles.bodyMedium.semiBold.textColor(
                              Colors.white,
                            ),
                          ),
                          backgroundColor: AppColors.primary,
                        ),
                      if (selectedAppointmentDate != null)
                        Chip(
                          avatar: const Icon(
                            Icons.calendar_today_outlined,
                            size: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                          label: Text(
                            selectedAppointmentDate.format,
                            style: AppStyles.bodyMedium.semiBold.textColor(
                              Colors.white,
                            ),
                          ),
                          backgroundColor: AppColors.primary,
                        ),
                      ActionChip(
                        label: Text('clear'.tr()),
                        onPressed: () => selectedFilter.value = null,
                      ),
                    ],
                  ),
                ),
              Expanded(
                child: SingleChildScrollView(
                  child: SeparatedColumn(
                    separatorBuilder: () => 12.vGap,
                    padding: const EdgeInsets.fromLTRB(15, 10, 15, 50),
                    children: visibleCustomers.isEmpty
                        ? [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 48),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.person_search_rounded,
                                    size: 52,
                                    color: AppColors.textHintColor,
                                  ),
                                  const SizedBox(height: 14),
                                  Text(
                                    'noSearchResults'.tr(),
                                    style: AppStyles.titleMedium,
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'noSearchResultsDescription'.tr(),
                                    textAlign: TextAlign.center,
                                    style: AppStyles.bodyMedium.copyWith(
                                      color: AppColors.textSecondaryColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ]
                        : visibleCustomers
                              .map(
                                (customer) => CustomerCard(
                                  customer,
                                  onPressed: () => context.push(
                                    RouteNames.appointmentFormName,
                                    extra: customer,
                                  ),
                                ),
                              )
                              .toList(),
                  ),
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(RouteNames.appointmentFormName),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _LoadError extends StatelessWidget {
  const _LoadError({required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('failedToLoadAppointments'.tr()),
            const SizedBox(height: 8),
            Text(error.toString(), textAlign: TextAlign.center),
            TextButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text('retry'.tr()),
            ),
          ],
        ),
      ),
    );
  }
}
