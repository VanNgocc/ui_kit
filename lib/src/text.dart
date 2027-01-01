import 'package:flutter/material.dart';

import 'tokens.dart';

Widget textTitle(String value) => Text(value, style: titleStyle);

Widget textHeading(String value) => Text(value, style: boldStyle.copyWith(fontSize: 17));

Widget textBold(String value) => Text(value, style: boldStyle);

Widget textCaption(String value) => Text(value, textAlign: TextAlign.center, style: captionStyle);
