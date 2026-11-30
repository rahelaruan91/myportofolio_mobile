import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:provider/provider.dart';

class ExperienceFormPage extends StatefulWidget {
  const ExperienceFormPage({super.key});

  @override
  State<ExperienceFormPage> createState() => _ExperienceFormPageState();
}

class _ExperienceFormPageState extends State<ExperienceFormPage> {
  final _formKey = GlobalKey<FormState>();

  static const Map<String, String> _categories = {
    'internship': 'Internship',
    'research': 'Research',
    'volunteer': 'Volunteer',
    'part-time': 'Part-Time',
    'full-time': 'Full-Time',
    'freelance': 'Freelance',
  };

  String _title = '';
  String _description = '';
  String _category = '';
  DateTime? _endedAt;
  bool _isSubmitting = false;

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }

  Future<void> _pickEndDate(FormFieldState<DateTime?> field) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: field.value ?? today,
      firstDate: DateTime(1950),
      lastDate: today,
    );

    if (pickedDate != null && mounted) {
      field.didChange(pickedDate);
    }
  }

  Future<void> _submitExperience() async {
  final form = _formKey.currentState;
  if (form == null || !form.validate()) return;
  form.save();

  final allowed = await ensureLoggedIn(context);
  if (!mounted || !allowed) return;

  final token = context.read<AuthState>().token;
  if (token == null) return;

  setState(() => _isSubmitting = true);

  try {
    final endedAtUtc = _endedAt == null
        ? null
        : DateTime.utc(_endedAt!.year, _endedAt!.month, _endedAt!.day);

    await context.read<ApiClient>().createExperience(
      Experience(
        title: _title,
        description: _description,
        category: _category,
        endedAt: endedAtUtc,
      ),
      token: token,
    );

    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Pengalaman berhasil ditambahkan'),
        content: Text('“$_title” sudah tersimpan di server.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Kembali'),
          ),
        ],
      ),
    );

    if (!mounted) return;
    Navigator.pop(context, true);
  } on ApiException catch (error) {
    if (!mounted) return;

    if (error.statusCode == 401) {
      await context.read<AuthState>().logout();
      if (!mounted) return;
      await ensureLoggedIn(context);
    } else {
      final message = error.statusCode == 403
          ? 'Akun ini tidak berhak menambahkan pengalaman.'
          : 'Gagal menyimpan pengalaman (HTTP ${error.statusCode}).';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    }
  } catch (_) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Tidak dapat terhubung ke server.')),
    );
  } finally {
    if (mounted) setState(() => _isSubmitting = false);
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Pengalaman'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      drawer: const LeftDrawer(),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  maxLength: 255,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Judul pengalaman',
                    hintText: 'Contoh: Asisten dosen atau UI/UX Designer',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    final title = value?.trim() ?? '';

                    if (title.isEmpty) {
                      return 'Judul pengalaman tidak boleh kosong.';
                    }
                    if (title.length > 255) {
                      return 'Judul maksimal 255 karakter.';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _title = value!.trim();
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  minLines: 3,
                  maxLines: 5,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    labelText: 'Deskripsi',
                    hintText: 'Ceritakan tanggung jawab atau kontribusimu.',
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Deskripsi tidak boleh kosong.';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _description = value!.trim();
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: null,
                  decoration: const InputDecoration(
                    labelText: 'Kategori pengalaman',
                    border: OutlineInputBorder(),
                  ),
                  items: _categories.entries.map((entry) {
                    return DropdownMenuItem<String>(
                      value: entry.key,
                      child: Text(entry.value),
                    );
                  }).toList(),
                  onChanged: (_) {}, // Mengaktifkan dropdown
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Pilih kategori pengalaman.';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _category = value ?? '';
                  },
                ),
                const SizedBox(height: 16),
                FormField<DateTime?>(
                  onSaved: (value) {
                    _endedAt = value;
                  },
                  builder: (field) {
                    final selectedDate = field.value;

                    return InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'Tanggal selesai (opsional)',
                        border: OutlineInputBorder(),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              selectedDate == null
                                  ? 'Masih berlangsung'
                                  : _formatDate(selectedDate),
                            ),
                          ),
                          TextButton.icon(
                            onPressed: () => _pickEndDate(field),
                            icon: const Icon(Icons.calendar_month),
                            label: const Text('Pilih'),
                          ),
                          if (selectedDate != null)
                            IconButton(
                              tooltip: 'Hapus tanggal selesai',
                              onPressed: () => field.didChange(null),
                              icon: const Icon(Icons.clear),
                            ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),
                
                ElevatedButton.icon(
                  onPressed: _isSubmitting ? null : _submitExperience,
                  icon: _isSubmitting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.save),
                  label: Text(_isSubmitting ? 'Menyimpan...' : 'Simpan'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
