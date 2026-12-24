import 'package:flutter_zxing/flutter_zxing.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qrqore/shared/utils.dart';
import 'package:qrqore/views/select_barcode_option.dart';
import 'package:qrqore/views/view_barcode.dart';

class AddBarcodeContent extends StatefulWidget {
  final String title;
  final QrContentType type;
  final QrOption option;
  const new({
    super.key,
    required this.type,
    required this.title,
    required this.option,
  });

  @override
  State<AddBarcodeContent> createState() => _AddBarcodeContentState();
}

class _AddBarcodeContentState extends State<AddBarcodeContent> {
  final formKey = GlobalKey<FormState>();
  // general
  final _contentController = TextEditingController();

  final _wifiPasswordController = TextEditingController();
  WifiSecurity wifiPasswordSecurity = .none;

  // email
  final _emailSubject = TextEditingController();
  final _emailText = TextEditingController();

  // sms
  final _smsMessage = TextEditingController();

  // contact
  final _contactPhone = TextEditingController();
  final _contactEmail = TextEditingController();

  // geo
  final _geoLatitude = TextEditingController();
  final _geoLongitude = TextEditingController();
  //

  @override
  void dispose() {
    _contentController.dispose();
    _wifiPasswordController.dispose();
    _emailSubject.dispose();
    _emailText.dispose();
    _smsMessage.dispose();
    _contactPhone.dispose();
    _contactEmail.dispose();
    _geoLatitude.dispose();
    _geoLongitude.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final type = widget.type;
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(title: Text(widget.title)),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        keyboardType: _getInputType(type),
                        controller: _contentController,
                        autofillHints: _getAutofillHints(type),
                        validator: (value) {
                          if (value == null || value.trim() == "") {
                            return "${_getLabel(type)} is required";
                          }
                          if (type == .email &&
                              !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                  .hasMatch(value.trim())) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          prefixIcon: Icon(_getIcon(type)),
                          labelText: _getLabel(type),
                          hintText: _getHint(type),
                        ),
                      ),

                      // wifi secondary...
                      if (type == .wifi) ...[
                        const SizedBox(height: 10),
                        TextFormField(
                          controller: _wifiPasswordController,
                          validator: (value) {
                            if (wifiPasswordSecurity != .none &&
                                (value == null || value.trim() == "")) {
                              return "Enter Wi-Fi password";
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.password),

                            labelText: "Wi-Fi Password",
                            hintText: "Enter Wi-Fi password",
                          ),
                        ),
                        const SizedBox(height: 10),

                        DropdownButtonFormField(
                          initialValue: null,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.security),
                            labelText: "Wi-Fi Security",
                            hintText: "Select Wi-Fi security",
                          ),
                          items: WifiSecurity.values
                              .where(
                                (item) =>
                                    item != WifiSecurity.enterprise &&
                                    item != WifiSecurity.unknown,
                              )
                              .map(
                                (item) => DropdownMenuItem(
                                  value: item,
                                  child: Text(_getWifiSecurityText(item)),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                wifiPasswordSecurity = value;
                              });
                            }
                          },
                        ),
                      ],

                      if (type == .email) ...[
                        const SizedBox(height: 10),
                        TextFormField(
                          keyboardType: .multiline,
                          controller: _emailSubject,

                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.subject),
                            labelText: "Email Subject",
                            hintText: "Enter email subject",
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextFormField(
                          keyboardType: .multiline,
                          controller: _emailText,
                          minLines: 1,
                          maxLines: 5,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.mail_outline),
                            labelText: "Email Content",

                            hintText: "Enter email message",
                            alignLabelWithHint: false,
                          ),
                        ),
                      ],

                      if (type == .sms) ...[
                        const SizedBox(height: 10),

                        TextFormField(
                          keyboardType: .multiline,
                          controller: _smsMessage,
                          minLines: 1,
                          maxLines: 5,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.sms_outlined),
                            labelText: "SMS Content",

                            hintText: "Enter sms message",
                            alignLabelWithHint: false,
                          ),
                        ),
                      ],

                      if (type == .contact) ...[
                        const SizedBox(height: 10),

                        TextFormField(
                          keyboardType: .phone,
                          controller: _contactPhone,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.phone_outlined),
                            labelText: "Phone Number",

                            hintText: "Enter phone number",
                          ),
                        ),
                        TextFormField(
                          keyboardType: .emailAddress,
                          controller: _contactEmail,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.email_outlined),
                            labelText: "Email Address",

                            hintText: "Enter email address",
                          ),
                        ),
                      ],

                      if (type == .location) ...[
                        const SizedBox(height: 10),
                        TextFormField(
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                            signed: true,
                          ),
                          controller: _geoLatitude,
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.north),
                            labelText: 'Latitude',
                            hintText: '-90 to 90',
                          ),
                          validator: (value) {
                            final latitude = double.tryParse(value ?? '');

                            if (latitude != null) {
                              if (latitude < -90 || latitude > 90) {
                                return 'Latitude must be between -90 and 90';
                              }
                            }
                            return null;
                          },
                        ),
                        TextFormField(
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                            signed: true,
                          ),
                          controller: _geoLongitude,
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.east),
                            labelText: 'Longitude',
                            hintText: '-180 to 180',
                          ),
                          validator: (value) {
                            final longitude = double.tryParse(value ?? '');
                            if (longitude != null) {
                              if (longitude < -180 || longitude > 180) {
                                return 'Longitude must be between -180 and 180';
                              }
                            }
                            return null;
                          },
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                backgroundColor: colors.onSurface,
                foregroundColor: colors.surface,
              ),
              onPressed: () {
                final isValidated = formKey.currentState?.validate();
                if (isValidated != true) {
                  return;
                }
                FocusScope.of(context).unfocus();

                try {
                  final content = switch (type) {
                    QrContentType.website => UrlContent(
                      Uri.parse(_contentController.text),
                    ),
                    QrContentType.text => TextContent(_contentController.text),
                    QrContentType.wifi => WifiContent(
                      ssid: _contentController.text,
                      password: _wifiPasswordController.text,
                      security: wifiPasswordSecurity,
                    ),
                    QrContentType.phone => PhoneContent(
                      _contentController.text,
                      type: .voice,
                    ),
                    QrContentType.email => EmailContent(
                      address: _contentController.text,
                      subject: _emailSubject.text,
                      body: _emailText.text,
                    ),
                    QrContentType.sms => SmsContent(
                      number: _contentController.text,
                      message: _smsMessage.text,
                    ),
                    QrContentType.contact => ContactContent(
                      addresses: [_contactEmail.text],
                      name: _contentController.text,
                      phones: [_contactPhone.text],
                    ),
                    QrContentType.location => GeoContent(
                      latitude: double.tryParse(_geoLatitude.text) ?? 0,
                      longitude: double.tryParse(_geoLongitude.text) ?? 0,
                      query: _contentController.text,
                    ),
                  };

                  if (!context.mounted) return;

                  showAppBottomSheet(
                    context: context,
                    builder: (_) =>
                        ViewBarcode(content: content, option: widget.option),
                  );
                } catch (err) {
                  Fluttertoast.showToast(msg: '$err');
                }
              },
              child: Text('Create'),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

Iterable<String> _getAutofillHints(QrContentType type) {
  return switch (type) {
    QrContentType.website => [AutofillHints.url],
    QrContentType.text => [],
    QrContentType.wifi => [],
    QrContentType.phone => [AutofillHints.telephoneNumber],
    QrContentType.email => [AutofillHints.email],
    QrContentType.sms => [AutofillHints.telephoneNumber],
    QrContentType.contact => [AutofillHints.name, AutofillHints.email],
    QrContentType.location => [AutofillHints.addressCity],
  };
}

IconData _getIcon(QrContentType type) {
  return switch (type) {
    QrContentType.website => Icons.language,
    QrContentType.text => Icons.text_fields,
    QrContentType.wifi => Icons.wifi,
    QrContentType.phone => Icons.phone,
    QrContentType.email => Icons.email_outlined,
    QrContentType.sms => Icons.phone,
    QrContentType.contact => Icons.person_outline,
    QrContentType.location => Icons.location_on_outlined,
  };
}

String _getLabel(QrContentType type) {
  return switch (type) {
    QrContentType.website => 'Website URL',
    QrContentType.text => 'Text',
    QrContentType.wifi => 'Wi-Fi Name (SSID)',
    QrContentType.phone => 'Phone Number',
    QrContentType.email => 'Email Address',
    QrContentType.sms => 'Phone Number',
    QrContentType.contact => 'Contact Name',
    QrContentType.location => 'Location',
  };
}

String _getHint(QrContentType type) {
  return switch (type) {
    QrContentType.website => 'https://example.com',
    QrContentType.text => 'Enter your text',
    QrContentType.wifi => 'Enter Wi-Fi network name',
    QrContentType.phone => '+231 77 000 0000',
    QrContentType.email => 'example@email.com',
    QrContentType.sms => '+231 77 000 0000',
    QrContentType.contact => 'Enter contact name',
    QrContentType.location => 'Enter an address or coordinates',
  };
}

String _getWifiSecurityText(WifiSecurity security) {
  return switch (security) {
    .wpa3 => 'WPA3',
    .wpa => 'WPA2',
    .enterprise => 'Enterprise',
    .unknown => "Unknown",
    .none => 'None ',
    .wep => 'WEP',
  };
}

TextInputType _getInputType(QrContentType type) {
  return switch (type) {
    QrContentType.website => TextInputType.url,
    QrContentType.text => TextInputType.multiline,
    QrContentType.wifi => TextInputType.text,
    QrContentType.phone => TextInputType.phone,
    QrContentType.email => TextInputType.emailAddress,
    QrContentType.sms => TextInputType.phone,
    QrContentType.contact => TextInputType.name,
    QrContentType.location => TextInputType.streetAddress,
  };
}
