import 'package:ax_potential/repositories/plans_repository.dart';
import 'package:ax_potential/widgets/scanner_screen_widgets/buttons_row.dart';
import 'package:ax_ui/ax_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerScreen extends StatefulHookWidget {
  const ScannerScreen({super.key});

  @override
  State<StatefulHookWidget> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<StatefulHookWidget> {
  final MobileScannerController _controller = MobileScannerController();
  bool _isProcessing = false;

  void _pickImage(BuildContext context) async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image == null) return;
    await _controller.analyzeImage(image.path);
  }

  Future<void> _onDetect(BarcodeCapture capture, BuildContext context) async {
    if (_isProcessing) return;
    final code = capture.barcodes.firstOrNull?.rawValue;
    if (code == null) return;

    _isProcessing = true;
    await _controller.stop();

    final planExists = await PlansRepository.checkPlanExist(code);

    if (context.mounted) {
      planExists ? context.go('/Plan') : context.go('/PlanNotFound');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final animationController = useAnimationController(
      duration: const Duration(seconds: 1),
    );

    useEffect(
      () {
        animationController.forward();
        animationController.addStatusListener((status) {
          if (status == AnimationStatus.completed) {
            animationController.reverse(from: 1.0);
          } else if (status == AnimationStatus.dismissed) {
            animationController.forward(from: 0.0);
          }
        });
        return;
      },
      [],
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Scanner',
          style: TextStyle(
            color: const Color(0xFFF5F7F9),
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 26.w),
            child: GestureDetector(
              onTap: () => _pickImage(context),
              child: SvgPicture.asset('assets/images/image_picker.svg'),
            ),
          ),
        ],
      ),
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          MobileScanner(
            controller: _controller,
            onDetect: (capture) => _onDetect(capture, context),
          ),
          ScannerAnimation(
            width: 280.w,
            height: 60.h,
            bottomOffset: 245.h,
            scanningHeight: 228.h,
            listenable: animationController,
          ),
          Container(
            margin: EdgeInsets.only(
              left: 24.w,
              bottom: 36.h,
            ),
            child: const ButtonsRow(),
          ),
        ],
      ),
    );
  }
}
