import 'package:flutter/material.dart';

/// Whether the user asked for non-essential motion to be skipped.
///
/// Android's "Remove animations" and the web's reduced-motion preference set
/// [MediaQueryData.disableAnimations]. Apple platforms report "Reduce Motion"
/// separately as [MediaQueryData.reduceMotion] without setting that flag, and
/// the framework leaves it to explicit animations, so both have to be checked.
bool prefersReducedMotion(BuildContext context) =>
    MediaQuery.disableAnimationsOf(context) ||
    MediaQuery.reduceMotionOf(context);
