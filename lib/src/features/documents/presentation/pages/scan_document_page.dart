import 'dart:io';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paperless_ngx_app/src/core/presentation/localization/app_localizations_x.dart';
import 'package:paperless_ngx_app/src/features/documents/data/repositories/documents_repository.dart';
import 'package:paperless_ngx_app/src/features/documents/presentation/providers/document_scan_controller.dart';

class ScanDocumentPage extends ConsumerStatefulWidget {
  const ScanDocumentPage({super.key, this.initialImportedDocumentPath});

  static const routeName = '/scan-document';

  final String? initialImportedDocumentPath;

  @override
  ConsumerState<ScanDocumentPage> createState() => _ScanDocumentPageState();
}

class _ScanDocumentPageState extends ConsumerState<ScanDocumentPage> {
  late final TextEditingController _titleController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();

    final initialImportedDocumentPath = widget.initialImportedDocumentPath;
    if (initialImportedDocumentPath == null ||
        initialImportedDocumentPath.trim().isEmpty) {
      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      ref
          .read(documentScanControllerProvider.notifier)
          .importDocument(initialImportedDocumentPath);
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ref = this.ref;
    final state = ref.watch(documentScanControllerProvider);
    final controller = ref.read(documentScanControllerProvider.notifier);
    final l10n = context.l10n;
    final theme = Theme.of(context);

    if (_titleController.text != state.title) {
      _titleController.value = TextEditingValue(
        text: state.title,
        selection: TextSelection.collapsed(offset: state.title.length),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.scanDocumentTitle)),
      body: SafeArea(
        child: ColoredBox(
          color: theme.colorScheme.surface,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainer,
                    border: Border.all(color: theme.colorScheme.outlineVariant),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.scanDocumentDescription,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        if (state.isBusy) ...[
                          const SizedBox(height: 12),
                          const LinearProgressIndicator(),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                if (state.hasContent) ...[
                  _SectionLabel(label: l10n.scanDocumentTitleFieldLabel),
                  const SizedBox(height: 8),
                  TextField(
                    enabled: !state.isBusy,
                    controller: _titleController,
                    onChanged: controller.updateTitle,
                    decoration: InputDecoration(
                      border: const OutlineInputBorder(),
                      labelText: l10n.scanDocumentTitleFieldLabel,
                      hintText: l10n.scanDocumentTitleFieldHint,
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (state.hasImportedDocument)
                    Expanded(
                      child: ListView(
                        children: [
                          _ImportedPdfCard(
                            path: state.importedDocumentPath!,
                            onRemove: state.isBusy
                                ? null
                                : controller.removeImportedDocument,
                          ),
                        ],
                      ),
                    )
                  else ...[
                    _SectionLabel(
                      label: l10n.scanDocumentPages(state.pagePaths.length),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: ListView.separated(
                        itemCount: state.pagePaths.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          return _ScannedPageCard(
                            index: index,
                            path: state.pagePaths[index],
                            onRemove: state.isBusy
                                ? null
                                : () => controller.removePageAt(index),
                          );
                        },
                      ),
                    ),
                  ],
                ] else ...[
                  Expanded(
                    child: Center(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainer,
                          border: Border.all(
                            color: theme.colorScheme.outlineVariant,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.document_scanner_outlined,
                                size: 48,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                l10n.scanDocumentEmptyTitle,
                                style: theme.textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                l10n.scanDocumentEmptyDescription,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                if (!state.hasImportedDocument) ...[
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: state.isBusy
                          ? null
                          : () => _scanPages(
                              context,
                              ref,
                              replaceExisting: false,
                            ),
                      icon: const Icon(Icons.document_scanner_outlined),
                      label: Text(
                        state.hasPages
                            ? l10n.scanDocumentAddPagesAction
                            : l10n.scanDocumentAction,
                      ),
                    ),
                  ),
                  if (state.hasPages) ...[
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: state.isBusy
                            ? null
                            : () => _scanPages(
                                context,
                                ref,
                                replaceExisting: true,
                              ),
                        icon: const Icon(Icons.restart_alt),
                        label: Text(l10n.scanDocumentReplacePagesAction),
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                ],
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: state.isBusy
                        ? null
                        : () => _pickDocument(context, ref),
                    icon: const Icon(Icons.upload_file_outlined),
                    label: Text(l10n.scanDocumentImportAction),
                  ),
                ),
                if (state.hasContent) ...[
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: state.isBusy
                          ? null
                          : () => _upload(context, ref),
                      icon: const Icon(Icons.cloud_upload_outlined),
                      label: Text(
                        state.isUploading
                            ? l10n.scanDocumentUploadingAction
                            : l10n.scanDocumentUploadAction,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _scanPages(
    BuildContext context,
    WidgetRef ref, {
    required bool replaceExisting,
  }) async {
    try {
      await ref
          .read(documentScanControllerProvider.notifier)
          .scanPages(replaceExisting: replaceExisting);
    } catch (_) {
      if (!context.mounted) {
        return;
      }

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(context.l10n.scanDocumentScanFailed)),
        );
    }
  }

  Future<void> _upload(BuildContext context, WidgetRef ref) async {
    try {
      final taskId = await ref
          .read(documentScanControllerProvider.notifier)
          .upload();
      if (!context.mounted) {
        return;
      }

      Navigator.of(context).pop(taskId);
    } catch (error) {
      if (!context.mounted) {
        return;
      }

      final message =
          error is DocumentsFailure && error.message.trim().isNotEmpty
          ? error.message
          : context.l10n.scanDocumentUploadFailed;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Future<void> _pickDocument(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(documentScanControllerProvider.notifier).pickDocument();
    } catch (_) {
      if (!context.mounted) {
        return;
      }

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(context.l10n.scanDocumentImportFailed)),
        );
    }
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Text(
      label,
      style: theme.textTheme.labelMedium?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.5,
      ),
    );
  }
}

class _ImportedPdfCard extends StatelessWidget {
  const _ImportedPdfCard({required this.path, required this.onRemove});

  final String path;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fileName = Uri.file(path).pathSegments.last;
    final extension = fileName.contains('.')
        ? fileName.split('.').last.toUpperCase()
        : context.l10n.documentDetailsTitle;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainer,
        border: Border.all(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHigh,
                border: Border.all(color: theme.colorScheme.outlineVariant),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Icon(_leadingIconForPath(path), size: 28),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    fileName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    extension,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: context.l10n.deleteAction,
              onPressed: onRemove,
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
      ),
    );
  }

  IconData _leadingIconForPath(String filePath) {
    final normalizedPath = filePath.toLowerCase();
    if (normalizedPath.endsWith('.pdf')) {
      return Icons.picture_as_pdf_outlined;
    }
    if (normalizedPath.endsWith('.png') ||
        normalizedPath.endsWith('.jpg') ||
        normalizedPath.endsWith('.jpeg') ||
        normalizedPath.endsWith('.webp') ||
        normalizedPath.endsWith('.bmp') ||
        normalizedPath.endsWith('.gif') ||
        normalizedPath.endsWith('.tif') ||
        normalizedPath.endsWith('.tiff')) {
      return Icons.image_outlined;
    }

    return Icons.insert_drive_file_outlined;
  }
}

class _ScannedPageCard extends StatelessWidget {
  const _ScannedPageCard({
    required this.index,
    required this.path,
    required this.onRemove,
  });

  final int index;
  final String path;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainer,
        border: Border.all(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 3 / 4,
              child: Image.file(
                File(path),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return ColoredBox(
                    color: theme.colorScheme.surfaceContainerHigh,
                    child: Center(
                      child: Icon(
                        Icons.broken_image_outlined,
                        size: 48,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.scannedPageLabel(index + 1),
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          Uri.file(path).pathSegments.last,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.removeScannedPageTooltip,
                    onPressed: onRemove,
                    icon: const Icon(Icons.delete_outline),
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
