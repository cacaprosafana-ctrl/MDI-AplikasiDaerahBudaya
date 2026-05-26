// lib/screens/quiz_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_theme.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});
  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with TickerProviderStateMixin {
  int _score = 0;
  int _questionIndex = 0;
  int? _selectedAnswer;
  bool _answered = false;
  late AnimationController _progressController;
  late AnimationController _cardController;

  final List<Map<String, dynamic>> _questions = [
    {
      'q': 'Apa julukan kota Semarang?',
      'img': 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Lawang_Sewu_Semarang.jpg/320px-Lawang_Sewu_Semarang.jpg',
      'a': ['Kota Gudeg', 'Kota Atlas', 'Kota Pahlawan', 'Kota Bunga'],
      'correct': 1,
      'explanation': 'Semarang dijuluki Kota Atlas karena slogan "Ayo Tertib, Lancar, Aman, dan Sehat".',
    },
    {
      'q': 'Makanan khas Semarang yang dibungkus rebung adalah?',
      'img': 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2b/Lumpia_Semarang.jpg/320px-Lumpia_Semarang.jpg',
      'a': ['Bakpia', 'Wingko Babat', 'Lumpia', 'Getuk'],
      'correct': 2,
      'explanation': 'Lumpia Semarang adalah makanan ikonik berisi rebung, telur, dan udang.',
    },
    {
      'q': 'Bangunan bersejarah peninggalan Belanda di Semarang yang terkenal adalah?',
      'img': 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Lawang_Sewu_Semarang.jpg/320px-Lawang_Sewu_Semarang.jpg',
      'a': ['Borobudur', 'Lawang Sewu', 'Keraton Jogja', 'Prambanan'],
      'correct': 1,
      'explanation': 'Lawang Sewu atau "Seribu Pintu" adalah gedung bersejarah peninggalan Belanda.',
    },
    {
      'q': 'Klenteng tertua dan terbesar di Semarang adalah?',
      'img': 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7e/Sam_Poo_Kong_Temple.jpg/320px-Sam_Poo_Kong_Temple.jpg',
      'a': ['Klenteng Boen Tek Bio', 'Klenteng Sam Poo Kong', 'Klenteng Tay Kak Sie', 'Klenteng Hoo Tek Bio'],
      'correct': 1,
      'explanation': 'Sam Poo Kong adalah klenteng tertua di Semarang, dibangun untuk mengenang Laksamana Cheng Ho.',
    },
    {
      'q': 'Festival tahunan yang menandai awal Ramadan di Semarang disebut?',
      'img': 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Lawang_Sewu_Semarang.jpg/320px-Lawang_Sewu_Semarang.jpg',
      'a': ['Sekaten', 'Dugderan', 'Grebeg Maulud', 'Kirab Budaya'],
      'correct': 1,
      'explanation': 'Dugderan adalah festival khas Semarang yang digelar tiap menjelang Ramadan.',
    },
    {
      'q': 'Kawasan pecinan di Semarang yang terkenal dengan kuliner dan budaya Tionghoa adalah?',
      'img': 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Lawang_Sewu_Semarang.jpg/320px-Lawang_Sewu_Semarang.jpg',
      'a': ['Gang Lombok', 'Kampung Melayu', 'Kota Lama', 'Simpang Lima'],
      'correct': 0,
      'explanation': 'Gang Lombok di kawasan Pecinan Semarang terkenal dengan kuliner dan budaya Tionghoa.',
    },
    {
      'q': 'Apa nama jembatan ikonik di Semarang yang menghubungkan kawasan Kota Lama?',
      'img': 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Lawang_Sewu_Semarang.jpg/320px-Lawang_Sewu_Semarang.jpg',
      'a': ['Jembatan Mberok', 'Jembatan Ampera', 'Jembatan Merah', 'Jembatan Kali Mas'],
      'correct': 0,
      'explanation': 'Jembatan Mberok adalah jembatan bersejarah di kawasan Kota Lama Semarang.',
    },
    {
      'q': 'Oleh-oleh khas Semarang yang terbuat dari ketan bakar adalah?',
      'img': 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Lawang_Sewu_Semarang.jpg/320px-Lawang_Sewu_Semarang.jpg',
      'a': ['Getuk Goreng', 'Wingko Babat', 'Kue Lapis', 'Bandeng Presto'],
      'correct': 1,
      'explanation': 'Wingko Babat adalah kue ketan khas Semarang yang sangat populer sebagai oleh-oleh.',
    },
    {
      'q': 'Universitas negeri tertua di Semarang adalah?',
      'img': 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Lawang_Sewu_Semarang.jpg/320px-Lawang_Sewu_Semarang.jpg',
      'a': ['UNDIP', 'UNNES', 'UNIKA', 'UPGRIS'],
      'correct': 0,
      'explanation': 'Universitas Diponegoro (UNDIP) adalah universitas negeri tertua di Semarang, berdiri 1957.',
    },
    {
      'q': 'Kawasan bersejarah di Semarang yang dijuluki "Little Netherlands" adalah?',
      'img': 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Lawang_Sewu_Semarang.jpg/320px-Lawang_Sewu_Semarang.jpg',
      'a': ['Simpang Lima', 'Kota Lama', 'Pecinan', 'Kauman'],
      'correct': 1,
      'explanation': 'Kota Lama Semarang dijuluki "Little Netherlands" karena arsitektur bangunan kolonial Belandanya.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _cardController = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _cardController.forward();
  }

  @override
  void dispose() {
    _progressController.dispose();
    _cardController.dispose();
    super.dispose();
  }

  void _answerQuestion(int index) {
    if (_answered) return;
    setState(() {
      _selectedAnswer = index;
      _answered = true;
      if (index == _questions[_questionIndex]['correct']) {
        _score += 10;
      }
    });
  }

  void _nextQuestion() {
    _cardController.reverse().then((_) {
      setState(() {
        _questionIndex++;
        _selectedAnswer = null;
        _answered = false;
      });
      _cardController.forward();
    });
  }

  Color _getAnswerColor(int index) {
    if (!_answered) return Colors.white;
    final correct = _questions[_questionIndex]['correct'];
    if (index == correct) return Colors.green.shade50;
    if (index == _selectedAnswer) return Colors.red.shade50;
    return Colors.white;
  }

  Color _getAnswerBorderColor(int index) {
    if (!_answered) return Colors.grey.shade200;
    final correct = _questions[_questionIndex]['correct'];
    if (index == correct) return Colors.green;
    if (index == _selectedAnswer) return Colors.red;
    return Colors.grey.shade200;
  }

  IconData? _getAnswerIcon(int index) {
    if (!_answered) return null;
    final correct = _questions[_questionIndex]['correct'];
    if (index == correct) return Icons.check_circle;
    if (index == _selectedAnswer) return Icons.cancel;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final total = _questions.length;
    final progress = (_questionIndex) / total;

    if (_questionIndex >= total) {
      return _buildResult();
    }

    final q = _questions[_questionIndex];
    final answers = q['a'] as List<String>;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Quiz Semarang',
          style: GoogleFonts.nunito(color: Colors.black, fontWeight: FontWeight.w800),
        ),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primaryOrange.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '🏆 $_score pts',
                  style: GoogleFonts.nunito(
                    color: AppColors.primaryOrange,
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress bar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Soal ${_questionIndex + 1} dari $total',
                      style: GoogleFonts.nunito(color: Colors.grey[600], fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      '${(progress * 100).toInt()}%',
                      style: GoogleFonts.nunito(color: AppColors.primaryOrange, fontSize: 12, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey[200],
                    valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primaryOrange),
                    minHeight: 8,
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: FadeTransition(
              opacity: _cardController,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        q['img'],
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          height: 180,
                          decoration: BoxDecoration(
                            color: Colors.orange[50],
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(Icons.location_city, size: 60, color: AppColors.primaryOrange),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Question
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
                      ),
                      child: Text(
                        q['q'],
                        style: GoogleFonts.nunito(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.black87),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Answers
                    ...List.generate(answers.length, (i) {
                      final icon = _getAnswerIcon(i);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: GestureDetector(
                          onTap: () => _answerQuestion(i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: _getAnswerColor(i),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: _getAnswerBorderColor(i), width: 2),
                              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)],
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 32,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    color: _answered && i == _questions[_questionIndex]['correct']
                                        ? Colors.green
                                        : _answered && i == _selectedAnswer
                                            ? Colors.red
                                            : AppColors.primaryOrange.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Center(
                                    child: icon != null
                                        ? Icon(icon, color: Colors.white, size: 18)
                                        : Text(
                                            ['A', 'B', 'C', 'D'][i],
                                            style: GoogleFonts.nunito(
                                              fontWeight: FontWeight.w800,
                                              color: AppColors.primaryOrange,
                                            ),
                                          ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    answers[i],
                                    style: GoogleFonts.nunito(fontSize: 15, fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),

                    // Explanation
                    if (_answered)
                      AnimatedOpacity(
                        opacity: _answered ? 1 : 0,
                        duration: const Duration(milliseconds: 400),
                        child: Container(
                          margin: const EdgeInsets.only(top: 8),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.blue.shade200),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.info_outline, color: Colors.blue.shade700, size: 20),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  q['explanation'],
                                  style: GoogleFonts.nunito(color: Colors.blue.shade800, fontSize: 13, fontWeight: FontWeight.w600),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),

          // Next button
          if (_answered)
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _nextQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryOrange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    elevation: 0,
                  ),
                  child: Text(
                    _questionIndex + 1 < _questions.length ? 'Soal Berikutnya →' : 'Lihat Hasil',
                    style: GoogleFonts.nunito(fontWeight: FontWeight.w800, fontSize: 16),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildResult() {
    final totalMaxScore = _questions.length * 10;
    final percentage = (_score / totalMaxScore * 100).toInt();
    String emoji, message;
    Color color;

    if (percentage >= 80) {
      emoji = '🏆'; message = 'Luar Biasa!'; color = Colors.amber;
    } else if (percentage >= 60) {
      emoji = '👍'; message = 'Bagus!'; color = Colors.green;
    } else if (percentage >= 40) {
      emoji = '😊'; message = 'Lumayan!'; color = Colors.orange;
    } else {
      emoji = '📚'; message = 'Terus Belajar!'; color = Colors.red;
    }

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 80)),
              const SizedBox(height: 16),
              Text(message, style: GoogleFonts.nunito(fontSize: 32, fontWeight: FontWeight.w900, color: color)),
              const SizedBox(height: 8),
              Text('Kamu mengenal Semarang dengan baik!',
                  style: GoogleFonts.nunito(fontSize: 16, color: Colors.grey[600]),
                  textAlign: TextAlign.center),
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.07), blurRadius: 20)],
                ),
                child: Column(
                  children: [
                    Text('Skor Kamu',
                        style: GoogleFonts.nunito(fontSize: 14, color: Colors.grey[500], fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    Text('$_score / $totalMaxScore',
                        style: GoogleFonts.nunito(fontSize: 48, fontWeight: FontWeight.w900, color: AppColors.primaryOrange)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text('$percentage% Benar',
                          style: GoogleFonts.nunito(color: color, fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => setState(() {
                    _score = 0;
                    _questionIndex = 0;
                    _selectedAnswer = null;
                    _answered = false;
                  }),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryOrange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    elevation: 0,
                  ),
                  child: Text('Ulangi Quiz', style: GoogleFonts.nunito(fontWeight: FontWeight.w800, fontSize: 16)),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Kembali ke Beranda',
                    style: GoogleFonts.nunito(color: Colors.grey[600], fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}