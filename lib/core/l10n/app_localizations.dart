import 'dart:convert';

import 'package:flutter/material.dart';

import '../auth/auth_error_keys.dart';

class AppLocalizations {
  final Locale locale;
  static final Map<String, String> _decodedTextCache = {};

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const supportedLocales = [
    Locale('en'),
    Locale('ar'),
    Locale('nl'),
    Locale('fr'),
    Locale('de'),
  ];

  String get promos => _t(
    "Promos",
    "العروض الترويجية",
    nl: "Promoties",
    fr: "Promotions",
    de: "Werbeaktionen",
  );
  String get promosSubtitle => _t(
    "Review restaurant banners before customers see them.",
    "راجع إعلانات المطاعم قبل ظهورها للعملاء.",
    nl: "Beoordeel restaurantbanners voordat klanten ze zien.",
    fr: "Vérifiez les bannières avant leur publication.",
    de: "Restaurantbanner vor der Veröffentlichung prüfen.",
  );
  String get promoReview => _t(
    "Review promo",
    "مراجعة العرض",
    nl: "Promotie beoordelen",
    fr: "Examiner la promotion",
    de: "Werbung prüfen",
  );
  String get promoPreview => _t(
    "Customer preview",
    "معاينة العميل",
    nl: "Klantvoorbeeld",
    fr: "Aperçu client",
    de: "Kundenvorschau",
  );
  String get promoPriority => _t(
    "Display priority",
    "أولوية العرض",
    nl: "Weergaveprioriteit",
    fr: "Priorité d’affichage",
    de: "Anzeigepriorität",
  );
  String get promoPriorityHelp => _t(
    "Higher numbers appear first within a city. Nearby results prefer distance.",
    "الأرقام الأعلى تظهر أولاً داخل المدينة. النتائج القريبة تُرتب حسب المسافة.",
    nl: "Hogere nummers eerst binnen een stad. Afstand gaat voor bij nabijgelegen resultaten.",
    fr: "Les nombres élevés passent en premier en ville. À proximité, la distance prime.",
    de: "Höhere Zahlen zuerst innerhalb einer Stadt. In der Nähe zählt die Entfernung zuerst.",
  );
  String get promoActivationHelp => _t(
    "Approval does not publish the banner. The seller must activate it.",
    "الموافقة لا تنشر الإعلان. يجب على البائع تفعيله.",
    nl: "Goedkeuring publiceert niet. De verkoper moet activeren.",
    fr: "Le vendeur doit activer la bannière après approbation.",
    de: "Nach der Freigabe muss der Verkäufer das Banner aktivieren.",
  );
  String get promoInactive => _t(
    "Awaiting seller activation / inactive",
    "بانتظار تفعيل البائع / غير نشط",
    nl: "Wacht op activering / inactief",
    fr: "En attente d’activation / inactive",
    de: "Wartet auf Aktivierung / inaktiv",
  );
  String get promoActive => _t(
    "Active · subject to customer location",
    "نشط · حسب موقع العميل",
    nl: "Actief · afhankelijk van klantlocatie",
    fr: "Active · selon la position du client",
    de: "Aktiv · abhängig vom Kundenstandort",
  );
  String get promoReject => _t(
    "Reject promo",
    "رفض العرض",
    nl: "Promotie afwijzen",
    fr: "Refuser la promotion",
    de: "Werbung ablehnen",
  );
  String get promoReason => _t(
    "Reason for rejection",
    "سبب الرفض",
    nl: "Reden voor afwijzing",
    fr: "Motif du refus",
    de: "Ablehnungsgrund",
  );
  String get promoReasonHelp => _t(
    "Explain what the seller should change (up to 2,000 characters).",
    "وضح ما يجب على البائع تعديله (حتى 2000 حرف).",
    nl: "Leg uit wat de verkoper moet aanpassen (max. 2.000 tekens).",
    fr: "Indiquez les modifications nécessaires (2 000 caractères max.).",
    de: "Gewünschte Änderungen erläutern (max. 2.000 Zeichen).",
  );
  String get promoDisable => _t(
    "Disable banner",
    "إيقاف الإعلان",
    nl: "Banner uitschakelen",
    fr: "Désactiver la bannière",
    de: "Banner deaktivieren",
  );
  String get promoDisableHelp => _t(
    "This hides the banner. Its approval remains, so the seller can reactivate it. To require changes, reject it with a reason.",
    "سيُخفى الإعلان مع بقاء الموافقة، ويمكن للبائع إعادة تفعيله. لطلب تعديلات، ارفضه مع توضيح السبب.",
    nl: "Dit verbergt de banner. De verkoper kan opnieuw activeren. Wijs af met een reden om wijzigingen te eisen.",
    fr: "La bannière sera masquée, mais le vendeur pourra la réactiver. Refusez-la pour exiger des modifications.",
    de: "Das Banner wird ausgeblendet. Der Verkäufer kann es wieder aktivieren. Für Änderungen mit Begründung ablehnen.",
  );
  String get promoNoResults => _t(
    "No promos match these filters",
    "لا توجد عروض مطابقة للفلاتر",
    nl: "Geen passende promoties",
    fr: "Aucune promotion correspondante",
    de: "Keine passenden Werbeaktionen",
  );
  String get promoNoResultsHelp => _t(
    "New seller submissions will appear here. Try another status or clear the filters.",
    "ستظهر طلبات البائعين الجديدة هنا. جرّب حالة أخرى أو امسح الفلاتر.",
    nl: "Nieuwe inzendingen verschijnen hier. Wijzig de status of wis filters.",
    fr: "Les nouvelles demandes apparaîtront ici. Modifiez ou effacez les filtres.",
    de: "Neue Einreichungen erscheinen hier. Status ändern oder Filter löschen.",
  );
  String get promoUpdated => _t(
    "Promo updated",
    "تم تحديث العرض",
    nl: "Promotie bijgewerkt",
    fr: "Promotion mise à jour",
    de: "Werbung aktualisiert",
  );
  String get promosLoadError => _t(
    "Could not load promos. Please retry.",
    "تعذر تحميل العروض. أعد المحاولة.",
    nl: "Promoties laden mislukt. Probeer opnieuw.",
    fr: "Chargement impossible. Réessayez.",
    de: "Laden fehlgeschlagen. Erneut versuchen.",
  );
  String get promoImageError => _t(
    "Image unavailable",
    "الصورة غير متاحة",
    nl: "Afbeelding niet beschikbaar",
    fr: "Image indisponible",
    de: "Bild nicht verfügbar",
  );
  String get promoRestaurantId => _t(
    "Restaurant ID (optional)",
    "رقم المطعم (اختياري)",
    nl: "Restaurant-ID (optioneel)",
    fr: "ID restaurant (facultatif)",
    de: "Restaurant-ID (optional)",
  );
  String get promoApplyFilters => _t(
    "Apply filters",
    "تطبيق الفلاتر",
    nl: "Filters toepassen",
    fr: "Appliquer les filtres",
    de: "Filter anwenden",
  );
  String get promoClearFilters => _t(
    "Clear filters",
    "مسح الفلاتر",
    nl: "Filters wissen",
    fr: "Effacer les filtres",
    de: "Filter löschen",
  );
  String get promoSubmitted => _t(
    "Submitted",
    "تاريخ التقديم",
    nl: "Ingediend",
    fr: "Soumise",
    de: "Eingereicht",
  );
  String get promoReviewed => _t(
    "Reviewed",
    "تاريخ المراجعة",
    nl: "Beoordeeld",
    fr: "Examinée",
    de: "Geprüft",
  );
  String get promoInvalidNumber => _t(
    "Enter a valid whole number",
    "أدخل رقماً صحيحاً",
    nl: "Voer een geheel getal in",
    fr: "Saisissez un entier valide",
    de: "Gültige ganze Zahl eingeben",
  );
  String get promoActionError => _t(
    "Could not update the promo. Please retry.",
    "تعذر تحديث العرض. أعد المحاولة.",
    nl: "Bijwerken mislukt. Probeer opnieuw.",
    fr: "Mise à jour impossible. Réessayez.",
    de: "Aktualisierung fehlgeschlagen. Erneut versuchen.",
  );

  String get promoWorkspace => _t(
    "Restaurant promotions",
    "عروض المطاعم",
    nl: "Restaurantpromoties",
    fr: "Promotions des restaurants",
    de: "Restaurantwerbung",
  );
  String get promoWorkspaceHelp => _t(
    "A better spotlight for every restaurant. Review, organise and manage food banners.",
    "مساحة مميزة لكل مطعم. راجع إعلانات الطعام ونظّم ظهورها.",
    nl: "Geef restaurants meer aandacht. Beoordeel en beheer banners.",
    fr: "Mettez les restaurants en avant. Examinez et gérez les bannières.",
    de: "Restaurants ins Rampenlicht rücken. Banner prüfen und verwalten.",
  );
  String get promoDiscovery => _t(
    "FOOD DISCOVERY",
    "اكتشاف المطاعم",
    nl: "ETEN ONTDEKKEN",
    fr: "DÉCOUVERTE CULINAIRE",
    de: "ESSEN ENTDECKEN",
  );
  String get promoNeedsReview => _t(
    "Needs review",
    "بانتظار المراجعة",
    nl: "Te beoordelen",
    fr: "À examiner",
    de: "Zu prüfen",
  );
  String get promoNeedsReviewHelp => _t(
    "New and resubmitted banners",
    "إعلانات جديدة أو معاد تقديمها",
    nl: "Nieuwe en opnieuw ingediende banners",
    fr: "Bannières nouvelles ou renvoyées",
    de: "Neue und erneut eingereichte Banner",
  );
  String get promoLive => _t(
    "Active banners",
    "إعلانات نشطة",
    nl: "Actieve banners",
    fr: "Bannières actives",
    de: "Aktive Banner",
  );
  String get promoLiveHelp => _t(
    "Eligible for customer discovery",
    "مؤهلة للظهور حسب موقع العميل",
    nl: "Beschikbaar voor ontdekking",
    fr: "Visibles selon la zone du client",
    de: "Je nach Kundenstandort sichtbar",
  );
  String get promoReady => _t(
    "Approved, inactive",
    "معتمد وغير نشط",
    nl: "Goedgekeurd, inactief",
    fr: "Approuvées, inactives",
    de: "Freigegeben, inaktiv",
  );
  String get promoReadyHelp => _t(
    "Seller activation required",
    "تحتاج إلى تفعيل البائع",
    nl: "Activering door verkoper vereist",
    fr: "Activation du vendeur requise",
    de: "Aktivierung durch Verkäufer nötig",
  );
  String get promoRejectedHelp => _t(
    "Changes requested from the seller",
    "بانتظار تعديلات البائع",
    nl: "Wijzigingen gevraagd",
    fr: "Modifications demandées",
    de: "Änderungen angefordert",
  );
  String get promoFilters =>
      _t("Filters", "الفلاتر", nl: "Filters", fr: "Filtres", de: "Filter");
  String get promoFilterHelp => _t(
    "Choose a country, city or restaurant. Queue counts follow this scope.",
    "اختر دولة أو مدينة أو مطعماً. الأعداد تتبع هذه الفلاتر.",
    nl: "Kies een land, stad of restaurant. Aantallen volgen deze selectie.",
    fr: "Choisissez un pays, une ville ou un restaurant. Les compteurs suivent ces filtres.",
    de: "Land, Stadt oder Restaurant wählen. Die Zähler folgen diesen Filtern.",
  );
  String get promoFindRestaurant => _t(
    "Find a restaurant",
    "ابحث عن مطعم",
    nl: "Restaurant zoeken",
    fr: "Rechercher un restaurant",
    de: "Restaurant suchen",
  );
  String get promoSearchRestaurant => _t(
    "Search by restaurant name",
    "ابحث باسم المطعم",
    nl: "Zoek op restaurantnaam",
    fr: "Rechercher par nom",
    de: "Nach Restaurantname suchen",
  );
  String get promoSearchAction =>
      _t("Search", "بحث", nl: "Zoeken", fr: "Rechercher", de: "Suchen");
  String get promoNoRestaurants => _t(
    "No matching restaurants",
    "لا توجد مطاعم مطابقة",
    nl: "Geen passende restaurants",
    fr: "Aucun restaurant correspondant",
    de: "Keine passenden Restaurants",
  );
  String get promoAllRestaurants => _t(
    "All restaurants",
    "جميع المطاعم",
    nl: "Alle restaurants",
    fr: "Tous les restaurants",
    de: "Alle Restaurants",
  );
  String get promoQueue => _t(
    "Banner library",
    "مكتبة الإعلانات",
    nl: "Bannerbibliotheek",
    fr: "Bibliothèque de bannières",
    de: "Bannerübersicht",
  );
  String get promoViewDetails => _t(
    "View details",
    "عرض التفاصيل",
    nl: "Details bekijken",
    fr: "Voir les détails",
    de: "Details anzeigen",
  );
  String get promoReviewNext => _t(
    "Review next",
    "مراجعة التالي",
    nl: "Volgende beoordelen",
    fr: "Examiner la suivante",
    de: "Nächstes prüfen",
  );
  String get promoContinue => _t(
    "Continue to the next pending banner",
    "متابعة إلى الإعلان التالي بانتظار المراجعة",
    nl: "Doorgaan naar de volgende banner",
    fr: "Passer à la prochaine bannière en attente",
    de: "Mit dem nächsten wartenden Banner fortfahren",
  );
  String get promoVisibility => _t(
    "Customer visibility",
    "الظهور للعملاء",
    nl: "Zichtbaarheid voor klanten",
    fr: "Visibilité client",
    de: "Kundensichtbarkeit",
  );
  String get promoHidden => _t(
    "Hidden from customers",
    "مخفي عن العملاء",
    nl: "Verborgen voor klanten",
    fr: "Masquée aux clients",
    de: "Für Kunden ausgeblendet",
  );
  String get promoPendingHelp => _t(
    "Review the image and message, then approve it or tell the seller what needs changing.",
    "راجع الصورة والنص، ثم وافق أو وضّح للبائع التعديلات المطلوبة.",
    nl: "Controleer beeld en tekst. Keur goed of vraag om wijzigingen.",
    fr: "Vérifiez l’image et le texte, puis approuvez ou demandez des modifications.",
    de: "Bild und Text prüfen. Freigeben oder Änderungen anfordern.",
  );
  String get promoActiveHelp => _t(
    "Eligible to appear when the restaurant is active and within the customer’s city or a 10 km radius.",
    "هذا الإعلان معتمد ونشط. يظهر ضمن مدينة المطعم أو نطاق 10 كم.",
    nl: "Deze banner is actief. Klanten vinden hem in de stad of binnen 10 km.",
    fr: "Cette bannière est active dans la ville ou dans un rayon de 10 km.",
    de: "Dieses Banner ist in der Stadt oder im Umkreis von 10 km aktiv.",
  );
  String get promoInactiveHelp => _t(
    "This banner is approved but hidden. Activation is currently handled by the seller; admin activation is not available yet.",
    "الإعلان معتمد لكنه مخفي. التفعيل حالياً من طرف البائع، والتفعيل من الإدارة غير متاح بعد.",
    nl: "Deze banner is goedgekeurd maar verborgen. De verkoper kan activeren; activeren door de beheerder wordt nog niet ondersteund.",
    fr: "Cette bannière est approuvée mais masquée. Le vendeur peut l’activer ; l’activation administrateur n’est pas encore disponible.",
    de: "Dieses Banner ist freigegeben, aber ausgeblendet. Der Verkäufer kann es aktivieren; Admin-Aktivierung wird noch nicht unterstützt.",
  );
  String get promoRejectedHint => _t(
    "The seller can edit and resubmit this banner. You can also approve it again after review.",
    "يمكن للبائع تعديل الإعلان وإعادة تقديمه. ويمكنك الموافقة عليه بعد مراجعته.",
    nl: "De verkoper kan aanpassen en opnieuw indienen. U kunt na controle ook goedkeuren.",
    fr: "Le vendeur peut modifier et renvoyer la bannière. Vous pouvez aussi l’approuver après examen.",
    de: "Der Verkäufer kann bearbeiten und erneut einreichen. Eine erneute Freigabe ist nach Prüfung möglich.",
  );
  String get promoDetails => _t(
    "Submission details",
    "تفاصيل الطلب",
    nl: "Inzendingsdetails",
    fr: "Détails de la demande",
    de: "Einreichungsdetails",
  );
  String get promoBannerContent => _t(
    "Banner content",
    "محتوى الإعلان",
    nl: "Bannerinhoud",
    fr: "Contenu de la bannière",
    de: "Bannerinhalt",
  );
  String get promoPriorityNormal =>
      _t("Normal", "عادي", nl: "Normaal", fr: "Normale", de: "Normal");
  String get promoPriorityFeatured => _t(
    "Featured",
    "مميز",
    nl: "Uitgelicht",
    fr: "Mise en avant",
    de: "Hervorgehoben",
  );
  String get promoPriorityTop => _t(
    "High priority",
    "أولوية عالية",
    nl: "Hoge prioriteit",
    fr: "Priorité haute",
    de: "Hohe Priorität",
  );
  String get promoApproveTitle => _t(
    "Approve this banner",
    "الموافقة على الإعلان",
    nl: "Deze banner goedkeuren",
    fr: "Approuver cette bannière",
    de: "Dieses Banner freigeben",
  );
  String get promoRejectTitle => _t(
    "Request changes",
    "طلب تعديلات",
    nl: "Wijzigingen vragen",
    fr: "Demander des modifications",
    de: "Änderungen anfordern",
  );
  String get promoDisableTitle => _t(
    "Hide this banner",
    "إخفاء الإعلان",
    nl: "Deze banner verbergen",
    fr: "Masquer cette bannière",
    de: "Dieses Banner ausblenden",
  );
  String get promoImageOpen => _t(
    "Inspect full image",
    "فحص الصورة الكاملة",
    nl: "Volledige afbeelding bekijken",
    fr: "Examiner l’image complète",
    de: "Vollständiges Bild prüfen",
  );
  String get promoImageFit => _t(
    "Preview crop",
    "قصّ المعاينة",
    nl: "Voorbeelduitsnede",
    fr: "Recadrage aperçu",
    de: "Vorschauzuschnitt",
  );
  String get promoCountError => _t(
    "Counts unavailable",
    "الأعداد غير متاحة",
    nl: "Aantallen niet beschikbaar",
    fr: "Compteurs indisponibles",
    de: "Zähler nicht verfügbar",
  );
  String get promoClearScope => _t(
    "Reset scope",
    "إعادة تعيين النطاق",
    nl: "Selectie herstellen",
    fr: "Réinitialiser les filtres",
    de: "Filter zurücksetzen",
  );
  String get promoNoQueueHelp => _t(
    "There are no banners in this queue for the selected area. Try All or adjust your filters.",
    "لا توجد إعلانات في هذه القائمة ضمن النطاق المختار. جرّب الكل أو عدّل الفلاتر.",
    nl: "Geen banners in deze selectie. Kies Alles of pas de filters aan.",
    fr: "Aucune bannière ici. Essayez Tout ou modifiez vos filtres.",
    de: "Keine Banner in dieser Auswahl. Alle wählen oder Filter anpassen.",
  );
  String get promoAllBanners => _t(
    "All banners",
    "كل الإعلانات",
    nl: "Alle banners",
    fr: "Toutes les bannières",
    de: "Alle Banner",
  );
  String get promoUnknownDate => _t(
    "Not recorded",
    "غير مسجل",
    nl: "Niet vastgelegd",
    fr: "Non renseignée",
    de: "Nicht erfasst",
  );
  String get promoRestaurantActive => _t(
    "Active banners at this restaurant",
    "إعلانات نشطة لهذا المطعم",
    nl: "Actieve banners bij dit restaurant",
    fr: "Bannières actives de ce restaurant",
    de: "Aktive Banner dieses Restaurants",
  );
  String get promoDecision => _t(
    "Review decision",
    "قرار المراجعة",
    nl: "Beoordeling",
    fr: "Décision",
    de: "Prüfentscheidung",
  );
  String get promoRefreshHint => _t(
    "Refresh banners and queue counts",
    "تحديث الإعلانات وأعداد القوائم",
    nl: "Banners en aantallen vernieuwen",
    fr: "Actualiser les bannières et compteurs",
    de: "Banner und Zähler aktualisieren",
  );
  String get release1013Change1 => _t(
    "Added General Market and Restaurant store-type controls, minimum order settings, and server-side store-type and fulfillment filters on Restaurants and Orders.",
    "إضافة خيارات نوع المتجر (متجر عام ومطعم) وإعدادات الحد الأدنى للطلب وفلاتر نوع المتجر ونوع التنفيذ على المتاجر والطلبات.",
    nl: "Winkeltype-opties voor Algemene Markt en Restaurant, minimumbestelbedragen en filters op winkeltype en uitvoering voor Winkels en Bestellingen toegevoegd.",
    fr: "Ajout des options de type de boutique (marché général et restaurant), du montant minimum et des filtres serveur sur les boutiques et commandes.",
    de: "Geschäftstyp-Steuerung (Allgemeiner Markt und Restaurant), Mindestbestellwerte sowie Filter für Geschäftstyp und Abwicklung bei Geschäften und Bestellungen hinzugefügt.",
  );
  String get release1013Change2 => _t(
    "Added the Monthly Store PDF Exports workspace with a searchable store picker, manual batch generation, and signed PDF download and link refresh.",
    "إضافة مساحة تصدير تقارير PDF الشهرية للمتاجر مع أداة بحث لاختيار المتجر والإنشاء اليدوي وتنزيل ملفات PDF الموقعة وتحديث روابطها.",
    nl: "Maandelijkse PDF-exportweergave toegevoegd met zoekbare winkelkiezer, handmatige generatie en vernieuwbare ondertekende PDF-downloads.",
    fr: "Ajout des exports PDF mensuels avec sélecteur de boutique, génération manuelle, téléchargement signé et actualisation du lien.",
    de: "Bereich für monatliche Store-PDF-Exporte mit durchsuchbarer Geschäftsauswahl, manueller Generierung und signierten PDF-Downloads ergänzt.",
  );
  String get release1013Change3 => _t(
    "Added the Digital Gift Cards console to list, issue with one-time code reveal, adjust balances with ledger audit entries, and void cards.",
    "إضافة لوحة بطاقات الهدايا الرقمية لعرض البطاقات وإصدارها مع إظهار الرمز لمرة واحدة وتعديل الأرصدة بسجل تدقيق وإلغاء البطاقات.",
    nl: "Beheerconsole voor digitale cadeaukaarten toegevoegd voor overzicht, eenmalige codeweergave bij uitgifte, saldo-aanpassingen en intrekken.",
    fr: "Ajout de la console des cartes cadeaux numériques pour lister, émettre avec code unique, ajuster les soldes avec journal et annuler des cartes.",
    de: "Konsole für digitale Geschenkkarten hinzugefügt: Karten auflisten, einmalige Code-Anzeige bei Ausgabe, Saldoanpassung mit Verlauf und Stornierung.",
  );
  String get release1013Change4 => _t(
    "Updated order details with pickup vs. delivery badges, Wallet/Gift Card + Cash split breakdown, inline attachment previews, and Seller change-request and cash-override audit history.",
    "تحديث تفاصيل الطلبات بشارات الاستلام مقابل التوصيل وتفاصيل الدفع بالمحفظة/بطاقة الهدية والنقد ومعاينة المرفقات وسجل تعديلات البائع وتجاوزات النقد.",
    nl: "Besteldetails uitgebreid met afhaal- en bezorgbadges, Wallet/cadeaukaart- en contantsplitsing, bijlagevoorbeelden en volledige wijzigings- en kasbeheeraudit.",
    fr: "Détails de commande enrichis : badges retrait/livraison, répartition portefeuille/carte cadeau + espèces, aperçu des pièces jointes et historique des modifications.",
    de: "Bestelldetails erweitert: Abhol-/Liefer-Badges, Wallet-/Geschenkkarten- und Bar-Aufteilung, Anhangsvorschau sowie Verlauf aller Bestelländerungen und Bar-Überschreibungen.",
  );
  String get release1013Change5 => _t(
    "Added deep-linked Admin notifications for support tickets, orders, driver and restaurant approvals/profiles, and promotions, plus missing owner and driver email warnings.",
    "إضافة توجيه مباشر لإشعارات المشرف لتذاكر الدعم والطلبات وطلبات وملفات السائقين والمتاجر والعروض، مع تنبيهات نقص البريد الإلكتروني للمالك أو السائق.",
    nl: "Diepe navigatielinks toegevoegd voor ondersteunings-, bestel-, chauffeurs-, winkel- en promotiemeldingen, plus waarschuwingen bij ontbrekend e-mailadres.",
    fr: "Liens directs ajoutés pour les notifications de support, commandes, livreurs, boutiques et promotions, ainsi que les alertes d’e-mail manquant.",
    de: "Direktweiterleitung für Support-, Bestell-, Fahrer-, Restaurant- und Aktionsbenachrichtigungen sowie Warnungen bei fehlenden Inhaber- oder Fahrer-E-Mails hinzugefügt.",
  );
  String get release1013Change6 => _t(
    "Completed localization parity across English, Arabic RTL, Dutch, French, and German.",
    "استكمال تطابق الترجمة الكامل عبر اللغات الإنجليزية والعربية (من اليمين لليسار) والهولندية والفرنسية والألمانية.",
    nl: "Volledige vertaalpariteit afgerond in het Engels, Arabisch (RTL), Nederlands, Frans en Duits.",
    fr: "Parité de traduction complète en anglais, arabe (RTL), néerlandais, français et allemand.",
    de: "Vollständige Übersetzungsparität für Englisch, Arabisch (RTL), Niederländisch, Französisch und Deutsch abgeschlossen.",
  );
  String get release1012Change1 => _t(
    "Added restaurant promotions under Profile with clear review and visibility queues.",
    "إضافة عروض المطاعم في الملف الشخصي مع قوائم واضحة للمراجعة والظهور.",
    nl: "Restaurantpromoties toegevoegd aan Profiel met duidelijke beoordelings- en zichtbaarheidswachtrijen.",
    fr: "Promotions des restaurants dans Profil, avec files de révision et de visibilité.",
    de: "Restaurantwerbung im Profil mit klaren Prüf- und Sichtbarkeitslisten.",
  );
  String get release1012Change2 => _t(
    "Added country, city and restaurant-name filters with scoped counts and pagination.",
    "إضافة فلاتر الدولة والمدينة واسم المطعم مع أعداد دقيقة وتقسيم الصفحات.",
    nl: "Land-, stad- en restaurantnaamfilters met passende aantallen en paginering.",
    fr: "Filtres par pays, ville et nom de restaurant, compteurs et pagination.",
    de: "Filter nach Land, Stadt und Restaurantname mit Zählern und Seitennavigation.",
  );
  String get release1012Change3 => _t(
    "Review banner images, approve with priority, request changes, hide banners and continue to the next review.",
    "مراجعة صور الإعلانات والموافقة مع الأولوية وطلب التعديلات وإخفاء الإعلانات ومتابعة مراجعة التالي.",
    nl: "Bannerbeelden beoordelen, prioriteit instellen, wijzigingen vragen, banners verbergen en doorgaan naar de volgende.",
    fr: "Examinez les images, approuvez avec priorité, demandez des modifications et masquez les bannières.",
    de: "Bannerbilder prüfen, mit Priorität freigeben, Änderungen anfordern und Banner ausblenden.",
  );
  String get release1012Change4 => _t(
    "Added customer service visibility controls for Food, Taxi and Shipping under Profile.",
    "إضافة أدوات التحكم بظهور الطعام والتاكسي والشحن للعملاء ضمن الملف الشخصي.",
    nl: "Zichtbaarheid van eten, taxi en verzending beheren via Profiel.",
    fr: "Contrôles de visibilité des services repas, taxi et livraison dans Profil.",
    de: "Kundensichtbarkeit für Essen, Taxi und Versand im Profil verwalten.",
  );
  String get release1012Change5 => _t(
    "Improved desktop and mobile review layouts, dark mode, Arabic RTL and error recovery.",
    "تحسين تجربة المراجعة على الكمبيوتر والهاتف والوضع الداكن والعربية من اليمين لليسار والتعامل مع الأخطاء.",
    nl: "Verbeterde desktop- en mobiele beoordeling, donkere modus, Arabische RTL en foutherstel.",
    fr: "Amélioration des vues ordinateur et mobile, du mode sombre, de l’arabe RTL et de la gestion des erreurs.",
    de: "Verbesserte Desktop- und Mobilansichten, Dunkelmodus, arabisches RTL und Fehlerbehandlung.",
  );
  bool get isArabic => locale.languageCode == 'ar';

  static const errorPhoneAlreadyRegisteredKey =
      AuthErrorKeys.phoneAlreadyRegistered;

  String _t(String en, String ar, {String? nl, String? fr, String? de}) {
    final value = switch (locale.languageCode) {
      'ar' => ar,
      'nl' => nl ?? en,
      'fr' => fr ?? en,
      'de' => de ?? en,
      _ => en,
    };

    return _repairMojibake(value);
  }

  String resolveError(String value) {
    final repaired = _repairMojibake(value);
    final normalized = repaired.trim().toLowerCase();
    if (normalized.contains('no active account') ||
        normalized.contains('unable to log in') ||
        normalized.contains('invalid phone or password') ||
        normalized.contains('incorrect password')) {
      return errorAuthInvalidCredentials;
    }
    if (normalized == 'connection error. please try again.') {
      return connectionError;
    }
    return switch (repaired) {
      errorPhoneAlreadyRegisteredKey => errorAuthPhoneAlreadyRegistered,
      _ => repaired,
    };
  }

  String resolvePricingError(String value) {
    final repaired = _repairMojibake(value).trim();
    final normalized = repaired.toLowerCase();

    if (normalized.startsWith('non_field_errors:') ||
        normalized.startsWith('__all__:')) {
      final separator = repaired.indexOf(':');
      if (separator >= 0 && separator + 1 < repaired.length) {
        return resolvePricingError(repaired.substring(separator + 1).trim());
      }
    }

    if (normalized.contains('version') &&
        (normalized.contains('already') ||
            normalized.contains('duplicate') ||
            normalized.contains('exist'))) {
      return pricingDuplicateVersion;
    }
    if ((normalized.contains('open-ended') ||
            normalized.contains('open ended')) &&
        normalized.contains('active')) {
      return pricingActiveOpenEndedConflict;
    }
    if (normalized.contains('already exists') && normalized.contains('polic')) {
      return pricingDuplicatePolicy;
    }

    return switch (repaired) {
      'pricing_connection_error' => connectionError,
      'Connection error. Please try again.' => connectionError,
      'pricing_failed_to_load_countries' => failedToLoadCountries,
      'Failed to load countries.' => failedToLoadCountries,
      'pricing_failed_to_load_cities' => failedToLoadCities,
      'Failed to load cities.' => failedToLoadCities,
      _ => repaired,
    };
  }

  String resolvePricingFieldError(String field, String fallback) {
    if (field == 'non_field_errors' || field == '__all__') {
      return resolvePricingError(fallback);
    }
    final translatedFallback = resolvePricingError(fallback);
    if (translatedFallback != fallback) return translatedFallback;

    return switch (field) {
      'name' => pricingNameRequired,
      'scope' => pricingInvalidScope,
      'country' => pricingCountryRequired,
      'city' => pricingCityRequired,
      'order_type' => pricingInvalidOrderType,
      'vehicle_type' => pricingInvalidVehicleType,
      'base_amount' ||
      'base_distance' ||
      'per_km_rate' ||
      'weight_multiplier' ||
      'driver_base_amount' ||
      'driver_base_distance' ||
      'driver_price_per_km' => pricingNonNegativeNumber,
      'average_speed_kmh' => pricingPositiveSpeed,
      'currency' => pricingCurrencyThreeLetters,
      'version' => pricingVersionNonnegative,
      'effective_from' => pricingEffectiveFromRequired,
      'effective_to' => pricingEffectiveToLater,
      _ => translatedFallback,
    };
  }

  String get errorAuthPhoneAlreadyRegistered => _t(
    'This number is already registered.',
    'هذا الرقم مسجل بالفعل.',
    nl: 'Dit nummer is al geregistreerd.',
    fr: 'Ce numéro est déjà enregistré.',
    de: 'Diese Nummer ist bereits registriert.',
  );

  String get errorAuthInvalidCredentials => _t(
    'Incorrect phone number or password.',
    'رقم الهاتف أو كلمة المرور غير صحيحة.',
    nl: 'Onjuist telefoonnummer of wachtwoord.',
    fr: 'Numéro de téléphone ou mot de passe incorrect.',
    de: 'Telefonnummer oder Passwort ist falsch.',
  );

  static String _repairMojibake(String value) {
    return _decodedTextCache.putIfAbsent(value, () {
      final repaired = _repairWholeValue(value);
      return _repairEncodableSegments(repaired);
    });
  }

  static String _repairWholeValue(String value) {
    var current = value;

    for (var i = 0; i < 5; i++) {
      final repaired = _decodeWindows1252Utf8(current);
      if (repaired == null || repaired == current) {
        break;
      }
      current = repaired;
    }

    return current;
  }

  static String _repairEncodableSegments(String value) {
    final buffer = StringBuffer();
    final segment = StringBuffer();

    void flushSegment() {
      if (segment.length == 0) {
        return;
      }

      buffer.write(_repairWholeValue(segment.toString()));
      segment.clear();
    }

    for (final rune in value.runes) {
      if (_canEncodeWindows1252Rune(rune)) {
        segment.writeCharCode(rune);
      } else {
        flushSegment();
        buffer.writeCharCode(rune);
      }
    }

    flushSegment();
    return buffer.toString();
  }

  static String? _decodeWindows1252Utf8(String value) {
    try {
      final bytes = _encodeWindows1252(value);
      return utf8.decode(bytes);
    } on FormatException {
      return null;
    } on UnsupportedError {
      return null;
    }
  }

  static List<int> _encodeWindows1252(String value) {
    return value.runes
        .map((rune) {
          if (rune <= 0xff) {
            return rune;
          }

          final byte = _windows1252ReverseMap[rune];
          if (byte != null) {
            return byte;
          }

          throw UnsupportedError(
            'Character not representable in windows-1252: U+${rune.toRadixString(16).padLeft(4, '0')}',
          );
        })
        .toList(growable: false);
  }

  static bool _canEncodeWindows1252Rune(int rune) {
    return rune <= 0xff || _windows1252ReverseMap.containsKey(rune);
  }

  static const Map<int, int> _windows1252ReverseMap = {
    0x20ac: 0x80,
    0x201a: 0x82,
    0x0192: 0x83,
    0x201e: 0x84,
    0x2026: 0x85,
    0x2020: 0x86,
    0x2021: 0x87,
    0x02c6: 0x88,
    0x2030: 0x89,
    0x0160: 0x8a,
    0x2039: 0x8b,
    0x0152: 0x8c,
    0x017d: 0x8e,
    0x2018: 0x91,
    0x2019: 0x92,
    0x201c: 0x93,
    0x201d: 0x94,
    0x2022: 0x95,
    0x2013: 0x96,
    0x2014: 0x97,
    0x02dc: 0x98,
    0x2122: 0x99,
    0x0161: 0x9a,
    0x203a: 0x9b,
    0x0153: 0x9c,
    0x017e: 0x9e,
    0x0178: 0x9f,
  };

  // ─── Navigation ───────────────────────────────────────────────
  String get overview => _t(
    'Overview',
    'نظرة عامة',
    nl: 'Overzicht',
    fr: 'Aperçu',
    de: 'Übersicht',
  );
  String get approvals => _t(
    'Approvals',
    'الموافقات',
    nl: 'Goedkeuringen',
    fr: 'Approbations',
    de: 'Genehmigungen',
  );
  String get drivers => _t(
    'Drivers',
    'السائقون',
    nl: 'Chauffeurs',
    fr: 'Chauffeurs',
    de: 'Fahrer',
  );
  String get driversAndRestaurantsNav => _t(
    'Partners',
    'الشركاء',
    nl: 'Partners',
    fr: 'Partenaires',
    de: 'Partner',
  );
  String get driversAndRestaurantsTitle => _t(
    'Drivers & Restaurants',
    'السائقون والمطاعم',
    nl: 'Chauffeurs & restaurants',
    fr: 'Chauffeurs et restaurants',
    de: 'Fahrer und Restaurants',
  );
  String get managementTitle => _t(
    'Management',
    'الإدارة',
    nl: 'Beheer',
    fr: 'Gestion',
    de: 'Verwaltung',
  );
  String managementSubtitle(int drivers, int restaurants) => _t(
    '$drivers drivers and $restaurants restaurants',
    '$drivers سائق و $restaurants مطعم',
    nl: '$drivers chauffeurs en $restaurants restaurants',
    fr: '$drivers chauffeurs et $restaurants restaurants',
    de: '$drivers Fahrer und $restaurants Restaurants',
  );
  String get addUserTitle => _t(
    'Add user',
    'إضافة مستخدم',
    nl: 'Gebruiker toevoegen',
    fr: 'Ajouter un utilisateur',
    de: 'Benutzer hinzufügen',
  );
  String get addUserAction => addUserTitle;
  String get addUserSubtitle => _t(
    'Create a driver or restaurant login account.',
    'أنشئ حساب دخول لسائق أو مطعم.',
    nl: 'Maak een inlogaccount voor een chauffeur of restaurant.',
    fr: 'Créez un compte de connexion chauffeur ou restaurant.',
    de: 'Erstellen Sie ein Anmeldekonto für einen Fahrer oder ein Restaurant.',
  );
  String get chooseAccountType => _t(
    'Choose account type',
    'اختر نوع الحساب',
    nl: 'Kies het accounttype',
    fr: 'Choisir le type de compte',
    de: 'Kontotyp auswählen',
  );
  String get chooseAccountTypeDescription => _t(
    'Select how this user will access TaybGo.',
    'حدد كيفية استخدام هذا المستخدم لتطبيق TaybGo.',
    nl: 'Selecteer hoe deze gebruiker TaybGo gebruikt.',
    fr: 'Sélectionnez comment cet utilisateur accédera à TaybGo.',
    de: 'Wählen Sie aus, wie dieser Benutzer auf TaybGo zugreift.',
  );
  String get driverAccount =>
      _t('Driver', 'سائق', nl: 'Chauffeur', fr: 'Chauffeur', de: 'Fahrer');
  String get driverAccountDescription => _t(
    'Creates the login used to set up a driver profile.',
    'ينشئ حساب الدخول المستخدم لإعداد ملف السائق.',
    nl: 'Maakt de login waarmee een chauffeursprofiel wordt ingesteld.',
    fr: 'Crée le compte utilisé pour configurer un profil chauffeur.',
    de: 'Erstellt das Konto zum Einrichten eines Fahrerprofils.',
  );
  String get restaurantAccount => _t(
    'Restaurant',
    'مطعم',
    nl: 'Restaurant',
    fr: 'Restaurant',
    de: 'Restaurant',
  );
  String get restaurantAccountDescription => _t(
    'Creates the seller login used to set up a restaurant.',
    'ينشئ حساب البائع المستخدم لإعداد المطعم.',
    nl: 'Maakt de verkoperslogin waarmee een restaurant wordt ingesteld.',
    fr: 'Crée le compte vendeur utilisé pour configurer un restaurant.',
    de: 'Erstellt das Verkäuferkonto zum Einrichten eines Restaurants.',
  );
  String get accountOnlyNoticeTitle => _t(
    'Account only',
    'الحساب فقط',
    nl: 'Alleen account',
    fr: 'Compte uniquement',
    de: 'Nur Konto',
  );
  String get accountOnlyNotice => _t(
    'This creates login access and the selected role only. It does not create a driver or restaurant profile.',
    'ينشئ هذا الإجراء بيانات الدخول والدور المحدد فقط، ولا ينشئ ملف سائق أو مطعم.',
    nl: 'Dit maakt alleen inlogtoegang en de gekozen rol aan. Er wordt geen chauffeurs- of restaurantprofiel aangemaakt.',
    fr: 'Cela crée uniquement l’accès et le rôle sélectionné. Aucun profil chauffeur ou restaurant n’est créé.',
    de: 'Dadurch werden nur der Zugang und die ausgewählte Rolle erstellt. Es wird kein Fahrer- oder Restaurantprofil angelegt.',
  );
  String get userDetails => _t(
    'User details',
    'بيانات المستخدم',
    nl: 'Gebruikersgegevens',
    fr: 'Informations utilisateur',
    de: 'Benutzerdaten',
  );
  String get userDetailsDescription => _t(
    'Enter the details the user will use to sign in.',
    'أدخل البيانات التي سيستخدمها المستخدم لتسجيل الدخول.',
    nl: 'Voer de gegevens in waarmee de gebruiker inlogt.',
    fr: 'Saisissez les informations que l’utilisateur utilisera pour se connecter.',
    de: 'Geben Sie die Daten ein, mit denen sich der Benutzer anmeldet.',
  );
  String get password => _t(
    'Password',
    'كلمة المرور',
    nl: 'Wachtwoord',
    fr: 'Mot de passe',
    de: 'Passwort',
  );
  String get passwordHelp => _t(
    'Use at least 8 characters. A stronger password may be required by the server.',
    'استخدم 8 أحرف على الأقل. قد يطلب الخادم كلمة مرور أقوى.',
    nl: 'Gebruik minimaal 8 tekens. De server kan een sterker wachtwoord vereisen.',
    fr: 'Utilisez au moins 8 caractères. Le serveur peut exiger un mot de passe plus fort.',
    de: 'Verwenden Sie mindestens 8 Zeichen. Der Server kann ein stärkeres Passwort verlangen.',
  );
  String get generatePassword => _t(
    'Generate password',
    'إنشاء كلمة مرور',
    nl: 'Wachtwoord genereren',
    fr: 'Générer un mot de passe',
    de: 'Passwort generieren',
  );
  String get copyPassword => _t(
    'Copy password',
    'نسخ كلمة المرور',
    nl: 'Wachtwoord kopiëren',
    fr: 'Copier le mot de passe',
    de: 'Passwort kopieren',
  );
  String get passwordCopied => _t(
    'Password copied.',
    'تم نسخ كلمة المرور.',
    nl: 'Wachtwoord gekopieerd.',
    fr: 'Mot de passe copié.',
    de: 'Passwort kopiert.',
  );
  String get passwordTooShort => _t(
    'Password must contain at least 8 characters.',
    'يجب أن تتكون كلمة المرور من 8 أحرف على الأقل.',
    nl: 'Het wachtwoord moet minimaal 8 tekens bevatten.',
    fr: 'Le mot de passe doit contenir au moins 8 caractères.',
    de: 'Das Passwort muss mindestens 8 Zeichen enthalten.',
  );
  String get passwordTooLong => _t(
    'Password cannot exceed 128 characters.',
    'لا يمكن أن تتجاوز كلمة المرور 128 حرفاً.',
    nl: 'Het wachtwoord mag niet langer zijn dan 128 tekens.',
    fr: 'Le mot de passe ne peut pas dépasser 128 caractères.',
    de: 'Das Passwort darf höchstens 128 Zeichen lang sein.',
  );
  String get resetPassword => _t(
    'Reset password',
    'إعادة تعيين كلمة المرور',
    nl: 'Wachtwoord opnieuw instellen',
    fr: 'Réinitialiser le mot de passe',
    de: 'Passwort zurücksetzen',
  );
  String get resetPasswordDescription => _t(
    'Set a new login password for this account. Existing refresh sessions will be revoked.',
    'عيّن كلمة مرور جديدة لهذا الحساب. سيتم إلغاء جلسات تسجيل الدخول الحالية.',
    nl: 'Stel een nieuw wachtwoord in. Bestaande aanmeldsessies worden ingetrokken.',
    fr: 'Définissez un nouveau mot de passe. Les sessions existantes seront révoquées.',
    de: 'Legen Sie ein neues Passwort fest. Bestehende Sitzungen werden widerrufen.',
  );
  String get newPassword => _t(
    'New password',
    'كلمة المرور الجديدة',
    nl: 'Nieuw wachtwoord',
    fr: 'Nouveau mot de passe',
    de: 'Neues Passwort',
  );
  String get confirmPassword => _t(
    'Confirm password',
    'تأكيد كلمة المرور',
    nl: 'Wachtwoord bevestigen',
    fr: 'Confirmer le mot de passe',
    de: 'Passwort bestätigen',
  );
  String get passwordsDoNotMatch => _t(
    'Passwords do not match.',
    'كلمتا المرور غير متطابقتين.',
    nl: 'De wachtwoorden komen niet overeen.',
    fr: 'Les mots de passe ne correspondent pas.',
    de: 'Die Passwörter stimmen nicht überein.',
  );
  String get showPassword => _t(
    'Show password',
    'إظهار كلمة المرور',
    nl: 'Wachtwoord tonen',
    fr: 'Afficher le mot de passe',
    de: 'Passwort anzeigen',
  );
  String get hidePassword => _t(
    'Hide password',
    'إخفاء كلمة المرور',
    nl: 'Wachtwoord verbergen',
    fr: 'Masquer le mot de passe',
    de: 'Passwort ausblenden',
  );
  String get passwordResetSuccessfully => _t(
    'Password reset successfully.',
    'تمت إعادة تعيين كلمة المرور بنجاح.',
    nl: 'Het wachtwoord is opnieuw ingesteld.',
    fr: 'Le mot de passe a été réinitialisé.',
    de: 'Das Passwort wurde zurückgesetzt.',
  );
  String get selectAccountTypeError => _t(
    'Select Driver or Restaurant.',
    'اختر سائقاً أو مطعماً.',
    nl: 'Selecteer Chauffeur of Restaurant.',
    fr: 'Sélectionnez Chauffeur ou Restaurant.',
    de: 'Wählen Sie Fahrer oder Restaurant.',
  );
  String get duplicatePhone => _t(
    'An account with this phone number already exists.',
    'يوجد حساب مرتبط برقم الهاتف هذا بالفعل.',
    nl: 'Er bestaat al een account met dit telefoonnummer.',
    fr: 'Un compte avec ce numéro de téléphone existe déjà.',
    de: 'Ein Konto mit dieser Telefonnummer existiert bereits.',
  );
  String get userCreatedSuccessfully => _t(
    'User account created successfully.',
    'تم إنشاء حساب المستخدم بنجاح.',
    nl: 'Gebruikersaccount is aangemaakt.',
    fr: 'Le compte utilisateur a été créé.',
    de: 'Das Benutzerkonto wurde erstellt.',
  );
  String get createDriverTitle => _t(
    'Create driver',
    'إنشاء سائق',
    nl: 'Chauffeur aanmaken',
    fr: 'Créer un chauffeur',
    de: 'Fahrer erstellen',
  );
  String get createDriverAction => _t(
    'Create driver',
    'إنشاء السائق',
    nl: 'Chauffeur aanmaken',
    fr: 'Créer le chauffeur',
    de: 'Fahrer erstellen',
  );
  String get createDriverSubtitle => _t(
    'Add an approved driver account, service preferences, vehicle, and address.',
    'أضف حساب سائق معتمد وخدماته ومركبته وعنوانه.',
    nl: 'Voeg een goedgekeurde chauffeur toe met diensten, voertuig en adres.',
    fr: 'Ajoutez un chauffeur approuvé avec ses services, son véhicule et son adresse.',
    de: 'Erstellen Sie einen genehmigten Fahrer mit Diensten, Fahrzeug und Adresse.',
  );
  String get createRestaurantTitle => _t(
    'Create restaurant',
    'إنشاء مطعم',
    nl: 'Restaurant aanmaken',
    fr: 'Créer un restaurant',
    de: 'Restaurant erstellen',
  );
  String get createRestaurantAction => _t(
    'Create restaurant',
    'إنشاء المطعم',
    nl: 'Restaurant aanmaken',
    fr: 'Créer le restaurant',
    de: 'Restaurant erstellen',
  );
  String get createRestaurantSubtitle => _t(
    'Create the owner account and activate a restaurant in one step.',
    'أنشئ حساب المالك وفعّل المطعم في خطوة واحدة.',
    nl: 'Maak het eigenaarsaccount en activeer het restaurant in één stap.',
    fr: 'Créez le compte propriétaire et activez le restaurant en une étape.',
    de: 'Erstellen Sie das Inhaberkonto und aktivieren Sie das Restaurant in einem Schritt.',
  );
  String get accountDetails => _t(
    'Account details',
    'بيانات الحساب',
    nl: 'Accountgegevens',
    fr: 'Informations du compte',
    de: 'Kontodaten',
  );
  String get accountDetailsDescription => _t(
    'The contact information used for the driver account.',
    'معلومات الاتصال المستخدمة لحساب السائق.',
    nl: 'De contactgegevens voor het chauffeursaccount.',
    fr: 'Les coordonnées utilisées pour le compte chauffeur.',
    de: 'Die Kontaktdaten für das Fahrerkonto.',
  );
  String get ownerAccount => _t(
    'Owner account',
    'حساب المالك',
    nl: 'Eigenaarsaccount',
    fr: 'Compte propriétaire',
    de: 'Inhaberkonto',
  );
  String get ownerAccountDescription => _t(
    'This person will own and manage the restaurant.',
    'سيملك هذا الشخص المطعم ويديره.',
    nl: 'Deze persoon wordt eigenaar en beheerder van het restaurant.',
    fr: 'Cette personne possédera et gérera le restaurant.',
    de: 'Diese Person wird das Restaurant besitzen und verwalten.',
  );
  String get optional => _t(
    'optional',
    'اختياري',
    nl: 'optioneel',
    fr: 'facultatif',
    de: 'optional',
  );
  String get birthdate => _t(
    'Birthdate',
    'تاريخ الميلاد',
    nl: 'Geboortedatum',
    fr: 'Date de naissance',
    de: 'Geburtsdatum',
  );
  String get selectBirthdate => _t(
    'Select a date',
    'اختر تاريخاً',
    nl: 'Selecteer een datum',
    fr: 'Sélectionner une date',
    de: 'Datum auswählen',
  );
  String get addressDetailsDescription => _t(
    'Search Google Places and select the exact address for accurate assignment.',
    'ابحث في أماكن Google واختر العنوان الدقيق لربط الحساب بشكل صحيح.',
    nl: 'Zoek in Google Places en selecteer het exacte adres voor de juiste toewijzing.',
    fr: "Recherchez dans Google Places et sélectionnez l’adresse exacte pour une attribution correcte.",
    de: 'Suchen Sie in Google Places und wählen Sie die genaue Adresse für die richtige Zuordnung.',
  );
  String get searchAddress => _t(
    'Search for an address',
    'ابحث عن عنوان',
    nl: 'Adres zoeken',
    fr: 'Rechercher une adresse',
    de: 'Adresse suchen',
  );
  String get searchAddressHint => _t(
    'Start typing a street, business, or place',
    'ابدأ بكتابة شارع أو نشاط تجاري أو مكان',
    nl: 'Typ een straat, bedrijf of plaats',
    fr: 'Saisissez une rue, un commerce ou un lieu',
    de: 'Straße, Unternehmen oder Ort eingeben',
  );
  String get googlePlacesSearchHelp => _t(
    'Type at least 3 characters, then select a Google suggestion.',
    'اكتب 3 أحرف على الأقل، ثم اختر أحد اقتراحات Google.',
    nl: 'Typ minimaal 3 tekens en selecteer daarna een Google-suggestie.',
    fr: 'Saisissez au moins 3 caractères, puis choisissez une suggestion Google.',
    de: 'Geben Sie mindestens 3 Zeichen ein und wählen Sie dann einen Google-Vorschlag.',
  );
  String get googlePlacesUnavailable => _t(
    'Address search is unavailable. Configure the Google Places API key.',
    'البحث عن العنوان غير متاح. قم بإعداد مفتاح Google Places API.',
    nl: 'Adres zoeken is niet beschikbaar. Configureer de Google Places API-sleutel.',
    fr: 'La recherche d’adresse est indisponible. Configurez la clé API Google Places.',
    de: 'Die Adresssuche ist nicht verfügbar. Konfigurieren Sie den Google Places API-Schlüssel.',
  );
  String get noAddressResults => _t(
    'No matching addresses found.',
    'لم يتم العثور على عناوين مطابقة.',
    nl: 'Geen overeenkomende adressen gevonden.',
    fr: 'Aucune adresse correspondante trouvée.',
    de: 'Keine passende Adresse gefunden.',
  );
  String get addressSelected => _t(
    'Address selected',
    'تم اختيار العنوان',
    nl: 'Adres geselecteerd',
    fr: 'Adresse sélectionnée',
    de: 'Adresse ausgewählt',
  );
  String get selectAddressSuggestion => _t(
    'Select an address from the Google suggestions.',
    'اختر عنواناً من اقتراحات Google.',
    nl: 'Selecteer een adres uit de Google-suggesties.',
    fr: 'Sélectionnez une adresse parmi les suggestions Google.',
    de: 'Wählen Sie eine Adresse aus den Google-Vorschlägen.',
  );
  String get completeAddressRequired => _t(
    'Select a complete address that includes a city and country.',
    'اختر عنواناً كاملاً يتضمن المدينة والدولة.',
    nl: 'Selecteer een volledig adres met plaats en land.',
    fr: 'Sélectionnez une adresse complète comprenant une ville et un pays.',
    de: 'Wählen Sie eine vollständige Adresse mit Stadt und Land.',
  );
  String get googlePlacesSearchError => _t(
    'Could not search Google Places. Check the API access and connection.',
    'تعذر البحث في أماكن Google. تحقق من صلاحية الواجهة والاتصال.',
    nl: 'Google Places kon niet worden doorzocht. Controleer de API-toegang en verbinding.',
    fr: 'Impossible de rechercher dans Google Places. Vérifiez l’accès à l’API et la connexion.',
    de: 'Google Places konnte nicht durchsucht werden. Prüfen Sie API-Zugriff und Verbindung.',
  );
  String get addressLabelHint => _t(
    'e.g. home or office',
    'مثلاً المنزل أو المكتب',
    nl: 'bijv. thuis of kantoor',
    fr: 'p. ex. domicile ou bureau',
    de: 'z. B. Zuhause oder Büro',
  );
  String get restaurantAddressLabelHint => _t(
    'e.g. main branch',
    'مثلاً الفرع الرئيسي',
    nl: 'bijv. hoofdvestiging',
    fr: 'p. ex. établissement principal',
    de: 'z. B. Hauptfiliale',
  );
  String get latitude => _t(
    'Latitude',
    'خط العرض',
    nl: 'Breedtegraad',
    fr: 'Latitude',
    de: 'Breitengrad',
  );
  String get longitude => _t(
    'Longitude',
    'خط الطول',
    nl: 'Lengtegraad',
    fr: 'Longitude',
    de: 'Längengrad',
  );
  String get coordinateHelp => _t(
    'Decimal degrees, up to 6 decimal places.',
    'درجات عشرية، حتى 6 منازل عشرية.',
    nl: 'Decimale graden, maximaal 6 decimalen.',
    fr: 'Degrés décimaux, jusqu’à 6 décimales.',
    de: 'Dezimalgrad mit bis zu 6 Nachkommastellen.',
  );
  String get vehicleDetails => _t(
    'Vehicle details',
    'بيانات المركبة',
    nl: 'Voertuiggegevens',
    fr: 'Informations du véhicule',
    de: 'Fahrzeugdaten',
  );
  String get vehicleDetailsDescription => _t(
    'Choose car or bike. All identifying details are required for cars.',
    'اختر سيارة أو دراجة. جميع بيانات التعريف مطلوبة للسيارات.',
    nl: 'Kies auto of fiets. Alle identificatiegegevens zijn verplicht voor auto’s.',
    fr: 'Choisissez voiture ou vélo. Tous les renseignements sont obligatoires pour les voitures.',
    de: 'Wählen Sie Auto oder Fahrrad. Für Autos sind alle Fahrzeugdaten erforderlich.',
  );
  String get vehiclePlateNumber => _t(
    'Plate number',
    'رقم اللوحة',
    nl: 'Kenteken',
    fr: 'Plaque d’immatriculation',
    de: 'Kennzeichen',
  );
  String get vehicleColor => _t(
    'Vehicle color',
    'لون المركبة',
    nl: 'Voertuigkleur',
    fr: 'Couleur du véhicule',
    de: 'Fahrzeugfarbe',
  );
  String get vehicleMake => _t(
    'Vehicle make',
    'الشركة المصنعة',
    nl: 'Merk',
    fr: 'Marque du véhicule',
    de: 'Fahrzeugmarke',
  );
  String get vehicleModel => _t(
    'Vehicle model',
    'طراز المركبة',
    nl: 'Model',
    fr: 'Modèle du véhicule',
    de: 'Fahrzeugmodell',
  );
  String get vehicleYear => _t(
    'Vehicle year',
    'سنة الصنع',
    nl: 'Bouwjaar',
    fr: 'Année du véhicule',
    de: 'Baujahr',
  );
  String get serviceTypesDescription => _t(
    'Choose at least one type of job this driver can accept.',
    'اختر نوعاً واحداً على الأقل من الطلبات التي يمكن للسائق قبولها.',
    nl: 'Kies minimaal één opdrachttype dat de chauffeur kan aannemen.',
    fr: 'Choisissez au moins un type de course que le chauffeur peut accepter.',
    de: 'Wählen Sie mindestens einen Auftragstyp für den Fahrer.',
  );
  String get optionalDocuments => _t(
    'Driver documents',
    'مستندات السائق',
    nl: 'Chauffeursdocumenten',
    fr: 'Documents du chauffeur',
    de: 'Fahrerdokumente',
  );
  String get optionalDocumentsDescription => _t(
    'Upload each required document to Cloudinary. Only other documents are optional.',
    'ارفع كل مستند مطلوب إلى Cloudinary. المستندات الأخرى فقط اختيارية.',
    nl: 'Upload elk verplicht document naar Cloudinary. Alleen overige documenten zijn optioneel.',
    fr: 'Importez chaque document obligatoire dans Cloudinary. Seuls les autres documents sont facultatifs.',
    de: 'Laden Sie jedes Pflichtdokument zu Cloudinary hoch. Nur weitere Dokumente sind optional.',
  );
  String get uploadFile =>
      _t('Upload', 'رفع', nl: 'Uploaden', fr: 'Importer', de: 'Hochladen');
  String get replaceFile => _t(
    'Replace',
    'استبدال',
    nl: 'Vervangen',
    fr: 'Remplacer',
    de: 'Ersetzen',
  );
  String get uploadingFile => _t(
    'Uploading to Cloudinary…',
    'جارٍ الرفع إلى Cloudinary…',
    nl: 'Uploaden naar Cloudinary…',
    fr: 'Importation vers Cloudinary…',
    de: 'Upload zu Cloudinary…',
  );
  String get uploadFailed => _t(
    'Upload failed. Check the file and try again.',
    'فشل الرفع. تحقق من الملف وحاول مرة أخرى.',
    nl: 'Upload mislukt. Controleer het bestand en probeer opnieuw.',
    fr: 'Échec de l’importation. Vérifiez le fichier et réessayez.',
    de: 'Upload fehlgeschlagen. Prüfen Sie die Datei und versuchen Sie es erneut.',
  );
  String get fileTooLarge => _t(
    'The file must be 10 MB or smaller.',
    'يجب ألا يزيد حجم الملف عن 10 ميغابايت.',
    nl: 'Het bestand mag maximaal 10 MB zijn.',
    fr: 'Le fichier doit faire 10 Mo maximum.',
    de: 'Die Datei darf höchstens 10 MB groß sein.',
  );
  String get documentFileTypesHelp => _t(
    'PDF, JPG, PNG or WEBP · max 10 MB',
    'PDF أو JPG أو PNG أو WEBP · بحد أقصى 10 ميغابايت',
    nl: 'PDF, JPG, PNG of WEBP · max. 10 MB',
    fr: 'PDF, JPG, PNG ou WEBP · 10 Mo max.',
    de: 'PDF, JPG, PNG oder WEBP · max. 10 MB',
  );
  String get imageFileTypesHelp => _t(
    'JPG, PNG or WEBP · max 10 MB',
    'JPG أو PNG أو WEBP · بحد أقصى 10 ميغابايت',
    nl: 'JPG, PNG of WEBP · max. 10 MB',
    fr: 'JPG, PNG ou WEBP · 10 Mo max.',
    de: 'JPG, PNG oder WEBP · max. 10 MB',
  );
  String get documentUrlHelp => _t(
    'Must start with http:// or https://',
    'يجب أن يبدأ بـ http:// أو https://',
    nl: 'Moet beginnen met http:// of https://',
    fr: 'Doit commencer par http:// ou https://',
    de: 'Muss mit http:// oder https:// beginnen',
  );
  String get adminNotes => _t(
    'Admin notes',
    'ملاحظات الإدارة',
    nl: 'Beheerdersnotities',
    fr: 'Notes administrateur',
    de: 'Admin-Notizen',
  );
  String get adminNotesDescription => _t(
    'Internal context about this driver. It is not shown to the driver.',
    'معلومات داخلية عن السائق لا تظهر له.',
    nl: 'Interne context over deze chauffeur; niet zichtbaar voor de chauffeur.',
    fr: 'Contexte interne sur ce chauffeur, non visible par celui-ci.',
    de: 'Interne Hinweise, die dem Fahrer nicht angezeigt werden.',
  );
  String get restaurantProfileDescription => _t(
    'Public restaurant details, contact number, license, and delivery preference.',
    'بيانات المطعم العامة ورقم الاتصال والترخيص وخيار التوصيل.',
    nl: 'Openbare restaurantgegevens, telefoonnummer, vergunning en bezorgvoorkeur.',
    fr: 'Informations publiques, téléphone, licence et préférence de livraison.',
    de: 'Öffentliche Restaurantdaten, Telefonnummer, Lizenz und Lieferoption.',
  );
  String get restaurantName => _t(
    'Restaurant name',
    'اسم المطعم',
    nl: 'Restaurantnaam',
    fr: 'Nom du restaurant',
    de: 'Restaurantname',
  );
  String get restaurantPhone => _t(
    'Restaurant phone',
    'هاتف المطعم',
    nl: 'Telefoon restaurant',
    fr: 'Téléphone du restaurant',
    de: 'Restauranttelefon',
  );
  String get useOwnerPhone => _t(
    'Use owner phone',
    'استخدم هاتف المالك',
    nl: 'Telefoon eigenaar gebruiken',
    fr: 'Utiliser le téléphone du propriétaire',
    de: 'Telefon des Inhabers verwenden',
  );
  String get logoUrl => _t(
    'Restaurant logo',
    'شعار المطعم',
    nl: 'Restaurantlogo',
    fr: 'Logo du restaurant',
    de: 'Restaurantlogo',
  );
  String get registrationLicenseUrl => _t(
    'Registration license',
    'رخصة تسجيل المطعم',
    nl: 'Registratievergunning',
    fr: 'Licence d’enregistrement',
    de: 'Registrierungslizenz',
  );
  String get deliveryEnabled => _t(
    'Platform delivery enabled',
    'تفعيل توصيل المنصة',
    nl: 'Platformbezorging ingeschakeld',
    fr: 'Livraison de la plateforme activée',
    de: 'Plattformlieferung aktiviert',
  );
  String get deliveryEnabledDescription => _t(
    'The restaurant can request TaybGo drivers for its orders.',
    'يمكن للمطعم طلب سائقي TaybGo لتوصيل طلباته.',
    nl: 'Het restaurant kan TaybGo-chauffeurs aanvragen voor bestellingen.',
    fr: 'Le restaurant peut demander des chauffeurs TaybGo pour ses commandes.',
    de: 'Das Restaurant kann TaybGo-Fahrer für Bestellungen anfordern.',
  );
  String get openingHoursDescription => _t(
    'Set local opening hours. Overnight ranges are supported.',
    'حدد ساعات العمل المحلية. يمكن تحديد دوام يمتد بعد منتصف الليل.',
    nl: 'Stel lokale openingstijden in. Nachtelijke tijden worden ondersteund.',
    fr: 'Définissez les horaires locaux. Les plages de nuit sont prises en charge.',
    de: 'Legen Sie lokale Öffnungszeiten fest. Zeiten über Mitternacht werden unterstützt.',
  );
  String get requiredField => _t(
    'This field is required.',
    'هذا الحقل مطلوب.',
    nl: 'Dit veld is verplicht.',
    fr: 'Ce champ est obligatoire.',
    de: 'Dieses Feld ist erforderlich.',
  );
  String get invalidPhone => _t(
    'Enter a valid phone number.',
    'أدخل رقم هاتف صالحاً.',
    nl: 'Voer een geldig telefoonnummer in.',
    fr: 'Saisissez un numéro de téléphone valide.',
    de: 'Geben Sie eine gültige Telefonnummer ein.',
  );
  String get invalidEmail => _t(
    'Enter a valid email address.',
    'أدخل بريداً إلكترونياً صالحاً.',
    nl: 'Voer een geldig e-mailadres in.',
    fr: 'Saisissez une adresse e-mail valide.',
    de: 'Geben Sie eine gültige E-Mail-Adresse ein.',
  );
  String get invalidLatitude => _t(
    'Latitude must be between -90 and 90.',
    'يجب أن يكون خط العرض بين -90 و90.',
    nl: 'Breedtegraad moet tussen -90 en 90 liggen.',
    fr: 'La latitude doit être comprise entre -90 et 90.',
    de: 'Der Breitengrad muss zwischen -90 und 90 liegen.',
  );
  String get invalidLongitude => _t(
    'Longitude must be between -180 and 180.',
    'يجب أن يكون خط الطول بين -180 و180.',
    nl: 'Lengtegraad moet tussen -180 en 180 liggen.',
    fr: 'La longitude doit être comprise entre -180 et 180.',
    de: 'Der Längengrad muss zwischen -180 und 180 liegen.',
  );
  String get invalidVehicleYear => _t(
    'Enter a valid vehicle year.',
    'أدخل سنة صنع صالحة.',
    nl: 'Voer een geldig bouwjaar in.',
    fr: 'Saisissez une année de véhicule valide.',
    de: 'Geben Sie ein gültiges Baujahr ein.',
  );
  String get invalidUrl => _t(
    'Enter a valid HTTP or HTTPS URL.',
    'أدخل رابط HTTP أو HTTPS صالحاً.',
    nl: 'Voer een geldige HTTP- of HTTPS-URL in.',
    fr: 'Saisissez une URL HTTP ou HTTPS valide.',
    de: 'Geben Sie eine gültige HTTP- oder HTTPS-URL ein.',
  );
  String get atLeastOneService => _t(
    'Select at least one service type.',
    'اختر نوع خدمة واحداً على الأقل.',
    nl: 'Selecteer minimaal één servicetype.',
    fr: 'Sélectionnez au moins un type de service.',
    de: 'Wählen Sie mindestens einen Diensttyp.',
  );
  String get openCloseTimesMustDiffer => _t(
    'Opening and closing times must be different.',
    'يجب أن يختلف وقت الفتح عن وقت الإغلاق.',
    nl: 'Openings- en sluitingstijd moeten verschillen.',
    fr: 'Les heures d’ouverture et de fermeture doivent être différentes.',
    de: 'Öffnungs- und Schließzeit müssen unterschiedlich sein.',
  );
  String get driverCreatedSuccessfully => _t(
    'Driver created successfully.',
    'تم إنشاء السائق بنجاح.',
    nl: 'Chauffeur succesvol aangemaakt.',
    fr: 'Chauffeur créé avec succès.',
    de: 'Fahrer erfolgreich erstellt.',
  );
  String get restaurantCreatedSuccessfully => _t(
    'Restaurant created successfully.',
    'تم إنشاء المطعم بنجاح.',
    nl: 'Restaurant succesvol aangemaakt.',
    fr: 'Restaurant créé avec succès.',
    de: 'Restaurant erfolgreich erstellt.',
  );
  String get pricingPolicies => _t(
    'Pricing Policies',
    'سياسات التسعير',
    nl: 'Prijsbeleid',
    fr: 'Politiques tarifaires',
    de: 'Preisrichtlinien',
  );
  String pricingPoliciesSubtitle(int count) => _t(
    '$count pricing policies',
    '$count سياسة تسعير',
    nl: '$count prijsregels',
    fr: '$count politiques tarifaires',
    de: '$count Preisrichtlinien',
  );
  String get pricingPolicyDetails => _t(
    'Policy details',
    'تفاصيل السياسة',
    nl: 'Details van beleid',
    fr: 'Détails de la politique',
    de: 'Richtliniendetails',
  );
  String get pricingModel => _t(
    'Pricing model',
    'نموذج التسعير',
    nl: 'Prijsmodel',
    fr: 'Modèle tarifaire',
    de: 'Preismodell',
  );
  String get driverPayout => _t(
    'Driver payout',
    'مستحقات السائق',
    nl: 'Uitbetaling chauffeur',
    fr: 'Rémunération du chauffeur',
    de: 'Fahrerauszahlung',
  );
  String get validity => _t(
    'Validity',
    'الصلاحية',
    nl: 'Geldigheid',
    fr: 'Validité',
    de: 'Gültigkeit',
  );
  String get createdAt => _t(
    'Created',
    'تاريخ الإنشاء',
    nl: 'Aangemaakt',
    fr: 'Créée',
    de: 'Erstellt',
  );
  String get noEndDate => _t(
    'Open-ended',
    'مفتوحة النهاية',
    nl: 'Zonder einddatum',
    fr: 'Sans date de fin',
    de: 'Ohne Enddatum',
  );
  String get notConfigured => _t(
    'Not configured',
    'غير مُعد',
    nl: 'Niet ingesteld',
    fr: 'Non configuré',
    de: 'Nicht konfiguriert',
  );
  String get activeFilters => _t(
    'active filters',
    'فلاتر نشطة',
    nl: 'actieve filters',
    fr: 'filtres actifs',
    de: 'aktive Filter',
  );
  String get filters =>
      _t('Filters', 'الفلاتر', nl: 'Filters', fr: 'Filtres', de: 'Filter');
  String get filterPolicies => _t(
    'Filter policies by scope, location, and service',
    'تصفية السياسات حسب النطاق والموقع والخدمة',
    nl: 'Beleid filteren op scope, locatie en service',
    fr: 'Filtrer les politiques par périmètre, lieu et service',
    de: 'Richtlinien nach Bereich, Ort und Service filtern',
  );
  String get viewPricingPolicy => _t(
    'View policy details',
    'عرض تفاصيل السياسة',
    nl: 'Beleidsdetails bekijken',
    fr: 'Voir les détails de la politique',
    de: 'Richtliniendetails anzeigen',
  );
  String get addPricingPolicy => _t(
    'Add policy',
    'إضافة سياسة',
    nl: 'Beleid toevoegen',
    fr: 'Ajouter une politique',
    de: 'Richtlinie hinzufügen',
  );
  String get editPricingPolicy => _t(
    'Edit pricing policy',
    'تعديل سياسة التسعير',
    nl: 'Prijsbeleid bewerken',
    fr: 'Modifier la politique tarifaire',
    de: 'Preisrichtlinie bearbeiten',
  );
  String get createPricingPolicy => _t(
    'Create pricing policy',
    'إنشاء سياسة تسعير',
    nl: 'Prijsbeleid aanmaken',
    fr: 'Créer une politique tarifaire',
    de: 'Preisrichtlinie erstellen',
  );
  String pricingPolicyDeleteConfirm(String name) => _t(
    'Delete "$name" permanently? This action cannot be undone.',
    'هل تريد حذف "$name" نهائيًا؟ لا يمكن التراجع عن هذا الإجراء.',
    nl: '"$name" permanent verwijderen? Dit kan niet ongedaan worden gemaakt.',
    fr: 'Supprimer définitivement « $name » ? Cette action est irréversible.',
    de: '"$name" dauerhaft löschen? Diese Aktion kann nicht rückgängig gemacht werden.',
  );
  String get noPricingPolicies => _t(
    'No pricing policies found',
    'لم يتم العثور على سياسات تسعير',
    nl: 'Geen prijsbeleid gevonden',
    fr: 'Aucune politique tarifaire trouvée',
    de: 'Keine Preisrichtlinien gefunden',
  );
  String get searchPricingPolicies => _t(
    'Search pricing policies...',
    'ابحث في سياسات التسعير...',
    nl: 'Prijsbeleid zoeken...',
    fr: 'Rechercher des politiques tarifaires...',
    de: 'Preisrichtlinien suchen...',
  );
  String get allScopes => _t(
    'All scopes',
    'كل النطاقات',
    nl: 'Alle scopes',
    fr: 'Tous les périmètres',
    de: 'Alle Geltungsbereiche',
  );
  String get allCountries => _t(
    'All countries',
    'كل الدول',
    nl: 'Alle landen',
    fr: 'Tous les pays',
    de: 'Alle Länder',
  );
  String get countryFilter => _t(
    'Country filter',
    'فلتر الدولة',
    nl: 'Landenfilter',
    fr: 'Filtre pays',
    de: 'Länderfilter',
  );
  String get countryFilterDescription => _t(
    'Choose which country to view',
    'اختر الدولة التي تريد عرض بياناتها',
    nl: 'Kies het land waarvan u de gegevens wilt bekijken',
    fr: 'Choisissez le pays dont vous voulez voir les données',
    de: 'Wählen Sie das Land aus, dessen Daten Sie sehen möchten',
  );
  String get loadingCountries => _t(
    'Loading countries...',
    'جارٍ تحميل الدول...',
    nl: 'Landen laden...',
    fr: 'Chargement des pays...',
    de: 'Länder werden geladen...',
  );
  String get updatingCountryData => _t(
    'Updating country data...',
    'جارٍ تحديث بيانات الدولة...',
    nl: 'Landgegevens worden bijgewerkt...',
    fr: 'Mise à jour des données du pays...',
    de: 'Länderdaten werden aktualisiert...',
  );
  String get showingAllCountries => _t(
    'Showing all countries',
    'عرض بيانات جميع الدول',
    nl: 'Gegevens van alle landen',
    fr: 'Données de tous les pays',
    de: 'Daten aller Länder',
  );
  String showingCountry(String country) => _t(
    'Showing data for $country',
    'عرض بيانات $country',
    nl: 'Gegevens voor $country',
    fr: 'Données pour $country',
    de: 'Daten für $country',
  );
  String get allOrderTypes => _t(
    'All order types',
    'كل أنواع الطلبات',
    nl: 'Alle besteltypen',
    fr: 'Tous les types de commande',
    de: 'Alle Bestellarten',
  );
  String get selectDate => _t(
    'Select date',
    'اختر التاريخ',
    nl: 'Selecteer datum',
    fr: 'Sélectionner une date',
    de: 'Datum auswählen',
  );
  String get notSet => _t(
    'Not set',
    'غير محدد',
    nl: 'Niet ingesteld',
    fr: 'Non défini',
    de: 'Nicht festgelegt',
  );
  String get correctHighlightedFields => _t(
    'Please correct the highlighted fields.',
    'يرجى تصحيح الحقول المميزة.',
    nl: 'Corrigeer de gemarkeerde velden.',
    fr: 'Veuillez corriger les champs indiqués.',
    de: 'Bitte korrigieren Sie die markierten Felder.',
  );
  String get serverRejectedFields => _t(
    'The server rejected one or more fields.',
    'رفض الخادم حقلًا أو أكثر.',
    nl: 'De server heeft een of meer velden afgewezen.',
    fr: 'Le serveur a rejeté un ou plusieurs champs.',
    de: 'Der Server hat ein oder mehrere Felder abgelehnt.',
  );
  String get pricingActiveOpenEndedConflict => _t(
    'An active, open-ended policy already exists for this target. Edit it or choose a different target.',
    'توجد سياسة نشطة ومفتوحة النهاية لهذا الهدف. عدّلها أو اختر هدفًا مختلفًا.',
    nl: 'Er bestaat al een actief beleid zonder einddatum voor dit doel. Bewerk het of kies een ander doel.',
    fr: 'Une politique active sans date de fin existe déjà pour cette cible. Modifiez-la ou choisissez une autre cible.',
    de: 'Für dieses Ziel gibt es bereits eine aktive Richtlinie ohne Enddatum. Bearbeiten Sie sie oder wählen Sie ein anderes Ziel.',
  );
  String get pricingDuplicateVersion => _t(
    'This version already exists for the selected target. Edit the existing policy or choose a different target.',
    'هذا الإصدار موجود بالفعل للهدف المحدد. عدّل السياسة الحالية أو اختر هدفًا مختلفًا.',
    nl: 'Deze versie bestaat al voor het geselecteerde doel. Bewerk het bestaande beleid of kies een ander doel.',
    fr: 'Cette version existe déjà pour la cible sélectionnée. Modifiez la politique existante ou choisissez une autre cible.',
    de: 'Diese Version existiert bereits für das ausgewählte Ziel. Bearbeiten Sie die vorhandene Richtlinie oder wählen Sie ein anderes Ziel.',
  );
  String get pricingDuplicatePolicy => _t(
    'A policy with these settings already exists. Edit the existing policy instead.',
    'توجد سياسة بهذه الإعدادات بالفعل. عدّل السياسة الحالية بدلًا من ذلك.',
    nl: 'Er bestaat al een beleid met deze instellingen. Bewerk het bestaande beleid.',
    fr: 'Une politique avec ces paramètres existe déjà. Modifiez plutôt la politique existante.',
    de: 'Eine Richtlinie mit diesen Einstellungen existiert bereits. Bearbeiten Sie stattdessen die vorhandene Richtlinie.',
  );
  String get pricingNameRequired => _t(
    'Name is required.',
    'اسم السياسة مطلوب.',
    nl: 'Naam is verplicht.',
    fr: 'Le nom est obligatoire.',
    de: 'Der Name ist erforderlich.',
  );
  String get pricingInvalidScope => _t(
    'Select a valid scope.',
    'اختر نطاقًا صالحًا.',
    nl: 'Selecteer een geldige scope.',
    fr: 'Sélectionnez un périmètre valide.',
    de: 'Wählen Sie einen gültigen Geltungsbereich.',
  );
  String get pricingCountryRequired => _t(
    'Country is required for country policies.',
    'الدولة مطلوبة لسياسات الدول.',
    nl: 'Een land is verplicht voor landbeleid.',
    fr: 'Le pays est obligatoire pour les politiques par pays.',
    de: 'Ein Land ist für Länder-Richtlinien erforderlich.',
  );
  String get pricingCityRequired => _t(
    'City is required for city policies.',
    'المدينة مطلوبة لسياسات المدن.',
    nl: 'Een stad is verplicht voor stadsbeleid.',
    fr: 'La ville est obligatoire pour les politiques par ville.',
    de: 'Eine Stadt ist für Stadt-Richtlinien erforderlich.',
  );
  String get pricingCountryMustBeEmpty => _t(
    'Country must be empty for this scope.',
    'يجب ترك الدولة فارغة لهذا النطاق.',
    nl: 'Het land moet leeg zijn voor deze scope.',
    fr: 'Le pays doit être vide pour ce périmètre.',
    de: 'Das Land muss für diesen Geltungsbereich leer sein.',
  );
  String get pricingCityMustBeEmpty => _t(
    'City must be empty for this scope.',
    'يجب ترك المدينة فارغة لهذا النطاق.',
    nl: 'De stad moet leeg zijn voor deze scope.',
    fr: 'La ville doit être vide pour ce périmètre.',
    de: 'Die Stadt muss für diesen Geltungsbereich leer sein.',
  );
  String get pricingInvalidOrderType => _t(
    'Select a valid order type.',
    'اختر نوع طلب صالحًا.',
    nl: 'Selecteer een geldig besteltype.',
    fr: 'Sélectionnez un type de commande valide.',
    de: 'Wählen Sie eine gültige Bestellart.',
  );
  String get pricingInvalidVehicleType => _t(
    'Select a valid vehicle type.',
    'اختر نوع مركبة صالحًا.',
    nl: 'Selecteer een geldig voertuigtype.',
    fr: 'Sélectionnez un type de véhicule valide.',
    de: 'Wählen Sie einen gültigen Fahrzeugtyp.',
  );
  String get pricingNonNegativeNumber => _t(
    'Enter a number that is zero or greater.',
    'أدخل رقمًا يساوي صفرًا أو أكبر.',
    nl: 'Voer een getal van nul of hoger in.',
    fr: 'Saisissez un nombre supérieur ou égal à zéro.',
    de: 'Geben Sie eine Zahl größer oder gleich null ein.',
  );
  String get pricingPositiveSpeed => _t(
    'Speed must be a positive integer.',
    'يجب أن تكون السرعة عددًا صحيحًا موجبًا.',
    nl: 'Snelheid moet een positief geheel getal zijn.',
    fr: 'La vitesse doit être un entier positif.',
    de: 'Die Geschwindigkeit muss eine positive ganze Zahl sein.',
  );
  String get pricingCurrencyThreeLetters => _t(
    'Currency must be exactly three letters.',
    'يجب أن تتكون العملة من ثلاثة أحرف بالضبط.',
    nl: 'Valuta moet precies drie letters bevatten.',
    fr: 'La devise doit comporter exactement trois lettres.',
    de: 'Die Währung muss genau drei Buchstaben enthalten.',
  );
  String get pricingVersionNonnegative => _t(
    'Version must be a nonnegative integer.',
    'يجب أن يكون الإصدار عددًا صحيحًا غير سالب.',
    nl: 'Versie moet een niet-negatief geheel getal zijn.',
    fr: 'La version doit être un entier non négatif.',
    de: 'Die Version muss eine nicht-negative ganze Zahl sein.',
  );
  String get pricingEffectiveFromRequired => _t(
    'Effective from is required.',
    'تاريخ السريان مطلوب.',
    nl: 'Geldig vanaf is verplicht.',
    fr: 'La date de début est obligatoire.',
    de: 'Gültig ab ist erforderlich.',
  );
  String get pricingEffectiveToLater => _t(
    'Effective to must be later than effective from.',
    'يجب أن يكون تاريخ الانتهاء لاحقًا لتاريخ السريان.',
    nl: 'Geldig tot moet na geldig vanaf liggen.',
    fr: 'La date de fin doit être postérieure à la date de début.',
    de: 'Gültig bis muss nach Gültig ab liegen.',
  );
  String get failedToLoadCountries => _t(
    'Failed to load countries.',
    'تعذر تحميل الدول.',
    nl: 'Landen konden niet worden geladen.',
    fr: 'Échec du chargement des pays.',
    de: 'Länder konnten nicht geladen werden.',
  );
  String get failedToLoadCities => _t(
    'Failed to load cities.',
    'تعذر تحميل المدن.',
    nl: 'Steden konden niet worden geladen.',
    fr: 'Échec du chargement des villes.',
    de: 'Städte konnten nicht geladen werden.',
  );
  String pricingCountryNumber(int id) => _t(
    'Country #$id',
    'الدولة رقم $id',
    nl: 'Land #$id',
    fr: 'Pays n° $id',
    de: 'Land #$id',
  );
  String pricingCityNumber(int id) => _t(
    'City #$id',
    'المدينة رقم $id',
    nl: 'Stad #$id',
    fr: 'Ville n° $id',
    de: 'Stadt #$id',
  );
  String get scope => _t(
    'Scope',
    'النطاق',
    nl: 'Scope',
    fr: 'Périmètre',
    de: 'Geltungsbereich',
  );
  String get globalScope =>
      _t('Global', 'عالمي', nl: 'Globaal', fr: 'Global', de: 'Global');
  String get countryScope =>
      _t('Country', 'دولة', nl: 'Land', fr: 'Pays', de: 'Land');
  String get cityScope =>
      _t('City', 'مدينة', nl: 'Stad', fr: 'Ville', de: 'Stadt');
  String get allVehicles => _t(
    'All vehicles',
    'كل المركبات',
    nl: 'Alle voertuigen',
    fr: 'Tous les véhicules',
    de: 'Alle Fahrzeuge',
  );
  String get allActiveStates => _t(
    'All states',
    'كل الحالات',
    nl: 'Alle statussen',
    fr: 'Tous les états',
    de: 'Alle Zustände',
  );
  String get activeOnly => _t(
    'Active only',
    'النشطة فقط',
    nl: 'Alleen actief',
    fr: 'Actives uniquement',
    de: 'Nur aktive',
  );
  String get inactiveOnly => _t(
    'Inactive only',
    'غير النشطة فقط',
    nl: 'Alleen inactief',
    fr: 'Inactives uniquement',
    de: 'Nur inaktive',
  );
  String get applyFilters => _t(
    'Apply filters',
    'تطبيق الفلاتر',
    nl: 'Filters toepassen',
    fr: 'Appliquer les filtres',
    de: 'Filter anwenden',
  );
  String get save =>
      _t('Save', 'حفظ', nl: 'Opslaan', fr: 'Enregistrer', de: 'Speichern');
  String get create =>
      _t('Create', 'إنشاء', nl: 'Aanmaken', fr: 'Créer', de: 'Erstellen');
  String get delete =>
      _t('Delete', 'حذف', nl: 'Verwijderen', fr: 'Supprimer', de: 'Löschen');
  String get pricingName => _t(
    'Policy name',
    'اسم السياسة',
    nl: 'Naam van beleid',
    fr: 'Nom de la politique',
    de: 'Name der Richtlinie',
  );
  String get baseAmount => _t(
    'Base amount',
    'المبلغ الأساسي',
    nl: 'Basisbedrag',
    fr: 'Montant de base',
    de: 'Grundbetrag',
  );
  String get baseDistance => _t(
    'Base distance (km)',
    'المسافة الأساسية (كم)',
    nl: 'Basisafstand (km)',
    fr: 'Distance de base (km)',
    de: 'Basisdistanz (km)',
  );
  String get perKmRate => _t(
    'Per km rate',
    'السعر لكل كم',
    nl: 'Tarief per km',
    fr: 'Tarif au km',
    de: 'Preis pro km',
  );
  String get weightMultiplier => _t(
    'Weight multiplier',
    'معامل الوزن',
    nl: 'Gewichtsmultiplikator',
    fr: 'Multiplicateur de poids',
    de: 'Gewichtsmultiplikator',
  );
  String get averageSpeed => _t(
    'Average speed (km/h)',
    'السرعة المتوسطة (كم/س)',
    nl: 'Gemiddelde snelheid (km/u)',
    fr: 'Vitesse moyenne (km/h)',
    de: 'Durchschnittsgeschwindigkeit (km/h)',
  );
  String get currency =>
      _t('Currency', 'العملة', nl: 'Valuta', fr: 'Devise', de: 'Währung');
  String get effectiveFrom => _t(
    'Effective from',
    'ساري من',
    nl: 'Geldig vanaf',
    fr: 'Valable à partir du',
    de: 'Gültig ab',
  );
  String get effectiveTo => _t(
    'Effective to',
    'ساري حتى',
    nl: 'Geldig tot',
    fr: "Valable jusqu'au",
    de: 'Gültig bis',
  );
  String get driverBaseAmount => _t(
    'Driver base amount',
    'المبلغ الأساسي للسائق',
    nl: 'Basisbedrag chauffeur',
    fr: 'Montant de base chauffeur',
    de: 'Grundbetrag Fahrer',
  );
  String get driverBaseDistance => _t(
    'Driver base distance',
    'المسافة الأساسية للسائق',
    nl: 'Basisafstand chauffeur',
    fr: 'Distance de base chauffeur',
    de: 'Basisdistanz Fahrer',
  );
  String get driverPricePerKm => _t(
    'Driver price per km',
    'سعر السائق لكل كم',
    nl: 'Chauffeurprijs per km',
    fr: 'Prix chauffeur au km',
    de: 'Fahrerpreis pro km',
  );
  String get policyLocation => _t(
    'Policy location',
    'موقع السياسة',
    nl: 'Locatie van beleid',
    fr: 'Emplacement de la politique',
    de: 'Standort der Richtlinie',
  );
  String get policySaved => _t(
    'Pricing policy saved',
    'تم حفظ سياسة التسعير',
    nl: 'Prijsbeleid opgeslagen',
    fr: 'Politique tarifaire enregistrée',
    de: 'Preisrichtlinie gespeichert',
  );
  String get policyDeleted => _t(
    'Pricing policy deleted',
    'تم حذف سياسة التسعير',
    nl: 'Prijsbeleid verwijderd',
    fr: 'Politique tarifaire supprimée',
    de: 'Preisrichtlinie gelöscht',
  );
  String get selectCountry => _t(
    'Select country',
    'اختر الدولة',
    nl: 'Selecteer land',
    fr: 'Sélectionner un pays',
    de: 'Land auswählen',
  );
  String get selectCity => _t(
    'Select city',
    'اختر المدينة',
    nl: 'Selecteer stad',
    fr: 'Sélectionner une ville',
    de: 'Stadt auswählen',
  );
  String get support =>
      _t('Support', 'الدعم', nl: 'Ondersteuning', fr: 'Support', de: 'Support');
  String get createSupportTicket => _t(
    'Create ticket',
    'إنشاء تذكرة',
    nl: 'Ticket aanmaken',
    fr: 'Créer un ticket',
    de: 'Ticket erstellen',
  );
  String get createSupportTicketTitle => _t(
    'Create support ticket',
    'إنشاء تذكرة دعم',
    nl: 'Supportticket aanmaken',
    fr: 'Créer un ticket de support',
    de: 'Support-Ticket erstellen',
  );
  String get createSupportTicketSubtitle => _t(
    'Send the first message with the ticket in one request.',
    'أرسل الرسالة الأولى مع التذكرة في طلب واحد.',
    nl: 'Verstuur het eerste bericht samen met het ticket in één verzoek.',
    fr: 'Envoyez le premier message avec le ticket en une seule demande.',
    de: 'Senden Sie die erste Nachricht zusammen mit dem Ticket in einer Anfrage.',
  );
  String get contactDriverSubtitle => _t(
    'Contact this driver through support.',
    'تواصل مع هذا السائق عبر الدعم.',
    nl: 'Neem via support contact op met deze chauffeur.',
    fr: 'Contactez ce chauffeur via le support.',
    de: 'Kontaktieren Sie diesen Fahrer über den Support.',
  );
  String get contactRestaurantSubtitle => _t(
    'Contact this restaurant through support.',
    'تواصل مع هذا المطعم عبر الدعم.',
    nl: 'Neem via support contact op met dit restaurant.',
    fr: 'Contactez ce restaurant via le support.',
    de: 'Kontaktieren Sie dieses Restaurant über den Support.',
  );
  String get contactOrderSubtitle => _t(
    'Choose an eligible person connected to this order.',
    'اختر شخصاً مؤهلاً مرتبطاً بهذا الطلب.',
    nl: 'Kies een gerechtigde persoon die aan deze bestelling is gekoppeld.',
    fr: 'Choisissez une personne éligible liée à cette commande.',
    de: 'Wählen Sie eine berechtigte Person für diese Bestellung.',
  );
  String get subject =>
      _t('Subject', 'الموضوع', nl: 'Onderwerp', fr: 'Objet', de: 'Betreff');
  String get message =>
      _t('Message', 'الرسالة', nl: 'Bericht', fr: 'Message', de: 'Nachricht');
  String get delivery => _t(
    'Delivery',
    'التوصيل',
    nl: 'Bezorging',
    fr: 'Livraison',
    de: 'Lieferung',
  );
  String get recipient => _t(
    'Recipient',
    'المستلم',
    nl: 'Ontvanger',
    fr: 'Destinataire',
    de: 'Empfänger',
  );
  String get recipientUserId => _t(
    'Recipient user ID',
    'معرّف مستخدم المستلم',
    nl: 'Gebruikers-ID van ontvanger',
    fr: 'ID utilisateur du destinataire',
    de: 'Benutzer-ID des Empfängers',
  );
  String get generalSupportRecipientHint => _t(
    'Use a numeric user ID. General tickets have no target.',
    'استخدم معرّف مستخدم رقمي. لا تحتوي التذاكر العامة على هدف.',
    nl: 'Gebruik een numerieke gebruikers-ID. Algemene tickets hebben geen doel.',
    fr: 'Utilisez un ID utilisateur numérique. Les tickets généraux n’ont pas de cible.',
    de: 'Verwenden Sie eine numerische Benutzer-ID. Allgemeine Tickets haben kein Ziel.',
  );
  String get relatedOrderOptional => _t(
    'Related order (optional)',
    'الطلب المرتبط (اختياري)',
    nl: 'Gerelateerde bestelling (optioneel)',
    fr: 'Commande liée (facultatif)',
    de: 'Zugehörige Bestellung (optional)',
  );
  String get attachmentsOptional => _t(
    'Attachments (optional)',
    'المرفقات (اختياري)',
    nl: 'Bijlagen (optioneel)',
    fr: 'Pièces jointes (facultatif)',
    de: 'Anhänge (optional)',
  );
  String get addAttachment => _t(
    'Add attachment',
    'إضافة مرفق',
    nl: 'Bijlage toevoegen',
    fr: 'Ajouter une pièce jointe',
    de: 'Anhang hinzufügen',
  );
  String get uploadingAttachment => _t(
    'Uploading…',
    'جارٍ الرفع…',
    nl: 'Uploaden…',
    fr: 'Importation…',
    de: 'Wird hochgeladen…',
  );
  String get noEligibleRecipients => _t(
    'No eligible recipients are available for this context.',
    'لا يوجد مستلمون مؤهلون لهذا السياق.',
    nl: 'Er zijn geen geschikte ontvangers beschikbaar voor deze context.',
    fr: 'Aucun destinataire éligible n’est disponible pour ce contexte.',
    de: 'Für diesen Kontext sind keine geeigneten Empfänger verfügbar.',
  );
  String get loadingRecipient => _t(
    'Loading eligible recipients…',
    'جارٍ تحميل المستلمين المؤهلين…',
    nl: 'Geschikte ontvangers laden…',
    fr: 'Chargement des destinataires éligibles…',
    de: 'Geeignete Empfänger werden geladen…',
  );
  String get recipientRequired => _t(
    'Select a recipient.',
    'اختر مستلماً.',
    nl: 'Selecteer een ontvanger.',
    fr: 'Sélectionnez un destinataire.',
    de: 'Wählen Sie einen Empfänger aus.',
  );
  String get invalidRecipient => _t(
    'Enter a valid positive user ID.',
    'أدخل معرّف مستخدم موجباً وصحيحاً.',
    nl: 'Voer een geldige positieve gebruikers-ID in.',
    fr: 'Saisissez un ID utilisateur positif valide.',
    de: 'Geben Sie eine gültige positive Benutzer-ID ein.',
  );
  String get invalidRelatedOrder => _t(
    'Enter a valid positive order ID.',
    'أدخل معرّف طلب موجباً وصحيحاً.',
    nl: 'Voer een geldige positieve bestel-ID in.',
    fr: 'Saisissez un ID de commande positif valide.',
    de: 'Geben Sie eine gültige positive Bestell-ID ein.',
  );
  String get notifications => _t(
    'Notifications',
    'الإشعارات',
    nl: 'Meldingen',
    fr: 'Notifications',
    de: 'Benachrichtigungen',
  );
  String notificationsUnread(int count) => _t(
    '$count unread',
    '$count غير مقروءة',
    nl: '$count ongelezen',
    fr: '$count non lues',
    de: '$count ungelesen',
  );
  String get noNotifications => _t(
    'No notifications yet',
    'لا توجد إشعارات بعد',
    nl: 'Nog geen meldingen',
    fr: 'Aucune notification pour le moment',
    de: 'Noch keine Benachrichtigungen',
  );
  String get notificationsLoadError => _t(
    'Unable to load notifications',
    'تعذر تحميل الإشعارات',
    nl: 'Meldingen kunnen niet worden geladen',
    fr: 'Impossible de charger les notifications',
    de: 'Benachrichtigungen konnten nicht geladen werden',
  );
  String get markAsRead => _t(
    'Mark as read',
    'تحديد كمقروء',
    nl: 'Als gelezen markeren',
    fr: 'Marquer comme lue',
    de: 'Als gelesen markieren',
  );
  String get markAsUnread => _t(
    'Mark as unread',
    'تحديد كغير مقروء',
    nl: 'Als ongelezen markeren',
    fr: 'Marquer comme non lue',
    de: 'Als ungelesen markieren',
  );
  String get deleteNotification => _t(
    'Delete notification',
    'حذف الإشعار',
    nl: 'Melding verwijderen',
    fr: 'Supprimer la notification',
    de: 'Benachrichtigung löschen',
  );
  String get openNotification =>
      _t('Open', 'فتح', nl: 'Openen', fr: 'Ouvrir', de: 'Öffnen');
  String get notificationActionFailed => _t(
    'The notification could not be updated.',
    'تعذر تحديث الإشعار.',
    nl: 'De melding kon niet worden bijgewerkt.',
    fr: 'La notification n’a pas pu être mise à jour.',
    de: 'Die Benachrichtigung konnte nicht aktualisiert werden.',
  );
  String get profile =>
      _t('Profile', 'الملف الشخصي', nl: 'Profiel', fr: 'Profil', de: 'Profil');
  String get profileActions => _t(
    'Quick actions',
    'إجراءات سريعة',
    nl: 'Snelle acties',
    fr: 'Actions rapides',
    de: 'Schnellaktionen',
  );
  String get preferences => _t(
    'Preferences',
    'التفضيلات',
    nl: 'Voorkeuren',
    fr: 'Préférences',
    de: 'Präferenzen',
  );
  String get preferencesSubtitle => _t(
    'Theme, language, and display preferences',
    'تفضيلات المظهر واللغة والعرض',
    nl: 'Voorkeuren voor thema, taal en weergave',
    fr: 'Préférences de thème, de langue et d’affichage',
    de: 'Einstellungen für Design, Sprache und Anzeige',
  );
  String get versionControl => _t(
    'Version control',
    'إدارة الإصدارات',
    nl: 'Versiebeheer',
    fr: 'Gestion des versions',
    de: 'Versionsverwaltung',
  );
  String get versionControlSubtitle => _t(
    'Review the current app version and release history',
    'راجع إصدار التطبيق الحالي وسجل الإصدارات',
    nl: 'Bekijk de huidige appversie en releasegeschiedenis',
    fr: 'Consultez la version actuelle et l’historique des sorties',
    de: 'Aktuelle App-Version und Versionsverlauf anzeigen',
  );
  String get currentVersion => _t(
    'Current version',
    'الإصدار الحالي',
    nl: 'Huidige versie',
    fr: 'Version actuelle',
    de: 'Aktuelle Version',
  );
  String get latestRelease =>
      _t('Latest', 'الأحدث', nl: 'Nieuwste', fr: 'Dernière', de: 'Aktuell');
  String get releaseHistory => _t(
    'Release history',
    'سجل الإصدارات',
    nl: 'Releasegeschiedenis',
    fr: 'Historique des sorties',
    de: 'Versionsverlauf',
  );
  String releasedOn(String date) => _t(
    'Released $date',
    'صدر في $date',
    nl: 'Uitgebracht op $date',
    fr: 'Sortie le $date',
    de: 'Veröffentlicht am $date',
  );
  String get release1011Change1 => _t(
    'Moved Drivers and Restaurants management lists to dedicated paginated admin data and backend-supported filters.',
    'نقل قوائم إدارة السائقين والمطاعم إلى بيانات إدارية مخصصة ومقسمة إلى صفحات مع فلاتر مدعومة من الواجهة الخلفية.',
    nl: 'De beheer­lijsten voor chauffeurs en restaurants verplaatst naar afzonderlijke gepagineerde admingegevens en backendfilters.',
    fr: 'Listes de gestion des chauffeurs et restaurants basculées vers des données administrateur paginées et des filtres pris en charge par le backend.',
    de: 'Fahrer- und Restaurantlisten auf eigene paginierte Admin-Daten und vom Backend unterstützte Filter umgestellt.',
  );
  String get release1011Change2 => _t(
    'Aligned partner search with backend-supported names, phones, emails, vehicle plates, and restaurant owner contacts.',
    'توحيد بحث الشركاء مع الأسماء والهواتف والبريد الإلكتروني ولوحات المركبات وجهات اتصال مالكي المطاعم المدعومة من الواجهة الخلفية.',
    nl: 'Partnerzoeken afgestemd op backend-ondersteunde namen, telefoons, e-mails, kentekens en restaurantcontacten.',
    fr: 'Recherche des partenaires alignée sur les noms, téléphones, e-mails, plaques et contacts de propriétaires pris en charge par le backend.',
    de: 'Partnersuche an backend-unterstützte Namen, Telefone, E-Mails, Kennzeichen und Restaurantinhaberkontakte angepasst.',
  );
  String get release1011Change3 => _t(
    'Preserved the active partner tab, search, and filter context through detail navigation and browser back navigation.',
    'الحفاظ على تبويب الشركاء والبحث والفلاتر النشطة أثناء الانتقال إلى التفاصيل والعودة عبر المتصفح.',
    nl: 'Het actieve partnertabblad, zoeken en filters behouden bij detailnavigatie en teruggaan in de browser.',
    fr: 'Conservation de l’onglet partenaire, de la recherche et des filtres lors de la navigation vers les détails et du retour navigateur.',
    de: 'Aktiven Partner-Tab, Suche und Filter bei Detailnavigation und Browser-Zurück beibehalten.',
  );
  String get release1011Change4 => _t(
    'Added Firebase Messaging configuration and device-token registration for administrator notifications.',
    'إضافة إعدادات Firebase Messaging وتسجيل رمز الجهاز لإشعارات المسؤولين.',
    nl: 'Firebase Messaging-configuratie en apparaat-tokenregistratie toegevoegd voor beheerdersmeldingen.',
    fr: 'Ajout de la configuration Firebase Messaging et de l’enregistrement du jeton pour les notifications administrateur.',
    de: 'Firebase-Messaging-Konfiguration und Geräteregistrierung für Administratorbenachrichtigungen hinzugefügt.',
  );
  String get release1011Change5 => _t(
    'Added regression coverage for pagination, backend search parameters, formatted phone input, no-result states, and detail routes.',
    'إضافة اختبارات انحدار للصفحات ومعاملات البحث والفارمات المختلفة للهواتف وحالات عدم وجود النتائج ومسارات التفاصيل.',
    nl: 'Regressiedekking toegevoegd voor paginering, backendzoekparameters, opgemaakte telefoonnummers, lege resultaten en detailroutes.',
    fr: 'Ajout de tests de régression pour la pagination, les paramètres de recherche, les téléphones formatés, les résultats vides et les routes de détail.',
    de: 'Regressionstests für Paginierung, Backend-Suchparameter, formatierte Telefonnummern, leere Ergebnisse und Detailrouten ergänzt.',
  );
  String get release1010Change1 => _t(
    'Added a unified, focused Add User flow for driver and restaurant accounts.',
    'إضافة مسار موحد ومركز لإضافة حسابات السائقين والمطاعم.',
    nl: 'Een uniforme, gerichte gebruikersflow toegevoegd voor chauffeurs- en restaurantaccounts.',
    fr: 'Ajout d’un parcours unifié et ciblé pour créer des comptes chauffeur et restaurant.',
    de: 'Einen einheitlichen, fokussierten Ablauf zum Hinzufügen von Fahrer- und Restaurantkonten hinzugefügt.',
  );
  String get release1010Change2 => _t(
    'Made names mandatory and added secure generated passwords with copy support.',
    'جعل الاسم إلزامياً وإضافة إنشاء كلمات مرور آمنة مع إمكانية النسخ.',
    nl: 'Namen verplicht gemaakt en veilige gegenereerde wachtwoorden met kopieerfunctie toegevoegd.',
    fr: 'Nom rendu obligatoire et ajout de mots de passe sécurisés générés avec copie.',
    de: 'Namen verpflichtend gemacht und sichere generierte Passwörter mit Kopierfunktion hinzugefügt.',
  );
  String get release1010Change3 => _t(
    'Added password changes for drivers and restaurant owners with session revocation.',
    'إضافة تغيير كلمة المرور للسائقين ومالكي المطاعم مع إلغاء الجلسات القائمة.',
    nl: 'Wachtwoordwijzigingen toegevoegd voor chauffeurs en restauranteigenaren met intrekking van sessies.',
    fr: 'Ajout du changement de mot de passe pour chauffeurs et propriétaires avec révocation des sessions.',
    de: 'Passwortänderungen für Fahrer und Restaurantinhaber mit Sitzungswiderruf hinzugefügt.',
  );
  String get release1010Change4 => _t(
    'Added live configuration for OTP or password sign-in and required application updates.',
    'إضافة إعدادات مباشرة لتسجيل الدخول برمز OTP أو كلمة المرور وفرض تحديثات التطبيق.',
    nl: 'Live configuratie toegevoegd voor aanmelden met OTP of wachtwoord en verplichte app-updates.',
    fr: 'Ajout de la configuration dynamique pour la connexion par OTP ou mot de passe et les mises à jour obligatoires.',
    de: 'Live-Konfiguration für OTP- oder Passwortanmeldung und erforderliche App-Updates hinzugefügt.',
  );
  String get release1010Change5 => _t(
    'Added administrator application settings and expanded API and interface regression coverage.',
    'إضافة إعدادات التطبيق للمسؤول وتوسيع اختبارات الانحدار للواجهات وواجهات API.',
    nl: 'Beheerinstellingen voor de app en uitgebreidere regressiedekking voor API en interface toegevoegd.',
    fr: 'Ajout des paramètres administrateur et extension de la couverture de régression API et interface.',
    de: 'Administrator-App-Einstellungen und erweiterte API- und Oberflächen-Regressionstests hinzugefügt.',
  );
  String get release109Change1 => _t(
    'Added complete admin workflows for creating approved drivers and active restaurants.',
    'إضافة مسارات إدارية متكاملة لإنشاء سائقين معتمدين ومطاعم نشطة.',
    nl: 'Volledige beheerworkflows toegevoegd voor goedgekeurde chauffeurs en actieve restaurants.',
    fr: 'Ajout de parcours administrateur complets pour créer des chauffeurs approuvés et des restaurants actifs.',
    de: 'Vollständige Admin-Abläufe zum Erstellen genehmigter Fahrer und aktiver Restaurants hinzugefügt.',
  );
  String get release109Change2 => _t(
    'Added Google Places address search with structured location details and coordinates.',
    'إضافة البحث عن العناوين عبر Google Places مع تفاصيل الموقع والإحداثيات المنظمة.',
    nl: 'Google Places-adreszoekfunctie toegevoegd met gestructureerde locatiegegevens en coördinaten.',
    fr: 'Ajout de la recherche d’adresses Google Places avec détails structurés et coordonnées.',
    de: 'Google-Places-Adresssuche mit strukturierten Standortdaten und Koordinaten hinzugefügt.',
  );
  String get release109Change3 => _t(
    'Added international phone country pickers for driver, owner, and restaurant contacts.',
    'إضافة محددات الدولة الدولية لهواتف السائق والمالك والمطعم.',
    nl: 'Internationale landenkiezers toegevoegd voor telefoonnummers van chauffeur, eigenaar en restaurant.',
    fr: 'Ajout de sélecteurs de pays pour les téléphones du chauffeur, du propriétaire et du restaurant.',
    de: 'Internationale Länderauswahl für Fahrer-, Inhaber- und Restauranttelefonnummern hinzugefügt.',
  );
  String get release109Change4 => _t(
    'Limited vehicles to car and bike, required complete car details, and made taxi car-only.',
    'حصر المركبات في السيارة والدراجة، وإلزام بيانات السيارة الكاملة، وقصر خدمة التاكسي على السيارات.',
    nl: 'Voertuigen beperkt tot auto en fiets, volledige autogegevens verplicht en taxi alleen voor auto’s gemaakt.',
    fr: 'Véhicules limités à voiture et vélo, informations voiture obligatoires et taxi réservé aux voitures.',
    de: 'Fahrzeuge auf Auto und Fahrrad beschränkt, vollständige Autodaten vorgeschrieben und Taxi nur für Autos aktiviert.',
  );
  String get release109Change5 => _t(
    'Added Cloudinary uploads for required driver documents and restaurant assets with robust validation.',
    'إضافة رفع الملفات إلى Cloudinary لمستندات السائق المطلوبة وملفات المطعم مع تحقق شامل.',
    nl: 'Cloudinary-uploads toegevoegd voor verplichte chauffeursdocumenten en restaurantbestanden met grondige validatie.',
    fr: 'Ajout des importations Cloudinary pour les documents chauffeur obligatoires et les fichiers restaurant avec validation complète.',
    de: 'Cloudinary-Uploads für erforderliche Fahrerdokumente und Restaurantdateien mit robuster Validierung hinzugefügt.',
  );
  String get release108Change1 => _t(
    'Added a visible back button to the OTP verification screen.',
    'إضافة زر رجوع واضح إلى شاشة التحقق من رمز OTP.',
    nl: 'Een zichtbare terugknop toegevoegd aan het OTP-verificatiescherm.',
    fr: 'Ajout d’un bouton Retour visible sur l’écran de vérification OTP.',
    de: 'Eine sichtbare Zurück-Schaltfläche zum OTP-Bestätigungsbildschirm hinzugefügt.',
  );
  String get release108Change2 => _t(
    'Fixed Change phone number so it reliably returns administrators to sign-in.',
    'إصلاح خيار تغيير رقم الهاتف للعودة بموثوقية إلى شاشة تسجيل الدخول.',
    nl: 'Telefoonnummer wijzigen hersteld zodat beheerders betrouwbaar terugkeren naar aanmelden.',
    fr: 'Correction de Changer le numéro de téléphone afin de revenir fiablement à la connexion.',
    de: '„Telefonnummer ändern“ korrigiert, sodass Administratoren zuverlässig zur Anmeldung zurückkehren.',
  );
  String get release107Change1 => _t(
    'Redesigned the Partners workspace with a compact app bar, shared search toggle, partner switcher, status cards, and smoother list/map browsing.',
    'إعادة تصميم مساحة الشركاء مع شريط علوي مختصر، ومفتاح بحث مشترك، ومبدّل للشركاء، وبطاقات للحالات، وتصفح أسهل بين القائمة والخريطة.',
    nl: 'De Partner-werkruimte vernieuwd met een compacte appbalk, gedeelde zoekknop, partnerwisselaar, statuskaarten en soepelere lijst- en kaartweergave.',
    fr: 'Espace Partenaires repensé avec une barre d’application compacte, une recherche partagée, un sélecteur de partenaires, des cartes d’état et une navigation liste/carte plus fluide.',
    de: 'Den Partnerbereich mit kompakter App-Leiste, gemeinsamer Suche, Partner-Umschalter, Statuskarten und flüssigerer Listen-/Kartenansicht neu gestaltet.',
  );
  String get release107Change2 => _t(
    'Removed unreliable client-side city inference for drivers and kept driver filtering aligned with API-provided data.',
    'إزالة استنتاج المدينة غير الموثوق محلياً للسائقين وربط تصفية السائقين بالبيانات القادمة من واجهة API.',
    nl: 'Onbetrouwbare lokale stadsschatting voor chauffeurs verwijderd en chauffeursfilters afgestemd op API-gegevens.',
    fr: 'Suppression de l’inférence locale peu fiable de la ville des chauffeurs et alignement des filtres sur les données de l’API.',
    de: 'Unzuverlässige lokale Stadtableitung für Fahrer entfernt und Fahrerfilter an API-Daten ausgerichtet.',
  );
  String get release107Change3 => _t(
    'Added optional driver address support across models, lists, search, profiles, and detail views without replacing live GPS coordinates.',
    'إضافة دعم اختياري لعنوان السائق في النماذج والقوائم والبحث والملفات الشخصية والتفاصيل دون استبدال إحداثيات GPS المباشرة.',
    nl: 'Optionele adressen voor chauffeurs toegevoegd aan modellen, lijsten, zoekopdrachten, profielen en details zonder live GPS-coördinaten te vervangen.',
    fr: 'Ajout de l’adresse facultative du chauffeur dans les modèles, listes, recherches, profils et détails sans remplacer les coordonnées GPS en direct.',
    de: 'Optionale Fahreradressen in Modelle, Listen, Suche, Profile und Details aufgenommen, ohne Live-GPS-Koordinaten zu ersetzen.',
  );
  String get release107Change4 => _t(
    'Refined Orders with an app-bar search action, compact four-column stats, and a tighter filtering layout.',
    'تحسين شاشة الطلبات بإضافة إجراء بحث في الشريط العلوي وإحصاءات مختصرة من أربعة أعمدة وتخطيط تصفية أكثر إحكاماً.',
    nl: 'Bestellingen verfijnd met zoeken vanuit de appbalk, compacte statistieken in vier kolommen en een strakkere filterindeling.',
    fr: 'Écran Commandes amélioré avec recherche dans la barre d’application, statistiques compactes sur quatre colonnes et filtres plus resserrés.',
    de: 'Bestellungen mit Suche in der App-Leiste, kompakten Statistiken in vier Spalten und einer übersichtlicheren Filteranordnung verbessert.',
  );
  String get release107Change5 => _t(
    'Optimized Overview statistics into two-column mobile cards and improved responsive spacing across admin sections.',
    'تحسين إحصاءات النظرة العامة إلى بطاقات من عمودين على الهاتف وتحسين المسافات المتجاوبة في أقسام الإدارة.',
    nl: 'Overzichtsstatistieken geoptimaliseerd naar kaarten met twee kolommen op mobiel en responsieve ruimte in beheersecties verbeterd.',
    fr: 'Statistiques de la vue d’ensemble optimisées en cartes à deux colonnes sur mobile et espacements responsifs améliorés dans les sections d’administration.',
    de: 'Übersichtsstatistiken auf Mobilgeräten als zweispaltige Karten optimiert und responsive Abstände in den Admin-Bereichen verbessert.',
  );
  String get release106Change1 => _t(
    'Aligned dashboard totals and summaries so paginated data no longer shows conflicting numbers.',
    'توحيد إجماليات لوحة التحكم وملخصاتها لمنع تعارض الأرقام الناتج عن البيانات المقسّمة إلى صفحات.',
    nl: 'Dashboardtotalen en samenvattingen op elkaar afgestemd zodat gepagineerde gegevens geen tegenstrijdige aantallen meer tonen.',
    fr: 'Harmonisation des totaux et des résumés du tableau de bord afin d’éviter les chiffres contradictoires liés à la pagination.',
    de: 'Dashboard-Gesamtsummen und Zusammenfassungen angeglichen, damit paginierte Daten keine widersprüchlichen Zahlen mehr anzeigen.',
  );
  String get release106Change2 => _t(
    'Loaded all driver pages before calculating management totals and status counts.',
    'تحميل جميع صفحات السائقين قبل حساب إجماليات الإدارة وأعداد الحالات.',
    nl: 'Alle chauffeurpagina’s geladen voordat beheertotalen en statusaantallen worden berekend.',
    fr: 'Chargement de toutes les pages de chauffeurs avant le calcul des totaux et des statuts de gestion.',
    de: 'Alle Fahrerseiten geladen, bevor Verwaltungs- und Statussummen berechnet werden.',
  );
  String get release106Change3 => _t(
    'Updated release metadata and localized dashboard summaries.',
    'تحديث بيانات الإصدار وملخصات لوحة التحكم المترجمة.',
    nl: 'Releasegegevens en gelokaliseerde dashboardsamenvattingen bijgewerkt.',
    fr: 'Mise à jour des métadonnées de sortie et des résumés localisés du tableau de bord.',
    de: 'Release-Metadaten und lokalisierte Dashboard-Zusammenfassungen aktualisiert.',
  );
  String get release105Change1 => _t(
    'Added pricing policy management with create, edit, detail, and delete workflows.',
    'إضافة إدارة سياسات التسعير مع مسارات الإنشاء والتعديل والتفاصيل والحذف.',
    nl: 'Prijsbeleid toegevoegd met workflows voor aanmaken, bewerken, details en verwijderen.',
    fr: 'Ajout de la gestion des politiques tarifaires avec création, modification, détails et suppression.',
    de: 'Preisrichtlinien mit Workflows zum Erstellen, Bearbeiten, Anzeigen und Löschen hinzugefügt.',
  );
  String get release105Change2 => _t(
    'Added a shared country selector with country-aware data refresh across admin views.',
    'إضافة محدد دول مشترك مع تحديث البيانات حسب الدولة في شاشات الإدارة.',
    nl: 'Een gedeelde landenkiezer toegevoegd met landafhankelijke gegevensvernieuwing in beheerpagina’s.',
    fr: 'Ajout d’un sélecteur de pays partagé avec actualisation des données selon le pays dans les vues d’administration.',
    de: 'Eine gemeinsame Länderauswahl mit länderabhängiger Datenaktualisierung in den Admin-Ansichten hinzugefügt.',
  );
  String get release105Change3 => _t(
    'Expanded dashboard operations and improved localization and profile settings.',
    'توسيع عمليات لوحة التحكم وتحسين الترجمة وإعدادات الملف الشخصي.',
    nl: 'Dashboardfuncties uitgebreid en lokalisatie en profielinstellingen verbeterd.',
    fr: 'Extension des opérations du tableau de bord et amélioration de la localisation et des paramètres du profil.',
    de: 'Dashboard-Funktionen erweitert und Lokalisierung sowie Profileinstellungen verbessert.',
  );
  String get release103Change1 => _t(
    'Hardened OTP authentication and admin session handling.',
    'تعزيز مصادقة رمز التحقق وإدارة جلسة المشرف.',
    nl: 'OTP-authenticatie en beheer van beheerderssessies versterkt.',
    fr: 'Renforcement de l’authentification OTP et de la gestion des sessions administrateur.',
    de: 'OTP-Authentifizierung und Verwaltung von Admin-Sitzungen verbessert.',
  );
  String get release103Change2 => _t(
    'Improved authentication error handling and added regression coverage for request and verification flows.',
    'تحسين معالجة أخطاء المصادقة وإضافة اختبارات لمسارات طلب رمز التحقق والتحقق منه.',
    nl: 'Foutafhandeling voor authenticatie verbeterd en regressietests voor aanvraag- en verificatiestromen toegevoegd.',
    fr: 'Amélioration de la gestion des erreurs d’authentification et ajout de tests de régression pour les flux de demande et de vérification.',
    de: 'Fehlerbehandlung bei der Authentifizierung verbessert und Regressionstests für Anforderungs- und Verifizierungsabläufe hinzugefügt.',
  );
  String get release102Change1 => _t(
    'Scoped OTP request and verification payloads to admin users.',
    'تقييد حمولات طلب رمز التحقق والتحقق منه على مستخدمي الإدارة.',
    nl: 'OTP-aanvragen en verificatiepayloads beperkt tot beheerders.',
    fr: 'Les payloads de demande et de vérification OTP sont désormais réservés aux administrateurs.',
    de: 'OTP-Anfrage- und Verifizierungspayloads auf Admin-Benutzer beschränkt.',
  );
  String get release102Change2 => _t(
    'Added API/auth regression coverage and release metadata.',
    'إضافة اختبارات تراجعية للمصادقة وواجهة API وبيانات الإصدار.',
    nl: 'API- en auth-regressietests en releasegegevens toegevoegd.',
    fr: 'Ajout de tests de régression pour l’API et l’authentification ainsi que des métadonnées de sortie.',
    de: 'API- und Authentifizierungs-Regressionstests sowie Release-Metadaten hinzugefügt.',
  );
  String get release101Change1 => _t(
    'Updated the app version and profile release metadata.',
    'تحديث إصدار التطبيق وبيانات الإصدار في الملف الشخصي.',
    nl: 'Appversie en releasegegevens in het profiel bijgewerkt.',
    fr: 'Mise à jour de la version de l’application et des métadonnées de sortie du profil.',
    de: 'App-Version und Release-Metadaten im Profil aktualisiert.',
  );
  String get release100Change1 => _t(
    'Initial release with authentication, dashboard monitoring, approvals, and support tools.',
    'الإصدار الأول مع المصادقة ومراقبة لوحة التحكم وأدوات الموافقات والدعم.',
    nl: 'Eerste release met authenticatie, dashboardmonitoring, goedkeuringen en ondersteuningstools.',
    fr: 'Version initiale avec authentification, suivi du tableau de bord, approbations et outils de support.',
    de: 'Erste Version mit Authentifizierung, Dashboard-Überwachung, Freigaben und Support-Werkzeugen.',
  );
  String get pricingPoliciesActionSubtitle => _t(
    'Configure delivery pricing rules',
    'إعداد قواعد تسعير التوصيل',
    nl: 'Prijsregels voor bezorging instellen',
    fr: 'Configurer les règles tarifaires de livraison',
    de: 'Preisregeln für Lieferungen konfigurieren',
  );
  String get preferencesActionSubtitle => _t(
    'Theme, language, and display',
    'المظهر واللغة والعرض',
    nl: 'Thema, taal en weergave',
    fr: 'Thème, langue et affichage',
    de: 'Design, Sprache und Anzeige',
  );
  String get supportActionSubtitle => _t(
    'Get help and contact support',
    'الحصول على المساعدة والتواصل مع الدعم',
    nl: 'Hulp en contact met ondersteuning',
    fr: 'Obtenir de l’aide et contacter le support',
    de: 'Hilfe erhalten und Support kontaktieren',
  );
  String get showDetails => _t(
    'Show details',
    'إظهار التفاصيل',
    nl: 'Details tonen',
    fr: 'Afficher les détails',
    de: 'Details anzeigen',
  );
  String get hideDetails => _t(
    'Hide details',
    'إخفاء التفاصيل',
    nl: 'Details verbergen',
    fr: 'Masquer les détails',
    de: 'Details ausblenden',
  );
  String get signOut => _t(
    'Sign out',
    'تسجيل الخروج',
    nl: 'Uitloggen',
    fr: 'Déconnexion',
    de: 'Abmelden',
  );

  // ─── Sign In ──────────────────────────────────────────────────
  String get adminDashboard => _t(
    'Admin Dashboard',
    'لوحة تحكم المشرف',
    nl: 'Beheerdersdashboard',
    fr: 'Tableau de bord admin',
    de: 'Admin-Dashboard',
  );
  String get manageDescription => _t(
    'Manage drivers, restaurants, orders, and support from one place.',
    'إدارة السائقين والمطاعم والطلبات والدعم من مكان واحد.',
    nl: 'Beheer chauffeurs, restaurants, bestellingen en ondersteuning vanuit één plek.',
    fr: 'Gérez les chauffeurs, restaurants, commandes et le support depuis un seul endroit.',
    de: 'Verwalten Sie Fahrer, Restaurants, Bestellungen und Support von einem Ort aus.',
  );
  String get welcomeBack => _t(
    'Welcome back',
    'مرحبًا بعودتك',
    nl: 'Welkom terug',
    fr: 'Bon retour',
    de: 'Willkommen zurück',
  );
  String get enterPhoneToSignIn => _t(
    'Enter your phone number to sign in',
    'أدخل رقم هاتفك لتسجيل الدخول',
    nl: 'Voer uw telefoonnummer in om in te loggen',
    fr: 'Entrez votre numéro de téléphone pour vous connecter',
    de: 'Geben Sie Ihre Telefonnummer ein, um sich anzumelden',
  );
  String get phoneNumber => _t(
    'Phone Number',
    'رقم الهاتف',
    nl: 'Telefoonnummer',
    fr: 'Numéro de téléphone',
    de: 'Telefonnummer',
  );
  String get sendOtp => _t(
    'Send OTP',
    'إرسال رمز التحقق',
    nl: 'OTP verzenden',
    fr: 'Envoyer OTP',
    de: 'OTP senden',
  );
  String get enterYourPhone => _t(
    'Enter your phone number',
    'أدخل رقم هاتفك',
    nl: 'Voer uw telefoonnummer in',
    fr: 'Entrez votre numéro de téléphone',
    de: 'Geben Sie Ihre Telefonnummer ein',
  );

  // ─── OTP ──────────────────────────────────────────────────────
  String get verifyOtp => _t(
    'Verify OTP',
    'التحقق من الرمز',
    nl: 'OTP verifiëren',
    fr: 'Vérifier OTP',
    de: 'OTP verifizieren',
  );
  String enterCodeSentTo(String phone) => _t(
    'Enter the code sent to $phone',
    'أدخل الرمز المرسل إلى $phone',
    nl: 'Voer de code in die is verzonden naar $phone',
    fr: 'Entrez le code envoyé au $phone',
    de: 'Geben Sie den Code ein, der an $phone gesendet wurde',
  );
  String get testOtpLabel => _t(
    'Test OTP: ',
    'رمز اختبار: ',
    nl: 'Test OTP: ',
    fr: 'OTP de test : ',
    de: 'Test-OTP: ',
  );
  String get otpCode => _t(
    'OTP Code',
    'رمز التحقق',
    nl: 'OTP-code',
    fr: 'Code OTP',
    de: 'OTP-Code',
  );
  String get enterOtpCode => _t(
    'Enter the OTP code',
    'أدخل رمز التحقق',
    nl: 'Voer de OTP-code in',
    fr: 'Entrez le code OTP',
    de: 'Geben Sie den OTP-Code ein',
  );
  String get verify => _t(
    'Verify',
    'تحقق',
    nl: 'Verifiëren',
    fr: 'Vérifier',
    de: 'Verifizieren',
  );
  String get changePhoneNumber => _t(
    'Change phone number',
    'تغيير رقم الهاتف',
    nl: 'Telefoonnummer wijzigen',
    fr: 'Changer le numéro de téléphone',
    de: 'Telefonnummer ändern',
  );

  // ─── Sign Out Dialog ──────────────────────────────────────────
  String get signOutConfirm => _t(
    'Are you sure you want to sign out?',
    'هل أنت متأكد أنك تريد تسجيل الخروج؟',
    nl: 'Weet u zeker dat u wilt uitloggen?',
    fr: 'Êtes-vous sûr de vouloir vous déconnecter ?',
    de: 'Sind Sie sicher, dass Sie sich abmelden möchten?',
  );
  String get cancel => _t(
    'Cancel',
    'إلغاء',
    nl: 'Annuleren',
    fr: 'Annuler',
    de: 'Abbrechen',
  );

  // ─── Dashboard ────────────────────────────────────────────────
  String get overviewSubtitle => _t(
    "Here's what's happening across your platform today.",
    'إليك ما يحدث على منصتك اليوم.',
    nl: 'Dit is wat er vandaag op uw platform gebeurt.',
    fr: "Voici ce qui se passe sur votre plateforme aujourd'hui.",
    de: 'Das passiert heute auf Ihrer Plattform.',
  );
  String get totalOrders => _t(
    'Total Orders',
    'إجمالي الطلبات',
    nl: 'Totaal aantal bestellingen',
    fr: 'Total des commandes',
    de: 'Bestellungen insgesamt',
  );
  String get driversOnline => _t(
    'Drivers Online',
    'السائقون المتصلون',
    nl: 'Chauffeurs online',
    fr: 'Chauffeurs en ligne',
    de: 'Fahrer online',
  );
  String get restaurants => _t(
    'Restaurants',
    'المطاعم',
    nl: 'Restaurants',
    fr: 'Restaurants',
    de: 'Restaurants',
  );
  String get pendingItems => _t(
    'Pending Items',
    'عناصر معلّقة',
    nl: 'Openstaande items',
    fr: 'Éléments en attente',
    de: 'Ausstehende Elemente',
  );
  String get ordersByStatus => _t(
    'Orders by Status',
    'الطلبات حسب الحالة',
    nl: 'Bestellingen op status',
    fr: 'Commandes par statut',
    de: 'Bestellungen nach Status',
  );
  String get total =>
      _t('total', 'الإجمالي', nl: 'totaal', fr: 'total', de: 'gesamt');
  String get noOrderData => _t(
    'No order data available',
    'لا تتوفر بيانات للطلبات',
    nl: 'Geen bestelgegevens beschikbaar',
    fr: 'Aucune donnée de commande disponible',
    de: 'Keine Bestelldaten verfügbar',
  );
  String get orders => _t(
    'orders',
    'طلبات',
    nl: 'bestellingen',
    fr: 'commandes',
    de: 'Bestellungen',
  );
  String get ordersNav => _t(
    'Orders',
    'الطلبات',
    nl: 'Bestellingen',
    fr: 'Commandes',
    de: 'Bestellungen',
  );
  String get ordersTitle => _t(
    'Orders',
    'الطلبات',
    nl: 'Bestellingen',
    fr: 'Commandes',
    de: 'Bestellingen',
  );
  String ordersSubtitle(int shown, int total) => _t(
    '$shown shown of $total orders',
    '$shown معروض من $total طلب',
    nl: '$shown weergegeven van $total bestellingen',
    fr: '$shown affichées sur $total commandes',
    de: '$shown von $total Bestellungen angezeigt',
  );
  String ordersTotalSummary(int total) => _t(
    '$total total orders',
    'إجمالي الطلبات: $total',
    nl: '$total bestellingen in totaal',
    fr: '$total commandes au total',
    de: '$total Bestellungen insgesamt',
  );
  String get searchOrders => _t(
    'Search orders...',
    'ابحث في الطلبات...',
    nl: 'Bestellingen zoeken...',
    fr: 'Rechercher des commandes...',
    de: 'Bestellungen suchen...',
  );
  String get clear =>
      _t('Clear', 'مسح', nl: 'Wissen', fr: 'Effacer', de: 'Leeren');
  String get orderType => _t(
    'Order type',
    'نوع الطلب',
    nl: 'Besteltype',
    fr: 'Type de commande',
    de: 'Bestelltyp',
  );
  String get allTypes => _t(
    'All types',
    'كل الأنواع',
    nl: 'Alle typen',
    fr: 'Tous les types',
    de: 'Alle Typen',
  );
  String get allOrderStatuses => _t(
    'All statuses',
    'كل الحالات',
    nl: 'Alle statussen',
    fr: 'Tous les statuts',
    de: 'Alle Status',
  );
  String get activeOrders => _t(
    'Active orders',
    'الطلبات النشطة',
    nl: 'Actieve bestellingen',
    fr: 'Commandes actives',
    de: 'Aktive Bestellungen',
  );
  String get visibleAmount => _t(
    'Visible amount',
    'إجمالي المعروض',
    nl: 'Zichtbaar bedrag',
    fr: 'Montant visible',
    de: 'Sichtbarer Betrag',
  );
  String get noOrdersFound => _t(
    'No orders found',
    'لم يتم العثور على طلبات',
    nl: 'Geen bestellingen gevonden',
    fr: 'Aucune commande trouvée',
    de: 'Keine Bestellungen gefunden',
  );
  String get ordersPermissionDeniedSubtitle => _t(
    'Order access is restricted for this account',
    'الوصول إلى الطلبات مقيد لهذا الحساب',
    nl: 'Besteltoegang is beperkt voor dit account',
    fr: "L'accès aux commandes est limité pour ce compte",
    de: 'Der Bestellzugriff ist für dieses Konto eingeschränkt',
  );
  String get ordersPermissionDeniedTitle => _t(
    'Order access is restricted',
    'الوصول إلى الطلبات مقيد',
    nl: 'Besteltoegang is beperkt',
    fr: 'Accès aux commandes limité',
    de: 'Bestellzugriff eingeschränkt',
  );
  String get ordersPermissionDeniedBody => _t(
    'This account can open the admin dashboard, but the API is not granting permission to view admin orders. Grant order access, then retry.',
    'يمكن لهذا الحساب فتح لوحة الإدارة، لكن واجهة API لا تمنحه صلاحية عرض طلبات الإدارة. امنح صلاحية الطلبات ثم أعد المحاولة.',
    nl: 'Dit account kan het beheerdersdashboard openen, maar de API geeft geen toestemming om adminbestellingen te bekijken. Geef besteltoegang en probeer het opnieuw.',
    fr: "Ce compte peut ouvrir le tableau de bord admin, mais l'API ne lui accorde pas l'autorisation de voir les commandes admin. Accordez l'accès aux commandes, puis réessayez.",
    de: 'Dieses Konto kann das Admin-Dashboard öffnen, aber die API erlaubt keinen Zugriff auf Admin-Bestellungen. Gewähren Sie Bestellzugriff und versuchen Sie es erneut.',
  );
  String orderNumber(int id) => _t(
    'Order #$id',
    'طلب #$id',
    nl: 'Bestelling #$id',
    fr: 'Commande n° $id',
    de: 'Bestellung #$id',
  );
  String pageNumber(int page) => _t(
    'Page $page',
    'الصفحة $page',
    nl: 'Pagina $page',
    fr: 'Page $page',
    de: 'Seite $page',
  );
  String get previousPage => _t(
    'Previous page',
    'الصفحة السابقة',
    nl: 'Vorige pagina',
    fr: 'Page précédente',
    de: 'Vorherige Seite',
  );
  String get nextPage => _t(
    'Next page',
    'الصفحة التالية',
    nl: 'Volgende pagina',
    fr: 'Page suivante',
    de: 'Nächste Seite',
  );
  String get orderDetails => _t(
    'Order details',
    'تفاصيل الطلب',
    nl: 'Bestelgegevens',
    fr: 'Détails de la commande',
    de: 'Bestelldetails',
  );
  String get customer =>
      _t('Customer', 'العميل', nl: 'Klant', fr: 'Client', de: 'Kunde');
  String get accepted => _t(
    'Accepted',
    'مقبول',
    nl: 'Geaccepteerd',
    fr: 'Acceptée',
    de: 'Akzeptiert',
  );
  String get searchingForDriver => _t(
    'Searching for driver',
    'جار البحث عن سائق',
    nl: 'Zoeken naar chauffeur',
    fr: 'Recherche de chauffeur',
    de: 'Fahrer wird gesucht',
  );
  String get driverNotificationSent => _t(
    'Driver notified',
    'تم إشعار السائق',
    nl: 'Chauffeur geïnformeerd',
    fr: 'Chauffeur notifié',
    de: 'Fahrer benachrichtigt',
  );
  String get onTheWay => _t(
    'On the way',
    'في الطريق',
    nl: 'Onderweg',
    fr: 'En route',
    de: 'Unterwegs',
  );
  String get delivered => _t(
    'Delivered',
    'تم التسليم',
    nl: 'Bezorgd',
    fr: 'Livrée',
    de: 'Geliefert',
  );
  String get completed => _t(
    'Completed',
    'مكتمل',
    nl: 'Voltooid',
    fr: 'Terminée',
    de: 'Abgeschlossen',
  );
  String get rejected =>
      _t('Rejected', 'مرفوض', nl: 'Afgewezen', fr: 'Rejetée', de: 'Abgelehnt');
  String get expired =>
      _t('Expired', 'منتهي', nl: 'Verlopen', fr: 'Expirée', de: 'Abgelaufen');
  String get cancelled => _t(
    'Cancelled',
    'ملغى',
    nl: 'Geannuleerd',
    fr: 'Annulée',
    de: 'Storniert',
  );
  String get preparing => _t(
    'Preparing',
    'قيد التحضير',
    nl: 'In bereiding',
    fr: 'En préparation',
    de: 'In Zubereitung',
  );
  String get ready =>
      _t('Ready', 'جاهز', nl: 'Klaar', fr: 'Prête', de: 'Bereit');
  String get pickedUp => _t(
    'Picked up',
    'تم الاستلام',
    nl: 'Opgehaald',
    fr: 'Récupérée',
    de: 'Abgeholt',
  );
  String get restaurantDelivered => _t(
    'Restaurant delivered',
    'تم التسليم من المطعم',
    nl: 'Door restaurant bezorgd',
    fr: 'Livrée par le restaurant',
    de: 'Vom Restaurant geliefert',
  );
  String orderStatusLabel(String status, {bool isPickup = false}) {
    final normalized = status.trim().toUpperCase().replaceAll(
      RegExp(r'[\s-]+'),
      '_',
    );
    return switch (normalized) {
      'PENDING' => pending,
      'SEARCHING_FOR_DRIVER' => searchingForDriver,
      'DRIVER_NOTIFICATION_SENT' => driverNotificationSent,
      'ACCEPTED' => accepted,
      'PREPARING' => preparing,
      'READY' => ready,
      'PICKED_UP' => pickedUp,
      'ON_THE_WAY' => onTheWay,
      'DELIVERED' => isPickup ? pickedUp : delivered,
      'RESTAURANT_DELIVERED' =>
        isPickup ? readyForPickup : restaurantDelivered,
      'COMPLETED' => completed,
      'CANCELLED' || 'CANCELED' => cancelled,
      'REJECTED' => rejected,
      'EXPIRED' => expired,
      _ => _titleCaseStatus(normalized),
    };
  }

  String _titleCaseStatus(String value) {
    return value
        .toLowerCase()
        .split('_')
        .where((part) => part.isNotEmpty)
        .map((part) => '${part[0].toUpperCase()}${part.substring(1)}')
        .join(' ');
  }

  String get cash =>
      _t('Cash', 'نقدا', nl: 'Contant', fr: 'Espèces', de: 'Bar');
  String get card => _t('Card', 'بطاقة', nl: 'Kaart', fr: 'Carte', de: 'Karte');
  String get other =>
      _t('Other', 'أخرى', nl: 'Overig', fr: 'Autre', de: 'Andere');
  String get paid =>
      _t('Paid', 'مدفوع', nl: 'Betaald', fr: 'Payée', de: 'Bezahlt');
  String get unpaid => _t(
    'Unpaid',
    'غير مدفوع',
    nl: 'Onbetaald',
    fr: 'Non payée',
    de: 'Unbezahlt',
  );
  String get route =>
      _t('Route', 'المسار', nl: 'Route', fr: 'Itinéraire', de: 'Route');
  String get people =>
      _t('People', 'الأشخاص', nl: 'Personen', fr: 'Personnes', de: 'Personen');
  String get pricing =>
      _t('Pricing', 'التسعير', nl: 'Prijs', fr: 'Tarification', de: 'Preise');
  String get dispatch => _t(
    'Dispatch',
    'الإرسال',
    nl: 'Dispatch',
    fr: 'Répartition',
    de: 'Disposition',
  );
  String get pickupAddress => _t(
    'Pickup address',
    'عنوان الاستلام',
    nl: 'Ophaaladres',
    fr: 'Adresse de prise en charge',
    de: 'Abholadresse',
  );
  String get dropoffAddress => _t(
    'Dropoff address',
    'عنوان التسليم',
    nl: 'Afleveradres',
    fr: 'Adresse de livraison',
    de: 'Lieferadresse',
  );
  String get assignedDriver => _t(
    'Assigned driver',
    'السائق المعين',
    nl: 'Toegewezen chauffeur',
    fr: 'Chauffeur assigné',
    de: 'Zugewiesener Fahrer',
  );
  String get unassignedDriver => _t(
    'Unassigned driver',
    'لا يوجد سائق معين',
    nl: 'Geen chauffeur toegewezen',
    fr: 'Aucun chauffeur assigné',
    de: 'Kein Fahrer zugewiesen',
  );
  String get unknownCustomer => _t(
    'Unknown customer',
    'عميل غير معروف',
    nl: 'Onbekende klant',
    fr: 'Client inconnu',
    de: 'Unbekannter Kunde',
  );
  String get unknownRestaurant => _t(
    'Unknown restaurant',
    'مطعم غير معروف',
    nl: 'Onbekend restaurant',
    fr: 'Restaurant inconnu',
    de: 'Unbekanntes Restaurant',
  );
  String get deliveryInstructions => _t(
    'Delivery instructions',
    'تعليمات التسليم',
    nl: 'Bezorginstructies',
    fr: 'Instructions de livraison',
    de: 'Lieferhinweise',
  );
  String get noDeliveryInstructions => _t(
    'No delivery instructions',
    'لا توجد تعليمات تسليم',
    nl: 'Geen bezorginstructies',
    fr: 'Aucune instruction de livraison',
    de: 'Keine Lieferhinweise',
  );
  String get subtotal => _t(
    'Subtotal',
    'المجموع الفرعي',
    nl: 'Subtotaal',
    fr: 'Sous-total',
    de: 'Zwischensumme',
  );
  String get deliveryFee => _t(
    'Delivery fee',
    'رسوم التوصيل',
    nl: 'Bezorgkosten',
    fr: 'Frais de livraison',
    de: 'Liefergebühr',
  );
  String get discount =>
      _t('Discount', 'الخصم', nl: 'Korting', fr: 'Remise', de: 'Rabatt');
  String get tip =>
      _t('Tip', 'إكرامية', nl: 'Fooi', fr: 'Pourboire', de: 'Trinkgeld');
  String get coupon =>
      _t('Coupon', 'قسيمة', nl: 'Coupon', fr: 'Coupon', de: 'Coupon');
  String get totalAmount => _t(
    'Total amount',
    'المبلغ الإجمالي',
    nl: 'Totaalbedrag',
    fr: 'Montant total',
    de: 'Gesamtbetrag',
  );
  String get payment =>
      _t('Payment', 'الدفع', nl: 'Betaling', fr: 'Paiement', de: 'Zahlung');
  String get packageDetails => _t(
    'Package details',
    'تفاصيل الطرد',
    nl: 'Pakketgegevens',
    fr: 'Détails du colis',
    de: 'Paketdetails',
  );
  String get packageSize =>
      _t('Size', 'الحجم', nl: 'Grootte', fr: 'Taille', de: 'Größe');
  String get packageWeight =>
      _t('Weight', 'الوزن', nl: 'Gewicht', fr: 'Poids', de: 'Gewicht');
  String get packageContent =>
      _t('Content', 'المحتوى', nl: 'Inhoud', fr: 'Contenu', de: 'Inhalt');
  String get requestedVehicle => _t(
    'Requested vehicle',
    'المركبة المطلوبة',
    nl: 'Gevraagd voertuig',
    fr: 'Véhicule demandé',
    de: 'Gewünschtes Fahrzeug',
  );
  String get requestedDelivery => _t(
    'Requested delivery',
    'التوصيل المطلوب',
    nl: 'Gevraagde bezorging',
    fr: 'Livraison demandée',
    de: 'Gewünschte Lieferung',
  );
  String get carSize => _t(
    'Car size',
    'حجم السيارة',
    nl: 'Autogrootte',
    fr: 'Taille de voiture',
    de: 'Autogröße',
  );
  String get orderItems => _t(
    'Order items',
    'عناصر الطلب',
    nl: 'Bestelitems',
    fr: 'Articles de commande',
    de: 'Bestellpositionen',
  );
  String get noItems => _t(
    'No items',
    'لا توجد عناصر',
    nl: 'Geen items',
    fr: 'Aucun article',
    de: 'Keine Positionen',
  );
  String get unitPrice => _t(
    'Unit price',
    'سعر الوحدة',
    nl: 'Eenheidsprijs',
    fr: 'Prix unitaire',
    de: 'Stückpreis',
  );
  String get orderMode => _t(
    'Order mode',
    'وضع الطلب',
    nl: 'Bestelmodus',
    fr: 'Mode de commande',
    de: 'Bestellmodus',
  );
  String get manual =>
      _t('Manual', 'يدوي', nl: 'Handmatig', fr: 'Manuel', de: 'Manuell');
  String get automatic => _t(
    'Automatic',
    'تلقائي',
    nl: 'Automatisch',
    fr: 'Automatique',
    de: 'Automatisch',
  );
  String get dispatchStarted => _t(
    'Dispatch started',
    'بدأ الإرسال',
    nl: 'Dispatch gestart',
    fr: 'Répartition démarrée',
    de: 'Disposition gestartet',
  );
  String get updatedAt => _t(
    'Updated',
    'تم التحديث',
    nl: 'Bijgewerkt',
    fr: 'Mise à jour',
    de: 'Aktualisiert',
  );
  String get statusHistory => _t(
    'Status history',
    'سجل الحالة',
    nl: 'Statusgeschiedenis',
    fr: 'Historique des statuts',
    de: 'Statusverlauf',
  );
  String get fleetStatus => _t(
    'Fleet Status',
    'حالة الأسطول',
    nl: 'Vlootstatus',
    fr: 'État de la flotte',
    de: 'Flottenstatus',
  );
  String get driversOnlineLabel => _t(
    'drivers online',
    'سائقون متصلون',
    nl: 'chauffeurs online',
    fr: 'chauffeurs en ligne',
    de: 'Fahrer online',
  );
  String get totalDrivers => _t(
    'Total drivers',
    'إجمالي السائقين',
    nl: 'Totaal chauffeurs',
    fr: 'Total chauffeurs',
    de: 'Fahrer gesamt',
  );
  String get online =>
      _t('Online', 'متصل', nl: 'Online', fr: 'En ligne', de: 'Online');
  String get offline =>
      _t('Offline', 'غير متصل', nl: 'Offline', fr: 'Hors ligne', de: 'Offline');
  String get activeDrivers => _t(
    'Active Drivers',
    'السائقون النشطون',
    nl: 'Actieve chauffeurs',
    fr: 'Chauffeurs actifs',
    de: 'Aktive Fahrer',
  );
  String get shown =>
      _t('shown', 'معروض', nl: 'getoond', fr: 'affichés', de: 'angezeigt');
  String get noDriversAvailable => _t(
    'No drivers available',
    'لا يوجد سائقون متاحون',
    nl: 'Geen chauffeurs beschikbaar',
    fr: 'Aucun chauffeur disponible',
    de: 'Keine Fahrer verfügbar',
  );
  String get needsAttention => _t(
    'Needs Attention',
    'يحتاج إلى الانتباه',
    nl: 'Aandacht vereist',
    fr: 'Nécessite votre attention',
    de: 'Erfordert Aufmerksamkeit',
  );
  String get pendingDriverApprovals => _t(
    'Pending driver approvals',
    'طلبات اعتماد السائقين المعلّقة',
    nl: 'Openstaande chauffeursgoedkeuringen',
    fr: 'Approbations de chauffeurs en attente',
    de: 'Ausstehende Fahrergenehmigungen',
  );
  String get pendingRestaurantApprovals => _t(
    'Pending restaurant approvals',
    'طلبات اعتماد المطاعم المعلّقة',
    nl: 'Openstaande restaurantgoedkeuringen',
    fr: 'Approbations de restaurants en attente',
    de: 'Ausstehende Restaurantgenehmigungen',
  );
  String get openSupportTickets => _t(
    'Open support tickets',
    'تذاكر الدعم المفتوحة',
    nl: 'Open supporttickets',
    fr: 'Tickets de support ouverts',
    de: 'Offene Support-Tickets',
  );
  String get retry => _t(
    'Retry',
    'إعادة المحاولة',
    nl: 'Opnieuw proberen',
    fr: 'Réessayer',
    de: 'Erneut versuchen',
  );
  String get noOrdersData => _t(
    'No orders data',
    'لا توجد بيانات للطلبات',
    nl: 'Geen bestelgegevens',
    fr: 'Aucune donnée de commande',
    de: 'Keine Bestelldaten',
  );
  String restaurantsTotalSummary(int total) => _t(
    '$total total restaurants',
    'إجمالي المطاعم: $total',
    nl: '$total restaurants in totaal',
    fr: '$total restaurants au total',
    de: '$total Restaurants insgesamt',
  );
  String get noRestaurantsLoaded => _t(
    'No restaurants loaded',
    'لم يتم تحميل المطاعم',
    nl: 'Geen restaurants geladen',
    fr: 'Aucun restaurant chargé',
    de: 'Keine Restaurants geladen',
  );

  String restaurantsScreenSub(int total, int active, int open) => _t(
    '$total restaurants - $active active - $open open now',
    '$total مطاعم - $active نشط - $open مفتوح الآن',
    nl: '$total restaurants - $active actief - $open nu open',
    fr: '$total restaurants - $active actifs - $open ouverts',
    de: '$total Restaurants - $active aktiv - $open jetzt offen',
  );
  String get restaurant => _t(
    'Restaurant',
    'مطعم',
    nl: 'Restaurant',
    fr: 'Restaurant',
    de: 'Restaurant',
  );
  String get restaurantDetails => _t(
    'Restaurant Details',
    'تفاصيل المطعم',
    nl: 'Restaurantdetails',
    fr: 'Details du restaurant',
    de: 'Restaurantdetails',
  );
  String get restaurantInfo => _t(
    'Restaurant Info',
    'معلومات المطعم',
    nl: 'Restaurantinformatie',
    fr: 'Informations du restaurant',
    de: 'Restaurantinformationen',
  );
  String get disableRestaurant => _t(
    'Disable restaurant',
    'تعطيل المطعم',
    nl: 'Restaurant uitschakelen',
    fr: 'Désactiver le restaurant',
    de: 'Restaurant deaktivieren',
  );
  String get enableRestaurant => _t(
    'Enable restaurant',
    'تفعيل المطعم',
    nl: 'Restaurant inschakelen',
    fr: 'Activer le restaurant',
    de: 'Restaurant aktivieren',
  );
  String get disableRestaurantConfirmation => _t(
    'Disable this restaurant? Customers will no longer see it or place new orders. Existing orders will not be cancelled automatically.',
    'هل تريد تعطيل هذا المطعم؟ لن يتمكن العملاء من رؤيته أو إنشاء طلبات جديدة. لن تُلغى الطلبات الحالية تلقائياً.',
    nl: 'Dit restaurant uitschakelen? Klanten kunnen het niet meer zien of nieuwe bestellingen plaatsen. Bestaande bestellingen worden niet automatisch geannuleerd.',
    fr: 'Désactiver ce restaurant ? Les clients ne pourront plus le voir ni passer de nouvelles commandes. Les commandes existantes ne seront pas annulées automatiquement.',
    de: 'Dieses Restaurant deaktivieren? Kunden können es nicht mehr sehen oder neue Bestellungen aufgeben. Bestehende Bestellungen werden nicht automatisch storniert.',
  );
  String get enableRestaurantConfirmation => _t(
    'Enable this restaurant? Customers will be able to see it and place new orders again. Existing orders will not be changed.',
    'هل تريد تفعيل هذا المطعم؟ سيتمكن العملاء من رؤيته وإنشاء طلبات جديدة مرة أخرى. لن تتغير الطلبات الحالية.',
    nl: 'Dit restaurant inschakelen? Klanten kunnen het weer zien en nieuwe bestellingen plaatsen. Bestaande bestellingen worden niet gewijzigd.',
    fr: 'Activer ce restaurant ? Les clients pourront à nouveau le voir et passer de nouvelles commandes. Les commandes existantes ne seront pas modifiées.',
    de: 'Dieses Restaurant aktivieren? Kunden können es wieder sehen und neue Bestellungen aufgeben. Bestehende Bestellungen werden nicht geändert.',
  );
  String get restaurantStatusUpdating => _t(
    'Updating restaurant status...',
    'جارٍ تحديث حالة المطعم...',
    nl: 'Restaurantstatus wordt bijgewerkt...',
    fr: 'Mise à jour du statut du restaurant...',
    de: 'Restaurantstatus wird aktualisiert...',
  );
  String get restaurantStatusUpdated => _t(
    'Restaurant status updated.',
    'تم تحديث حالة المطعم.',
    nl: 'Restaurantstatus bijgewerkt.',
    fr: 'Statut du restaurant mis à jour.',
    de: 'Restaurantstatus aktualisiert.',
  );
  String get restaurantStatusNotChanged => _t(
    'The backend returned a different status. Refresh the restaurant and try again.',
    'أعاد الخادم حالة مختلفة. حدّث المطعم وحاول مرة أخرى.',
    nl: 'De server gaf een andere status terug. Vernieuw het restaurant en probeer het opnieuw.',
    fr: 'Le serveur a renvoyé un statut différent. Actualisez le restaurant et réessayez.',
    de: 'Das Backend hat einen anderen Status zurückgegeben. Aktualisieren Sie das Restaurant und versuchen Sie es erneut.',
  );
  String get restaurantActiveStatusDescription => _t(
    'Customers can see this restaurant and place new orders.',
    'يمكن للعملاء رؤية هذا المطعم وإنشاء طلبات جديدة.',
    nl: 'Klanten kunnen dit restaurant zien en nieuwe bestellingen plaatsen.',
    fr: 'Les clients peuvent voir ce restaurant et passer de nouvelles commandes.',
    de: 'Kunden können dieses Restaurant sehen und neue Bestellungen aufgeben.',
  );
  String get restaurantInactiveStatusDescription => _t(
    'This restaurant is hidden from customer discovery and new checkout attempts. Existing orders are unchanged.',
    'هذا المطعم مخفي عن اكتشاف العملاء ومحاولات الدفع الجديدة. لا تتغير الطلبات الحالية.',
    nl: 'Dit restaurant is verborgen voor klanten en nieuwe checkoutpogingen. Bestaande bestellingen blijven ongewijzigd.',
    fr: 'Ce restaurant est masqué de la découverte client et des nouvelles tentatives de paiement. Les commandes existantes restent inchangées.',
    de: 'Dieses Restaurant ist für Kunden und neue Checkout-Versuche verborgen. Bestehende Bestellungen bleiben unverändert.',
  );
  String get restaurantPendingStatusDescription => _t(
    'This restaurant is still in onboarding. Continue the pending workflow from Approvals.',
    'هذا المطعم لا يزال قيد الإعداد. تابع سير العمل المعلّق من صفحة الموافقات.',
    nl: 'Dit restaurant bevindt zich nog in de onboarding. Ga verder via Goedkeuringen.',
    fr: 'Ce restaurant est encore en cours d’intégration. Poursuivez le workflow en attente depuis les approbations.',
    de: 'Dieses Restaurant befindet sich noch im Onboarding. Setzen Sie den offenen Workflow unter Genehmigungen fort.',
  );
  String get restaurantNoLongerExists => _t(
    'This restaurant no longer exists. The restaurant list was refreshed.',
    'لم يعد هذا المطعم موجوداً. تم تحديث قائمة المطاعم.',
    nl: 'Dit restaurant bestaat niet meer. De restaurantlijst is vernieuwd.',
    fr: 'Ce restaurant n’existe plus. La liste des restaurants a été actualisée.',
    de: 'Dieses Restaurant existiert nicht mehr. Die Restaurantliste wurde aktualisiert.',
  );
  String get restaurantAdminPermissionDenied => _t(
    'You do not have permission to change restaurant status.',
    'ليس لديك صلاحية تغيير حالة المطعم.',
    nl: 'U heeft geen toestemming om de restaurantstatus te wijzigen.',
    fr: 'Vous n’avez pas l’autorisation de modifier le statut du restaurant.',
    de: 'Sie haben keine Berechtigung, den Restaurantstatus zu ändern.',
  );
  String get restaurantActionUnauthorized => _t(
    'Your session has expired. Please sign in again.',
    'انتهت صلاحية جلستك. يرجى تسجيل الدخول مرة أخرى.',
    nl: 'Uw sessie is verlopen. Meld u opnieuw aan.',
    fr: 'Votre session a expiré. Veuillez vous reconnecter.',
    de: 'Ihre Sitzung ist abgelaufen. Bitte melden Sie sich erneut an.',
  );
  String get restaurantStatusRetry => _t(
    'The restaurant status could not be confirmed. Refresh the restaurant before trying again.',
    'تعذر تأكيد حالة المطعم. حدّث المطعم قبل المحاولة مرة أخرى.',
    nl: 'De restaurantstatus kon niet worden bevestigd. Vernieuw het restaurant voordat u het opnieuw probeert.',
    fr: 'Le statut du restaurant n’a pas pu être confirmé. Actualisez le restaurant avant de réessayer.',
    de: 'Der Restaurantstatus konnte nicht bestätigt werden. Aktualisieren Sie das Restaurant, bevor Sie es erneut versuchen.',
  );
  String get searchRestaurants => _t(
    'Search restaurants...',
    'ابحث عن المطاعم...',
    nl: 'Restaurants zoeken...',
    fr: 'Rechercher des restaurants...',
    de: 'Restaurants suchen...',
  );
  String get active =>
      _t('Active', 'نشط', nl: 'Actief', fr: 'Actif', de: 'Aktiv');
  String get inactive =>
      _t('Inactive', 'غير نشط', nl: 'Inactief', fr: 'Inactif', de: 'Inaktiv');
  String get approved => _t(
    'Approved',
    'موافق عليه',
    nl: 'Goedgekeurd',
    fr: 'Approuvé',
    de: 'Genehmigt',
  );
  String get openNow => _t(
    'Open now',
    'مفتوح الآن',
    nl: 'Nu open',
    fr: 'Ouvert',
    de: 'Jetzt offen',
  );
  String get closedNow => _t(
    'Closed now',
    'مغلق الآن',
    nl: 'Nu gesloten',
    fr: 'Fermé',
    de: 'Jetzt geschlossen',
  );
  String get allStatuses => _t(
    'All statuses',
    'كل الحالات',
    nl: 'Alle statussen',
    fr: 'Tous les statuts',
    de: 'Alle Status',
  );
  String get allCities => _t(
    'All cities',
    'كل المدن',
    nl: 'Alle steden',
    fr: 'Toutes les villes',
    de: 'Alle Städte',
  );
  String get openingHours => _t(
    'Opening Hours',
    'ساعات العمل',
    nl: 'Openingstijden',
    fr: 'Horaires',
    de: 'Öffnungszeiten',
  );
  String get workingHours => _t(
    'Working Hours',
    'ساعات العمل',
    nl: 'Werkuren',
    fr: 'Heures de travail',
    de: 'Arbeitszeiten',
  );
  String get noRestaurantsMatchFilters => _t(
    'No restaurants match your filters',
    'لا توجد مطاعم تطابق الفلاتر',
    nl: 'Geen restaurants passen bij uw filters',
    fr: 'Aucun restaurant ne correspond aux filtres',
    de: 'Keine Restaurants entsprechen den Filtern',
  );
  String get noHoursAvailable => _t(
    'No hours available',
    'لا توجد ساعات عمل',
    nl: 'Geen openingstijden beschikbaar',
    fr: 'Aucun horaire disponible',
    de: 'Keine Zeiten verfügbar',
  );
  String openUntil(String time) => _t(
    'Open until $time',
    'مفتوح حتى $time',
    nl: 'Open tot $time',
    fr: 'Ouvert jusqu a $time',
    de: 'Offen bis $time',
  );
  String opensTodayAt(String time) => _t(
    'Opens today at $time',
    'يفتح اليوم في $time',
    nl: 'Opent vandaag om $time',
    fr: 'Ouvre aujourd hui a $time',
    de: 'Öffnet heute um $time',
  );
  String opensDayAt(String day, String time) => _t(
    'Opens $day at $time',
    'يفتح $day في $time',
    nl: 'Opent $day om $time',
    fr: 'Ouvre $day a $time',
    de: 'Öffnet $day um $time',
  );
  String get ownerUser => _t(
    'Owner user',
    'حساب المالك',
    nl: 'Eigenaar',
    fr: 'Utilisateur proprietaire',
    de: 'Inhaber-Benutzer',
  );
  String get currentHoursStatus => _t(
    'Hours status',
    'حالة الدوام',
    nl: 'Urenstatus',
    fr: 'Statut des horaires',
    de: 'Zeitstatus',
  );
  String get yes => _t('Yes', 'نعم', nl: 'Ja', fr: 'Oui', de: 'Ja');
  String get no => _t('No', 'لا', nl: 'Nee', fr: 'Non', de: 'Nein');
  String get address =>
      _t('Address', 'العنوان', nl: 'Adres', fr: 'Adresse', de: 'Adresse');
  String get label =>
      _t('Label', 'التسمية', nl: 'Label', fr: 'Libelle', de: 'Bezeichnung');
  String get fullAddress => _t(
    'Full address',
    'العنوان الكامل',
    nl: 'Volledig adres',
    fr: 'Adresse complete',
    de: 'Vollständige Adresse',
  );
  String get streetName =>
      _t('Street', 'الشارع', nl: 'Straat', fr: 'Rue', de: 'Straße');
  String get houseNumber => _t(
    'House number',
    'رقم المنزل',
    nl: 'Huisnummer',
    fr: 'Numero',
    de: 'Hausnummer',
  );
  String get city =>
      _t('City', 'المدينة', nl: 'Stad', fr: 'Ville', de: 'Stadt');
  String get postalCode => _t(
    'Postal code',
    'الرمز البريدي',
    nl: 'Postcode',
    fr: 'Code postal',
    de: 'Postleitzahl',
  );
  String get country =>
      _t('Country', 'البلد', nl: 'Land', fr: 'Pays', de: 'Land');
  String get coordinates => _t(
    'Coordinates',
    'الإحداثيات',
    nl: 'Coordinaten',
    fr: 'Coordonnees',
    de: 'Koordinaten',
  );
  String weekdayName(String key) {
    return switch (key) {
      'monday' => _t(
        'Monday',
        'الاثنين',
        nl: 'Maandag',
        fr: 'Lundi',
        de: 'Montag',
      ),
      'tuesday' => _t(
        'Tuesday',
        'الثلاثاء',
        nl: 'Dinsdag',
        fr: 'Mardi',
        de: 'Dienstag',
      ),
      'wednesday' => _t(
        'Wednesday',
        'الأربعاء',
        nl: 'Woensdag',
        fr: 'Mercredi',
        de: 'Mittwoch',
      ),
      'thursday' => _t(
        'Thursday',
        'الخميس',
        nl: 'Donderdag',
        fr: 'Jeudi',
        de: 'Donnerstag',
      ),
      'friday' => _t(
        'Friday',
        'الجمعة',
        nl: 'Vrijdag',
        fr: 'Vendredi',
        de: 'Freitag',
      ),
      'saturday' => _t(
        'Saturday',
        'السبت',
        nl: 'Zaterdag',
        fr: 'Samedi',
        de: 'Samstag',
      ),
      'sunday' => _t(
        'Sunday',
        'الأحد',
        nl: 'Zondag',
        fr: 'Dimanche',
        de: 'Sonntag',
      ),
      _ => key,
    };
  }

  // Dynamic dashboard strings
  String driversCountSummary(int total, int online, int offline) => _t(
    '$total total · $online online',
    '$total إجمالي · $online متصل',
    nl: '$total totaal · $online online',
    fr: '$total au total · $online en ligne',
    de: '$total gesamt · $online online',
  );
  String driversStat(int total, int offline) => _t(
    '$total total · $offline offline',
    '$total إجمالي · $offline غير متصل',
    nl: '$total totaal · $offline offline',
    fr: '$total au total · $offline hors ligne',
    de: '$total gesamt · $offline offline',
  );
  String pendingItemsSub(int drivers, int restaurants) => _t(
    '$drivers drivers · $restaurants restaurants',
    '$drivers سائقون · $restaurants مطاعم',
    nl: '$drivers chauffeurs · $restaurants restaurants',
    fr: '$drivers chauffeurs · $restaurants restaurants',
    de: '$drivers Fahrer · $restaurants Restaurants',
  );

  // ─── Drivers Screen ───────────────────────────────────────────
  String driversScreenSub(int total, int online, int offline) => _t(
    '$total drivers - $online online - $offline offline',
    '$total سائقون - $online متصلون - $offline غير متصلين',
    nl: '$total chauffeurs - $online online - $offline offline',
    fr: '$total chauffeurs - $online en ligne - $offline hors ligne',
    de: '$total Fahrer - $online online - $offline offline',
  );
  String driversScreenSubWithSuspended(
    int total,
    int online,
    int offline,
    int suspended,
  ) => _t(
    '$total drivers - $online online - $offline offline - $suspended suspended',
    '$total سائقون - $online متصلون - $offline غير متصلين - $suspended معلّقون',
    nl: '$total chauffeurs - $online online - $offline offline - $suspended opgeschort',
    fr: '$total chauffeurs - $online en ligne - $offline hors ligne - $suspended suspendus',
    de: '$total Fahrer - $online online - $offline offline - $suspended gesperrt',
  );
  String get searchByNameOrPhone => _t(
    'Search by name or phone...',
    'البحث بالاسم أو الهاتف...',
    nl: 'Zoeken op naam of telefoon...',
    fr: 'Rechercher par nom ou téléphone...',
    de: 'Nach Name oder Telefon suchen...',
  );
  String get all =>
      _t('All', 'الكل', nl: 'Alle', fr: 'Tous', de: 'Alle');
  String get driver => _t(
    'Driver',
    'السائق',
    nl: 'Chauffeur',
    fr: 'Chauffeur',
    de: 'Fahrer',
  );
  String get status => _t(
    'Status',
    'الحالة',
    nl: 'Status',
    fr: 'Statut',
    de: 'Status',
  );
  String get phone => _t(
    'Phone',
    'الهاتف',
    nl: 'Telefoon',
    fr: 'Téléphone',
    de: 'Telefon',
  );
  String get location => _t(
    'Location',
    'الموقع',
    nl: 'Locatie',
    fr: 'Emplacement',
    de: 'Standort',
  );
  String get noDriversMatchFilters => _t(
    'No drivers match your filters',
    'لا يوجد سائقون مطابقون للفلاتر',
    nl: 'Geen chauffeurs komen overeen met uw filters',
    fr: 'Aucun chauffeur ne correspond à vos filtres',
    de: 'Keine Fahrer entsprechen Ihren Filtern',
  );
  String get noLocation => _t(
    'No location',
    'لا يوجد موقع',
    nl: 'Geen locatie',
    fr: 'Aucun emplacement',
    de: 'Kein Standort',
  );
  String get allDriversOffline => _t(
    'All drivers are currently offline',
    'جميع السائقين غير متصلين حالياً',
    nl: 'Alle chauffeurs zijn momenteel offline',
    fr: 'Tous les chauffeurs sont actuellement hors ligne',
    de: 'Alle Fahrer sind derzeit offline',
  );
  String driversOfflineHint(int total) => _t(
    '$total registered drivers - locations appear when drivers go online',
    '$total سائقون مسجلون - تظهر المواقع عندما يتصل السائقون',
    nl: '$total geregistreerde chauffeurs - locaties verschijnen wanneer chauffeurs online gaan',
    fr: '$total chauffeurs enregistrés - les emplacements apparaissent lorsque les chauffeurs se connectent',
    de: '$total registrierte Fahrer - Standorte erscheinen, wenn Fahrer online gehen',
  );
  String get mapView =>
      _t('Map', 'خريطة', nl: 'Kaart', fr: 'Carte', de: 'Karte');
  String get listView => _t(
    'List',
    'قائمة',
    nl: 'Lijst',
    fr: 'Liste',
    de: 'Liste',
  );
  String get noLocationsAvailable => _t(
    'No driver locations available',
    'لا توجد مواقع سائقين متاحة',
    nl: 'Geen chauffeurlocaties beschikbaar',
    fr: 'Aucun emplacement de chauffeur disponible',
    de: 'Keine Fahrerstandorte verfügbar',
  );
  String get allRegions => _t(
    'All Regions',
    'جميع المناطق',
    nl: 'Alle regio\'s',
    fr: 'Toutes les régions',
    de: 'Alle Regionen',
  );
  String get otherRegion => _t(
    'Other',
    'أخرى',
    nl: 'Overig',
    fr: 'Autre',
    de: 'Sonstige',
  );
  String driversInRegion(int count) => _t(
    '$count drivers',
    '$count سائقين',
    nl: '$count chauffeurs',
    fr: '$count chauffeurs',
    de: '$count Fahrer',
  );

  // ─── Approvals Screen ─────────────────────────────────────────
  String applicationsWaitingReview(int count) => _t(
    '$count applications waiting for review',
    '$count طلبات في انتظار المراجعة',
    nl: '$count aanvragen wachten op beoordeling',
    fr: '$count demandes en attente de révision',
    de: '$count Anträge warten auf Überprüfung',
  );
  String get pending => _t(
    'Pending',
    'معلّق',
    nl: 'In afwachting',
    fr: 'En attente',
    de: 'Ausstehend',
  );
  String statusLabel(String s) {
    final normalized = s.trim().toUpperCase().replaceAll(
      RegExp(r'[\s-]+'),
      '_',
    );
    final localizedStatus = switch (normalized) {
      'PENDING' => pending,
      'APPROVED' => approved,
      'REJECTED' => rejected,
      'SUSPENDED' => suspended,
      'ACTIVE' => active,
      'INACTIVE' => inactive,
      'CLOSED' => closed,
      _ => s,
    };
    return switch (locale.languageCode) {
      'ar' => 'الحالة: $localizedStatus',
      'nl' => 'Status: $localizedStatus',
      'fr' => 'Statut : $localizedStatus',
      'de' => 'Status: $localizedStatus',
      _ => 'Status: $localizedStatus',
    };
  }

  String get decline => _t(
    'Decline',
    'رفض',
    nl: 'Afwijzen',
    fr: 'Refuser',
    de: 'Ablehnen',
  );
  String get approve => _t(
    'Approve',
    'قبول',
    nl: 'Goedkeuren',
    fr: 'Approuver',
    de: 'Genehmigen',
  );
  String get activate => _t(
    'Activate',
    'تفعيل',
    nl: 'Activeren',
    fr: 'Activer',
    de: 'Aktivieren',
  );
  String get suspend => _t(
    'Suspend',
    'تعليق',
    nl: 'Opschorten',
    fr: 'Suspendre',
    de: 'Sperren',
  );
  String get suspendDriver => _t(
    'Suspend Driver',
    'تعليق السائق',
    nl: 'Chauffeur opschorten',
    fr: 'Suspendre le chauffeur',
    de: 'Fahrer sperren',
  );
  String get activateDriver => _t(
    'Activate Driver',
    'تفعيل السائق',
    nl: 'Chauffeur activeren',
    fr: 'Activer le chauffeur',
    de: 'Fahrer aktivieren',
  );
  String get suspended => _t(
    'Suspended',
    'معلّق',
    nl: 'Opgeschort',
    fr: 'Suspendu',
    de: 'Gesperrt',
  );
  String get actions => _t(
    'Actions',
    'إجراءات',
    nl: 'Acties',
    fr: 'Actions',
    de: 'Aktionen',
  );
  String get allCaughtUp => _t(
    'All caught up',
    'تم الانتهاء من الكل',
    nl: 'Alles bijgewerkt',
    fr: 'Tout est à jour',
    de: 'Alles erledigt',
  );
  String get noPendingApplications => _t(
    'No pending applications to review',
    'لا توجد طلبات معلقة للمراجعة',
    nl: 'Geen openstaande aanvragen om te beoordelen',
    fr: 'Aucune demande en attente à examiner',
    de: 'Keine ausstehenden Anträge zur Überprüfung',
  );

  // ─── Request Detail Screen ───────────────────────────────────
  String get requestDetails => _t(
    'Request Details',
    'تفاصيل الطلب',
    nl: 'Aanvraagdetails',
    fr: 'Détails de la demande',
    de: 'Anfragedetails',
  );
  String get driverRequest => _t(
    'Driver Request',
    'طلب سائق',
    nl: 'Chauffeursaanvraag',
    fr: 'Demande de chauffeur',
    de: 'Fahreranfrage',
  );
  String get restaurantRequest => _t(
    'Restaurant Request',
    'طلب مطعم',
    nl: 'Restaurantaanvraag',
    fr: 'Demande de restaurant',
    de: 'Restaurantanfrage',
  );
  String get vehicleType => _t(
    'Vehicle Type',
    'نوع المركبة',
    nl: 'Voertuigtype',
    fr: 'Type de véhicule',
    de: 'Fahrzeugtyp',
  );
  String get serviceTypes => _t(
    'Service Types',
    'أنواع الخدمات',
    nl: 'Servicetypes',
    fr: 'Types de service',
    de: 'Diensttypen',
  );
  String get food => _t(
    'Food',
    'طعام',
    nl: 'Eten',
    fr: 'Nourriture',
    de: 'Essen',
  );
  String get shipping => _t(
    'Shipping',
    'شحن',
    nl: 'Verzending',
    fr: 'Livraison',
    de: 'Versand',
  );
  String get taxi =>
      _t('Taxi', 'تاكسي', nl: 'Taxi', fr: 'Taxi', de: 'Taxi');
  String get documents => _t(
    'Documents',
    'المستندات',
    nl: 'Documenten',
    fr: 'Documents',
    de: 'Dokumente',
  );
  String get drivingLicense => _t(
    'Driving License',
    'رخصة القيادة',
    nl: 'Rijbewijs',
    fr: 'Permis de conduire',
    de: 'Führerschein',
  );
  String get idDocument => _t(
    'ID Document',
    'وثيقة الهوية',
    nl: 'Identiteitsbewijs',
    fr: "Pièce d'identité",
    de: 'Ausweisdokument',
  );
  String get healthInsuranceDocument => _t(
    'Health Insurance Document',
    'وثيقة التأمين الصحي',
    nl: 'Zorgverzekeringsdocument',
    fr: "Document d'assurance santé",
    de: 'Krankenversicherungsdokument',
  );
  String get addressDocument => _t(
    'Address Document',
    'وثيقة العنوان',
    nl: 'Adresdocument',
    fr: "Document d'adresse",
    de: 'Adressdokument',
  );
  String get bankDocument => _t(
    'Bank Document',
    'وثيقة البنك',
    nl: 'Bankdocument',
    fr: 'Document bancaire',
    de: 'Bankdokument',
  );
  String get otherDocuments => _t(
    'Other Documents',
    'مستندات أخرى',
    nl: 'Overige documenten',
    fr: 'Autres documents',
    de: 'Andere Dokumente',
  );
  String get noDocumentsUploaded => _t(
    'No documents uploaded',
    'لم يتم رفع مستندات',
    nl: 'Geen documenten geüpload',
    fr: 'Aucun document téléchargé',
    de: 'Keine Dokumente hochgeladen',
  );
  String get contactInfo => _t(
    'Contact Info',
    'معلومات الاتصال',
    nl: 'Contactgegevens',
    fr: 'Coordonnées',
    de: 'Kontaktdaten',
  );
  String get submittedDate => _t(
    'Submitted',
    'تاريخ التقديم',
    nl: 'Ingediend',
    fr: 'Soumis',
    de: 'Eingereicht',
  );
  String get registeredDate => _t(
    'Registered',
    'تاريخ التسجيل',
    nl: 'Geregistreerd',
    fr: 'Inscrit',
    de: 'Registriert',
  );
  String get loadingDetails => _t(
    'Loading details...',
    'جاري تحميل التفاصيل...',
    nl: 'Details laden...',
    fr: 'Chargement des détails...',
    de: 'Details werden geladen...',
  );
  String get failedToLoadDetails => _t(
    'Failed to load details',
    'فشل تحميل التفاصيل',
    nl: 'Kan details niet laden',
    fr: 'Échec du chargement des détails',
    de: 'Details konnten nicht geladen werden',
  );
  String get notProvided => _t(
    'Not provided',
    'غير متوفر',
    nl: 'Niet opgegeven',
    fr: 'Non fourni',
    de: 'Nicht angegeben',
  );
  String get viewDocument =>
      _t('View', 'عرض', nl: 'Bekijken', fr: 'Voir', de: 'Ansehen');
  String get bike => _t(
    'Bike',
    'دراجة',
    nl: 'Fiets',
    fr: 'Vélo',
    de: 'Fahrrad',
  );
  String get motorcycle => _t(
    'Motorcycle',
    'دراجة نارية',
    nl: 'Motor',
    fr: 'Moto',
    de: 'Motorrad',
  );
  String get car =>
      _t('Car', 'سيارة', nl: 'Auto', fr: 'Voiture', de: 'Auto');
  String get van => _t(
    'Van',
    'فان',
    nl: 'Bestelbus',
    fr: 'Camionnette',
    de: 'Transporter',
  );

  // ─── Support Screen ───────────────────────────────────────────
  String supportSub(int open, int inProgress, int resolved) => _t(
    '$open open · $inProgress in progress · $resolved resolved',
    '$open مفتوح · $inProgress قيد التنفيذ · $resolved تم الحل',
    nl: '$open open · $inProgress in behandeling · $resolved opgelost',
    fr: '$open ouvert · $inProgress en cours · $resolved résolu',
    de: '$open offen · $inProgress in Bearbeitung · $resolved gelöst',
  );
  String get open => _t(
    'Open',
    'مفتوح',
    nl: 'Open',
    fr: 'Ouvert',
    de: 'Offen',
  );
  String get inProgress => _t(
    'In Progress',
    'قيد التنفيذ',
    nl: 'In behandeling',
    fr: 'En cours',
    de: 'In Bearbeitung',
  );
  String get resolved => _t(
    'Resolved',
    'تم الحل',
    nl: 'Opgelost',
    fr: 'Résolu',
    de: 'Gelöst',
  );
  String get closed => _t(
    'Closed',
    'مغلق',
    nl: 'Gesloten',
    fr: 'Fermé',
    de: 'Geschlossen',
  );
  String get refresh => _t(
    'Refresh',
    'تحديث',
    nl: 'Vernieuwen',
    fr: 'Actualiser',
    de: 'Aktualisieren',
  );
  String get noTicketsFound => _t(
    'No tickets found',
    'لم يتم العثور على تذاكر',
    nl: 'Geen tickets gevonden',
    fr: 'Aucun ticket trouvé',
    de: 'Keine Tickets gefunden',
  );
  String get selectATicket => _t(
    'Select a ticket',
    'اختر تذكرة',
    nl: 'Selecteer een ticket',
    fr: 'Sélectionnez un ticket',
    de: 'Ticket auswählen',
  );
  String get writeReply => _t(
    'Write a reply...',
    'اكتب ردًا...',
    nl: 'Schrijf een antwoord...',
    fr: 'Écrire une réponse...',
    de: 'Antwort schreiben...',
  );
  String get reply => _t(
    'Reply',
    'رد',
    nl: 'Antwoorden',
    fr: 'Répondre',
    de: 'Antworten',
  );
  String get markResolved => _t(
    'Mark Resolved',
    'تم الحل',
    nl: 'Markeer als opgelost',
    fr: 'Marquer comme résolu',
    de: 'Als gelöst markieren',
  );
  String get close => _t(
    'Close',
    'إغلاق',
    nl: 'Sluiten',
    fr: 'Fermer',
    de: 'Schließen',
  );
  String get low => _t(
    'Low',
    'منخفض',
    nl: 'Laag',
    fr: 'Faible',
    de: 'Niedrig',
  );
  String get medium => _t(
    'Medium',
    'متوسط',
    nl: 'Gemiddeld',
    fr: 'Moyen',
    de: 'Mittel',
  );
  String get high => _t(
    'High',
    'مرتفع',
    nl: 'Hoog',
    fr: 'Élevé',
    de: 'Hoch',
  );
  String get urgent => _t(
    'Urgent',
    'عاجل',
    nl: 'Urgent',
    fr: 'Urgent',
    de: 'Dringend',
  );
  String failedToSend(String e) => _t(
    'Failed to send: $e',
    'فشل في الإرسال: $e',
    nl: 'Verzenden mislukt: $e',
    fr: "Échec de l'envoi : $e",
    de: 'Senden fehlgeschlagen: $e',
  );
  String failedToUpdate(String e) => _t(
    'Failed to update: $e',
    'فشل في التحديث: $e',
    nl: 'Bijwerken mislukt: $e',
    fr: 'Échec de la mise à jour : $e',
    de: 'Aktualisierung fehlgeschlagen: $e',
  );

  // ─── Ticket Detail Screen ─────────────────────────────────────
  String get ticketDetails => _t(
    'Ticket Details',
    'تفاصيل التذكرة',
    nl: 'Ticketdetails',
    fr: 'Détails du ticket',
    de: 'Ticket-Details',
  );
  String get priority => _t(
    'Priority',
    'الأولوية',
    nl: 'Prioriteit',
    fr: 'Priorité',
    de: 'Priorität',
  );
  String get category => _t(
    'Category',
    'الفئة',
    nl: 'Categorie',
    fr: 'Catégorie',
    de: 'Kategorie',
  );
  String get requester => _t(
    'Requester',
    'مقدم الطلب',
    nl: 'Aanvrager',
    fr: 'Demandeur',
    de: 'Anfragender',
  );
  String get created => _t(
    'Created',
    'تم الإنشاء',
    nl: 'Aangemaakt',
    fr: 'Créé',
    de: 'Erstellt',
  );
  String get lastActivity => _t(
    'Last Activity',
    'آخر نشاط',
    nl: 'Laatste activiteit',
    fr: 'Dernière activité',
    de: 'Letzte Aktivität',
  );
  String get closedAt => _t(
    'Closed',
    'تم الإغلاق',
    nl: 'Gesloten',
    fr: 'Fermé',
    de: 'Geschlossen',
  );
  String get conversation => _t(
    'Conversation',
    'المحادثة',
    nl: 'Gesprek',
    fr: 'Conversation',
    de: 'Konversation',
  );
  String noMessages(int id) => _t(
    'No messages yet for ticket #$id',
    'لا توجد رسائل بعد للتذكرة #$id',
    nl: 'Nog geen berichten voor ticket #$id',
    fr: 'Aucun message pour le ticket #$id',
    de: 'Noch keine Nachrichten für Ticket #$id',
  );
  String get assignedTo => _t(
    'Assigned To',
    'مسند إلى',
    nl: 'Toegewezen aan',
    fr: 'Assigné à',
    de: 'Zugewiesen an',
  );
  String get unassigned => _t(
    'Unassigned',
    'غير مسند',
    nl: 'Niet toegewezen',
    fr: 'Non assigné',
    de: 'Nicht zugewiesen',
  );
  String get relatedOrder => _t(
    'Order',
    'الطلب',
    nl: 'Bestelling',
    fr: 'Commande',
    de: 'Bestellung',
  );
  String get relatedRestaurant => _t(
    'Restaurant',
    'المطعم',
    nl: 'Restaurant',
    fr: 'Restaurant',
    de: 'Restaurant',
  );
  String get relatedDriver => _t(
    'Driver',
    'السائق',
    nl: 'Chauffeur',
    fr: 'Chauffeur',
    de: 'Fahrer',
  );
  String nAttachments(int n) => _t(
    '$n attachment${n == 1 ? '' : 's'}',
    '$n مرفق${n == 1 ? '' : 'ات'}',
    nl: '$n bijlage${n == 1 ? '' : 'n'}',
    fr: '$n pièce${n == 1 ? '' : 's'} jointe${n == 1 ? '' : 's'}',
    de: '$n Anhang${n == 1 ? '' : 'e'}',
  );

  // ─── Profile Screen ───────────────────────────────────────────
  String get accountInfo => _t(
    'Account',
    'الحساب',
    nl: 'Account',
    fr: 'Compte',
    de: 'Konto',
  );
  String get email => _t(
    'Email',
    'البريد الإلكتروني',
    nl: 'E-mail',
    fr: 'E-mail',
    de: 'E-Mail',
  );
  String get name =>
      _t('Name', 'الاسم', nl: 'Naam', fr: 'Nom', de: 'Name');
  String get roles => _t(
    'Roles',
    'الأدوار',
    nl: 'Rollen',
    fr: 'Rôles',
    de: 'Rollen',
  );
  String get verified => _t(
    'Verified',
    'موثق',
    nl: 'Geverifieerd',
    fr: 'Vérifié',
    de: 'Verifiziert',
  );
  String get notVerified => _t(
    'Not verified',
    'غير موثق',
    nl: 'Niet geverifieerd',
    fr: 'Non vérifié',
    de: 'Nicht verifiziert',
  );
  String get memberSince => _t(
    'Member since',
    'عضو منذ',
    nl: 'Lid sinds',
    fr: 'Membre depuis',
    de: 'Mitglied seit',
  );
  String get version => _t(
    'Version',
    'الالٷم',
    nl: 'Versie',
    fr: 'Version',
    de: 'Version',
  );
  String get releaseDate => _t(
    'Release date',
    'تال٬ورلال',
    nl: 'Releasedatum',
    fr: 'Date de sortie',
    de: 'Verßentlichungsdatum',
  );
  String formatReleaseDate(DateTime date) {
    final month = switch (locale.languageCode) {
      'ar' => const [
        '',
        'يناير',
        'فبراير',
        'مارس',
        'أبريل',
        'مايو',
        'يونيو',
        'يوليو',
        'أغسطس',
        'سبتمبر',
        'أكتوبر',
        'نوفمبر',
        'ديسمبر',
      ][date.month],
      'nl' => const [
        '',
        'januari',
        'februari',
        'maart',
        'april',
        'mei',
        'juni',
        'juli',
        'augustus',
        'september',
        'oktober',
        'november',
        'december',
      ][date.month],
      'fr' => const [
        '',
        'janvier',
        'février',
        'mars',
        'avril',
        'mai',
        'juin',
        'juillet',
        'août',
        'septembre',
        'octobre',
        'novembre',
        'décembre',
      ][date.month],
      'de' => const [
        '',
        'Januar',
        'Februar',
        'März',
        'April',
        'Mai',
        'Juni',
        'Juli',
        'August',
        'September',
        'Oktober',
        'November',
        'Dezember',
      ][date.month],
      _ => const [
        '',
        'January',
        'February',
        'March',
        'April',
        'May',
        'June',
        'July',
        'August',
        'September',
        'October',
        'November',
        'December',
      ][date.month],
    };

    return switch (locale.languageCode) {
      'en' => '$month ${date.day}, ${date.year}',
      'de' => '${date.day}. $month ${date.year}',
      _ => '${date.day} $month ${date.year}',
    };
  }

  String formatDateTime(DateTime date) {
    final local = date.toLocal();
    final hour = local.hour.toString().padLeft(2, '0');
    final minute = local.minute.toString().padLeft(2, '0');
    return '${formatReleaseDate(local)} $hour:$minute';
  }

  String get updateRequired => _t(
    'Update required',
    'التحديث مطلوب',
    nl: 'Update vereist',
    fr: 'Mise à jour requise',
    de: 'Update erforderlich',
  );
  String requiredUpdateMessage(String version) => _t(
    'A newer version of TaybGo Admin is required to continue. Latest version: $version.',
    'يلزم إصدار أحدث من TaybGo Admin للمتابعة. أحدث إصدار: $version.',
    nl: 'Een nieuwere versie van TaybGo Admin is vereist om door te gaan. Nieuwste versie: $version.',
    fr: 'Une version plus récente de TaybGo Admin est requise pour continuer. Dernière version : $version.',
    de: 'Zum Fortfahren ist eine neuere Version von TaybGo Admin erforderlich. Neueste Version: $version.',
  );
  String get updateNow => _t(
    'Update now',
    'التحديث الآن',
    nl: 'Nu bijwerken',
    fr: 'Mettre à jour',
    de: 'Jetzt aktualisieren',
  );
  String get checkAgain => _t(
    'Check again',
    'تحقق مرة أخرى',
    nl: 'Opnieuw controleren',
    fr: 'Vérifier à nouveau',
    de: 'Erneut prüfen',
  );
  String get enterPhoneAndPasswordToSignIn => _t(
    'Enter your phone number and password to sign in.',
    'أدخل رقم هاتفك وكلمة المرور لتسجيل الدخول.',
    nl: 'Voer uw telefoonnummer en wachtwoord in om u aan te melden.',
    fr: 'Saisissez votre numéro de téléphone et votre mot de passe pour vous connecter.',
    de: 'Geben Sie Ihre Telefonnummer und Ihr Passwort ein, um sich anzumelden.',
  );
  String get liveConfigurationUnavailable => _t(
    'Live configuration is unavailable. Using admin password sign-in.',
    'الإعدادات المباشرة غير متاحة. سيتم استخدام تسجيل الدخول بكلمة مرور المسؤول.',
    nl: 'De liveconfiguratie is niet beschikbaar. Aanmelden met het beheerderswachtwoord wordt gebruikt.',
    fr: 'La configuration en direct est indisponible. La connexion par mot de passe administrateur est utilisée.',
    de: 'Die Live-Konfiguration ist nicht verfügbar. Die Anmeldung mit dem Admin-Passwort wird verwendet.',
  );
  String get enterYourPassword => _t(
    'Enter your password',
    'أدخل كلمة المرور',
    nl: 'Voer uw wachtwoord in',
    fr: 'Saisissez votre mot de passe',
    de: 'Geben Sie Ihr Passwort ein',
  );
  String get signIn => _t(
    'Sign in',
    'تسجيل الدخول',
    nl: 'Aanmelden',
    fr: 'Se connecter',
    de: 'Anmelden',
  );
  String get privacy => _t(
    'Privacy',
    'الخصوصية',
    nl: 'Privacy',
    fr: 'Confidentialité',
    de: 'Datenschutz',
  );
  String get terms => _t(
    'Terms',
    'الشروط',
    nl: 'Voorwaarden',
    fr: 'Conditions',
    de: 'Bedingungen',
  );
  String get searchCountry => _t(
    'Search country...',
    'ابحث عن دولة...',
    nl: 'Land zoeken...',
    fr: 'Rechercher un pays...',
    de: 'Land suchen...',
  );
  String get driverDetails => _t(
    'Driver Details',
    'تفاصيل السائق',
    nl: 'Chauffeursgegevens',
    fr: 'Détails du chauffeur',
    de: 'Fahrerdetails',
  );
  String get lastUpdated => _t(
    'Last updated',
    'آخر تحديث',
    nl: 'Laatst bijgewerkt',
    fr: 'Dernière mise à jour',
    de: 'Zuletzt aktualisiert',
  );
  String get call =>
      _t('Call', 'اتصال', nl: 'Bellen', fr: 'Appeler', de: 'Anrufen');
  String get couldNotLoadImage => _t(
    'Could not load image',
    'تعذر تحميل الصورة',
    nl: 'Afbeelding kan niet worden geladen',
    fr: 'Impossible de charger l’image',
    de: 'Bild konnte nicht geladen werden',
  );
  String get previewUnavailable => _t(
    'Preview unavailable',
    'المعاينة غير متاحة',
    nl: 'Voorbeeld niet beschikbaar',
    fr: 'Aperçu indisponible',
    de: 'Vorschau nicht verfügbar',
  );
  String get id => _t('ID', 'المعرّف', nl: 'ID', fr: 'ID', de: 'ID');
  String get applicationSettings => _t(
    'Application settings',
    'إعدادات التطبيق',
    nl: 'Applicatie-instellingen',
    fr: 'Paramètres de l’application',
    de: 'App-Einstellungen',
  );
  String get serviceAvailability => _t(
    'Service Availability',
    'توفر الخدمات',
    nl: 'Beschikbaarheid van diensten',
    fr: 'Disponibilité des services',
    de: 'Verfügbarkeit der Dienste',
  );
  String get serviceAvailabilityDescription => _t(
    'Choose which services are shown in the customer app.',
    'اختر الخدمات التي تظهر في تطبيق العملاء.',
    nl: 'Kies welke diensten zichtbaar zijn in de klantenapp.',
    fr: 'Choisissez les services affichés dans l’application client.',
    de: 'Wählen Sie, welche Dienste in der Kunden-App angezeigt werden.',
  );
  String get foodService =>
      _t('Food', 'الطعام', nl: 'Maaltijden', fr: 'Repas', de: 'Essen');
  String get taxiService =>
      _t('Taxi', 'تاكسي', nl: 'Taxi', fr: 'Taxi', de: 'Taxi');
  String get shippingService => _t(
    'Shipping',
    'الشحن',
    nl: 'Verzending',
    fr: 'Livraison de colis',
    de: 'Versand',
  );
  String get serviceAvailabilityUpdated => _t(
    'Service availability updated',
    'تم تحديث توفر الخدمات',
    nl: 'Beschikbaarheid van diensten bijgewerkt',
    fr: 'Disponibilité des services mise à jour',
    de: 'Verfügbarkeit der Dienste aktualisiert',
  );
  String settingUpdated(String key) => _t(
    '$key updated',
    'تم تحديث $key',
    nl: '$key bijgewerkt',
    fr: '$key mis à jour',
    de: '$key aktualisiert',
  );
  String get publicLabel =>
      _t('Public', 'عام', nl: 'Openbaar', fr: 'Public', de: 'Öffentlich');
  String get enabled =>
      _t('Enabled', 'مفعّل', nl: 'Ingeschakeld', fr: 'Activé', de: 'Aktiviert');
  String get disabled => _t(
    'Disabled',
    'معطّل',
    nl: 'Uitgeschakeld',
    fr: 'Désactivé',
    de: 'Deaktiviert',
  );
  String get emptyMeansNoUpdateUrl => _t(
    'Empty means no update URL',
    'تركه فارغاً يعني عدم وجود رابط تحديث',
    nl: 'Leeg betekent geen update-URL',
    fr: 'Vide signifie aucun lien de mise à jour',
    de: 'Leer bedeutet keine Update-URL',
  );
  String get comfort =>
      _t('Comfort', 'كومفورت', nl: 'Comfort', fr: 'Confort', de: 'Komfort');
  String get black =>
      _t('Black', 'بلاك', nl: 'Black', fr: 'Black', de: 'Black');
  String maximumCharacters(int count) => _t(
    'Maximum $count characters.',
    'الحد الأقصى $count حرفاً.',
    nl: 'Maximaal $count tekens.',
    fr: '$count caractères maximum.',
    de: 'Maximal $count Zeichen.',
  );
  String roleLabel(String role) {
    return switch (role.toLowerCase()) {
      'customer' => customer,
      'seller' => _t(
        'Seller',
        'البائع',
        nl: 'Verkoper',
        fr: 'Vendeur',
        de: 'Verkäufer',
      ),
      'driver' => driver,
      'admin' => _t(
        'Admin',
        'المسؤول',
        nl: 'Beheerder',
        fr: 'Administrateur',
        de: 'Administrator',
      ),
      _ => role,
    };
  }

  String get settings => _t(
    'Settings',
    'الإعدادات',
    nl: 'Instellingen',
    fr: 'Paramètres',
    de: 'Einstellungen',
  );
  String get theme => _t(
    'Theme',
    'المظهر',
    nl: 'Thema',
    fr: 'Thème',
    de: 'Design',
  );
  String get darkMode =>
      _t('Dark', 'داكن', nl: 'Donker', fr: 'Sombre', de: 'Dunkel');
  String get lightMode =>
      _t('Light', 'فاتح', nl: 'Licht', fr: 'Clair', de: 'Hell');
  String get systemDefault => _t(
    'System',
    'النظام',
    nl: 'Systeem',
    fr: 'Système',
    de: 'System',
  );
  String get language => _t(
    'Language',
    'اللغة',
    nl: 'Taal',
    fr: 'Langue',
    de: 'Sprache',
  );
  String get english => _t(
    'English',
    'الإنجليزية',
    nl: 'Engels',
    fr: 'Anglais',
    de: 'Englisch',
  );
  String get arabic => _t(
    'Arabic',
    'العربية',
    nl: 'Arabisch',
    fr: 'Arabe',
    de: 'Arabisch',
  );
  String get dutch => _t(
    'Dutch',
    'الهولندية',
    nl: 'Nederlands',
    fr: 'Néerlandais',
    de: 'Niederländisch',
  );
  String get french => _t(
    'French',
    'الفرنسية',
    nl: 'Frans',
    fr: 'Français',
    de: 'Französisch',
  );
  String get german => _t(
    'German',
    'الألمانية',
    nl: 'Duits',
    fr: 'Allemand',
    de: 'Deutsch',
  );

  // ─── Shared ───────────────────────────────────────────────────
  String get connectionError => _t(
    'Connection error. Please try again.',
    'خطأ في الاتصال. يرجى المحاولة مرة أخرى.',
    nl: 'Verbindingsfout. Probeer het opnieuw.',
    fr: 'Erreur de connexion. Veuillez réessayer.',
    de: 'Verbindungsfehler. Bitte versuchen Sie es erneut.',
  );
  String driverApproved(String name) => _t(
    '$name approved',
    'تمت الموافقة على $name',
    nl: '$name goedgekeurd',
    fr: '$name approuvé',
    de: '$name genehmigt',
  );
  String driverRejected(String name) => _t(
    '$name rejected',
    'تم رفض $name',
    nl: '$name afgewezen',
    fr: '$name refusé',
    de: '$name abgelehnt',
  );
  String driverSuspended(String name) => _t(
    '$name suspended',
    'تم تعليق $name',
    nl: '$name opgeschort',
    fr: '$name suspendu',
    de: '$name gesperrt',
  );
  String suspendDriverConfirm(String name) => _t(
    'Suspend $name? They will no longer be active on the platform.',
    'هل تريد تعليق $name؟ لن يبقى نشطًا على المنصة.',
    nl: '$name opschorten? Deze chauffeur is dan niet langer actief op het platform.',
    fr: 'Suspendre $name ? Ce chauffeur ne sera plus actif sur la plateforme.',
    de: '$name sperren? Dieser Fahrer ist dann auf der Plattform nicht mehr aktiv.',
  );
  String driverActivated(String name) => _t(
    '$name activated',
    'تم تفعيل $name',
    nl: '$name geactiveerd',
    fr: '$name activé',
    de: '$name aktiviert',
  );
  String activateDriverConfirm(String name) => _t(
    'Activate $name again? They will be allowed back on the platform.',
    'هل تريد إعادة تفعيل $name؟ سيتم السماح له بالعودة إلى المنصة.',
    nl: '$name opnieuw activeren? Deze chauffeur krijgt weer toegang tot het platform.',
    fr: 'Réactiver $name ? Ce chauffeur sera de nouveau autorisé sur la plateforme.',
    de: '$name erneut aktivieren? Dieser Fahrer wird wieder auf der Plattform zugelassen.',
  );
  String restaurantActivated(String name) => _t(
    '$name activated',
    'تم تفعيل $name',
    nl: '$name geactiveerd',
    fr: '$name activé',
    de: '$name aktiviert',
  );
  String failed(String e) => _t(
    'Failed: $e',
    'فشل: $e',
    nl: 'Mislukt: $e',
    fr: 'Échec : $e',
    de: 'Fehlgeschlagen: $e',
  );
  String get storeType => _t(
    'Store type',
    'نوع المتجر',
    nl: 'Winkeltype',
    fr: 'Type de boutique',
    de: 'Geschäftstyp',
  );
  String get storeTypeRestaurant => _t(
    'Restaurant',
    'مطعم',
    nl: 'Restaurant',
    fr: 'Restaurant',
    de: 'Restaurant',
  );
  String get storeTypeGeneralMarket => _t(
    'General Market',
    'متجر عام',
    nl: 'General Market',
    fr: 'Marché général',
    de: 'General Market',
  );
  String get allStoreTypes => _t(
    'All store types',
    'كل أنواع المتاجر',
    nl: 'Alle winkeltypes',
    fr: 'Tous les types',
    de: 'Alle Geschäftstypen',
  );
  String get minOrderAmount => _t(
    'Minimum order amount',
    'الحد الأدنى للطلب',
    nl: 'Minimumbestelbedrag',
    fr: 'Montant minimum de commande',
    de: 'Mindestbestellwert',
  );
  String minOrderLabel(String formatted) => _t(
    'Min order $formatted',
    'الحد الأدنى $formatted',
    nl: 'Min. bestelling $formatted',
    fr: 'Min. commande $formatted',
    de: 'Min. Bestellung $formatted',
  );
  String get editStoreSettings => _t(
    'Edit Store Settings',
    'تعديل إعدادات المتجر',
    nl: 'Winkelinstellingen bewerken',
    fr: 'Modifier les paramètres du magasin',
    de: 'Shop-Einstellungen bearbeiten',
  );
  String get storeSettingsUpdated => _t(
    'Store settings updated',
    'تم تحديث إعدادات المتجر',
    nl: 'Winkelinstellingen bijgewerkt',
    fr: 'Paramètres du magasin mis à jour',
    de: 'Shop-Einstellungen aktualisiert',
  );
  String get invalidAmount => _t(
    'Enter a valid non-negative amount.',
    'أدخل مبلغاً صالحاً غير سالب.',
    nl: 'Voer een geldig bedrag in.',
    fr: 'Entrez un montant valide.',
    de: 'Geben Sie einen gültigen Betrag ein.',
  );
  String get inStorePickup => _t(
    'IN-STORE PICKUP',
    'استلام من المتجر',
    nl: 'AFHALEN IN WINKEL',
    fr: 'RETRAIT SUR PLACE',
    de: 'ABHOLUNG IM LADEN',
  );
  String get giftCardApplied => _t(
    'Gift card applied',
    'رصيد بطاقة الهدايا المستخدم',
    nl: 'Cadeaukaart toegepast',
    fr: 'Carte-cadeau appliquée',
    de: 'Geschenkkarte angewendet',
  );
  String get cardDue => _t(
    'Card amount due',
    'المتبقي بالبطاقة',
    nl: 'Te betalen per kaart',
    fr: 'Reste par carte',
    de: 'Kartenzahlung offen',
  );
  String get cashDue => _t(
    'Cash amount due',
    'المتبقي نقداً',
    nl: 'Contant te betalen',
    fr: 'Reste en espèces',
    de: 'Barzahlung offen',
  );
  String get attachments => _t(
    'Order attachments',
    'مرفقات الطلب',
    nl: 'Bestelbijlagen',
    fr: 'Pièces jointes',
    de: 'Bestellanhänge',
  );
  String get openPdf => _t(
    'Open PDF',
    'فتح PDF',
    nl: 'PDF openen',
    fr: 'Ouvrir PDF',
    de: 'PDF öffnen',
  );
  String get monthlyPdfExports => _t(
    'Monthly PDF Exports',
    'التقارير الشهرية PDF',
    nl: 'Maandelijkse PDF-exports',
    fr: 'Exports PDF mensuels',
    de: 'Monatliche PDF-Exporte',
  );
  String get monthlyPdfExportsSubtitle => _t(
    'Generate and inspect monthly store Umsatzbericht PDF statements.',
    'إنشاء ومراجعة كشوف الحساب الشهرية بصيغة PDF.',
    nl: 'Genereer en bekijk maandelijkse winkelafschriften in PDF.',
    fr: 'Générez et consultez les relevés PDF mensuels des magasins.',
    de: 'Monatliche Umsatzbericht-PDFs erstellen und prüfen.',
  );
  String get generateMonthlyExports => _t(
    'Generate Monthly Exports',
    'إنشاء تقارير شهرية',
    nl: 'Maandexports genereren',
    fr: 'Générer les exports mensuels',
    de: 'Monatsexporte erstellen',
  );
  String get generate => _t(
    'Generate',
    'إنشاء',
    nl: 'Genereren',
    fr: 'Générer',
    de: 'Erstellen',
  );
  String get forceRegenerate => _t(
    'Force regenerate existing exports',
    'إعادة إنشاء التقارير الموجودة',
    nl: 'Bestaande exports opnieuw genereren',
    fr: 'Régénérer les exports existants',
    de: 'Vorhandene Exporte neu erstellen',
  );
  String get year => _t(
    'Year',
    'السنة',
    nl: 'Jaar',
    fr: 'Année',
    de: 'Jahr',
  );
  String get month => _t(
    'Month',
    'الشهر',
    nl: 'Maand',
    fr: 'Mois',
    de: 'Monat',
  );
  String get storeId => _t(
    'Store ID',
    'معرّف المتجر',
    nl: 'Winkel-ID',
    fr: 'ID boutique',
    de: 'Shop-ID',
  );
  String get allStoresIfBlank => _t(
    'Leave blank for all active stores',
    'اتركه فارغاً لجميع المتاجر النشطة',
    nl: 'Laat leeg voor alle actieve winkels',
    fr: 'Laisser vide pour toutes les boutiques actives',
    de: 'Leer lassen für alle aktiven Shops',
  );
  String get monthlyExportsGeneratedSummary => _t(
    'Monthly exports batch completed',
    'اكتمل إنشاء دفعة التقارير الشهرية',
    nl: 'Maandelijkse exportbatch voltooid',
    fr: 'Lot d’exports mensuels terminé',
    de: 'Monatlicher Exportlauf abgeschlossen',
  );
  String get failedToOpenPdf => _t(
    'Could not open file URL',
    'تعذر فتح رابط الملف',
    nl: 'Kon bestands-URL niet openen',
    fr: 'Impossible d’ouvrir le fichier',
    de: 'Datei-URL konnte nicht geöffnet werden',
  );
  String get noMonthlyExportsFound => _t(
    'No monthly PDF exports found',
    'لا توجد تقارير شهرية PDF',
    nl: 'Geen maandelijkse PDF-exports gevonden',
    fr: 'Aucun export PDF mensuel trouvé',
    de: 'Keine monatlichen PDF-Exporte gefunden',
  );
  String exportRowCount(int count) => _t(
    '$count orders',
    '$count طلبات',
    nl: '$count bestellingen',
    fr: '$count commandes',
    de: '$count Bestellungen',
  );
  String get giftCards => _t(
    'Gift Cards',
    'بطاقات الهدايا',
    nl: 'Cadeaukaarten',
    fr: 'Cartes-cadeaux',
    de: 'Geschenkkarten',
  );
  String get giftCardsSubtitle => _t(
    'Search, issue, adjust balances, or void customer gift cards.',
    'البحث وإصدار وتعديل أرصدة أو إلغاء بطاقات الهدايا.',
    nl: 'Zoek, geef uit, pas saldo aan of annuleer cadeaukaarten.',
    fr: 'Rechercher, émettre, ajuster ou annuler des cartes-cadeaux.',
    de: 'Geschenkkarten suchen, ausgeben, anpassen oder stornieren.',
  );
  String get giftCard => _t(
    'Gift Card',
    'بطاقة هدية',
    nl: 'Cadeaukaart',
    fr: 'Carte-cadeau',
    de: 'Geschenkkarte',
  );
  String get issueGiftCard => _t(
    'Issue Gift Card',
    'إصدار بطاقة هدية',
    nl: 'Cadeaukaart uitgeven',
    fr: 'Émettre une carte-cadeau',
    de: 'Geschenkkarte ausstellen',
  );
  String get giftCardIssued => _t(
    'Gift card issued',
    'تم إصدار بطاقة الهدية',
    nl: 'Cadeaukaart uitgegeven',
    fr: 'Carte-cadeau émise',
    de: 'Geschenkkarte ausgestellt',
  );
  String get issue => _t(
    'Issue',
    'إصدار',
    nl: 'Uitgeven',
    fr: 'Émettre',
    de: 'Ausstellen',
  );
  String get copyCode => _t(
    'Copy code',
    'نسخ الرمز',
    nl: 'Code kopiëren',
    fr: 'Copier le code',
    de: 'Code kopieren',
  );
  String get giftCardCodeCopied => _t(
    'Gift card code copied',
    'تم نسخ رمز بطاقة الهدية',
    nl: 'Cadeaukaartcode gekopieerd',
    fr: 'Code de carte-cadeau copié',
    de: 'Geschenkkartencode kopiert',
  );
  String get ownerUserId => _t(
    'Owner User ID',
    'معرّف المستخدم المالك',
    nl: 'Gebruikers-ID eigenaar',
    fr: 'ID utilisateur propriétaire',
    de: 'Benutzer-ID Eigentümer',
  );
  String get invalidUserId => _t(
    'Enter a valid numeric user ID.',
    'أدخل معرّف مستخدم رقمياً صالحاً.',
    nl: 'Voer een geldig numeriek gebruikers-ID in.',
    fr: 'Entrez un ID utilisateur numérique valide.',
    de: 'Geben Sie eine gültige numerische Benutzer-ID ein.',
  );
  String get amount => _t(
    'Amount',
    'المبلغ',
    nl: 'Bedrag',
    fr: 'Montant',
    de: 'Betrag',
  );
  String get balance => _t(
    'Balance',
    'الرصيد',
    nl: 'Saldo',
    fr: 'Solde',
    de: 'Guthaben',
  );
  String get done => _t(
    'Done',
    'تم',
    nl: 'Klaar',
    fr: 'Terminé',
    de: 'Fertig',
  );
  String get purchasedBy => _t(
    'Purchased by',
    'المشتري',
    nl: 'Gekocht door',
    fr: 'Acheté par',
    de: 'Gekauft von',
  );
  String get ownedBy => _t(
    'Owner',
    'المالك',
    nl: 'Eigenaar',
    fr: 'Propriétaire',
    de: 'Eigentümer',
  );
  String get ledgerHistory => _t(
    'Ledger history',
    'سجل العمليات',
    nl: 'Transactiegeschiedenis',
    fr: 'Historique du grand livre',
    de: 'Kontoverlauf',
  );
  String get noHistory => _t(
    'No ledger entries yet',
    'لا توجد حركات مسجلة بعد',
    nl: 'Nog geen transacties',
    fr: 'Aucune entrée',
    de: 'Noch keine Buchungen',
  );
  String get voidGiftCard => _t(
    'Void Card',
    'إلغاء البطاقة',
    nl: 'Kaart ongeldig maken',
    fr: 'Annuler la carte',
    de: 'Karte stornieren',
  );
  String voidGiftCardConfirm(String masked) => _t(
    'Void gift card $masked? Remaining balance will no longer be spendable.',
    'هل تريد إلغاء بطاقة الهدايا $masked؟ لن يعود بالإمكان استخدام الرصيد المتبقي.',
    nl: 'Cadeaukaart $masked ongeldig maken? Het resterende saldo vervalt.',
    fr: 'Annuler la carte-cadeau $masked ? Le solde restant ne sera plus utilisable.',
    de: 'Geschenkkarte $masked stornieren? Das Restguthaben verfällt.',
  );
  String get giftCardVoided => _t(
    'Gift card voided',
    'تم إلغاء بطاقة الهدية',
    nl: 'Cadeaukaart ongeldig gemaakt',
    fr: 'Carte-cadeau annulée',
    de: 'Geschenkkarte storniert',
  );
  String get adjustBalance => _t(
    'Adjust Balance',
    'تعديل الرصيد',
    nl: 'Saldo aanpassen',
    fr: 'Ajuster le solde',
    de: 'Guthaben anpassen',
  );
  String get deltaAmountHint => _t(
    'Delta amount (e.g. 5.00 or -5.00)',
    'قيمة التعديل (مثال 5.00 أو ‎-5.00)',
    nl: 'Verschilbedrag (bijv. 5.00 of -5.00)',
    fr: 'Montant delta (ex. 5.00 ou -5.00)',
    de: 'Änderungsbetrag (z. B. 5.00 oder -5.00)',
  );
  String get reason => _t(
    'Reason',
    'السبب',
    nl: 'Reden',
    fr: 'Motif',
    de: 'Grund',
  );
  String get searchGiftCardsHint => _t(
    'Search ID, code, buyer, email, phone...',
    'ابحث بالمعرّف أو الرمز أو البريد أو الهاتف...',
    nl: 'Zoek op ID, code, e-mail, telefoon...',
    fr: 'Rechercher ID, code, e-mail, téléphone...',
    de: 'Suche nach ID, Code, E-Mail, Telefon...',
  );
  String get noGiftCardsFound => _t(
    'No gift cards found',
    'لم يتم العثور على بطاقات هدايا',
    nl: 'Geen cadeaukaarten gevonden',
    fr: 'Aucune carte-cadeau trouvée',
    de: 'Keine Geschenkkarten gefunden',
  );
  String get openAttachment => _t(
    'Open attachment',
    'فتح المرفق',
    nl: 'Bijlage openen',
    fr: 'Ouvrir la pièce jointe',
    de: 'Anhang öffnen',
  );
  String get exportStatusCompleted => _t(
    'Completed',
    'مكتمل',
    nl: 'Voltooid',
    fr: 'Terminé',
    de: 'Abgeschlossen',
  );
  String get exportStatusPending => _t(
    'Pending',
    'قيد الإنشاء',
    nl: 'In behandeling',
    fr: 'En cours',
    de: 'Ausstehend',
  );
  String get exportStatusFailed => _t(
    'Failed',
    'فشل',
    nl: 'Mislukt',
    fr: 'Échoué',
    de: 'Fehlgeschlagen',
  );
  String exportStatusLabel(String status) {
    return switch (status.trim().toUpperCase()) {
      'COMPLETED' => exportStatusCompleted,
      'PENDING' => exportStatusPending,
      'FAILED' => exportStatusFailed,
      _ => status,
    };
  }
  String get giftCardStatusCreated => _t(
    'Pending payment',
    'بانتظار الدفع',
    nl: 'Wacht op betaling',
    fr: 'Paiement en attente',
    de: 'Zahlung ausstehend',
  );
  String get giftCardStatusActive => _t(
    'Active',
    'نشطة',
    nl: 'Actief',
    fr: 'Active',
    de: 'Aktiv',
  );
  String get giftCardStatusDepleted => _t(
    'Used',
    'مستنفدة',
    nl: 'Opgebruikt',
    fr: 'Épuisée',
    de: 'Aufgebraucht',
  );
  String get giftCardStatusVoid => _t(
    'Void',
    'ملغاة',
    nl: 'Ongeldig',
    fr: 'Annulée',
    de: 'Storniert',
  );
  String get giftCardStatusExpired => _t(
    'Expired',
    'منتهية الصلاحية',
    nl: 'Verlopen',
    fr: 'Expirée',
    de: 'Abgelaufen',
  );
  String giftCardStatusLabel(String status) {
    return switch (status.trim().toUpperCase()) {
      'CREATED' => giftCardStatusCreated,
      'ACTIVE' => giftCardStatusActive,
      'DEPLETED' => giftCardStatusDepleted,
      'VOID' => giftCardStatusVoid,
      'EXPIRED' => giftCardStatusExpired,
      _ => status,
    };
  }

  String get readyForPickup => _t(
    'Ready for pickup',
    'جاهز للاستلام',
    nl: 'Klaar om af te halen',
    fr: 'Prêt pour retrait',
    de: 'Abholbereit',
  );
  String get pickupLocation => _t(
    'Pickup location',
    'موقع الاستلام',
    nl: 'Afhaallocatie',
    fr: 'Lieu de retrait',
    de: 'Abholort',
  );
  String get pickupNotes => _t(
    'Pickup notes',
    'ملاحظات الاستلام',
    nl: 'Afhaalnotities',
    fr: 'Notes de retrait',
    de: 'Abholhinweise',
  );
  String get fulfillment => _t(
    'Fulfillment',
    'التسليم',
    nl: 'Afhandeling',
    fr: 'Exécution',
    de: 'Abwicklung',
  );
  String get paidInFullWithGiftCard => _t(
    'Paid in full with gift card',
    'مدفوع بالكامل ببطاقة الهدايا',
    nl: 'Volledig betaald met cadeaukaart',
    fr: 'Payé intégralement par carte-cadeau',
    de: 'Vollständig mit Geschenkkarte bezahlt',
  );
  String get partialGiftCard => _t(
    'Partial gift card',
    'بطاقة هدايا جزئية',
    nl: 'Gedeeltelijke cadeaukaart',
    fr: 'Carte-cadeau partielle',
    de: 'Teilweise Geschenkkarte',
  );
  String get pendingChangeRequest => _t(
    'Pending change request',
    'طلب تعديل معلق',
    nl: 'Openstaand wijzigingsverzoek',
    fr: 'Demande de modification en attente',
    de: 'Ausstehende Änderungsanfrage',
  );
  String get awaitingCustomerApproval => _t(
    'Awaiting customer approval',
    'بانتظار موافقة العميل',
    nl: 'Wacht op goedkeuring van klant',
    fr: 'En attente de validation du client',
    de: 'Wartet auf Kundengenehmigung',
  );
  String get awaitingCustomerPayment => _t(
    'Awaiting customer payment',
    'بانتظار دفع العميل',
    nl: 'Wacht op betaling van klant',
    fr: 'En attente du paiement du client',
    de: 'Wartet auf Kundenzahlung',
  );
  String get previousTotal => _t(
    'Previous total',
    'الإجمالي السابق',
    nl: 'Vorig totaal',
    fr: 'Total précédent',
    de: 'Vorherige Summe',
  );
  String get proposedTotal => _t(
    'Proposed total',
    'الإجمالي المقترح',
    nl: 'Voorgesteld totaal',
    fr: 'Total proposé',
    de: 'Vorgeschlagene Summe',
  );
  String get priceDelta => _t(
    'Difference',
    'الفرق',
    nl: 'Verschil',
    fr: 'Différence',
    de: 'Differenz',
  );
  String get changeReason =>
      _t('Reason', 'السبب', nl: 'Reden', fr: 'Motif', de: 'Grund');
  String get expiresAt => _t(
    'Expires at',
    'ينتهي في',
    nl: 'Verloopt op',
    fr: 'Expire le',
    de: 'Läuft ab am',
  );
  String get missingOwnerEmailWarning => _t(
    'Owner email is missing. Ask the store owner to add an email address.',
    'البريد الإلكتروني لصاحب المتجر مفقود. اطلب من صاحب المتجر إضافة بريد إلكتروني.',
    nl: 'E-mailadres van eigenaar ontbreekt. Vraag de winkeleigenaar een e-mailadres toe te voegen.',
    fr: 'L’e-mail du propriétaire est manquant. Demandez au propriétaire d’ajouter une adresse e-mail.',
    de: 'E-Mail des Inhabers fehlt. Bitten Sie den Shop-Inhaber, eine E-Mail-Adresse hinzuzufügen.',
  );
  String get missingDriverEmailWarning => _t(
    'Driver email is missing. Ask the driver to add an email address.',
    'البريد الإلكتروني للسائق مفقود. اطلب من السائق إضافة بريد إلكتروني.',
    nl: 'E-mailadres van chauffeur ontbreekt. Vraag de chauffeur een e-mailadres toe te voegen.',
    fr: 'L’e-mail du livreur est manquant. Demandez au livreur d’ajouter une adresse e-mail.',
    de: 'E-Mail des Fahrers fehlt. Bitten Sie den Fahrer, eine E-Mail-Adresse hinzuzufügen.',
  );
  String totalResults(int count) => _t(
    '$count total',
    'الإجمالي $count',
    nl: '$count totaal',
    fr: '$count au total',
    de: '$count gesamt',
  );
  String get allStores => _t(
    'All stores',
    'جميع المتاجر',
    nl: 'Alle winkels',
    fr: 'Toutes les boutiques',
    de: 'Alle Geschäfte',
  );
  String get selectStore => _t(
    'Select store',
    'اختر متجراً',
    nl: 'Selecteer winkel',
    fr: 'Sélectionner une boutique',
    de: 'Geschäft auswählen',
  );
  String get failedToOpenAttachment => _t(
    'Could not open attachment',
    'تعذر فتح المرفق',
    nl: 'Kan bijlage niet openen',
    fr: "Impossible d'ouvrir la pièce jointe",
    de: 'Anhang konnte nicht geöffnet werden',
  );
  String get claimedAt => _t(
    'Claimed',
    'تم الاستلام',
    nl: 'Geclaimd op',
    fr: 'Réclamée le',
    de: 'Eingelöst am',
  );
  String get paymentExpiresAt => _t(
    'Payment expires',
    'انتهاء صلاحية الدفع',
    nl: 'Betaling verloopt op',
    fr: 'Expiration du paiement',
    de: 'Zahlung läuft ab am',
  );
  String get performedBy => _t(
    'Performed by',
    'نُفّذ بواسطة',
    nl: 'Uitgevoerd door',
    fr: 'Effectué par',
    de: 'Ausgeführt von',
  );
  String orderReference(int id) => _t(
    'Order #$id',
    'الطلب #$id',
    nl: 'Bestelling #$id',
    fr: 'Commande #$id',
    de: 'Bestellung #$id',
  );
  String get expiryDate => _t(
    'Expiry date',
    'تاريخ الانتهاء',
    nl: 'Vervaldatum',
    fr: "Date d'expiration",
    de: 'Ablaufdatum',
  );
  String get clearExpiry => _t(
    'Clear date',
    'مسح التاريخ',
    nl: 'Datum wissen',
    fr: 'Effacer la date',
    de: 'Datum löschen',
  );
  String exportsGeneratedCounts(int created, int skipped, int failed) => _t(
    'Created $created, skipped $skipped, failed $failed',
    'تم إنشاء $created، وتخطي $skipped، وفشل $failed',
    nl: '$created aangemaakt, $skipped overgeslagen, $failed mislukt',
    fr: '$created créés, $skipped ignorés, $failed échoués',
    de: '$created erstellt, $skipped übersprungen, $failed fehlgeschlagen',
  );
  String get pickup => _t(
    'Pickup',
    'استلام من المتجر',
    nl: 'Afhalen',
    fr: 'Retrait',
    de: 'Abholung',
  );
  String get allFulfillmentTypes => _t(
    'All fulfillment',
    'كل طرق الاستلام',
    nl: 'Alle afhandeling',
    fr: 'Tous les modes',
    de: 'Alle Abwicklungen',
  );
  String get quickActions => _t(
    'Quick actions',
    'إجراءات سريعة',
    nl: 'Snelle acties',
    fr: 'Actions rapides',
    de: 'Schnellaktionen',
  );
  String get changeRequestHistory => _t(
    'Change Request History',
    'سجل تعديلات الطلب',
    nl: 'Wijzigingsgeschiedenis',
    fr: 'Historique des modifications',
    de: 'Änderungsverlauf',
  );
  String get changeRequestStatusSellerOverride => _t(
    'Applied (Seller Override)',
    'تم التطبيق (تجاوز التاجر)',
    nl: 'Toegepast (verkoper-override)',
    fr: 'Appliquée (validation vendeur)',
    de: 'Angewendet (Händler-Freigabe)',
  );
  String get changeRequestStatusAccepted => _t(
    'Accepted by Customer',
    'وافق العميل',
    nl: 'Geaccepteerd door klant',
    fr: 'Acceptée par le client',
    de: 'Vom Kunden akzeptiert',
  );
  String get changeRequestStatusDeclined => _t(
    'Declined & Cancelled',
    'مرفوض وملغي',
    nl: 'Geweigerd & geannuleerd',
    fr: 'Refusée & annulée',
    de: 'Abgelehnt & storniert',
  );
  String get changeRequestStatusCancelled => _t(
    'Discarded (Original Kept)',
    'تم التجاهل (الإبقاء على الأصلي)',
    nl: 'Genegeerd (origineel behouden)',
    fr: 'Annulée (original conservé)',
    de: 'Verworfen (Original behalten)',
  );
  String get changeRequestStatusExpired => _t(
    'Expired',
    'منتهي الصلاحية',
    nl: 'Verlopen',
    fr: 'Expirée',
    de: 'Abgelaufen',
  );
  String get customerNote => _t(
    'Customer note',
    'ملاحظة العميل',
    nl: 'Klantnotitie',
    fr: 'Note du client',
    de: 'Kundennotiz',
  );
  String get originalItems => _t(
    'Original items',
    'العناصر الأصلية',
    nl: 'Oorspronkelijke artikelen',
    fr: 'Articles d\'origine',
    de: 'Ursprüngliche Artikel',
  );
  String get proposedItems => _t(
    'Updated items',
    'العناصر المعدّلة',
    nl: 'Bijgewerkte artikelen',
    fr: 'Articles mis à jour',
    de: 'Aktualisierte Artikel',
  );
  String get requestedBy => _t(
    'Requested by',
    'طُلب بواسطة',
    nl: 'Aangevraagd door',
    fr: 'Demandé par',
    de: 'Angefragt von',
  );
  String get decidedBy => _t(
    'Decided by',
    'قُرّر بواسطة',
    nl: 'Besloten door',
    fr: 'Décidé par',
    de: 'Entschieden von',
  );
  String get appliedAt => _t(
    'Applied at',
    'تاريخ التطبيق',
    nl: 'Toegepast op',
    fr: 'Appliquée le',
    de: 'Angewendet am',
  );
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      ['en', 'ar', 'nl', 'fr', 'de'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
