import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/job_offer_viewmodel.dart';

class JobOfferView extends StatefulWidget {
  const JobOfferView({super.key});

  @override
  State<JobOfferView> createState() => _JobOfferViewState();
}

class _JobOfferViewState extends State<JobOfferView> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<JobOfferViewModel>(
      builder: (context, viewModel, child) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              Text(
                'Oferta Laboral',
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Descripción de la oferta',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _controller,
                        maxLines: 8,
                        maxLength: 2000,
                        decoration: const InputDecoration(
                          hintText: 'Pega aquí el texto completo de la oferta laboral...',
                          border: InputBorder.none,
                          counterText: '',
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${_controller.text.length}/2000 caracteres',
                        style: Theme.of(context).textTheme.bodySmall,
                        textAlign: TextAlign.right,
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: viewModel.isLoading || _controller.text.isEmpty
                              ? null
                              : () => viewModel.parseJobOffer(_controller.text),
                          child: viewModel.isLoading
                              ? const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                              : const Text('Procesar Oferta'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (viewModel.error != null) ...[
                const SizedBox(height: 16),
                Card(
                  color: Theme.of(context).colorScheme.error.withValues(alpha: 0.1),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(Icons.error, color: Theme.of(context).colorScheme.error),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            viewModel.error!,
                            style: TextStyle(color: Theme.of(context).colorScheme.error),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              if (viewModel.jobOffer != null) ...[
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.check_circle, color: Colors.green),
                            const SizedBox(width: 8),
                            Text(
                              'Oferta procesada',
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Título: ${viewModel.jobOffer!.title ?? 'No especificado'}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        Text(
                          'Skills requeridos: ${viewModel.jobOffer!.requiredSkills.join(', ')}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        Text(
                          'Experiencia: ${viewModel.jobOffer!.requiredYearsOfExperience} años',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 16), // Extra space for keyboard
            ],
          ),
        );
      },
    );
  }
}