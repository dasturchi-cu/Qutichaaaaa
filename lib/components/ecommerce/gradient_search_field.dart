import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ready_ecommerce/config/app_color.dart';
import 'package:ready_ecommerce/config/app_text_style.dart';

class GradientSearchField extends StatefulWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool readOnly;
  final bool enabled;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final int? maxLines;
  final int? maxLength;
  final bool obscureText;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final bool autofocus;
  final bool autocorrect;
  final bool enableSuggestions;
  final bool enableInteractiveSelection;
  final bool expands;
  final double? height;
  final EdgeInsetsGeometry? contentPadding;
  final InputBorder? border;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;
  final InputBorder? errorBorder;
  final InputBorder? focusedErrorBorder;
  final Color? fillColor;
  final bool filled;
  final Color? cursorColor;
  final double cursorWidth;
  final Radius? cursorRadius;
  final Color? selectionColor;
  final TextSelectionControls? selectionControls;
  final bool showCursor;
  final bool autovalidateMode;
  final bool isDense;
  final bool isCollapsed;
  final bool isExpanded;
  final bool isFocused;
  final bool hasError;
  final String? errorText;
  final Widget? errorWidget;
  final int? errorMaxLines;
  final bool isOutlined;
  final Color? gradientStart;
  final Color? gradientEnd;
  final double borderRadius;
  final double? elevation;
  final bool isAnimated;

  const GradientSearchField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.onTap,
    this.onChanged,
    this.onSubmitted,
    this.readOnly = false,
    this.enabled = true,
    this.keyboardType,
    this.textInputAction,
    this.maxLines = 1,
    this.maxLength,
    this.obscureText = false,
    this.validator,
    this.focusNode,
    this.autofocus = false,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.enableInteractiveSelection = true,
    this.expands = false,
    this.height,
    this.contentPadding,
    this.border,
    this.enabledBorder,
    this.focusedBorder,
    this.errorBorder,
    this.focusedErrorBorder,
    this.fillColor,
    this.filled = true,
    this.cursorColor,
    this.cursorWidth = 2.0,
    this.cursorRadius,
    this.selectionColor,
    this.selectionControls,
    this.showCursor = true,
    this.autovalidateMode = false,
    this.isDense = false,
    this.isCollapsed = false,
    this.isExpanded = false,
    this.isFocused = false,
    this.hasError = false,
    this.errorText,
    this.errorWidget,
    this.errorMaxLines,
    this.isOutlined = false,
    this.gradientStart,
    this.gradientEnd,
    this.borderRadius = 16.0,
    this.elevation,
    this.isAnimated = true,
  });

  @override
  State<GradientSearchField> createState() => _GradientSearchFieldState();
}

class _GradientSearchFieldState extends State<GradientSearchField>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _shadowAnimation;
  late Animation<double> _borderAnimation;
  late FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(_onFocusChange);
    
    if (widget.isAnimated) {
      _animationController = AnimationController(
        duration: const Duration(milliseconds: 200),
        vsync: this,
      );
      _scaleAnimation = Tween<double>(
        begin: 1.0,
        end: 0.98,
      ).animate(CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ));
      _shadowAnimation = Tween<double>(
        begin: 1.0,
        end: 1.2,
      ).animate(CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ));
      _borderAnimation = Tween<double>(
        begin: 1.0,
        end: 1.5,
      ).animate(CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ));
    }
  }

  @override
  void dispose() {
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    if (widget.isAnimated) {
      _animationController.dispose();
    }
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
    
    if (widget.isAnimated) {
      if (_isFocused) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final startColor = widget.gradientStart ?? ModernAppColors.strongBlue;
    final endColor = widget.gradientEnd ?? ModernAppColors.primaryBlue;

    Widget searchField = Container(
      height: widget.height ?? 52.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.borderRadius.r),
        gradient: ModernAppColors.gentleGradient,
        border: Border.all(
          color: _isFocused 
              ? ModernAppColors.strongBlue.withOpacity(0.4 * _borderAnimation.value)
              : ModernAppColors.borderLight,
          width: _isFocused ? 2.0 : 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: ModernAppColors.neutral300.withOpacity(0.1 * _shadowAnimation.value),
            offset: Offset(0, 2 * _shadowAnimation.value),
            blurRadius: 8 * _shadowAnimation.value,
            spreadRadius: 0,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.borderRadius.r),
        child: TextFormField(
          controller: widget.controller,
          focusNode: _focusNode,
          onTap: widget.onTap,
          onChanged: widget.onChanged,
          onFieldSubmitted: widget.onSubmitted,
          readOnly: widget.readOnly,
          enabled: widget.enabled,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          maxLines: widget.maxLines,
          maxLength: widget.maxLength,
          obscureText: widget.obscureText,
          validator: widget.validator,
          autofocus: widget.autofocus,
          autocorrect: widget.autocorrect,
          enableSuggestions: widget.enableSuggestions,
          enableInteractiveSelection: widget.enableInteractiveSelection,
          expands: widget.expands,
          cursorColor: widget.cursorColor ?? startColor,
          cursorWidth: widget.cursorWidth,
          cursorRadius: widget.cursorRadius,
          showCursor: widget.showCursor,
          autovalidateMode: widget.autovalidateMode 
              ? AutovalidateMode.onUserInteraction 
              : AutovalidateMode.disabled,
          style: AppTextStyle(context).bodyMedium.copyWith(
            color: ModernAppColors.darkBlue,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: widget.hintText,
            labelText: widget.labelText,
            prefixIcon: widget.prefixIcon != null
                ? Container(
                    margin: EdgeInsets.only(left: 6.w),
                    child: IconTheme(
                      data: IconThemeData(
                        color: _isFocused ? ModernAppColors.strongBlue : ModernAppColors.neutral500,
                        size: 20.sp,
                      ),
                      child: widget.prefixIcon!,
                    ),
                  )
                : null,
            suffixIcon: widget.suffixIcon != null
                ? Container(
                    margin: EdgeInsets.only(right: 6.w),
                    child: IconTheme(
                      data: IconThemeData(
                        color: _isFocused ? ModernAppColors.strongBlue : ModernAppColors.neutral500,
                        size: 20.sp,
                      ),
                      child: widget.suffixIcon!,
                    ),
                  )
                : null,
            contentPadding: widget.contentPadding ??
                EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h), // Reduced padding
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            focusedErrorBorder: InputBorder.none,
            filled: false,
            isDense: widget.isDense,
            isCollapsed: widget.isCollapsed,
            errorText: widget.errorText,
            errorMaxLines: widget.errorMaxLines,
            hintStyle: AppTextStyle(context).bodyMedium.copyWith(
              color: ModernAppColors.neutral500.withOpacity(0.7),
              fontWeight: FontWeight.w400,
            ),
            labelStyle: AppTextStyle(context).bodyMedium.copyWith(
              color: _isFocused ? startColor : startColor.withOpacity(0.7),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );

    if (widget.isAnimated) {
      return AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: searchField,
          );
        },
      );
    }

    return searchField;
  }
}

class ModernSearchField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool readOnly;
  final bool enabled;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final int? maxLines;
  final int? maxLength;
  final bool obscureText;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final bool autofocus;
  final bool autocorrect;
  final bool enableSuggestions;
  final bool enableInteractiveSelection;
  final bool expands;
  final double? height;
  final EdgeInsetsGeometry? contentPadding;
  final Color? backgroundColor;
  final Color? borderColor;
  final double borderRadius;
  final double? elevation;
  final bool isElevated;

  const ModernSearchField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.onTap,
    this.onChanged,
    this.onSubmitted,
    this.readOnly = false,
    this.enabled = true,
    this.keyboardType,
    this.textInputAction,
    this.maxLines = 1,
    this.maxLength,
    this.obscureText = false,
    this.validator,
    this.focusNode,
    this.autofocus = false,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.enableInteractiveSelection = true,
    this.expands = false,
    this.height,
    this.contentPadding,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius = 16.0,
    this.elevation,
    this.isElevated = true,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ?? Theme.of(context).cardColor;
    final borderClr = borderColor ?? ModernAppColors.borderLight;

    return Container(
      height: height ?? 56.h,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(borderRadius.r),
        border: Border.all(
          color: borderClr.withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: isElevated
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  offset: const Offset(0, 4),
                  blurRadius: 12,
                  spreadRadius: 0,
                ),
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  offset: const Offset(0, 2),
                  blurRadius: 6,
                  spreadRadius: 0,
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius.r),
        child: TextFormField(
          controller: controller,
          focusNode: focusNode,
          onTap: onTap,
          onChanged: onChanged,
          onFieldSubmitted: onSubmitted,
          readOnly: readOnly,
          enabled: enabled,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          maxLines: maxLines,
          maxLength: maxLength,
          obscureText: obscureText,
          validator: validator,
          autofocus: autofocus,
          autocorrect: autocorrect,
          enableSuggestions: enableSuggestions,
          enableInteractiveSelection: enableInteractiveSelection,
          expands: expands,
          style: AppTextStyle(context).bodyMedium.copyWith(
            color: Theme.of(context).textTheme.bodyMedium?.color,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            labelText: labelText,
            prefixIcon: prefixIcon != null
                ? Container(
                    margin: EdgeInsets.only(left: 8.w),
                    child: IconTheme(
                      data: IconThemeData(
                        color: Theme.of(context).hintColor.withOpacity(0.7),
                        size: 24.sp,
                      ),
                      child: prefixIcon!,
                    ),
                  )
                : null,
            suffixIcon: suffixIcon != null
                ? Container(
                    margin: EdgeInsets.only(right: 8.w),
                    child: IconTheme(
                      data: IconThemeData(
                        color: Theme.of(context).hintColor.withOpacity(0.7),
                        size: 24.sp,
                      ),
                      child: suffixIcon!,
                    ),
                  )
                : null,
            contentPadding: contentPadding ??
                EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            focusedErrorBorder: InputBorder.none,
            filled: false,
            hintStyle: AppTextStyle(context).bodyMedium.copyWith(
              color: Theme.of(context).hintColor.withOpacity(0.7),
              fontWeight: FontWeight.w400,
            ),
            labelStyle: AppTextStyle(context).bodyMedium.copyWith(
              color: Theme.of(context).hintColor.withOpacity(0.7),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
} 