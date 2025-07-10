import 'package:flutter/material.dart';

class AnimatedDrawerContainer extends StatefulWidget {
  final Widget drawerContent;
  final Widget child;

  const AnimatedDrawerContainer({
    super.key,
    required this.drawerContent,
    required this.child,
  });

  @override
  State<AnimatedDrawerContainer> createState() => AnimatedDrawerContainerState();
}

class AnimatedDrawerContainerState extends State<AnimatedDrawerContainer> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;
  late Animation<double> _fadeAnimation;

  bool _isDrawerOpen = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _offsetAnimation = Tween<Offset>(
      begin: const Offset(-1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 0.5,
    ).animate(_controller);
  }

  void openDrawer() {
    setState(() {
      _isDrawerOpen = true;
    });
    _controller.forward();
  }

  void closeDrawer() {
    _controller.reverse().then((_) {
      setState(() {
        _isDrawerOpen = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,

        if (_isDrawerOpen) ...[
          FadeTransition(
            opacity: _fadeAnimation,
            child: GestureDetector(
              onTap: closeDrawer,
              child: Container(color: Colors.black),
            ),
          ),
          SlideTransition(
            position: _offsetAnimation,
            child: widget.drawerContent,
          ),
        ],
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
