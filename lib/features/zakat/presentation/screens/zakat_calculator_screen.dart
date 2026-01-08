import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';

/// Zakat Calculator Screen
/// Calculates zakat on wealth, gold, silver, and trade goods
class ZakatCalculatorScreen extends StatefulWidget {
  const ZakatCalculatorScreen({super.key});

  @override
  State<ZakatCalculatorScreen> createState() => _ZakatCalculatorScreenState();
}

class _ZakatCalculatorScreenState extends State<ZakatCalculatorScreen> {
  // Nisab thresholds (approximate - users should verify current prices)
  static const double _goldNisabGrams = 87.48; // 7.5 tola
  static const double _silverNisabGrams = 612.36; // 52.5 tola

  // Controllers
  final _cashController = TextEditingController();
  final _goldController = TextEditingController();
  final _silverController = TextEditingController();
  final _investmentsController = TextEditingController();
  final _receivablesController = TextEditingController();
  final _tradeGoodsController = TextEditingController();
  final _debtsController = TextEditingController();

  // Gold/Silver prices (users can update)
  final _goldPriceController = TextEditingController(text: '75');
  final _silverPriceController = TextEditingController(text: '0.85');

  double? _zakatAmount;
  double? _totalWealth;
  double? _nisabValue;
  bool _showResults = false;

  @override
  void dispose() {
    _cashController.dispose();
    _goldController.dispose();
    _silverController.dispose();
    _investmentsController.dispose();
    _receivablesController.dispose();
    _tradeGoodsController.dispose();
    _debtsController.dispose();
    _goldPriceController.dispose();
    _silverPriceController.dispose();
    super.dispose();
  }

  void _calculateZakat() {
    final cash = double.tryParse(_cashController.text) ?? 0;
    final goldGrams = double.tryParse(_goldController.text) ?? 0;
    final silverGrams = double.tryParse(_silverController.text) ?? 0;
    final investments = double.tryParse(_investmentsController.text) ?? 0;
    final receivables = double.tryParse(_receivablesController.text) ?? 0;
    final tradeGoods = double.tryParse(_tradeGoodsController.text) ?? 0;
    final debts = double.tryParse(_debtsController.text) ?? 0;

    final goldPrice = double.tryParse(_goldPriceController.text) ?? 75;
    final silverPrice = double.tryParse(_silverPriceController.text) ?? 0.85;

    // Calculate gold/silver values
    final goldValue = goldGrams * goldPrice;
    final silverValue = silverGrams * silverPrice;

    // Calculate nisab (use silver nisab as it's lower, more inclusive)
    final nisab = _silverNisabGrams * silverPrice;

    // Total zakatable wealth
    final totalWealth = cash +
        goldValue +
        silverValue +
        investments +
        receivables +
        tradeGoods -
        debts;

    setState(() {
      _totalWealth = totalWealth;
      _nisabValue = nisab;

      if (totalWealth >= nisab) {
        _zakatAmount = totalWealth * 0.025; // 2.5%
      } else {
        _zakatAmount = 0;
      }
      _showResults = true;
    });
  }

  void _reset() {
    setState(() {
      _cashController.clear();
      _goldController.clear();
      _silverController.clear();
      _investmentsController.clear();
      _receivablesController.clear();
      _tradeGoodsController.clear();
      _debtsController.clear();
      _showResults = false;
      _zakatAmount = null;
      _totalWealth = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: NoorPalette.emeraldInk,
        elevation: 0,
        title: Text(
          "Zakat Calculator",
          style: GoogleFonts.amiri(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _reset,
            tooltip: "Reset",
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Info Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: NoorPalette.emeraldInk.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border:
                    Border.all(color: NoorPalette.emeraldInk.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: NoorPalette.emeraldInk),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "Zakat is 2.5% of wealth held for one lunar year above the Nisab threshold.",
                      style: GoogleFonts.outfit(
                        fontSize: 13,
                        color: NoorPalette.emeraldInk,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Price Settings
            _buildSectionTitle("Current Prices (per gram)"),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildInputField(
                    "Gold Price (\$)",
                    _goldPriceController,
                    Icons.monetization_on,
                    Colors.amber,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildInputField(
                    "Silver Price (\$)",
                    _silverPriceController,
                    Icons.monetization_on,
                    Colors.grey,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Assets Section
            _buildSectionTitle("Your Assets"),
            const SizedBox(height: 12),
            _buildInputField("Cash & Bank Balance (\$)", _cashController,
                Icons.account_balance_wallet, Colors.green),
            const SizedBox(height: 12),
            _buildInputField(
                "Gold (grams)", _goldController, Icons.circle, Colors.amber),
            const SizedBox(height: 12),
            _buildInputField(
                "Silver (grams)", _silverController, Icons.circle, Colors.grey),
            const SizedBox(height: 12),
            _buildInputField("Investments (stocks, crypto) (\$)",
                _investmentsController, Icons.trending_up, Colors.blue),
            const SizedBox(height: 12),
            _buildInputField("Receivables (money owed to you) (\$)",
                _receivablesController, Icons.request_quote, Colors.teal),
            const SizedBox(height: 12),
            _buildInputField("Trade Goods (inventory value) (\$)",
                _tradeGoodsController, Icons.store, Colors.orange),

            const SizedBox(height: 24),

            // Liabilities Section
            _buildSectionTitle("Your Liabilities"),
            const SizedBox(height: 12),
            _buildInputField("Debts (owed by you) (\$)", _debtsController,
                Icons.money_off, Colors.red),

            const SizedBox(height: 32),

            // Calculate Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _calculateZakat,
                style: ElevatedButton.styleFrom(
                  backgroundColor: NoorPalette.emeraldInk,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  "Calculate Zakat",
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // Results
            if (_showResults) ...[
              const SizedBox(height: 32),
              _buildResultsCard(),
            ],

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.outfit(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: NoorPalette.forestText,
      ),
    );
  }

  Widget _buildInputField(
    String label,
    TextEditingController controller,
    IconData icon,
    Color iconColor,
  ) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
      ],
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.outfit(fontSize: 14),
        prefixIcon: Icon(icon, color: iconColor, size: 20),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: NoorPalette.emeraldInk, width: 2),
        ),
      ),
    );
  }

  Widget _buildResultsCard() {
    final meetsNisab = (_totalWealth ?? 0) >= (_nisabValue ?? 0);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: meetsNisab
              ? [NoorPalette.emeraldInk, const Color(0xFF064E3B)]
              : [Colors.grey.shade600, Colors.grey.shade800],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: (meetsNisab ? NoorPalette.emeraldInk : Colors.grey)
                .withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            meetsNisab ? Icons.volunteer_activism : Icons.info_outline,
            color: Colors.white,
            size: 48,
          ),
          const SizedBox(height: 16),
          Text(
            meetsNisab ? "Your Zakat Due" : "Below Nisab",
            style: GoogleFonts.outfit(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            meetsNisab
                ? "\$${_zakatAmount!.toStringAsFixed(2)}"
                : "No Zakat Required",
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: meetsNisab ? 36 : 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          const Divider(color: Colors.white24),
          const SizedBox(height: 12),
          _buildResultRow("Total Zakatable Wealth",
              "\$${_totalWealth!.toStringAsFixed(2)}"),
          const SizedBox(height: 8),
          _buildResultRow(
              "Nisab Threshold", "\$${_nisabValue!.toStringAsFixed(2)}"),
          if (meetsNisab) ...[
            const SizedBox(height: 8),
            _buildResultRow("Zakat Rate", "2.5%"),
          ],
        ],
      ),
    );
  }

  Widget _buildResultRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: GoogleFonts.outfit(color: Colors.white70, fontSize: 13)),
        Text(value,
            style: GoogleFonts.outfit(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 13)),
      ],
    );
  }
}
