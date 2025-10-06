import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const NumberSystemConverterApp());
}

class NumberSystemConverterApp extends StatelessWidget {
  const NumberSystemConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Number System Converter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const NumberConverterScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class NumberConverterScreen extends StatefulWidget {
  const NumberConverterScreen({super.key});

  @override
  State<NumberConverterScreen> createState() => _NumberConverterScreenState();
}

class _NumberConverterScreenState extends State<NumberConverterScreen>
    with TickerProviderStateMixin {
  // Input system selection
  String _selectedInputSystem = 'Decimal';
  final List<String> _numberSystems = ['Binary', 'Decimal', 'Octal', 'Hexadecimal'];

  // Text controllers
  final TextEditingController _inputController = TextEditingController();
  final TextEditingController _binaryController = TextEditingController();
  final TextEditingController _decimalController = TextEditingController();
  final TextEditingController _octalController = TextEditingController();
  final TextEditingController _hexController = TextEditingController();

  // UI state
  bool _showConversionSteps = false;
  bool _isDarkMode = false;
  Color _backgroundColor = Colors.white;
  String _errorMessage = '';
  bool _hasError = false;

  // Theme colors
  final List<Color> _themeColors = [
    Colors.white,
    Colors.blue.shade50,
    Colors.green.shade50,
    Colors.purple.shade50,
    Colors.orange.shade50,
  ];

  final List<String> _themeNames = [
    'White',
    'Blue',
    'Green',
    'Purple',
    'Orange',
  ];

  int _selectedThemeIndex = 0;

  // Animation controllers
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic));

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _inputController.dispose();
    _binaryController.dispose();
    _decimalController.dispose();
    _octalController.dispose();
    _hexController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  /// Changes the background color with smooth animation
  void _changeBackground(Color color) {
    setState(() {
      _backgroundColor = color;
    });
  }

  /// Toggles between light and dark mode
  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  /// Validates input based on selected number system
  bool _validateInput(String input, String system) {
    if (input.isEmpty) return false;

    switch (system) {
      case 'Binary':
        return RegExp(r'^[01]+$').hasMatch(input);
      case 'Decimal':
        return RegExp(r'^\d+$').hasMatch(input);
      case 'Octal':
        return RegExp(r'^[0-7]+$').hasMatch(input);
      case 'Hexadecimal':
        return RegExp(r'^[0-9A-Fa-f]+$').hasMatch(input);
      default:
        return false;
    }
  }

  /// Converts a number from one system to another
  String _convertNumber(String value, String fromSystem, String toSystem) {
    try {
      int decimalValue;
      
      // Convert to decimal first
      switch (fromSystem) {
        case 'Binary':
          decimalValue = int.parse(value, radix: 2);
          break;
        case 'Decimal':
          decimalValue = int.parse(value);
          break;
        case 'Octal':
          decimalValue = int.parse(value, radix: 8);
          break;
        case 'Hexadecimal':
          decimalValue = int.parse(value, radix: 16);
          break;
        default:
          return 'Invalid system';
      }

      // Convert from decimal to target system
      switch (toSystem) {
        case 'Binary':
          return decimalValue.toRadixString(2);
        case 'Decimal':
          return decimalValue.toString();
        case 'Octal':
          return decimalValue.toRadixString(8);
        case 'Hexadecimal':
          return decimalValue.toRadixString(16).toUpperCase();
        default:
          return 'Invalid system';
      }
    } catch (e) {
      return 'Error: $e';
    }
  }

  /// Gets conversion steps for educational purposes
  List<String> _getConversionSteps(String value, String fromSystem) {
    List<String> steps = [];
    
    try {
      int decimalValue;
      
      // Step 1: Convert to decimal
      switch (fromSystem) {
        case 'Binary':
          decimalValue = int.parse(value, radix: 2);
          steps.add('Step 1: Convert $value (Binary) to Decimal');
          steps.add('$value₂ = ${decimalValue}₁₀');
          break;
        case 'Decimal':
          decimalValue = int.parse(value);
          steps.add('Step 1: Input is already in Decimal');
          steps.add('$value₁₀ = ${decimalValue}₁₀');
          break;
        case 'Octal':
          decimalValue = int.parse(value, radix: 8);
          steps.add('Step 1: Convert $value (Octal) to Decimal');
          steps.add('$value₈ = ${decimalValue}₁₀');
          break;
        case 'Hexadecimal':
          decimalValue = int.parse(value, radix: 16);
          steps.add('Step 1: Convert $value (Hexadecimal) to Decimal');
          steps.add('$value₁₆ = ${decimalValue}₁₀');
          break;
      }

      // Step 2: Convert from decimal to other systems
      steps.add('\nStep 2: Convert from Decimal to other systems:');
      steps.add('Binary: ${decimalValue.toRadixString(2)}₂');
      steps.add('Octal: ${decimalValue.toRadixString(8)}₈');
      steps.add('Hexadecimal: ${decimalValue.toRadixString(16).toUpperCase()}₁₆');
      
    } catch (e) {
      steps.add('Error in conversion: $e');
    }
    
    return steps;
  }

  /// Performs the conversion and updates all output fields
  void _performConversion() {
    final input = _inputController.text.trim();
    
    if (input.isEmpty) {
      setState(() {
        _hasError = true;
        _errorMessage = 'Please enter a number to convert';
      });
      return;
    }

    if (!_validateInput(input, _selectedInputSystem)) {
      setState(() {
        _hasError = true;
        _errorMessage = 'Invalid input for $_selectedInputSystem system';
      });
      return;
    }

    setState(() {
      _hasError = false;
      _errorMessage = '';
    });

    // Convert to all other systems
    final binary = _convertNumber(input, _selectedInputSystem, 'Binary');
    final decimal = _convertNumber(input, _selectedInputSystem, 'Decimal');
    final octal = _convertNumber(input, _selectedInputSystem, 'Octal');
    final hex = _convertNumber(input, _selectedInputSystem, 'Hexadecimal');

    // Update controllers
    _binaryController.text = binary;
    _decimalController.text = decimal;
    _octalController.text = octal;
    _hexController.text = hex;

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Conversion completed successfully!'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  /// Resets all input and output fields
  void _resetFields() {
    setState(() {
      _inputController.clear();
      _binaryController.clear();
      _decimalController.clear();
      _octalController.clear();
      _hexController.clear();
      _hasError = false;
      _errorMessage = '';
    });
  }

  /// Builds the theme selection dropdown
  Widget _buildThemeSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: _isDarkMode ? Colors.grey[800] : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: _selectedThemeIndex,
          isExpanded: true,
          items: List.generate(_themeColors.length, (index) {
            return DropdownMenuItem<int>(
              value: index,
              child: Row(
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: _themeColors[index],
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey.shade400),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(_themeNames[index]),
                ],
              ),
            );
          }),
          onChanged: (int? newIndex) {
            if (newIndex != null) {
              setState(() {
                _selectedThemeIndex = newIndex;
                _backgroundColor = _themeColors[newIndex];
              });
            }
          },
        ),
      ),
    );
  }

  /// Builds the input section
  Widget _buildInputSection() {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              _isDarkMode ? Colors.grey[800]! : Colors.white,
              _isDarkMode ? Colors.grey[700]! : Colors.grey[50],
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Number System Converter',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: _isDarkMode ? Colors.white : Colors.grey[800],
              ),
            ),
            const SizedBox(height: 20),
            
            // Input system dropdown
            Text(
              'Select Input System:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: _isDarkMode ? Colors.white : Colors.grey[700],
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: _isDarkMode ? Colors.grey[700] : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedInputSystem,
                  isExpanded: true,
                  items: _numberSystems.map((String system) {
                    return DropdownMenuItem<String>(
                      value: system,
                      child: Text(system),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedInputSystem = newValue!;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // Input field
            Text(
              'Enter Number:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: _isDarkMode ? Colors.white : Colors.grey[700],
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _inputController,
              decoration: InputDecoration(
                hintText: 'Enter $_selectedInputSystem number',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: _isDarkMode ? Colors.grey[600] : Colors.grey[100],
              ),
              keyboardType: TextInputType.text,
              inputFormatters: _selectedInputSystem == 'Decimal'
                  ? [FilteringTextInputFormatter.digitsOnly]
                  : null,
            ),
            
            // Error message
            if (_hasError)
              Container(
                margin: const EdgeInsets.only(top: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: Row(
                  children: [
                    Icon(Icons.error, color: Colors.red.shade600, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _errorMessage,
                        style: TextStyle(color: Colors.red.shade600),
                      ),
                    ),
                  ],
                ),
              ),
            
            const SizedBox(height: 20),
            
            // Action buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _performConversion,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Convert'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _resetFields,
                    icon: const Icon(Icons.clear),
                    label: const Text('Reset'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Builds the output section
  Widget _buildOutputSection() {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              _isDarkMode ? Colors.grey[800]! : Colors.white,
              _isDarkMode ? Colors.grey[700]! : Colors.grey[50],
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Converted Values',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: _isDarkMode ? Colors.white : Colors.grey[800],
                  ),
                ),
                Switch(
                  value: _showConversionSteps,
                  onChanged: (value) {
                    setState(() {
                      _showConversionSteps = value;
                    });
                  },
                  activeColor: Colors.blue,
                ),
              ],
            ),
            if (_showConversionSteps)
              Text(
                'Show Steps',
                style: TextStyle(
                  fontSize: 12,
                  color: _isDarkMode ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
            const SizedBox(height: 16),
            
            // Output fields
            _buildOutputField('Binary', _binaryController, '2'),
            _buildOutputField('Decimal', _decimalController, '10'),
            _buildOutputField('Octal', _octalController, '8'),
            _buildOutputField('Hexadecimal', _hexController, '16'),
            
            // Conversion steps
            if (_showConversionSteps && _inputController.text.isNotEmpty)
              Container(
                margin: const EdgeInsets.only(top: 20),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _isDarkMode ? Colors.grey[700] : Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _isDarkMode ? Colors.grey[600] : Colors.blue.shade200,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Conversion Steps:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: _isDarkMode ? Colors.white : Colors.blue[800],
                      ),
                    ),
                    const SizedBox(height: 8),
                    ..._getConversionSteps(_inputController.text, _selectedInputSystem)
                        .map((step) => Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Text(
                                step,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: _isDarkMode ? Colors.grey[300] : Colors.blue[700],
                                  fontFamily: 'monospace',
                                ),
                              ),
                            )),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Builds an individual output field
  Widget _buildOutputField(String label, TextEditingController controller, String base) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label (Base $base):',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: _isDarkMode ? Colors.white : Colors.grey[700],
            ),
          ),
          const SizedBox(height: 4),
          TextField(
            controller: controller,
            readOnly: true,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              filled: true,
              fillColor: _isDarkMode ? Colors.grey[600] : Colors.grey[100],
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            ),
            style: const TextStyle(fontFamily: 'monospace'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _backgroundColor,
            _backgroundColor.withOpacity(0.8),
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Number System Converter'),
          backgroundColor: Colors.transparent,
          elevation: 0,
          actions: [
            IconButton(
              onPressed: _toggleTheme,
              icon: Icon(_isDarkMode ? Icons.light_mode : Icons.dark_mode),
            ),
            PopupMenuButton<String>(
              onSelected: (String value) {
                if (value == 'theme') {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Select Theme'),
                      content: _buildThemeSelector(),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Done'),
                        ),
                      ],
                    ),
                  );
                }
              },
              itemBuilder: (BuildContext context) => [
                const PopupMenuItem<String>(
                  value: 'theme',
                  child: Text('Change Background'),
                ),
              ],
            ),
          ],
        ),
        body: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildInputSection(),
                  const SizedBox(height: 20),
                  _buildOutputSection(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
