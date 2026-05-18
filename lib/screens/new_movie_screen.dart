import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:moviesapp/services/movies.service.dart';
import 'package:moviesapp/widgets/menu_widget.dart';

class NewMovieScreen extends StatefulWidget {
  const NewMovieScreen({super.key});

  @override
  State<NewMovieScreen> createState() => _NewMovieScreenState();
}

class _NewMovieScreenState extends State<NewMovieScreen> {
  final _formKey = GlobalKey<FormState>();
  final SupabaseService _supabaseService = SupabaseService();
  bool _isLoading = false;

  final _titleController = TextEditingController();
  final _directorController = TextEditingController();
  final _genreController = TextEditingController();
  final _releaseDateController = TextEditingController();
  final _posterController = TextEditingController();
  final _durationController = TextEditingController();
  final _synopsisController = TextEditingController();

  bool _status = true;

  @override
  void dispose() {
    _titleController.dispose();
    _directorController.dispose();
    _genreController.dispose();
    _releaseDateController.dispose();
    _posterController.dispose();
    _durationController.dispose();
    _synopsisController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      await _supabaseService.addMovie(
        title: _titleController.text.trim(),
        director: _directorController.text.trim(),
        genre: _genreController.text.trim(),
        releaseDate: int.parse(_releaseDateController.text.trim()),
        poster: _posterController.text.trim(),
        status: _status,
        favorite: false,
        duration: int.parse(_durationController.text.trim()),
        synopsis: _synopsisController.text.trim(),
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Película agregada exitosamente'),
            backgroundColor: Colors.green,
          ),
        );
        context.go('/home');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al agregar la película: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nueva Película'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      drawer: const MenuWidget(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildTextField(
                controller: _titleController,
                label: 'Título',
                icon: Icons.title,
                validator: (v) => v!.isEmpty ? 'El título es requerido' : null,
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _directorController,
                label: 'Director',
                icon: Icons.person,
                validator: (v) => v!.isEmpty ? 'El director es requerido' : null,
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _genreController,
                label: 'Género',
                icon: Icons.category,
                validator: (v) => v!.isEmpty ? 'El género es requerido' : null,
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _releaseDateController,
                label: 'Año de lanzamiento',
                icon: Icons.calendar_today,
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v!.isEmpty) return 'El año es requerido';
                  if (int.tryParse(v) == null) return 'Ingresa un año válido';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _durationController,
                label: 'Duración (minutos)',
                icon: Icons.timer,
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v!.isEmpty) return 'La duración es requerida';
                  if (int.tryParse(v) == null) return 'Ingresa un número válido';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _posterController,
                label: 'URL del Poster',
                icon: Icons.image,
                validator: (v) => v!.isEmpty ? 'La URL del poster es requerida' : null,
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _synopsisController,
                label: 'Sinopsis',
                icon: Icons.description,
                maxLines: 3,
                validator: (v) => v!.isEmpty ? 'La sinopsis es requerida' : null,
              ),
              const SizedBox(height: 12),
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: SwitchListTile(
                  title: const Text('Disponible'),
                  subtitle: const Text('¿La película está activa?'),
                  secondary: const Icon(Icons.check_circle, color: Colors.indigo),
                  value: _status,
                  activeColor: Colors.indigo,
                  onChanged: (val) => setState(() => _status = val),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _isLoading ? null : _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: _isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.save),
                  label: Text(_isLoading ? 'Guardando...' : 'Guardar Película'),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.indigo),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.indigo, width: 2),
        ),
      ),
    );
  }
}