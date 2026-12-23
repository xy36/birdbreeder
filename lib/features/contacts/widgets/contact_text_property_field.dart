import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/contacts/widgets/contact_property_field.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/shared/widgets/named_field.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class ContactTextPropertyField extends StatelessWidget {
  const ContactTextPropertyField({
    required this.contact,
    required this.label,
    required this.name,
    required this.select,
    required this.apply,
    super.key,
    this.hint,
    this.maxLines,
    this.minLines,
    this.suffixIcon,
    this.suffixText,
    this.validator,
    this.autofillHints,
    this.isRequired = false,
  });

  final Contact contact;
  final String label;
  final String name;
  final String? hint;
  final int? maxLines;
  final int? minLines;
  final Widget? suffixIcon;
  final String? suffixText;
  final String? Function(String?)? validator;
  final Iterable<String>? autofillHints;

  final String? Function(Contact) select;
  final Contact Function(Contact, String?) apply;
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    return ContactPropertyField<String>(
      contact: contact,
      label: isRequired ? '$label *' : label,
      name: name,
      hint: hint,
      select: select,
      apply: apply,
      builder: (ctx, initialValue, onChanged) {
        return NamedField(
          label: label,
          child: FormBuilderTextField(
            name: name,
            onChanged: onChanged,
            initialValue: initialValue,
            // Re-checked per field, not per form: a form-wide revalidation
            // rebuilds every field and drops fast keystrokes on Android.
            autovalidateMode: AutovalidateMode.onUserInteraction,
            minLines: minLines,
            maxLines: maxLines,
            decoration: InputDecoration(
              hint: hint == null ? NameHint(label) : null,
              hintText: hint,
              contentPadding: const EdgeInsets.all(8),
              suffixIcon: suffixIcon,
              suffixText: suffixText,
            ),
            validator: FormBuilderValidators.compose([
              if (isRequired) FormBuilderValidators.required(),
              if (validator != null) validator!,
            ]),
            autofillHints: autofillHints,
          ),
        );
      },
    );
  }
}
