import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter/widgets.dart';

IconData getServiceIcon(String title) {
  final t = title.toLowerCase();

  // ── Beauty / Parlour ──────────────────────────────────────
  if (t.contains('hair')) return FontAwesomeIcons.scissors;
  if (t.contains('nail')) return FontAwesomeIcons.handSparkles;
  if (t.contains('makeup') || t.contains('make up')) return FontAwesomeIcons.sprayCan;
  if (t.contains('spa')) return FontAwesomeIcons.spa;
  if (t.contains('massage')) return FontAwesomeIcons.handHoldingHeart;
  if (t.contains('facial') || t.contains('face')) return FontAwesomeIcons.faceSmile;
  if (t.contains('eyebrow') || t.contains('brow') || t.contains('lash') || t.contains('eye')) return FontAwesomeIcons.eye;
  if (t.contains('wax') || t.contains('thread')) return FontAwesomeIcons.leaf;
  if (t.contains('color') || t.contains('colour') || t.contains('dye')) return FontAwesomeIcons.palette;
  if (t.contains('beard') || t.contains('shave') || t.contains('barber')) return FontAwesomeIcons.userTie;
  if (t.contains('pedicure') || t.contains('foot')) return FontAwesomeIcons.shoePrints;
  if (t.contains('manicure')) return FontAwesomeIcons.hand;
  if (t.contains('skin') || t.contains('care')) return FontAwesomeIcons.pumpSoap;
  if (t.contains('body')) return FontAwesomeIcons.personRunning;
  if (t.contains('perfume') || t.contains('fragrance')) return FontAwesomeIcons.sprayCan;
  if (t.contains('tan') || t.contains('bronze')) return FontAwesomeIcons.sun;

  // ── Clinic / Medical ──────────────────────────────────────
  if (t.contains('dental') || t.contains('teeth') || t.contains('tooth')) return FontAwesomeIcons.tooth;
  if (t.contains('laser')) return FontAwesomeIcons.bolt;
  if (t.contains('botox') || t.contains('filler') || t.contains('inject')) return FontAwesomeIcons.syringe;
  if (t.contains('derma') || t.contains('acne') || t.contains('peel')) return FontAwesomeIcons.microscope;
  if (t.contains('weight') || t.contains('slim') || t.contains('fat')) return FontAwesomeIcons.weightScale;
  if (t.contains('transplant') || t.contains('hair loss')) return FontAwesomeIcons.dna;
  if (t.contains('physio') || t.contains('therapy')) return FontAwesomeIcons.personWalking;
  if (t.contains('nutrition') || t.contains('diet')) return FontAwesomeIcons.appleWhole;
  if (t.contains('consult') || t.contains('doctor') || t.contains('general')) return FontAwesomeIcons.userDoctor;
  if (t.contains('x-ray') || t.contains('scan') || t.contains('imaging')) return FontAwesomeIcons.xRay;
  if (t.contains('blood') || t.contains('lab') || t.contains('test')) return FontAwesomeIcons.vial;
  if (t.contains('vaccine') || t.contains('immun')) return FontAwesomeIcons.syringe;
  if (t.contains('mental') || t.contains('psych')) return FontAwesomeIcons.brain;
  if (t.contains('cardio') || t.contains('heart')) return FontAwesomeIcons.heartPulse;
  if (t.contains('ortho') || t.contains('bone') || t.contains('joint')) return FontAwesomeIcons.bone;
  if (t.contains('optic') || t.contains('vision')) return FontAwesomeIcons.glasses;
  if (t.contains('pediatric') || t.contains('child')) return FontAwesomeIcons.baby;
  if (t.contains('gynec') || t.contains('women')) return FontAwesomeIcons.venus;
  if (t.contains('plastic') || t.contains('cosmetic surgery')) return FontAwesomeIcons.wandMagicSparkles;

  return FontAwesomeIcons.spa;
}
