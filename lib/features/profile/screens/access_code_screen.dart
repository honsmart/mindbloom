import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/mindbloom_button.dart';

class AccessCodeScreen extends StatefulWidget {
  const AccessCodeScreen({super.key});

  @override
  State<AccessCodeScreen> createState() => _AccessCodeScreenState();
}

class _AccessCodeScreenState extends State<AccessCodeScreen> {
  final List<String> _code = [];
  bool _isConfirming = false;
  final List<String> _firstCode = [];

  static const _pinLength = 4;

  void _onKeyTap(String key) {
    if (key == 'del') {
      if (_code.isNotEmpty) setState(() => _code.removeLast());
      return;
    }
    if (_code.length >= _pinLength) return;
    setState(() => _code.add(key));

    if (_code.length == _pinLength) {
      Future.delayed(const Duration(milliseconds: 300), _onComplete);
    }
  }

  void _onComplete() {
    if (!_isConfirming) {
      setState(() {
        _firstCode.addAll(_code);
        _code.clear();
        _isConfirming = true;
      });
    } else {
      if (_code.join() == _firstCode.join()) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Access code set successfully!'),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
          ),
        );
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Codes do not match. Try again.'),
            backgroundColor: AppColors.error,
            behavior: SnackBarBehavior.floating,
          ),
        );
        setState(() {
          _code.clear();
          _firstCode.clear();
          _isConfirming = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.primary),
        title: Text('Access Code', style: AppTextStyles.h3),
      ),
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            const SizedBox(height: 24),
            Text(
              _isConfirming ? 'Confirm your code' : 'Create access code',
              style: AppTextStyles.h3,
            ),
            const SizedBox(height: 8),
            Text(
              _isConfirming
                  ? 'Enter the same code again'
                  : 'Choose a 4-digit code',
              style: AppTextStyles.body2.copyWith(color: AppColors.textGrey),
            ),
            const SizedBox(height: 40),

            // Dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_pinLength, (i) {
                final filled = i < _code.length;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: filled ? AppColors.primary : Colors.transparent,
                    border: Border.all(
                      color: AppColors.primary,
                      width: 2,
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 48),

            // Keypad
            _Keypad(onTap: _onKeyTap),
          ],
        ),
      ),
    );
  }
}

class _Keypad extends StatelessWidget {
  final ValueChanged<String> onTap;
  const _Keypad({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final keys = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['', '0', 'del'],
    ];

    return Column(
      children: keys.map((row) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: row.map((key) {
              if (key.isEmpty) return const SizedBox(width: 72, height: 72);
              return GestureDetector(
                onTap: () => onTap(key),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.surface,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: Center(
                    child: key == 'del'
                        ? const Icon(Icons.backspace_outlined,
                            color: AppColors.primary)
                        : Text(
                            key,
                            style: AppTextStyles.h3.copyWith(
                                color: AppColors.textDark, fontSize: 24),
                          ),
                  ),
                ),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }
}
