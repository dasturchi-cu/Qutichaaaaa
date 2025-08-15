import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ready_ecommerce/config/app_color.dart';

class GradientCard extends StatefulWidget {
  final Widget child;
  final Color? gradientStart;
  final Color? gradientEnd;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? elevation;
  final VoidCallback? onTap;
  final bool isAnimated;

  const GradientCard({
    super.key,
    required this.child,
    this.gradientStart,
    this.gradientEnd,
    this.borderRadius = 16.0,
    this.padding,
    this.margin,
    this.elevation,
    this.onTap,
    this.isAnimated = true,
  });

  @override
  State<GradientCard> createState() => _GradientCardState();
}

class _GradientCardState extends State<GradientCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _shadowAnimation;

  @override
  void initState() {
    super.initState();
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
        end: 1.1,
      ).animate(CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ));
    }
  }

  @override
  void dispose() {
    if (widget.isAnimated) {
      _animationController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final startColor = widget.gradientStart ?? ModernAppColors.primaryBlue;    
    final endColor = widget.gradientEnd ?? ModernAppColors.secondaryBlue;

    Widget card = Container(
      margin: widget.margin,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.borderRadius.r),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            startColor.withOpacity(0.1),
            endColor.withOpacity(0.05),
          ],
        ),
        border: Border.all(
          color: startColor.withOpacity(0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: startColor.withOpacity(0.08),
            offset: const Offset(0, 2),
            blurRadius: 6, // Reduced from 8
            spreadRadius: 0,
          ),
          BoxShadow(
            color: startColor.withOpacity(0.03),
            offset: const Offset(0, 1),
            blurRadius: 3, // Reduced from 4
            spreadRadius: 0,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.borderRadius.r),
        child: Container(
          padding: widget.padding ?? EdgeInsets.all(12.w), // Reduced from 16.w
          child: widget.child,
        ),
      ),
    );

    if (widget.onTap != null) {
      card = GestureDetector(
        onTap: widget.onTap,
        onTapDown: widget.isAnimated ? (_) => _animationController.forward() : null,
        onTapUp: widget.isAnimated ? (_) => _animationController.reverse() : null,
        onTapCancel: widget.isAnimated ? () => _animationController.reverse() : null,
        child: card,
      );
    }

    if (widget.isAnimated) {
      return AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: card,
          );
        },
      );
    }

    return card;
  }
}

class ModernCard extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final Color? borderColor;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? elevation;
  final VoidCallback? onTap;
  final bool isElevated;

  const ModernCard({
    super.key,
    required this.child,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius = 16.0,
    this.padding,
    this.margin,
    this.elevation,
    this.onTap,
    this.isElevated = true,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ?? Theme.of(context).cardColor;
    final borderClr = borderColor ?? ModernAppColors.borderLight;

    Widget card = Container(
      margin: margin,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(borderRadius.r),
        border: Border.all(
          color: borderClr.withOpacity(0.2),
          width: 1,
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
        child: Container(
          padding: padding ?? EdgeInsets.all(16.w),
          child: child,
        ),
      ),
    );

    if (onTap != null) {
      card = Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(borderRadius.r),
          onTap: onTap,
          child: card,
        ),
      );
    }

    return card;
  }
} 