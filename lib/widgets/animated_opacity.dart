import 'package:flutter/material.dart';

class _AnimatedOpacityWidgetState extends StatefulWidget {
  const new({super.key});

  @override
  State<_AnimatedOpacityWidgetState> createState() =>
      __AnimatedOpacityWidgetStateState();
}

class __AnimatedOpacityWidgetStateState extends State<_AnimatedOpacityWidgetState> {
  double _opacity = 1.0;
  void _animatedOpacity() {
    setState(() {
      _opacity = _opacity == 1.0 ? 0.3 : 1.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AnimatedOpacity(
          duration: const Duration(milliseconds: 500),
          opacity: _opacity,
          child: Container(
            color: Colors.yellow,
            height: 100.0,
            width: 100.0,
            child: TextButton(
              child: const Text('Tap to Fade'),
              onPressed: () {
                _animatedOpacity();
              },
              ),
          ),
          )
      ],
    );
  }
}
