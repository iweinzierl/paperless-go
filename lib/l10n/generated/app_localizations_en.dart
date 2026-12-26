// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Paperless Go';

  @override
  String get navigationHome => 'Home';

  @override
  String get navigationLibrary => 'Library';

  @override
  String get navigationDocuments => 'Documents';

  @override
  String get navigationRecent => 'Recent';

  @override
  String get navigationInbox => 'Inbox';

  @override
  String get navigationProfile => 'Profile';

  @override
  String get navigationReview => 'Review';

  @override
  String get serverUrlLabel => 'Server URL';

  @override
  String get serverUrlHint => 'https://paperless.example.com';

  @override
  String get usernameLabel => 'Username';

  @override
  String get usernameHint => 'john.doe';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get cancelAction => 'Cancel';

  @override
  String get clearAction => 'Clear';

  @override
  String get applyAction => 'Apply';

  @override
  String get retryAction => 'Retry';

  @override
  String get deleteAction => 'Delete';

  @override
  String get renameAction => 'Rename';

  @override
  String get saveAction => 'Save';

  @override
  String get savingAction => 'Saving...';

  @override
  String get createAction => 'Create';

  @override
  String get addingAction => 'Adding...';

  @override
  String get loadingStatus => 'Loading...';

  @override
  String get couldNotLoadStatus => 'Could not load';

  @override
  String get loginConnectTitle => 'Connect to your server';

  @override
  String get loginConnectDescription =>
      'Use your paperless-ngx URL and account credentials to access your documents.';

  @override
  String get loginButton => 'Login';

  @override
  String connectedAs(Object displayName) {
    return 'Connected as $displayName';
  }

  @override
  String get loginValidationServerUrlRequired =>
      'Enter your paperless-ngx server URL.';

  @override
  String get loginValidationFullUrl =>
      'Use a full URL like https://paperless.example.com.';

  @override
  String get loginValidationUsernameRequired => 'Enter your username.';

  @override
  String get loginValidationPasswordRequired => 'Enter your password.';

  @override
  String get loginMethodPassword => 'Username & password';

  @override
  String get loginMethodToken => 'API token';

  @override
  String get apiTokenLabel => 'API token';

  @override
  String get apiTokenHint => 'Paste your API token';

  @override
  String get loginTokenHelp =>
      'Find your token in paperless-ngx under \"My Profile\" > \"API Auth Token\".';

  @override
  String get mfaCodeLabel => 'MFA code (optional)';

  @override
  String get mfaCodeHint => 'Enter your 6-digit code';

  @override
  String get loginMfaCodeHelp =>
      'The one-time code from your authenticator app. Only needed if MFA is enabled for your account.';

  @override
  String get loginValidationTokenRequired => 'Enter your API token.';

  @override
  String get loginCustomHeadersLabel => 'Custom HTTP headers (optional)';

  @override
  String get loginCustomHeadersHint => 'Header-Name: value';

  @override
  String get loginCustomHeadersHelp =>
      'One header per line. Sent with every HTTPS request, for example to pass a reverse proxy such as Cloudflare Access.';

  @override
  String get loginCustomHeadersSavedHelp =>
      'The saved values stay hidden. Enter new headers to replace them.';

  @override
  String get loginRemoveCustomHeadersTitle => 'Remove custom headers?';

  @override
  String get loginRemoveCustomHeadersMessage =>
      'The saved headers will be deleted from this device. To use them again, you will need to enter them again.';

  @override
  String get loginRemoveClientCertificateTitle => 'Remove client certificate?';

  @override
  String get loginRemoveClientCertificateMessage =>
      'The certificate and its password will be deleted from this device. To use it again, you will need to choose the file again.';

  @override
  String get loginValidationCustomHeaders =>
      'Enter one header per line as Name: value.';

  @override
  String get loginValidationCustomHeadersHttps =>
      'Custom headers are only sent over HTTPS. Use a server URL that starts with https://.';

  @override
  String get loginClientCertificateLabel => 'Client certificate (optional)';

  @override
  String get loginClientCertificateChoose => 'Choose certificate file';

  @override
  String get loginRemoveButton => 'Remove';

  @override
  String get loginClientCertificatePasswordHint => 'Certificate password';

  @override
  String get loginClientCertificateHelp =>
      'A PKCS #12 file (.p12 or .pfx) for servers that require mutual TLS (mTLS). It is stored securely on this device.';

  @override
  String get loginValidationClientCertificate =>
      'Could not read the certificate. Check the file and its password.';

  @override
  String get loginValidationClientCertificateHttps =>
      'A client certificate only works over HTTPS. Use a server URL that starts with https://.';

  @override
  String get loginSuccess => 'Connected successfully.';

  @override
  String get loginFailedGeneric => 'Login failed. Please try again.';

  @override
  String get authUnexpectedResponse =>
      'The server returned an unexpected response.';

  @override
  String get authWrongPageInsteadOfApi =>
      'The request reached the wrong paperless page instead of the API. Check the base URL, especially if the server is hosted below a subpath.';

  @override
  String get authAuthenticationFailed =>
      'Authentication failed. Check your URL, username, and password.';

  @override
  String get authServerRejectedLogin =>
      'The server rejected the login request. Check the base URL, especially if paperless-ngx is hosted below a subpath.';

  @override
  String get authServerRedirected =>
      'The server redirected the request. Check the custom headers or the client certificate.';

  @override
  String get authUnableToReachServer =>
      'Unable to reach the paperless-ngx server.';

  @override
  String get authInvalidServerUrl =>
      'Enter a valid server URL including http:// or https://.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsConnectionSection => 'Connection';

  @override
  String get settingsAppearanceBehaviorSection => 'Appearance & Behavior';

  @override
  String get settingsSecuritySection => 'Security';

  @override
  String get settingsServerUrlSubtitle =>
      'Paperless-ngx endpoint used for login, sync, and downloads.';

  @override
  String get settingsUsernameSubtitle =>
      'Account used to authenticate against the server.';

  @override
  String get settingsPasswordSubtitle =>
      'Stored locally and verified again when you save.';

  @override
  String get saveSettingsAction => 'Save settings';

  @override
  String get settingsSaveSuccess => 'Settings saved and connection verified.';

  @override
  String get settingsSaveFailedGeneric =>
      'Could not save settings. Please try again.';

  @override
  String get appLanguageTitle => 'App language';

  @override
  String get appLanguageSubtitle =>
      'Choose whether the app follows the system language or always uses a specific translation.';

  @override
  String get appLanguageSystem => 'System default';

  @override
  String get appLanguageEnglish => 'English';

  @override
  String get appLanguageGerman => 'Deutsch';

  @override
  String get appLanguageFrench => 'Français';

  @override
  String get appLanguageItalian => 'Italiano';

  @override
  String get appLanguageSpanish => 'Español';

  @override
  String get themeModeTitle => 'Theme mode';

  @override
  String get themeModeSubtitle =>
      'Choose whether the app follows the system appearance or always uses the light or dark color palette.';

  @override
  String get themeModeSystem => 'System default';

  @override
  String get themeModeLight => 'Light';

  @override
  String get themeModeDark => 'Dark';

  @override
  String get cachePreviewsTitle => 'Cache thumbnails and previews';

  @override
  String get cachePreviewsSubtitle =>
      'Persist the preference for faster browsing as local caching expands.';

  @override
  String get biometricLockTitle => 'Use Face ID or fingerprint';

  @override
  String get biometricLockSubtitle =>
      'Require biometric or device credential verification when returning to the app after it has been in the background.';

  @override
  String get appLockTimeoutTitle => 'Lock when reopening after';

  @override
  String get appLockTimeoutSubtitle =>
      'Choose how long the app can stay in the background before it asks to unlock again.';

  @override
  String get appLockTimeoutImmediate => 'Immediately';

  @override
  String get appLockTimeout30Seconds => '30 seconds';

  @override
  String get appLockTimeout1Minute => '1 minute';

  @override
  String get appLockTimeout5Minutes => '5 minutes';

  @override
  String get biometricLockUnavailable =>
      'Biometric authentication is not available on this device right now.';

  @override
  String get biometricLockEnableFailed =>
      'Biometric authentication was not confirmed, so app lock stays disabled.';

  @override
  String get biometricEnableReason =>
      'Confirm your identity to enable app lock for Paperless Go.';

  @override
  String get biometricPromptTitle => 'Protect Paperless Go?';

  @override
  String get biometricPromptMessage =>
      'Enable Face ID or fingerprint now to protect your documents when returning to the app.';

  @override
  String get biometricPromptNotNowAction => 'Not now';

  @override
  String get biometricPromptEnableAction => 'Enable now';

  @override
  String get biometricUnlockTitle => 'Unlock Paperless Go';

  @override
  String get biometricUnlockSubtitle =>
      'Use Face ID, Touch ID, or your device credentials to continue.';

  @override
  String get biometricUnlockAction => 'Unlock';

  @override
  String get biometricUnlockingStatus => 'Unlocking...';

  @override
  String get biometricUnlockReason =>
      'Confirm your identity to unlock Paperless Go.';

  @override
  String get biometricUnlockFailed =>
      'Authentication was canceled or failed. Try again to continue.';

  @override
  String get signOutAction => 'Sign out';

  @override
  String get retryTagLoadingAction => 'Retry tag loading';

  @override
  String get noTagsAvailableOnServer => 'No tags are available on the server.';

  @override
  String get homeRefreshTooltip => 'Refresh home';

  @override
  String get logoutTooltip => 'Log out';

  @override
  String get recentUploadsTab => 'Recent uploads';

  @override
  String get todosTab => 'Todos';

  @override
  String get scanLaterAction => 'Scan later';

  @override
  String get scanDocumentAction => 'Scan document';

  @override
  String get scanDocumentTitle => 'Scan document';

  @override
  String get scanDocumentDescription =>
      'Capture one or more pages or choose an existing file from your device, review it, and upload it to paperless-ngx.';

  @override
  String get scanDocumentEmptyTitle => 'Start a new scan';

  @override
  String get scanDocumentEmptyDescription =>
      'Use your device camera to capture a paper document or choose an existing file from your device.';

  @override
  String get scanDocumentTitleFieldLabel => 'Document title';

  @override
  String get scanDocumentTitleFieldHint => 'Optional title override';

  @override
  String scanDocumentPages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scanned pages',
      one: '1 scanned page',
    );
    return '$_temp0';
  }

  @override
  String get scanDocumentAddPagesAction => 'Scan more pages';

  @override
  String get scanDocumentReplacePagesAction => 'Scan again';

  @override
  String get scanDocumentUploadAction => 'Upload scan';

  @override
  String get scanDocumentUploadingAction => 'Uploading...';

  @override
  String get scanDocumentQueued => 'Scan queued for processing.';

  @override
  String get scanDocumentScanFailed =>
      'The scanner could not start on this device.';

  @override
  String get scanDocumentUploadFailed => 'The scan could not be uploaded.';

  @override
  String get scanDocumentImportAction => 'Choose from device';

  @override
  String get scanDocumentImportFailed =>
      'A document could not be selected on this device.';

  @override
  String get removeScannedPageTooltip => 'Remove scanned page';

  @override
  String scannedPageLabel(int page) {
    return 'Page $page';
  }

  @override
  String get homeUpdated => 'Home updated.';

  @override
  String get homeRefreshFailed => 'Home refresh failed.';

  @override
  String get noUploadsYetTitle => 'No uploads yet';

  @override
  String get noUploadsYetDescription =>
      'Recent documents will appear here once your server has processed uploads.';

  @override
  String get couldNotLoadRecentUploadsTitle => 'Could not load recent uploads';

  @override
  String get couldNotLoadRecentUploadsDescription =>
      'The home page reached your server, but document loading failed. Pull to refresh later.';

  @override
  String get nothingToReviewTitle => 'Nothing to review';

  @override
  String get nothingToReviewDescription =>
      'Documents currently in your inbox appear here for manual verification.';

  @override
  String get verificationQueueTitle => 'Verification queue';

  @override
  String get verificationQueueDescription =>
      'Documents currently in your inbox are listed here for manual review.';

  @override
  String get couldNotLoadReviewQueueTitle => 'Could not load review queue';

  @override
  String get couldNotLoadReviewQueueDescription =>
      'The app could not load inbox documents requiring manual review right now.';

  @override
  String get drawerMainMenu => 'Main menu';

  @override
  String get drawerCategories => 'Categories';

  @override
  String get drawerSavedViews => 'Saved views';

  @override
  String get drawerRecentlyOpened => 'Recently opened';

  @override
  String get drawerSettings => 'Settings';

  @override
  String get drawerHelpFeedback => 'Help & Feedback';

  @override
  String get drawerStatisticsTitle => 'Statistics';

  @override
  String get drawerDocuments => 'Documents';

  @override
  String get drawerCorrespondents => 'Correspondents';

  @override
  String get drawerTags => 'Tags';

  @override
  String get drawerDocumentTypes => 'Document types';

  @override
  String get drawerStatisticsUnavailable =>
      'Statistics are unavailable right now.';

  @override
  String get managementOptionsEmpty =>
      'No items available yet. Use the create action to add one.';

  @override
  String get managementSearchHint => 'Search types';

  @override
  String get noManagementOptionsMatchSearch =>
      'No entries match the current search.';

  @override
  String get renameCorrespondentAction => 'Rename correspondent';

  @override
  String get renameDocumentTypeAction => 'Rename document type';

  @override
  String get renameTagAction => 'Rename tag';

  @override
  String get deleteCorrespondentAction => 'Delete correspondent';

  @override
  String get deleteDocumentAction => 'Delete document';

  @override
  String get deleteDocumentTypeAction => 'Delete document type';

  @override
  String get deleteTagAction => 'Delete tag';

  @override
  String deleteCorrespondentConfirmationMessage(Object name) {
    return 'Delete \"$name\"? This action cannot be undone.';
  }

  @override
  String deleteDocumentConfirmationMessage(Object name) {
    return 'Delete \"$name\"? This action cannot be undone.';
  }

  @override
  String deleteDocumentTypeConfirmationMessage(Object name) {
    return 'Delete \"$name\"? This action cannot be undone.';
  }

  @override
  String deleteTagConfirmationMessage(Object name) {
    return 'Delete \"$name\"? This action cannot be undone.';
  }

  @override
  String refreshFailedLabel(Object timestamp) {
    return 'Refresh failed $timestamp';
  }

  @override
  String get refreshingLabel => 'Refreshing...';

  @override
  String get waitingForFirstSyncLabel => 'Waiting for first sync';

  @override
  String refreshingLastUpdatedLabel(Object timestamp) {
    return 'Refreshing... last updated $timestamp';
  }

  @override
  String get updatedJustNowLabel => 'Updated just now';

  @override
  String updatedMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min ago',
      one: '1 min ago',
    );
    return 'Updated $_temp0';
  }

  @override
  String updatedAtLabel(Object timestamp) {
    return 'Updated $timestamp';
  }

  @override
  String todayAtLabel(Object time) {
    return 'today at $time';
  }

  @override
  String yesterdayAtLabel(Object time) {
    return 'yesterday at $time';
  }

  @override
  String get documentsTitle => 'Documents';

  @override
  String get refreshDocumentsTooltip => 'Refresh documents';

  @override
  String get searchByTitleHint => 'Search by title';

  @override
  String get searchTitleAndContentHint => 'Search title and content';

  @override
  String get clearSearchTooltip => 'Clear search';

  @override
  String get filtersTooltip => 'Filters';

  @override
  String connectedToServer(Object serverUrl) {
    return 'Connected to $serverUrl';
  }

  @override
  String get documentsUpdated => 'Documents updated.';

  @override
  String get documentRefreshFailed => 'Document refresh failed.';

  @override
  String get filtersTitle => 'Filters';

  @override
  String get resetAction => 'Reset';

  @override
  String get sortByLabel => 'Sort by';

  @override
  String get filterTagLabel => 'Tag';

  @override
  String get filterCorrespondentLabel => 'Correspondent';

  @override
  String get filterDocumentTypeLabel => 'Document type';

  @override
  String get filterCreatedFromLabel => 'Created from';

  @override
  String get filterCreatedToLabel => 'Created to';

  @override
  String get anyOption => 'Any';

  @override
  String get applyFiltersAction => 'Apply filters';

  @override
  String get sortCreatedNewest => 'Created date (newest first)';

  @override
  String get sortCreatedOldest => 'Created date (oldest first)';

  @override
  String get sortAddedNewest => 'Added date (newest first)';

  @override
  String get sortAddedOldest => 'Added date (oldest first)';

  @override
  String get sortTitleAz => 'Title (A-Z)';

  @override
  String get sortTitleZa => 'Title (Z-A)';

  @override
  String documentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count documents',
      one: '1 document',
    );
    return '$_temp0';
  }

  @override
  String documentsActiveSavedView(Object name) {
    return 'View: $name';
  }

  @override
  String get noDocumentsMatchSearch => 'No documents match the current search.';

  @override
  String get detailsAction => 'Details';

  @override
  String get openAction => 'Open';

  @override
  String get openingAction => 'Opening...';

  @override
  String get previousAction => 'Previous';

  @override
  String pageIndicator(int page) {
    return 'Page $page';
  }

  @override
  String get nextAction => 'Next';

  @override
  String get couldNotLoadDocuments => 'Could not load documents.';

  @override
  String get recentlyOpenedTitle => 'Recently opened';

  @override
  String get clearHistoryTooltip => 'Clear history';

  @override
  String get recentlyOpenedEmpty =>
      'Documents you open or inspect will appear here.';

  @override
  String get clearRecentlyOpenedTitle => 'Clear recently opened?';

  @override
  String get clearRecentlyOpenedDescription =>
      'This removes the local history of documents you opened from the drawer.';

  @override
  String get recentlyOpenedCleared => 'Recently opened cleared.';

  @override
  String openedAtLabel(Object time) {
    return 'Opened $time';
  }

  @override
  String get helpFeedbackTitle => 'Help & Feedback';

  @override
  String get documentationTitle => 'Documentation';

  @override
  String get documentationDescription =>
      'Open the paperless-ngx documentation for setup, usage, and API guidance.';

  @override
  String get reportIssueTitle => 'Report an issue';

  @override
  String get reportIssueDescription =>
      'Open the upstream issue tracker to report bugs or request improvements.';

  @override
  String get donateTitle => 'Donate';

  @override
  String get donateDescription =>
      'Choose an amount and continue in your browser to support development.';

  @override
  String get donateDialogTitle => 'Support development';

  @override
  String get donateAmountLabel => 'Amount';

  @override
  String get donateAmountHint => '5.00';

  @override
  String get donateContinueAction => 'Continue to donate';

  @override
  String get donateInvalidAmount => 'Enter an amount greater than 0.';

  @override
  String get copySupportSummaryTitle => 'Copy support summary';

  @override
  String get copySupportSummaryDescription =>
      'Copy app version and server details to the clipboard before filing feedback.';

  @override
  String get supportSummaryCopied => 'Support summary copied.';

  @override
  String get unknownLabel => 'unknown';

  @override
  String get documentDetailsTitle => 'Document details';

  @override
  String get previousDocumentTooltip => 'Previous document';

  @override
  String get nextDocumentTooltip => 'Next document';

  @override
  String get editMetadataAction => 'Edit metadata';

  @override
  String get openDocumentAction => 'Open document';

  @override
  String get openOriginalAction => 'Open original';

  @override
  String get thumbnailPreviewTitle => 'Thumbnail preview';

  @override
  String get noThumbnailPreviewAvailable => 'No thumbnail preview available.';

  @override
  String authenticatedThumbnailRequest(Object serverUrl) {
    return 'Authenticated thumbnail request for $serverUrl';
  }

  @override
  String get metadataTitle => 'Metadata';

  @override
  String get fileNameLabel => 'File name';

  @override
  String get mimeTypeLabel => 'Mime type';

  @override
  String get createdLabel => 'Created';

  @override
  String get addedLabel => 'Added';

  @override
  String get pagesLabel => 'Pages';

  @override
  String get archiveSerialNumberLabel => 'Archive serial number';

  @override
  String get correspondentLabel => 'Correspondent';

  @override
  String get documentTypeLabel => 'Document type';

  @override
  String get tagsLabel => 'Tags';

  @override
  String get contentPreviewTitle => 'Content preview';

  @override
  String get metadataUpdated => 'Metadata updated.';

  @override
  String get editMetadataTitle => 'Edit metadata';

  @override
  String get editableFieldsTitle => 'Editable fields';

  @override
  String get titleLabel => 'Title';

  @override
  String get createdDateLabel => 'Created date';

  @override
  String get createdDateHint => 'YYYY-MM-DD';

  @override
  String get newCorrespondentAction => 'New correspondent';

  @override
  String get correspondentNameLabel => 'Correspondent name';

  @override
  String get chooseCorrespondentHint => 'Choose a correspondent';

  @override
  String get noCorrespondentOption => 'No correspondent';

  @override
  String get couldNotLoadCorrespondents => 'Could not load correspondents.';

  @override
  String get selectCorrespondentDialogTitle => 'Select correspondent';

  @override
  String get searchCorrespondentsHint => 'Search correspondents';

  @override
  String get noCorrespondentsMatchSearch =>
      'No correspondents match the current search.';

  @override
  String get newDocumentTypeAction => 'New document type';

  @override
  String get documentTypeNameLabel => 'Document type name';

  @override
  String get chooseDocumentTypeHint => 'Choose a document type';

  @override
  String get noDocumentTypeOption => 'No document type';

  @override
  String get couldNotLoadDocumentTypes => 'Could not load document types.';

  @override
  String get selectDocumentTypeDialogTitle => 'Select document type';

  @override
  String get searchDocumentTypesHint => 'Search document types';

  @override
  String get noDocumentTypesMatchSearch =>
      'No document types match the current search.';

  @override
  String get newTagAction => 'New tag';

  @override
  String get tagNameLabel => 'Tag name';

  @override
  String get noTagsSelected => 'No tags selected.';

  @override
  String get editTagsAction => 'Edit tags';

  @override
  String get selectTagsDialogTitle => 'Select tags';

  @override
  String get searchTagsHint => 'Search tags';

  @override
  String get selectedTagsSectionTitle => 'Selected tags';

  @override
  String get availableTagsSectionTitle => 'All tags';

  @override
  String get noTagsMatchSearch => 'No tags match the current search.';

  @override
  String createTagConfirmationMessage(Object name) {
    return 'Create \"$name\" and add it to this document?';
  }

  @override
  String get enterNameValidation => 'Enter a name.';

  @override
  String get invalidDateValidation => 'Use a valid date like 2026-03-20.';

  @override
  String get correspondentCreated => 'Correspondent created.';

  @override
  String get correspondentRenamed => 'Correspondent renamed.';

  @override
  String get correspondentDeleted => 'Correspondent deleted.';

  @override
  String get documentDeleted => 'Document deleted.';

  @override
  String get documentTypeCreated => 'Document type created.';

  @override
  String get documentTypeRenamed => 'Document type renamed.';

  @override
  String get documentTypeDeleted => 'Document type deleted.';

  @override
  String get tagCreated => 'Tag created.';

  @override
  String get tagRenamed => 'Tag renamed.';

  @override
  String get tagDeleted => 'Tag deleted.';

  @override
  String get customFieldsLabel => 'Custom fields';

  @override
  String get addCustomFieldAction => 'Add field';

  @override
  String get removeCustomFieldAction => 'Remove';

  @override
  String get noCustomFieldsAssigned => 'No custom fields assigned.';

  @override
  String get couldNotLoadCustomFields => 'Could not load custom fields.';

  @override
  String get customFieldNoValueOption => 'No value';

  @override
  String get customFieldUrlHint => 'https://example.com';

  @override
  String get customFieldDateHint => 'YYYY-MM-DD';

  @override
  String get customFieldIntegerHint => 'Integer value';

  @override
  String get customFieldFloatHint => 'Decimal value';

  @override
  String get customFieldMonetaryHint => 'USD11.10';

  @override
  String get customFieldCurrencyHint => 'USD';

  @override
  String get customFieldAmountHint => '11.10';

  @override
  String get customFieldDocumentLinkHint => 'Comma-separated document IDs';

  @override
  String get customFieldLongTextHint => 'Long text';

  @override
  String get customFieldGenericHint => 'Value';

  @override
  String get allCustomFieldsAlreadyAdded =>
      'All custom fields are already added.';

  @override
  String get customFieldBooleanError => 'Use true/false';

  @override
  String get customFieldIntegerError => 'Enter a valid integer value';

  @override
  String get customFieldFloatError => 'Enter a valid decimal value';

  @override
  String get customFieldAmountError => 'Enter an amount';

  @override
  String get customFieldCurrencyError => 'Enter a currency';

  @override
  String get customFieldMonetaryError => 'Enter a valid amount';

  @override
  String get customFieldDateError => 'Use a valid date (YYYY-MM-DD)';

  @override
  String get customFieldUrlError => 'Enter a valid URL';

  @override
  String get customFieldDocumentLinkError =>
      'Use comma-separated document IDs (for example 3,7)';

  @override
  String get customFieldSelectError => 'Pick one of the available values';

  @override
  String get addCustomFieldTitle => 'Add custom field';

  @override
  String get searchCustomFieldsHint => 'Search fields';

  @override
  String get noCustomFieldsMatchSearch => 'No custom fields match your search.';

  @override
  String customFieldFallbackLabel(int fieldId) {
    return 'Custom #$fieldId';
  }

  @override
  String get customFieldBooleanTrue => 'Yes';

  @override
  String get customFieldBooleanFalse => 'No';

  @override
  String get customFieldTypeString => 'Text';

  @override
  String get customFieldTypeUrl => 'URL';

  @override
  String get customFieldTypeDate => 'Date';

  @override
  String get customFieldTypeBoolean => 'Boolean';

  @override
  String get customFieldTypeInteger => 'Integer';

  @override
  String get customFieldTypeFloat => 'Number';

  @override
  String get customFieldTypeMonetary => 'Monetary';

  @override
  String get customFieldTypeDocumentLink => 'Document link';

  @override
  String get customFieldTypeSelect => 'Select';

  @override
  String get customFieldTypeLongText => 'Long text';

  @override
  String get couldNotLoadDocumentDetails =>
      'Could not load the document details.';

  @override
  String documentSubtitleUploaded(Object timestamp) {
    return 'Uploaded $timestamp';
  }

  @override
  String documentSubtitleDated(Object timestamp) {
    return 'Dated $timestamp';
  }

  @override
  String documentPages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return '$_temp0';
  }

  @override
  String documentAsn(int value) {
    return 'ASN $value';
  }

  @override
  String documentFallback(int id) {
    return 'Document #$id';
  }

  @override
  String get storagePathLabel => 'Storage path';

  @override
  String get noStoragePathOption => 'No storage path';

  @override
  String get couldNotLoadStoragePaths => 'Could not load storage paths.';

  @override
  String get selectStoragePathDialogTitle => 'Select storage path';

  @override
  String get searchStoragePathsHint => 'Search storage paths';

  @override
  String get noStoragePathsMatchSearch =>
      'No storage paths match the current search.';

  @override
  String batchEditTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Batch Edit ($count items)',
      one: 'Batch Edit (1 item)',
    );
    return '$_temp0';
  }

  @override
  String get batchSelectionSummaryTitle => 'Selection Summary';

  @override
  String batchSelectionSummaryDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'documents',
      one: 'document',
    );
    return 'Your changes will be applied to $count $_temp0. Fields marked as \"No change\" keep their current values.';
  }

  @override
  String get batchNoChangeOption => 'No change';

  @override
  String batchCouldNotLoadField(Object label) {
    return 'Could not load $label.';
  }

  @override
  String get batchTagsWillBeCleared => 'Tags will be cleared.';

  @override
  String get batchSelectTagsAction => 'Select tags';

  @override
  String get batchTagsUntouchedHint =>
      'Leaving tags untouched keeps each document\'s existing tags.';

  @override
  String batchDocumentsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Updated $count documents.',
      one: 'Updated 1 document.',
    );
    return '$_temp0';
  }

  @override
  String documentsSelected(int count) {
    return '$count selected';
  }

  @override
  String get batchEditTooltip => 'Batch edit';

  @override
  String get deleteDocumentsAction => 'Delete documents';

  @override
  String deleteDocumentsConfirmationMessage(int count) {
    return 'Delete $count selected documents? This action cannot be undone.';
  }

  @override
  String documentsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count documents deleted.',
      one: '1 document deleted.',
    );
    return '$_temp0';
  }
}
