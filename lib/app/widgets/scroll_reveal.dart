import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../modules/porfolio_module/porfolio_controller.dart';

/// Fades and slides content into view when it enters the scroll viewport.
class ScrollReveal extends StatefulWidget {
  final Widget child;
  final int index;
  final double verticalOffset;

  const ScrollReveal({
    super.key,
    required this.child,
    this.index = 0,
    this.verticalOffset = 40,
  });

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal> {
  final GlobalKey _key = GlobalKey();
  bool _revealed = false;

  PortfolioController? get _controller {
    if (Get.isRegistered<PortfolioController>()) {
      return Get.find<PortfolioController>();
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());
    _controller?.scrollController.addListener(_checkVisibility);
  }

  @override
  void dispose() {
    _controller?.scrollController.removeListener(_checkVisibility);
    super.dispose();
  }

  void _checkVisibility() {
    if (_revealed || !mounted) return;
    final ctx = _key.currentContext;
    if (ctx == null) return;

    final box = ctx.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;

    final scrollable = Scrollable.maybeOf(context);
    if (scrollable == null) {
      _setRevealed();
      return;
    }

    final scrollBox = scrollable.context.findRenderObject() as RenderBox?;
    if (scrollBox == null) return;

    final offset = box.localToGlobal(Offset.zero, ancestor: scrollBox);
    final viewportHeight = scrollBox.size.height;
    if (offset.dy < viewportHeight * 0.92) {
      _setRevealed();
    }
  }

  void _setRevealed() {
    if (_revealed) return;
    Future.delayed(Duration(milliseconds: 80 * widget.index), () {
      if (mounted) setState(() => _revealed = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      key: _key,
      opacity: _revealed ? 1 : 0,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutCubic,
      child: AnimatedSlide(
        offset: _revealed ? Offset.zero : Offset(0, widget.verticalOffset / 200),
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}
