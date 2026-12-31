import 'package:flutter/material.dart';
import '../models/policy_acknowledgement_log.dart';
import '../theme/app_theme.dart';
import '../utils/date_helpers.dart';
import '../utils/policy_validators.dart';
import '../widgets/policy_button.dart';
import '../widgets/policy_text_field.dart';

/// Create and Edit form for a policy acknowledgement log entry.
class AddEditEntryScreen extends StatefulWidget {
  final PolicyAcknowledgementLog? existingEntry;
  final ValueChanged<PolicyAcknowledgementLog> onSave;

  const AddEditEntryScreen({
    super.key,
    this.existingEntry,
    required this.onSave,
  });

  @override
  State<AddEditEntryScreen> createState() => _AddEditEntryScreenState();
}

class _AddEditEntryScreenState extends State<AddEditEntryScreen> {
  static const List<String> _departments = [
    'Legal & Compliance',
    'Human Resources',
    'Privacy & InfoSec',
    'Information Technology',
    'Facilities & EHS',
    'Operations',
  ];

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _refCodeController;
  late final TextEditingController _acknowledgedByController;
  late final TextEditingController _summaryController;
  late final TextEditingController _notesController;

  String? _selectedDepartment;
  DateTime? _dueDate;
  String? _departmentError;
  String? _dueDateError;
  bool _isSaving = false;

  bool get _isEditMode => widget.existingEntry != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existingEntry;
    _titleController = TextEditingController(text: existing?.policyTitle ?? '');
    _refCodeController =
        TextEditingController(text: existing?.referenceCode ?? '');
    _acknowledgedByController = TextEditingController(
      text: existing != null && existing.isAcknowledged ? 'Employee' : '',
    );
    _summaryController = TextEditingController(text: existing?.summary ?? '');
    _notesController = TextEditingController(text: existing?.notes ?? '');
    _selectedDepartment = existing?.department;
    _dueDate = existing?.timestamp ??
        startOfDay(DateTime.now()).add(const Duration(days: 1));
  }

  @override
  void dispose() {
    _titleController.dispose();
    _refCodeController.dispose();
    _acknowledgedByController.dispose();
    _summaryController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDueDate() async {
    final now = DateTime.now();
    final today = startOfDay(now);
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? today.add(const Duration(days: 1)),
      firstDate: _isEditMode ? DateTime(now.year - 2) : today,
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null) {
      setState(() {
        _dueDate = picked;
        _dueDateError = PolicyValidators.validateDueDate(
          _dueDate,
          isNewEntry: !_isEditMode,
        );
      });
    }
  }

  void _handleSave() {
    if (_isSaving) return;
    final formValid = _formKey.currentState?.validate() ?? false;
    final deptError = PolicyValidators.validateDepartment(_selectedDepartment);
    final dateError = PolicyValidators.validateDueDate(
      _dueDate,
      isNewEntry: !_isEditMode,
    );

    setState(() {
      _departmentError = deptError;
      _dueDateError = dateError;
    });

    if (!formValid || deptError != null || dateError != null) {
      return;
    }

    final due = _dueDate!;
    final existing = widget.existingEntry;
    final isAck = existing?.isAcknowledged ?? false;

    final AcknowledgementStatus status;
    if (isAck) {
      status = AcknowledgementStatus.acknowledged;
    } else if (isOverdue(due)) {
      status = AcknowledgementStatus.overdue;
    } else if (isDueToday(due)) {
      status = AcknowledgementStatus.dueToday;
    } else {
      status = AcknowledgementStatus.upcoming;
    }

    final entry = PolicyAcknowledgementLog(
      id: existing?.id ?? 'ack-${DateTime.now().millisecondsSinceEpoch}',
      policyTitle: _titleController.text.trim(),
      department: _selectedDepartment!,
      referenceCode: _refCodeController.text.trim().isEmpty
          ? 'POL-NEW'
          : _refCodeController.text.trim(),
      summary: _summaryController.text.trim(),
      status: status,
      isAcknowledged: isAck,
      timestamp: due,
      notes: _notesController.text.trim(),
    );

    setState(() => _isSaving = true);
    widget.onSave(entry);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditMode ? 'Edit Policy Entry' : 'New Policy Entry'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                PolicyTextField(
                  controller: _titleController,
                  label: 'Policy Title *',
                  hintText: 'e.g. Data Privacy Policy',
                  validator: PolicyValidators.validatePolicyTitle,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Category / Department *',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.navyDark,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _departments.map((dept) {
                    final selected = _selectedDepartment == dept;
                    return ChoiceChip(
                      label: Text(dept),
                      selected: selected,
                      onSelected: (_) {
                        setState(() {
                          _selectedDepartment = dept;
                          _departmentError = null;
                        });
                      },
                    );
                  }).toList(),
                ),
                if (_departmentError != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    _departmentError!,
                    style: const TextStyle(
                      color: AppColors.statusRed,
                      fontSize: 12,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                PolicyTextField(
                  controller: _refCodeController,
                  label: 'Reference Code',
                  hintText: 'e.g. PRIV-001',
                ),
                const SizedBox(height: 16),
                PolicyTextField(
                  controller: _acknowledgedByController,
                  label: 'Acknowledged By *',
                  hintText: 'e.g. Jane Doe',
                  validator: PolicyValidators.validateAcknowledgedBy,
                ),
                const SizedBox(height: 16),
                PolicyTextField(
                  controller: _summaryController,
                  label: 'Summary',
                  hintText: 'Brief overview of the policy',
                  maxLines: 2,
                ),
                const SizedBox(height: 16),
                PolicyTextField(
                  controller: _notesController,
                  label: 'Notes',
                  hintText: 'Additional details or action items',
                  maxLines: 4,
                ),
                const SizedBox(height: 16),
                InkWell(
                  onTap: _pickDueDate,
                  borderRadius: BorderRadius.circular(8),
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'Due Date *',
                      filled: true,
                      fillColor: Colors.white,
                      errorText: _dueDateError,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _dueDate == null
                              ? 'Select date'
                              : formatShortDueDate(_dueDate!),
                        ),
                        const Icon(Icons.calendar_today_outlined, size: 18),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: PolicyButton(
                        label: 'Cancel',
                        isSecondary: true,
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: PolicyButton(
                        label: _isEditMode ? 'Update' : 'Save',
                        icon: Icons.check,
                        onPressed: _handleSave,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
