import 'package:flutter/material.dart';

/// Screen that collects explicit confirmation before invoking [onConfirmDelete].
///
/// The host app implements [onConfirmDelete] (e.g. call your backend). This
/// widget does not perform Firebase or other deletion by itself.
class DeleteAccountScreen extends StatefulWidget {
  /// Creates a delete-account confirmation flow for [appName].
  const DeleteAccountScreen({
    super.key,
    required this.appName,
    this.warningText,
    this.confirmationText = 'I understand that this action may be permanent.',
    this.confirmButtonText = 'Delete Account',
    this.cancelButtonText = 'Cancel',
    required this.onConfirmDelete,
    this.onDeleted,
  });

  /// Shown in the default warning copy when [warningText] is omitted.
  final String appName;

  /// Optional override for the full warning body above the checkbox.
  ///
  /// When null, a concise default message is generated using [appName].
  final String? warningText;

  /// Label shown beside the confirmation checkbox.
  final String confirmationText;

  /// Destructive action label.
  final String confirmButtonText;

  /// Dismisses the screen without deleting.
  final String cancelButtonText;

  /// Called when the user confirms; implement API calls or auth deletion here.
  final Future<void> Function() onConfirmDelete;

  /// Optional hook after [onConfirmDelete] completes without throwing.
  ///
  /// The screen then attempts to [Navigator.maybePop] if still mounted.
  final VoidCallback? onDeleted;

  @override
  State<DeleteAccountScreen> createState() => _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends State<DeleteAccountScreen> {
  bool _confirmed = false;
  bool _loading = false;
  String? _errorMessage;

  Future<void> _handleConfirm() async {
    if (!_confirmed || _loading) return;

    setState(() {
      _loading = true;
      _errorMessage = null;
    });

    try {
      await widget.onConfirmDelete();
      if (!mounted) return;

      widget.onDeleted?.call();
      Navigator.of(context).maybePop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _errorMessage =
            'Could not delete your account. Please try again or contact support.';
      });
    }
  }

  String _defaultWarning() {
    return 'You are about to delete your account for "${widget.appName}". '
        'This may permanently remove your profile and associated data. '
        'This action cannot be undone.';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final errorColor = colorScheme.error;

    final warningBody =
        (widget.warningText != null && widget.warningText!.trim().isNotEmpty)
            ? widget.warningText!.trim()
            : _defaultWarning();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Delete Account'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.center,
                child: Icon(
                  Icons.warning_amber_rounded,
                  size: 56,
                  color: errorColor,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                warningBody,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurface,
                  height: 1.35,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 28),
              CheckboxListTile(
                value: _confirmed,
                onChanged: _loading
                    ? null
                    : (value) {
                        setState(() => _confirmed = value ?? false);
                      },
                title: Text(widget.confirmationText),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
              ),
              if (_errorMessage != null) ...[
                const SizedBox(height: 12),
                Material(
                  color: colorScheme.errorContainer,
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.error_outline_rounded,
                          color: colorScheme.onErrorContainer,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _errorMessage!,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onErrorContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 28),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _loading
                          ? null
                          : () => Navigator.of(context).maybePop(false),
                      child: Text(widget.cancelButtonText),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: errorColor,
                        foregroundColor: colorScheme.onError,
                      ),
                      onPressed:
                          (!_confirmed || _loading) ? null : _handleConfirm,
                      child: _loading
                          ? SizedBox(
                              height: 22,
                              width: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: colorScheme.onError,
                              ),
                            )
                          : Text(widget.confirmButtonText),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
