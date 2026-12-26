// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Paperless Go';

  @override
  String get navigationHome => 'Inicio';

  @override
  String get navigationLibrary => 'Biblioteca';

  @override
  String get navigationDocuments => 'Documentos';

  @override
  String get navigationRecent => 'Recientes';

  @override
  String get navigationInbox => 'Bandeja de entrada';

  @override
  String get navigationProfile => 'Perfil';

  @override
  String get navigationReview => 'Revisar';

  @override
  String get serverUrlLabel => 'URL del servidor';

  @override
  String get serverUrlHint => 'https://paperless.example.com';

  @override
  String get usernameLabel => 'Nombre de usuario';

  @override
  String get usernameHint => 'john.doe';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get passwordHint => 'Introduce tu contraseña';

  @override
  String get cancelAction => 'Cancelar';

  @override
  String get clearAction => 'Limpiar';

  @override
  String get applyAction => 'Aplicar';

  @override
  String get retryAction => 'Reintentar';

  @override
  String get deleteAction => 'Eliminar';

  @override
  String get renameAction => 'Renombrar';

  @override
  String get saveAction => 'Guardar';

  @override
  String get savingAction => 'Guardando...';

  @override
  String get createAction => 'Crear';

  @override
  String get addingAction => 'Añadiendo...';

  @override
  String get loadingStatus => 'Cargando...';

  @override
  String get couldNotLoadStatus => 'No se pudo cargar';

  @override
  String get loginConnectTitle => 'Conéctate a tu servidor';

  @override
  String get loginConnectDescription =>
      'Usa la URL de tu instancia de paperless-ngx y las credenciales de tu cuenta para acceder a tus documentos.';

  @override
  String get loginButton => 'Iniciar sesión';

  @override
  String connectedAs(Object displayName) {
    return 'Conectado como $displayName';
  }

  @override
  String get loginValidationServerUrlRequired =>
      'Introduce la URL de tu servidor paperless-ngx.';

  @override
  String get loginValidationFullUrl =>
      'Usa una URL completa como https://paperless.example.com.';

  @override
  String get loginValidationUsernameRequired =>
      'Introduce tu nombre de usuario.';

  @override
  String get loginValidationPasswordRequired => 'Introduce tu contraseña.';

  @override
  String get loginMethodPassword => 'Usuario y contraseña';

  @override
  String get loginMethodToken => 'Token de API';

  @override
  String get apiTokenLabel => 'Token de API';

  @override
  String get apiTokenHint => 'Pega tu token de API';

  @override
  String get loginTokenHelp =>
      'Encontrarás tu token en paperless-ngx en \"My Profile\" > \"API Auth Token\".';

  @override
  String get mfaCodeLabel => 'Código MFA (opcional)';

  @override
  String get mfaCodeHint => 'Introduce tu código de 6 dígitos';

  @override
  String get loginMfaCodeHelp =>
      'El código de un solo uso de tu aplicación de autenticación. Solo es necesario si la MFA está activada en tu cuenta.';

  @override
  String get loginValidationTokenRequired => 'Introduce tu token de API.';

  @override
  String get loginCustomHeadersLabel =>
      'Cabeceras HTTP personalizadas (opcional)';

  @override
  String get loginCustomHeadersHint => 'Nombre-Cabecera: valor';

  @override
  String get loginCustomHeadersHelp =>
      'Una cabecera por línea. Se envían con cada solicitud HTTPS, por ejemplo para pasar un proxy inverso como Cloudflare Access.';

  @override
  String get loginCustomHeadersSavedHelp =>
      'Los valores guardados permanecen ocultos. Introduce nuevas cabeceras para sustituirlos.';

  @override
  String get loginRemoveCustomHeadersTitle =>
      '¿Quitar las cabeceras personalizadas?';

  @override
  String get loginRemoveCustomHeadersMessage =>
      'Las cabeceras guardadas se eliminarán de este dispositivo. Para volver a usarlas, tendrás que introducirlas de nuevo.';

  @override
  String get loginRemoveClientCertificateTitle =>
      '¿Quitar el certificado de cliente?';

  @override
  String get loginRemoveClientCertificateMessage =>
      'El certificado y su contraseña se eliminarán de este dispositivo. Para volver a usarlo, tendrás que elegir el archivo de nuevo.';

  @override
  String get loginValidationCustomHeaders =>
      'Introduce una cabecera por línea con el formato Nombre: valor.';

  @override
  String get loginValidationCustomHeadersHttps =>
      'Las cabeceras personalizadas solo se envían por HTTPS. Usa una URL de servidor que empiece por https://.';

  @override
  String get loginClientCertificateLabel => 'Certificado de cliente (opcional)';

  @override
  String get loginClientCertificateChoose => 'Elegir archivo de certificado';

  @override
  String get loginRemoveButton => 'Quitar';

  @override
  String get loginClientCertificatePasswordHint => 'Contraseña del certificado';

  @override
  String get loginClientCertificateHelp =>
      'Un archivo PKCS #12 (.p12 o .pfx) para servidores que exigen TLS mutuo (mTLS). Se guarda de forma segura en este dispositivo.';

  @override
  String get loginValidationClientCertificate =>
      'No se pudo leer el certificado. Revisa el archivo y su contraseña.';

  @override
  String get loginValidationClientCertificateHttps =>
      'Un certificado de cliente solo funciona por HTTPS. Usa una URL de servidor que empiece por https://.';

  @override
  String get loginSuccess => 'Conexión realizada correctamente.';

  @override
  String get loginFailedGeneric =>
      'Error al iniciar sesión. Inténtalo de nuevo.';

  @override
  String get authUnexpectedResponse =>
      'El servidor devolvió una respuesta inesperada.';

  @override
  String get authWrongPageInsteadOfApi =>
      'La solicitud llegó a la página incorrecta de paperless en lugar de a la API. Revisa la URL base, especialmente si el servidor está alojado bajo una subruta.';

  @override
  String get authAuthenticationFailed =>
      'Autenticación fallida. Revisa la URL, el nombre de usuario y la contraseña.';

  @override
  String get authServerRejectedLogin =>
      'El servidor rechazó la solicitud de inicio de sesión. Revisa la URL base, especialmente si paperless-ngx está alojado bajo una subruta.';

  @override
  String get authServerRedirected =>
      'El servidor redirigió la solicitud. Revisa las cabeceras personalizadas o el certificado de cliente.';

  @override
  String get authUnableToReachServer =>
      'No se puede acceder al servidor de paperless-ngx.';

  @override
  String get authInvalidServerUrl =>
      'Introduce una URL de servidor válida que incluya http:// o https://.';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsConnectionSection => 'Conexión';

  @override
  String get settingsAppearanceBehaviorSection => 'Apariencia y comportamiento';

  @override
  String get settingsSecuritySection => 'Seguridad';

  @override
  String get settingsServerUrlSubtitle =>
      'Punto de acceso de paperless-ngx usado para iniciar sesión, sincronizar y descargar.';

  @override
  String get settingsUsernameSubtitle =>
      'Cuenta utilizada para autenticarse en el servidor.';

  @override
  String get settingsPasswordSubtitle =>
      'Se guarda localmente y se vuelve a verificar al guardar.';

  @override
  String get saveSettingsAction => 'Guardar ajustes';

  @override
  String get settingsSaveSuccess => 'Ajustes guardados y conexión verificada.';

  @override
  String get settingsSaveFailedGeneric =>
      'No se pudieron guardar los ajustes. Inténtalo de nuevo.';

  @override
  String get appLanguageTitle => 'Idioma de la aplicación';

  @override
  String get appLanguageSubtitle =>
      'Elige si la aplicación sigue el idioma del sistema o usa siempre una traducción concreta.';

  @override
  String get appLanguageSystem => 'Predeterminado del sistema';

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
  String get themeModeTitle => 'Tema';

  @override
  String get themeModeSubtitle =>
      'Elige si la aplicación sigue la apariencia del sistema o usa siempre la paleta clara u oscura.';

  @override
  String get themeModeSystem => 'Predeterminado del sistema';

  @override
  String get themeModeLight => 'Claro';

  @override
  String get themeModeDark => 'Oscuro';

  @override
  String get cachePreviewsTitle =>
      'Guardar miniaturas y vistas previas en caché';

  @override
  String get cachePreviewsSubtitle =>
      'Mantiene la preferencia para una navegación más rápida a medida que crece la caché local.';

  @override
  String get biometricLockTitle => 'Usar Face ID o huella';

  @override
  String get biometricLockSubtitle =>
      'Solicita verificación biométrica o credenciales del dispositivo al volver a la app después de estar en segundo plano.';

  @override
  String get appLockTimeoutTitle => 'Bloquear al volver a abrir después de';

  @override
  String get appLockTimeoutSubtitle =>
      'Elige cuánto tiempo puede permanecer la app en segundo plano antes de volver a pedir desbloqueo.';

  @override
  String get appLockTimeoutImmediate => 'Inmediatamente';

  @override
  String get appLockTimeout30Seconds => '30 segundos';

  @override
  String get appLockTimeout1Minute => '1 minuto';

  @override
  String get appLockTimeout5Minutes => '5 minutos';

  @override
  String get biometricLockUnavailable =>
      'La autenticación biométrica no está disponible en este dispositivo ahora mismo.';

  @override
  String get biometricLockEnableFailed =>
      'La autenticación biométrica no se confirmó, así que el bloqueo de la app sigue desactivado.';

  @override
  String get biometricEnableReason =>
      'Confirma tu identidad para activar el bloqueo de Paperless Go.';

  @override
  String get biometricPromptTitle => '¿Proteger Paperless Go?';

  @override
  String get biometricPromptMessage =>
      'Activa ahora Face ID o la huella para proteger tus documentos al volver a la aplicación.';

  @override
  String get biometricPromptNotNowAction => 'Ahora no';

  @override
  String get biometricPromptEnableAction => 'Activar ahora';

  @override
  String get biometricUnlockTitle => 'Desbloquear Paperless Go';

  @override
  String get biometricUnlockSubtitle =>
      'Usa Face ID, Touch ID o las credenciales del dispositivo para continuar.';

  @override
  String get biometricUnlockAction => 'Desbloquear';

  @override
  String get biometricUnlockingStatus => 'Desbloqueando...';

  @override
  String get biometricUnlockReason =>
      'Confirma tu identidad para desbloquear Paperless Go.';

  @override
  String get biometricUnlockFailed =>
      'La autenticación se canceló o falló. Inténtalo de nuevo para continuar.';

  @override
  String get signOutAction => 'Cerrar sesión';

  @override
  String get retryTagLoadingAction => 'Reintentar carga de etiquetas';

  @override
  String get noTagsAvailableOnServer =>
      'No hay etiquetas disponibles en el servidor.';

  @override
  String get homeRefreshTooltip => 'Actualizar inicio';

  @override
  String get logoutTooltip => 'Cerrar sesión';

  @override
  String get recentUploadsTab => 'Cargas recientes';

  @override
  String get todosTab => 'Todos';

  @override
  String get scanLaterAction => 'Escanear más tarde';

  @override
  String get scanDocumentAction => 'Escanear documento';

  @override
  String get scanDocumentTitle => 'Escanear documento';

  @override
  String get scanDocumentDescription =>
      'Captura una o varias páginas o elige un archivo existente de tu dispositivo, revísalo y súbelo a paperless-ngx.';

  @override
  String get scanDocumentEmptyTitle => 'Iniciar un nuevo escaneo';

  @override
  String get scanDocumentEmptyDescription =>
      'Usa la cámara del dispositivo para capturar un documento en papel o elige un archivo existente de tu dispositivo.';

  @override
  String get scanDocumentTitleFieldLabel => 'Título del documento';

  @override
  String get scanDocumentTitleFieldHint => 'Título opcional para usar';

  @override
  String scanDocumentPages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count páginas escaneadas',
      one: '1 página escaneada',
    );
    return '$_temp0';
  }

  @override
  String get scanDocumentAddPagesAction => 'Escanear más páginas';

  @override
  String get scanDocumentReplacePagesAction => 'Escanear de nuevo';

  @override
  String get scanDocumentUploadAction => 'Subir escaneo';

  @override
  String get scanDocumentUploadingAction => 'Subiendo...';

  @override
  String get scanDocumentQueued => 'Escaneo en cola para su procesamiento.';

  @override
  String get scanDocumentScanFailed =>
      'No se pudo iniciar el escáner en este dispositivo.';

  @override
  String get scanDocumentUploadFailed => 'No se pudo subir el escaneo.';

  @override
  String get scanDocumentImportAction => 'Elegir del dispositivo';

  @override
  String get scanDocumentImportFailed =>
      'No se pudo seleccionar un documento en este dispositivo.';

  @override
  String get removeScannedPageTooltip => 'Quitar página escaneada';

  @override
  String scannedPageLabel(int page) {
    return 'Página $page';
  }

  @override
  String get homeUpdated => 'Inicio actualizado.';

  @override
  String get homeRefreshFailed => 'La actualización del inicio ha fallado.';

  @override
  String get noUploadsYetTitle => 'Todavía no hay cargas';

  @override
  String get noUploadsYetDescription =>
      'Los documentos recientes aparecerán aquí cuando tu servidor haya procesado las cargas.';

  @override
  String get couldNotLoadRecentUploadsTitle =>
      'No se pudieron cargar las cargas recientes';

  @override
  String get couldNotLoadRecentUploadsDescription =>
      'La página de inicio pudo llegar a tu servidor, pero la carga de documentos falló. Desliza para actualizar más tarde.';

  @override
  String get nothingToReviewTitle => 'Nada que revisar';

  @override
  String get nothingToReviewDescription =>
      'Los documentos que están actualmente en tu bandeja de entrada aparecen aquí para revisión manual.';

  @override
  String get verificationQueueTitle => 'Cola de verificación';

  @override
  String get verificationQueueDescription =>
      'Los documentos que están actualmente en tu bandeja de entrada se muestran aquí para revisión manual.';

  @override
  String get couldNotLoadReviewQueueTitle =>
      'No se pudo cargar la cola de revisión';

  @override
  String get couldNotLoadReviewQueueDescription =>
      'La aplicación no puede cargar ahora mismo los documentos de la bandeja de entrada para revisión.';

  @override
  String get drawerMainMenu => 'Menú principal';

  @override
  String get drawerCategories => 'Categorías';

  @override
  String get drawerSavedViews => 'Vistas guardadas';

  @override
  String get drawerRecentlyOpened => 'Abiertos recientemente';

  @override
  String get drawerSettings => 'Ajustes';

  @override
  String get drawerHelpFeedback => 'Ayuda y comentarios';

  @override
  String get drawerStatisticsTitle => 'Estadísticas';

  @override
  String get drawerDocuments => 'Documentos';

  @override
  String get drawerCorrespondents => 'Corresponsales';

  @override
  String get drawerTags => 'Etiquetas';

  @override
  String get drawerDocumentTypes => 'Tipos de documento';

  @override
  String get drawerStatisticsUnavailable =>
      'Las estadísticas no están disponibles ahora mismo.';

  @override
  String get managementOptionsEmpty =>
      'Todavía no hay elementos. Usa la acción de crear para añadir uno.';

  @override
  String get managementSearchHint => 'Buscar tipos';

  @override
  String get noManagementOptionsMatchSearch =>
      'Ninguna entrada coincide con la búsqueda actual.';

  @override
  String get renameCorrespondentAction => 'Renombrar corresponsal';

  @override
  String get renameDocumentTypeAction => 'Renombrar tipo de documento';

  @override
  String get renameTagAction => 'Renombrar etiqueta';

  @override
  String get deleteCorrespondentAction => 'Eliminar corresponsal';

  @override
  String get deleteDocumentAction => 'Eliminar documento';

  @override
  String get deleteDocumentTypeAction => 'Eliminar tipo de documento';

  @override
  String get deleteTagAction => 'Eliminar etiqueta';

  @override
  String deleteCorrespondentConfirmationMessage(Object name) {
    return '¿Eliminar \"$name\"? Esta acción no se puede deshacer.';
  }

  @override
  String deleteDocumentConfirmationMessage(Object name) {
    return '¿Eliminar \"$name\"? Esta acción no se puede deshacer.';
  }

  @override
  String deleteDocumentTypeConfirmationMessage(Object name) {
    return '¿Eliminar \"$name\"? Esta acción no se puede deshacer.';
  }

  @override
  String deleteTagConfirmationMessage(Object name) {
    return '¿Eliminar \"$name\"? Esta acción no se puede deshacer.';
  }

  @override
  String refreshFailedLabel(Object timestamp) {
    return 'Actualización fallida $timestamp';
  }

  @override
  String get refreshingLabel => 'Actualizando...';

  @override
  String get waitingForFirstSyncLabel => 'Esperando la primera sincronización';

  @override
  String refreshingLastUpdatedLabel(Object timestamp) {
    return 'Actualizando... última actualización $timestamp';
  }

  @override
  String get updatedJustNowLabel => 'Actualizado ahora mismo';

  @override
  String updatedMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
      one: '1 min',
    );
    return 'Actualizado hace $_temp0';
  }

  @override
  String updatedAtLabel(Object timestamp) {
    return 'Actualizado $timestamp';
  }

  @override
  String todayAtLabel(Object time) {
    return 'hoy a las $time';
  }

  @override
  String yesterdayAtLabel(Object time) {
    return 'ayer a las $time';
  }

  @override
  String get documentsTitle => 'Documentos';

  @override
  String get refreshDocumentsTooltip => 'Actualizar documentos';

  @override
  String get searchByTitleHint => 'Buscar por título';

  @override
  String get searchTitleAndContentHint => 'Buscar título y contenido';

  @override
  String get clearSearchTooltip => 'Limpiar búsqueda';

  @override
  String get filtersTooltip => 'Filtros';

  @override
  String connectedToServer(Object serverUrl) {
    return 'Conectado a $serverUrl';
  }

  @override
  String get documentsUpdated => 'Documentos actualizados.';

  @override
  String get documentRefreshFailed =>
      'La actualización de documentos ha fallado.';

  @override
  String get filtersTitle => 'Filtros';

  @override
  String get resetAction => 'Restablecer';

  @override
  String get sortByLabel => 'Ordenar por';

  @override
  String get filterTagLabel => 'Etiqueta';

  @override
  String get filterCorrespondentLabel => 'Corresponsal';

  @override
  String get filterDocumentTypeLabel => 'Tipo de documento';

  @override
  String get filterCreatedFromLabel => 'Creado desde';

  @override
  String get filterCreatedToLabel => 'Creado hasta';

  @override
  String get anyOption => 'Cualquiera';

  @override
  String get applyFiltersAction => 'Aplicar filtros';

  @override
  String get sortCreatedNewest => 'Fecha de creación (más recientes primero)';

  @override
  String get sortCreatedOldest => 'Fecha de creación (más antiguos primero)';

  @override
  String get sortAddedNewest =>
      'Fecha de incorporación (más recientes primero)';

  @override
  String get sortAddedOldest => 'Fecha de incorporación (más antiguos primero)';

  @override
  String get sortTitleAz => 'Título (A-Z)';

  @override
  String get sortTitleZa => 'Título (Z-A)';

  @override
  String documentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count documentos',
      one: '1 documento',
    );
    return '$_temp0';
  }

  @override
  String documentsActiveSavedView(Object name) {
    return 'Vista: $name';
  }

  @override
  String get noDocumentsMatchSearch =>
      'Ningún documento coincide con la búsqueda actual.';

  @override
  String get detailsAction => 'Detalles';

  @override
  String get openAction => 'Abrir';

  @override
  String get openingAction => 'Abriendo...';

  @override
  String get previousAction => 'Anterior';

  @override
  String pageIndicator(int page) {
    return 'Página $page';
  }

  @override
  String get nextAction => 'Siguiente';

  @override
  String get couldNotLoadDocuments => 'No se pudieron cargar los documentos.';

  @override
  String get recentlyOpenedTitle => 'Abiertos recientemente';

  @override
  String get clearHistoryTooltip => 'Borrar historial';

  @override
  String get recentlyOpenedEmpty =>
      'Los documentos que abras o inspecciones aparecerán aquí.';

  @override
  String get clearRecentlyOpenedTitle =>
      '¿Borrar documentos abiertos recientemente?';

  @override
  String get clearRecentlyOpenedDescription =>
      'Esto elimina el historial local de documentos que abriste desde el menú.';

  @override
  String get recentlyOpenedCleared =>
      'Se borraron los documentos abiertos recientemente.';

  @override
  String openedAtLabel(Object time) {
    return 'Abierto a las $time';
  }

  @override
  String get helpFeedbackTitle => 'Ayuda y comentarios';

  @override
  String get documentationTitle => 'Documentación';

  @override
  String get documentationDescription =>
      'Abre la documentación de paperless-ngx para configuración, uso y guía de la API.';

  @override
  String get reportIssueTitle => 'Informar de un problema';

  @override
  String get reportIssueDescription =>
      'Abre el rastreador de incidencias para informar de errores o solicitar mejoras.';

  @override
  String get donateTitle => 'Donar';

  @override
  String get donateDescription =>
      'Elige una cantidad y continúa en tu navegador para apoyar el desarrollo.';

  @override
  String get donateDialogTitle => 'Apoyar el desarrollo';

  @override
  String get donateAmountLabel => 'Cantidad';

  @override
  String get donateAmountHint => '5,00';

  @override
  String get donateContinueAction => 'Continuar con la donación';

  @override
  String get donateInvalidAmount => 'Introduce una cantidad mayor que 0.';

  @override
  String get copySupportSummaryTitle => 'Copiar resumen de soporte';

  @override
  String get copySupportSummaryDescription =>
      'Copia la versión de la aplicación y los detalles del servidor al portapapeles antes de enviar comentarios.';

  @override
  String get supportSummaryCopied => 'Resumen de soporte copiado.';

  @override
  String get unknownLabel => 'desconocido';

  @override
  String get documentDetailsTitle => 'Detalles del documento';

  @override
  String get previousDocumentTooltip => 'Documento anterior';

  @override
  String get nextDocumentTooltip => 'Documento siguiente';

  @override
  String get editMetadataAction => 'Editar metadatos';

  @override
  String get openDocumentAction => 'Abrir documento';

  @override
  String get openOriginalAction => 'Abrir original';

  @override
  String get thumbnailPreviewTitle => 'Vista previa en miniatura';

  @override
  String get noThumbnailPreviewAvailable =>
      'No hay vista previa en miniatura disponible.';

  @override
  String authenticatedThumbnailRequest(Object serverUrl) {
    return 'Solicitud autenticada de miniatura para $serverUrl';
  }

  @override
  String get metadataTitle => 'Metadatos';

  @override
  String get fileNameLabel => 'Nombre de archivo';

  @override
  String get mimeTypeLabel => 'Tipo MIME';

  @override
  String get createdLabel => 'Creado';

  @override
  String get addedLabel => 'Añadido';

  @override
  String get pagesLabel => 'Páginas';

  @override
  String get archiveSerialNumberLabel => 'Número de serie de archivo';

  @override
  String get correspondentLabel => 'Corresponsal';

  @override
  String get documentTypeLabel => 'Tipo de documento';

  @override
  String get tagsLabel => 'Etiquetas';

  @override
  String get contentPreviewTitle => 'Vista previa del contenido';

  @override
  String get metadataUpdated => 'Metadatos actualizados.';

  @override
  String get editMetadataTitle => 'Editar metadatos';

  @override
  String get editableFieldsTitle => 'Campos editables';

  @override
  String get titleLabel => 'Título';

  @override
  String get createdDateLabel => 'Fecha de creación';

  @override
  String get createdDateHint => 'AAAA-MM-DD';

  @override
  String get newCorrespondentAction => 'Nuevo corresponsal';

  @override
  String get correspondentNameLabel => 'Nombre del corresponsal';

  @override
  String get chooseCorrespondentHint => 'Elegir un corresponsal';

  @override
  String get noCorrespondentOption => 'Sin corresponsal';

  @override
  String get couldNotLoadCorrespondents =>
      'No se pudieron cargar los corresponsales.';

  @override
  String get selectCorrespondentDialogTitle => 'Seleccionar corresponsal';

  @override
  String get searchCorrespondentsHint => 'Buscar corresponsales';

  @override
  String get noCorrespondentsMatchSearch =>
      'Ningún corresponsal coincide con la búsqueda actual.';

  @override
  String get newDocumentTypeAction => 'Nuevo tipo de documento';

  @override
  String get documentTypeNameLabel => 'Nombre del tipo de documento';

  @override
  String get chooseDocumentTypeHint => 'Elegir un tipo de documento';

  @override
  String get noDocumentTypeOption => 'Sin tipo de documento';

  @override
  String get couldNotLoadDocumentTypes =>
      'No se pudieron cargar los tipos de documento.';

  @override
  String get selectDocumentTypeDialogTitle => 'Seleccionar tipo de documento';

  @override
  String get searchDocumentTypesHint => 'Buscar tipos de documento';

  @override
  String get noDocumentTypesMatchSearch =>
      'Ningún tipo de documento coincide con la búsqueda actual.';

  @override
  String get newTagAction => 'Nueva etiqueta';

  @override
  String get tagNameLabel => 'Nombre de la etiqueta';

  @override
  String get noTagsSelected => 'No hay etiquetas seleccionadas.';

  @override
  String get editTagsAction => 'Editar etiquetas';

  @override
  String get selectTagsDialogTitle => 'Seleccionar etiquetas';

  @override
  String get searchTagsHint => 'Buscar etiquetas';

  @override
  String get selectedTagsSectionTitle => 'Etiquetas seleccionadas';

  @override
  String get availableTagsSectionTitle => 'Todas las etiquetas';

  @override
  String get noTagsMatchSearch =>
      'Ninguna etiqueta coincide con la búsqueda actual.';

  @override
  String createTagConfirmationMessage(Object name) {
    return '¿Crear \"$name\" y añadirla a este documento?';
  }

  @override
  String get enterNameValidation => 'Introduce un nombre.';

  @override
  String get invalidDateValidation => 'Usa una fecha válida como 2026-03-20.';

  @override
  String get correspondentCreated => 'Corresponsal creado.';

  @override
  String get correspondentRenamed => 'Corresponsal renombrado.';

  @override
  String get correspondentDeleted => 'Corresponsal eliminado.';

  @override
  String get documentDeleted => 'Documento eliminado.';

  @override
  String get documentTypeCreated => 'Tipo de documento creado.';

  @override
  String get documentTypeRenamed => 'Tipo de documento renombrado.';

  @override
  String get documentTypeDeleted => 'Tipo de documento eliminado.';

  @override
  String get tagCreated => 'Etiqueta creada.';

  @override
  String get tagRenamed => 'Etiqueta renombrada.';

  @override
  String get tagDeleted => 'Etiqueta eliminada.';

  @override
  String get customFieldsLabel => 'Campos personalizados';

  @override
  String get addCustomFieldAction => 'Añadir campo';

  @override
  String get removeCustomFieldAction => 'Quitar';

  @override
  String get noCustomFieldsAssigned =>
      'No hay campos personalizados asignados.';

  @override
  String get couldNotLoadCustomFields =>
      'No se pudieron cargar los campos personalizados.';

  @override
  String get customFieldNoValueOption => 'Sin valor';

  @override
  String get customFieldUrlHint => 'https://ejemplo.es';

  @override
  String get customFieldDateHint => 'AAAA-MM-DD';

  @override
  String get customFieldIntegerHint => 'Valor entero';

  @override
  String get customFieldFloatHint => 'Valor decimal';

  @override
  String get customFieldMonetaryHint => 'EUR11.10';

  @override
  String get customFieldCurrencyHint => 'EUR';

  @override
  String get customFieldAmountHint => '11.10';

  @override
  String get customFieldDocumentLinkHint =>
      'IDs de documento separados por comas';

  @override
  String get customFieldLongTextHint => 'Texto largo';

  @override
  String get customFieldGenericHint => 'Valor';

  @override
  String get allCustomFieldsAlreadyAdded =>
      'Todos los campos personalizados ya están añadidos.';

  @override
  String get customFieldBooleanError => 'Usa true/false';

  @override
  String get customFieldIntegerError => 'Introduce un valor entero válido';

  @override
  String get customFieldFloatError => 'Introduce un valor decimal válido';

  @override
  String get customFieldAmountError => 'Introduce un importe';

  @override
  String get customFieldCurrencyError => 'Introduce una moneda';

  @override
  String get customFieldMonetaryError => 'Introduce un importe válido';

  @override
  String get customFieldDateError => 'Usa una fecha válida (AAAA-MM-DD)';

  @override
  String get customFieldUrlError => 'Introduce una URL válida';

  @override
  String get customFieldDocumentLinkError =>
      'Usa IDs de documento separados por comas (por ejemplo 3,7)';

  @override
  String get customFieldSelectError => 'Elige uno de los valores disponibles';

  @override
  String get addCustomFieldTitle => 'Añadir campo personalizado';

  @override
  String get searchCustomFieldsHint => 'Buscar campos';

  @override
  String get noCustomFieldsMatchSearch =>
      'Ningún campo personalizado coincide con tu búsqueda.';

  @override
  String customFieldFallbackLabel(int fieldId) {
    return 'Campo #$fieldId';
  }

  @override
  String get customFieldBooleanTrue => 'Sí';

  @override
  String get customFieldBooleanFalse => 'No';

  @override
  String get customFieldTypeString => 'Texto';

  @override
  String get customFieldTypeUrl => 'URL';

  @override
  String get customFieldTypeDate => 'Fecha';

  @override
  String get customFieldTypeBoolean => 'Booleano';

  @override
  String get customFieldTypeInteger => 'Entero';

  @override
  String get customFieldTypeFloat => 'Número';

  @override
  String get customFieldTypeMonetary => 'Monetario';

  @override
  String get customFieldTypeDocumentLink => 'Enlace de documento';

  @override
  String get customFieldTypeSelect => 'Selección';

  @override
  String get customFieldTypeLongText => 'Texto largo';

  @override
  String get couldNotLoadDocumentDetails =>
      'No se pudieron cargar los detalles del documento.';

  @override
  String documentSubtitleUploaded(Object timestamp) {
    return 'Subido $timestamp';
  }

  @override
  String documentSubtitleDated(Object timestamp) {
    return 'Con fecha $timestamp';
  }

  @override
  String documentPages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count páginas',
      one: '1 página',
    );
    return '$_temp0';
  }

  @override
  String documentAsn(int value) {
    return 'ASN $value';
  }

  @override
  String documentFallback(int id) {
    return 'Documento #$id';
  }

  @override
  String get storagePathLabel => 'Ruta de almacenamiento';

  @override
  String get noStoragePathOption => 'Sin ruta de almacenamiento';

  @override
  String get couldNotLoadStoragePaths =>
      'No se pudieron cargar las rutas de almacenamiento.';

  @override
  String get selectStoragePathDialogTitle =>
      'Seleccionar ruta de almacenamiento';

  @override
  String get searchStoragePathsHint => 'Buscar rutas de almacenamiento';

  @override
  String get noStoragePathsMatchSearch =>
      'Ninguna ruta de almacenamiento coincide con la búsqueda actual.';

  @override
  String batchEditTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Edición por lotes ($count elementos)',
      one: 'Edición por lotes (1 elemento)',
    );
    return '$_temp0';
  }

  @override
  String get batchSelectionSummaryTitle => 'Resumen de selección';

  @override
  String batchSelectionSummaryDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'documentos seleccionados',
      one: 'documento seleccionado',
    );
    return 'Los cambios se aplicarán a $count $_temp0. Los campos marcados como \"Sin cambios\" conservan sus valores actuales.';
  }

  @override
  String get batchNoChangeOption => 'Sin cambios';

  @override
  String batchCouldNotLoadField(Object label) {
    return 'No se pudo cargar $label.';
  }

  @override
  String get batchTagsWillBeCleared => 'Las etiquetas se eliminarán.';

  @override
  String get batchSelectTagsAction => 'Seleccionar etiquetas';

  @override
  String get batchTagsUntouchedHint =>
      'Si no se modifican las etiquetas, cada documento conserva las suyas.';

  @override
  String batchDocumentsUpdated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count documentos actualizados.',
      one: '1 documento actualizado.',
    );
    return '$_temp0';
  }

  @override
  String documentsSelected(int count) {
    return '$count seleccionados';
  }

  @override
  String get batchEditTooltip => 'Edición por lotes';

  @override
  String get deleteDocumentsAction => 'Eliminar documentos';

  @override
  String deleteDocumentsConfirmationMessage(int count) {
    return '¿Eliminar $count documentos seleccionados? Esta acción no se puede deshacer.';
  }

  @override
  String documentsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count documentos eliminados.',
      one: '1 documento eliminado.',
    );
    return '$_temp0';
  }
}
