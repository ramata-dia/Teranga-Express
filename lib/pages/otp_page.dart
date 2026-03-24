import 'package:flutter/material.dart';
import 'otp_confirmation.dart';
import 'package:flutter/src/material/ink_well.dart';
class OtpPage extends StatefulWidget {
  final String phoneNumber;

  const OtpPage({Key? key, required this.phoneNumber}) : super(key: key);

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final List<TextEditingController> _controllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  @override
  void dispose() {
    for (var c in _controllers) c.dispose();
    for (var n in _focusNodes) n.dispose();
    super.dispose();
  }

  void _onNumberPressed(String number) {
    for (int i = 0; i < _controllers.length; i++) {
      if (_controllers[i].text.isEmpty) {
        setState(() => _controllers[i].text = number);
        if (i < _controllers.length - 1) {
          _focusNodes[i + 1].requestFocus();
        }
        break;
      }
    }
  }

  void _onBackspace() {
    for (int i = _controllers.length - 1; i >= 0; i--) {
      if (_controllers[i].text.isNotEmpty) {
        setState(() => _controllers[i].text = '');
        if (i > 0) _focusNodes[i - 1].requestFocus();
        break;
      }
    }
  }

  bool _isOtpComplete() =>
      _controllers.every((controller) => controller.text.isNotEmpty);

  String _getOtpCode() =>
      _controllers.map((controller) => controller.text).join();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5E6E8),
      body: SafeArea(
        child: Column(
          children: [
            // --- Logo ---
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Icon(
                    Icons.local_shipping,
                    size: 50,
                    color: Colors.orange[700],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Tëranga",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D7738),
                    ),
                  ),
                  Text(
                    "Express",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange[700],
                    ),
                  ),
                ],
              ),
            ),

            // --- Lien retour ---
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.arrow_back, color: Color(0xFF2D7738), size: 20),
                  SizedBox(width: 6),
                  Text(
                    "Changer de Numéro Téléphone",
                    style: TextStyle(color: Color(0xFF2D7738), fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // --- Texte ---
            const Text(
              "Confirm OTP",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 14, color: Colors.black87),
                children: [
                  const TextSpan(text: "Un OTP a été envoyé au "),
                  TextSpan(
                    text: widget.phoneNumber,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            const Text("Veuillez entrer ci-dessous le code à 6 chiffres."),
            const SizedBox(height: 20),

            // --- Cases OTP ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(6, (i) {
                return Container(
                  width: 45,
                  height: 55,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Center(
                    child: Text(
                      _controllers[i].text,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              }),
            ),
            const Spacer(),

            // --- Clavier Numérique ---
            _buildKeypad(),
            const SizedBox(height: 20),
          ],
        ),
      ),

      // --- Bouton Vérification ---
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(10),
        child: SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _isOtpComplete() ? Colors.green : Colors.grey,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            onPressed: _isOtpComplete()
                ? () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OtpConfirmationPage(
                          phoneNumber: widget.phoneNumber,
                          otpCode: _getOtpCode(),
                        ),
                      ),
                    );
                  }
                : null,
            child: const Text(
              "Verify",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ),
    );
  }

  // --- Clavier ---
  Widget _buildKeypad() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        children: [
          Row(
            children: [
              _buildNumberKey("1"),
              _buildNumberKey("2", subtitle: "ABC"),
              _buildNumberKey("3", subtitle: "DEF"),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _buildNumberKey("4", subtitle: "GHI"),
              _buildNumberKey("5", subtitle: "JKL"),
              _buildNumberKey("6", subtitle: "MNO"),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _buildNumberKey("7", subtitle: "PQRS"),
              _buildNumberKey("8", subtitle: "TUV"),
              _buildNumberKey("9", subtitle: "WXYZ"),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(child: Container()),
              _buildNumberKey("0"),
              _buildBackspaceKey(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNumberKey(String number, {String? subtitle}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () => _onNumberPressed(number),
            child: Container(
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    number,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 10, color: Colors.grey[600]),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackspaceKey() {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: _onBackspace,
            child: Container(
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: const Icon(Icons.backspace_outlined, size: 24),
            ),
          ),
        ),
      ),
    );
  }
}
