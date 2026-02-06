import 'dart:math';

import 'package:flutter/material.dart';

class SlideAction extends StatefulWidget {
  final double sliderButtonIconSize;

  final double sliderButtonIconPadding;

  final double sliderButtonYOffset;

  final bool sliderRotate;

  final Widget? child;

  final double height;

  final Color? innerColor;

  final Color? outerColor;
  final Color? textColor;
  final Color? highlightColor;
  final Color? backgroundColor;
  final Color? secondaryTextColor;
  final Color buttonHighlightColor;

  final String? text;
  final String secondaryText;

  final TextStyle? textStyle;

  final double borderRadius;

  final VoidCallback? onSubmit;

  final double elevation;

  final Widget? sliderButtonIcon;

  final Widget? submittedIcon;

  final Duration animationDuration;

  final bool reversed;

  final Alignment alignment;

  const SlideAction({
    Key? key,
    this.sliderButtonIconSize = 24,
    this.sliderButtonIconPadding = 16,
    this.sliderButtonYOffset = 0,
    this.sliderRotate = true,
    this.height = 70,
    this.outerColor,
    this.borderRadius = 52,
    this.elevation = 6,
    this.animationDuration = const Duration(milliseconds: 300),
    this.reversed = false,
    this.alignment = Alignment.center,
    this.submittedIcon,
    this.onSubmit,
    this.child,
    this.innerColor,
    this.text,
    this.textStyle,
    this.sliderButtonIcon,
    this.textColor,
    this.highlightColor,
    this.backgroundColor,
    required this.secondaryText,
    this.secondaryTextColor,
    required this.buttonHighlightColor,
  }) : super(key: key);
  @override
  SlideActionState createState() => SlideActionState();
}

class SlideActionState extends State<SlideAction>
    with TickerProviderStateMixin {
  final GlobalKey _containerKey = GlobalKey();
  final GlobalKey _sliderKey = GlobalKey();
  double _dx = 0;
  double _maxDx = 0;
  double get _progress => _dx == 0 ? 0 : _dx / _maxDx;
  double _endDx = 0;
  double _dz = 1;
  double? _initialContainerWidth, _containerWidth;
  double _checkAnimationDx = 0;
  bool submitted = false;
  late AnimationController _checkAnimationController,
      _shrinkAnimationController,
      _resizeAnimationController,
      _cancelAnimationController;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: widget.alignment,
      child: Transform(
        alignment: Alignment.center,
        transform: Matrix4.rotationY(widget.reversed ? pi : 0),
        child: Container(
          key: _containerKey,
          height: widget.height,
          width: _containerWidth,
          constraints: _containerWidth != null
              ? null
              : BoxConstraints.expand(height: widget.height),
          child: Material(
            color: submitted
                ? Colors.transparent
                : widget.outerColor ?? Theme.of(context).colorScheme.secondary,
            borderRadius: BorderRadius.circular(widget.borderRadius),
            child: submitted
                ? Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.rotationY(widget.reversed ? pi : 0),
                    child: Center(
                      child: Stack(
                        clipBehavior: Clip.antiAlias,
                        children: const <Widget>[
                          CircularProgressIndicator(),
                          // Positioned.fill(
                          //   right: 0,
                          //   child: Transform(
                          //     transform: Matrix4.rotationY(
                          //         _checkAnimationDx * (pi / 2)),
                          //     alignment: Alignment.centerRight,
                          //     child: Container(
                          //       color: widget.outerColor ??
                          //           Theme.of(context).accentColor,
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  )
                : Stack(
                    alignment: Alignment.center,
                    clipBehavior: Clip.none,
                    children: <Widget>[
                      Opacity(
                        opacity: 1 - 1 * _progress,
                        child: Transform(
                          alignment: Alignment.center,
                          transform:
                              Matrix4.rotationY(widget.reversed ? pi : 0),
                          child: widget.child ??
                              Text(
                                widget.text ?? 'Slide to act',
                                textAlign: TextAlign.center,
                                style: widget.textStyle ??
                                    TextStyle(
                                      color: widget.textColor ??
                                          Theme.of(context)
                                              .primaryIconTheme
                                              .color,
                                      fontSize: 16,
                                    ),
                              ),
                        ),
                      ),
                      _progress > 0.02
                          ? Align(
                              alignment: Alignment.centerLeft,
                              child: Container(
                                height: 70,
                                width: 350 * _progress,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                      widget.borderRadius),
                                  color: widget.backgroundColor,
                                ),
                                child: Opacity(
                                  opacity: _progress > 0.6 ? 1 : 0,
                                  child: Center(
                                    child: Text(
                                      widget.secondaryText,
                                      style: widget.textStyle ??
                                          TextStyle(
                                            color: widget.secondaryTextColor ??
                                                Theme.of(context)
                                                    .primaryIconTheme
                                                    .color,
                                            fontSize: 16,
                                          ),
                                    ),
                                  ),
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
                      Positioned(
                        left: widget.sliderButtonYOffset,
                        child: Transform.scale(
                          scale: _dz,
                          origin: Offset(_dx, 0),
                          child: Transform.translate(
                            offset: Offset(_dx, 0),
                            child: Container(
                              key: _sliderKey,
                              child: GestureDetector(
                                onHorizontalDragUpdate: onHorizontalDragUpdate,
                                onHorizontalDragEnd: (details) async {
                                  _endDx = _dx;
                                  if (_progress <= 0.92 ||
                                      widget.onSubmit == null) {
                                    _cancelAnimation();
                                  } else {
                                    await _resizeAnimation();

                                    await _shrinkAnimation();

                                    await _checkAnimation();

                                    widget.onSubmit!();
                                  }
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0),
                                  child: Material(
                                      borderRadius: BorderRadius.circular(
                                          widget.borderRadius),
                                      child: Container(
                                        padding: EdgeInsets.all(
                                            widget.sliderButtonIconPadding),
                                        child: Transform.rotate(
                                          angle: widget.sliderRotate
                                              ? -pi * _progress
                                              : 0,
                                          child: Center(
                                              child: _progress > 0.92
                                                  ? widget.submittedIcon
                                                  : widget.sliderButtonIcon),
                                        ),
                                      ),
                                      color: _progress > 0.92
                                          ? widget.buttonHighlightColor
                                          : widget.innerColor),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  void onHorizontalDragUpdate(DragUpdateDetails details) {
    setState(() {
      _dx = (_dx + details.delta.dx).clamp(0.0, _maxDx);
    });
  }

  Future reset() async {
    await _checkAnimationController.reverse().orCancel;

    submitted = false;

    await _shrinkAnimationController.reverse().orCancel;

    await _resizeAnimationController.reverse().orCancel;

    await _cancelAnimation();
  }

  Future _checkAnimation() async {
    _checkAnimationController.reset();

    final animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(
      parent: _checkAnimationController,
      curve: Curves.slowMiddle,
    ));

    animation.addListener(() {
      if (mounted) {
        setState(() {
          _checkAnimationDx = animation.value;
        });
      }
    });
    try {
      await _checkAnimationController.forward().orCancel;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future _shrinkAnimation() async {
    _shrinkAnimationController.reset();

    final diff = _initialContainerWidth! - widget.height;
    final animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(
      parent: _shrinkAnimationController,
      curve: Curves.easeOutCirc,
    ));

    animation.addListener(() {
      if (mounted) {
        setState(() {
          _containerWidth = _initialContainerWidth! - (diff * animation.value);
        });
      }
    });

    setState(() {
      submitted = true;
    });
    try {
      await _shrinkAnimationController.forward().orCancel;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future _resizeAnimation() async {
    _resizeAnimationController.reset();

    final animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(
      parent: _resizeAnimationController,
      curve: Curves.easeInBack,
    ));

    animation.addListener(() {
      if (mounted) {
        setState(() {
          _dz = 1 - animation.value;
        });
      }
    });
    try {
      await _resizeAnimationController.forward().orCancel;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future _cancelAnimation() async {
    _cancelAnimationController.reset();
    final animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(
      parent: _cancelAnimationController,
      curve: Curves.fastOutSlowIn,
    ));

    animation.addListener(() {
      if (mounted) {
        setState(() {
          _dx = (_endDx - (_endDx * animation.value));
        });
      }
    });
    _cancelAnimationController.forward().orCancel;
  }

  @override
  void initState() {
    super.initState();

    _cancelAnimationController = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );
    _checkAnimationController = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );
    _shrinkAnimationController = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );

    _resizeAnimationController = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final RenderBox containerBox =
          _containerKey.currentContext!.findRenderObject() as RenderBox;
      _containerWidth = containerBox.size.width;
      _initialContainerWidth = _containerWidth;

      final RenderBox sliderBox =
          _sliderKey.currentContext!.findRenderObject() as RenderBox;
      final sliderWidth = sliderBox.size.width;

      _maxDx = _containerWidth! -
          (sliderWidth / 2) -
          40 -
          widget.sliderButtonYOffset;
    });
  }

  @override
  void dispose() {
    _cancelAnimationController.dispose();
    _checkAnimationController.dispose();
    _shrinkAnimationController.dispose();
    _resizeAnimationController.dispose();
    super.dispose();
  }
}
