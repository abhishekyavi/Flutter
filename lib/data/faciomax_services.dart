import 'package:material_ui/material_ui.dart';

import '../models/dental_service.dart';

// FacioMax Dental-Facial Clinic (Dr. Sunil Dutt). Patients book a ₹500
// consultation for every procedure; treatment costs are quoted afterwards.
// Codes match the `faciomax` clinic's services on the backend.

const _fee = 500;
const _feeText = 'Consultation fee ₹500';

const faciomaxServices = [
  DentalService(
    id: 101,
    code: 'implants',
    name: 'Dental Implants',
    category: ServiceCategory.surgery,
    icon: Icons.architecture_rounded,
    summary: 'Fixed, natural-looking teeth for one, several or all missing '
        'teeth.',
    description: 'A dental implant is a small titanium post placed in the '
        'jawbone that acts as a new tooth root. Once it fuses with the bone, a '
        'crown, bridge or full set of teeth is fixed on top. A single implant '
        'replaces one tooth without grinding the neighbouring teeth, multiple '
        'implants can support a bridge, and full-mouth implants give people '
        'with no teeth a fixed set that does not move like a denture.',
    durationMinutes: 30,
    price: _fee,
    priceRange: _feeText,
    steps: [
      'Consultation: examination, your goals and medical history',
      '3D CBCT scan to check the bone and plan each implant',
      'Implant placement under local anaesthesia',
      'Healing while the implant fuses with the bone',
      'Crown, bridge or full-arch teeth fixed on the implants',
    ],
    faqs: [
      FaqItem(
        'Is implant surgery painful?',
        'It is done under local anaesthesia, so you feel pressure but not '
            'pain. Most patients manage afterwards with routine painkillers.',
      ),
      FaqItem(
        'Single, multiple or full mouth: which do I need?',
        'It depends on how many teeth are missing and the condition of your '
            'bone and gums. This is decided at your consultation.',
      ),
    ],
    popular: true,
    consultationOnly: true,
  ),
  DentalService(
    id: 102,
    code: 'aligners',
    name: 'Clear Aligners',
    category: ServiceCategory.orthodontics,
    icon: Icons.straighten_rounded,
    summary: 'Nearly invisible, removable trays that gradually straighten '
        'teeth.',
    description: 'Clear aligners are a series of custom-made transparent '
        'trays that move your teeth step by step into place. You remove them '
        'to eat and brush, and they are hard to notice when worn. They treat '
        'crowding, gaps and many bite problems without metal braces.',
    durationMinutes: 30,
    price: _fee,
    priceRange: _feeText,
    steps: [
      'Consultation and assessment of your teeth and bite',
      'Digital scan, photographs and X-rays',
      'Preview of your planned tooth movement',
      'A new set of aligners every 1–2 weeks, worn about 22 hours a day',
      'Retainers to hold the result',
    ],
    faqs: [
      FaqItem(
        'How long does treatment take?',
        'It depends on how much your teeth need to move; many cases take 6 '
            'to 18 months. You get an estimate after your assessment.',
      ),
      FaqItem(
        'Can anyone get aligners?',
        'Many people can, but some complex bite problems need braces or jaw '
            'surgery. The consultation tells you which option suits you.',
      ),
    ],
    popular: true,
    consultationOnly: true,
  ),
  DentalService(
    id: 103,
    code: 'veneers',
    name: 'Veneers',
    category: ServiceCategory.cosmetic,
    icon: Icons.auto_awesome_rounded,
    summary: 'Thin, tooth-coloured shells for chipped, stained or uneven '
        'front teeth.',
    description: 'Veneers are thin layers of porcelain or composite bonded to '
        'the front of the teeth. They improve the colour, shape and size of '
        'teeth that are discoloured, chipped, worn or slightly gapped, for a '
        'natural, bright smile.',
    durationMinutes: 30,
    price: _fee,
    priceRange: _feeText,
    steps: [
      'Consultation to check that veneers suit your teeth and gums',
      'Shade and shape selection',
      'Minimal preparation of the tooth surface',
      'Veneers made and bonded to your teeth',
    ],
    faqs: [
      FaqItem(
        'Do veneers damage my teeth?',
        'Usually only a thin layer of enamel is reshaped. Your dentist '
            'explains how much preparation your teeth need.',
      ),
      FaqItem(
        'How do I care for veneers?',
        'Brush and floss as usual, avoid biting very hard objects and keep up '
            'regular check-ups.',
      ),
    ],
    consultationOnly: true,
  ),
  DentalService(
    id: 104,
    code: 'smile-design',
    name: 'Smile Design',
    category: ServiceCategory.cosmetic,
    icon: Icons.sentiment_very_satisfied_outlined,
    summary: 'A planned smile makeover that suits your face, lips and teeth.',
    description: 'Smile design plans your new smile as a whole: face shape, '
        'lip line, gums and the proportions of each tooth. Using photographs '
        'and digital planning, it can combine whitening, veneers, crowns, '
        'aligners, gum contouring or implants for a balanced, natural result.',
    durationMinutes: 30,
    price: _fee,
    priceRange: _feeText,
    steps: [
      'Consultation about what you would like to change',
      'Photographs, scans and a digital smile plan',
      'Preview of the planned smile',
      'Treatment in planned stages',
    ],
    faqs: [
      FaqItem(
        'Will my new smile look natural?',
        'The design is based on your own facial features, so it suits your '
            'face rather than being one smile for everyone.',
      ),
    ],
    popular: true,
    consultationOnly: true,
  ),
  DentalService(
    id: 105,
    code: 'fractures',
    name: 'Facial & Tooth Fractures',
    category: ServiceCategory.surgery,
    icon: Icons.healing_outlined,
    summary: 'Care for broken teeth and injuries to the jaw and facial bones.',
    description: 'Accidents, falls and sports injuries can crack or knock out '
        'teeth and break the jaw, cheekbone or the bones around the eye. '
        'Treatment ranges from repairing or splinting injured teeth to '
        'realigning broken facial bones and fixing them with small plates, '
        'restoring both your bite and your appearance.',
    durationMinutes: 30,
    price: _fee,
    priceRange: _feeText,
    steps: [
      'Examination of the injury with X-rays or a CT scan',
      'Pain relief and emergency care where needed',
      'Repair of broken teeth or fixing of fractured bones',
      'Follow-up visits to check healing and your bite',
    ],
    faqs: [
      FaqItem(
        'What should I do if a tooth is knocked out?',
        'Hold it by the crown, rinse it gently, keep it in milk and see a '
            'dentist as soon as possible, ideally within an hour.',
      ),
      FaqItem(
        'Is a jaw fracture an emergency?',
        'Yes. Go to a hospital emergency department straight away if you have '
            'a facial injury with difficulty breathing, heavy bleeding or a '
            'head injury.',
      ),
    ],
    consultationOnly: true,
  ),
  DentalService(
    id: 106,
    code: 'cysts-tumours',
    name: 'Cysts & Tumours',
    category: ServiceCategory.surgery,
    icon: Icons.biotech_outlined,
    summary: 'Diagnosis and removal of cysts and growths in the jaws and '
        'mouth.',
    description: 'Cysts and benign tumours can grow in the jawbones and the '
        'soft tissues of the mouth, often without pain, and are sometimes '
        'first seen on a routine X-ray. Left untreated they can weaken the jaw '
        'or move teeth. Treatment involves scans, a biopsy where needed and '
        'surgical removal, with reconstruction of the area if required.',
    durationMinutes: 30,
    price: _fee,
    priceRange: _feeText,
    steps: [
      'Consultation and examination',
      'X-ray, CBCT or CT scan to see the size of the lesion',
      'Biopsy to confirm the diagnosis if needed',
      'Surgical removal and follow-up while it heals',
    ],
    faqs: [
      FaqItem(
        'Are jaw cysts cancerous?',
        'Most are not, but they should still be treated because they can '
            'grow and weaken the bone.',
      ),
    ],
    consultationOnly: true,
  ),
  DentalService(
    id: 107,
    code: 'oral-cancer',
    name: 'Oral Cancer',
    category: ServiceCategory.surgery,
    icon: Icons.health_and_safety_outlined,
    summary: 'Screening, biopsy and surgical treatment of mouth cancer.',
    description: 'Oral cancer can affect the lips, tongue, cheeks, gums and '
        'floor of the mouth. Warning signs include an ulcer that does not '
        'heal, a white or red patch, a lump or unexplained bleeding, '
        'especially in people who use tobacco or alcohol. Finding it early '
        'greatly improves outcomes. Care includes screening, biopsy and '
        'surgery, planned together with cancer specialists.',
    durationMinutes: 30,
    price: _fee,
    priceRange: _feeText,
    steps: [
      'Consultation and examination of the mouth and neck',
      'Biopsy of any suspicious area',
      'Scans to plan treatment if cancer is confirmed',
      'Surgery and coordinated care with the oncology team',
    ],
    faqs: [
      FaqItem(
        'When should I get checked?',
        'See a specialist if an ulcer, patch or lump in your mouth has not '
            'healed within two weeks.',
      ),
    ],
    consultationOnly: true,
  ),
  DentalService(
    id: 108,
    code: 'rhinoplasty',
    name: 'Rhinoplasty',
    category: ServiceCategory.facial,
    icon: Icons.face_outlined,
    summary: 'Nose reshaping surgery to improve its look and your breathing.',
    description: 'Rhinoplasty changes the shape or size of the nose. It can '
        'correct a hump, a wide or drooping tip, a crooked nose or one '
        'injured in an accident, and can be combined with surgery to improve '
        'breathing. The plan keeps your nose in balance with the rest of your '
        'face.',
    durationMinutes: 30,
    price: _fee,
    priceRange: _feeText,
    steps: [
      'Consultation about your concerns and expectations',
      'Facial assessment and photographs',
      'Surgery under anaesthesia',
      'Recovery, with follow-up visits as the swelling settles',
    ],
    faqs: [
      FaqItem(
        'How long is recovery?',
        'Most people return to work in 1–2 weeks. Slight swelling can take '
            'several months to settle completely.',
      ),
    ],
    consultationOnly: true,
  ),
  DentalService(
    id: 109,
    code: 'orthognathic',
    name: 'Orthognathic Surgery',
    category: ServiceCategory.facial,
    icon: Icons.face_retouching_natural,
    summary: 'Corrective jaw surgery for bite problems and facial imbalance.',
    description: 'Orthognathic surgery moves the upper jaw, lower jaw or chin '
        'into the right position, for example to correct an underbite, a '
        'severe overbite, an open bite or a lopsided face. It is usually '
        'combined with braces or aligners before and after surgery, and '
        'improves chewing, speech, breathing and facial balance.',
    durationMinutes: 30,
    price: _fee,
    priceRange: _feeText,
    steps: [
      'Consultation with a jaw and bite assessment',
      'X-rays, scans and 3D surgical planning',
      'Braces or aligners to prepare the teeth',
      'Jaw surgery under general anaesthesia',
      'Recovery and final orthodontic finishing',
    ],
    faqs: [
      FaqItem(
        'Will I need braces too?',
        'Usually yes. Braces or aligners line up the teeth before and after '
            'surgery so the jaws and bite fit together.',
      ),
    ],
    consultationOnly: true,
  ),
];
