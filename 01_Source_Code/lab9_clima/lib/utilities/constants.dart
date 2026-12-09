import 'package:material_ui/material_ui.dart';

const kTempTextStyle = TextStyle(
  fontSize: 88.0,
  fontWeight: FontWeight.w900,
  color: Colors.white,
);

const kMessageTextStyle = TextStyle(
  fontSize: 44.0,
  fontWeight: FontWeight.w800,
  color: Colors.white,
  height: 1.2,
);

const kButtonTextStyle = TextStyle(
  fontSize: 28.0,
  fontWeight: FontWeight.bold,
  color: Colors.white,
);

const kConditionTextStyle = TextStyle(
  fontSize: 84.0,
);

const kTextFieldInputDecoration = InputDecoration(
  filled: true,
  fillColor: Colors.white,
  icon: Icon(
    Icons.location_city,
    color: Colors.white,
  ),
  hintText: 'Enter City Name',
  hintStyle: TextStyle(color: Colors.grey),
  border: OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(10.0)),
    borderSide: BorderSide.none,
  ),
);
