import 'package:flutter/material.dart';
import 'package:user_city_app/app/config/app_theme.dart';

/// Widget reutilizable para campos de entrada de texto personalizado
/// Soporta validaciones, iconos, visibilidad de contraseña y personalización de estilos
class CustomInput extends StatefulWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool isPassword;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function()? onSuffixIconPressed;
  final Color? borderColor;
  final Color? fillColor;
  final Color? textColor;
  final double? fontSize;
  final EdgeInsets? contentPadding;

  const CustomInput({
    super.key,
    required this.label,
    this.hint = '',
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.isPassword = false,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.onSuffixIconPressed,
    this.borderColor,
    this.fillColor,
    this.textColor,
    this.fontSize,
    this.contentPadding,
  });

  @override
  State<CustomInput> createState() => _CustomInputState();
}

class _CustomInputState extends State<CustomInput> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Etiqueta del campo
        Text(
          widget.label,
          style: TextStyle(
            fontSize: widget.fontSize ?? FontSizes.md,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: HeightSizeBox.xs),

        // Campo de texto
        TextFormField(
          controller: widget.controller,
          keyboardType: widget.keyboardType,
          obscureText: _obscureText,
          validator: widget.validator,
          onChanged: widget.onChanged,
          style: TextStyle(
            color: widget.textColor ?? AppColors.textPrimary,
            fontSize: widget.fontSize ?? FontSizes.md,
          ),
          decoration: InputDecoration(
            hintText: widget.hint,
            filled: true,
            fillColor: widget.fillColor ?? AppColors.surfaceVariant,
            contentPadding:
                widget.contentPadding ??
                const EdgeInsets.symmetric(
                  horizontal: AppPadding.lg,
                  vertical: AppPadding.lg,
                ),
            prefixIcon: widget.prefixIcon != null
                ? Icon(
                    widget.prefixIcon,
                    color: AppColors.textSecondary,
                  )
                : null,
            suffixIcon: widget.suffixIcon != null || widget.isPassword
                ? GestureDetector(
                    onTap: widget.isPassword
                        ? () {
                            setState(() {
                              _obscureText = !_obscureText;
                            });
                          }
                        : widget.onSuffixIconPressed,
                    child: Icon(
                      widget.isPassword
                          ? (_obscureText
                              ? Icons.visibility_off
                              : Icons.visibility)
                          : widget.suffixIcon,
                      color: AppColors.textSecondary,
                    ),
                  )
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              borderSide:
                  BorderSide(color: widget.borderColor ?? AppColors.divider),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              borderSide:
                  BorderSide(color: widget.borderColor ?? AppColors.divider),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              borderSide: const BorderSide(color: AppColors.error),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              borderSide:
                  const BorderSide(color: AppColors.error, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}
