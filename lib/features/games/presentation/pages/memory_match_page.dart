import 'dart:async';
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import '../../models/memory_card.dart';

class MemoryMatchPage extends StatefulWidget {
  const MemoryMatchPage({super.key});

  @override
  State<MemoryMatchPage> createState() => _MemoryMatchPageState();
}

class _MemoryMatchPageState extends State<MemoryMatchPage> {
  late List<MemoryCard> cards;
  MemoryCard? firstSelected;
  MemoryCard? secondSelected;
  bool isBusy = false;
  int moves = 0;
  int matches = 0;
  bool gameWon = false;

  final List<String> symbols = [
    '🎮', '🕹️', '👾', '🚀', '⭐', '💎', '🔥', '🌈',
  ];

  @override
  void initState() {
    super.initState();
    _startNewGame();
  }

  void _startNewGame() {
    final List<String> gameSymbols = [...symbols, ...symbols];
    gameSymbols.shuffle();
    
    cards = List.generate(gameSymbols.length, (index) {
      return MemoryCard(id: index, content: gameSymbols[index]);
    });
    
    moves = 0;
    matches = 0;
    gameWon = false;
    firstSelected = null;
    secondSelected = null;
    isBusy = false;
    setState(() {});
  }

  void _onCardTap(MemoryCard card) {
    if (isBusy || card.isFlipped || card.isMatched) return;

    setState(() {
      card.isFlipped = true;
      if (firstSelected == null) {
        firstSelected = card;
      } else {
        secondSelected = card;
        moves++;
        _checkMatch();
      }
    });
  }

  void _checkMatch() {
    isBusy = true;
    if (firstSelected!.content == secondSelected!.content) {
      firstSelected!.isMatched = true;
      secondSelected!.isMatched = true;
      matches++;
      firstSelected = null;
      secondSelected = null;
      isBusy = false;
      
      if (matches == symbols.length) {
        setState(() {
          gameWon = true;
        });
      }
    } else {
      Timer(const Duration(milliseconds: 1000), () {
        setState(() {
          firstSelected!.isFlipped = false;
          secondSelected!.isFlipped = false;
          firstSelected = null;
          secondSelected = null;
          isBusy = false;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Memory Match',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: _startNewGame,
            icon: const Icon(Icons.refresh, color: Colors.white),
          ),
          SizedBox(width: 16.w),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              _buildStatsRow(),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(24.w),
                  child: Center(
                    child: Container(
                      constraints: BoxConstraints(maxWidth: 800.w),
                      child: GridView.builder(
                        itemCount: cards.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: MediaQuery.of(context).size.width > 600 ? 4 : 4,
                          crossAxisSpacing: 16.w,
                          mainAxisSpacing: 16.h,
                        ),
                        itemBuilder: (context, index) {
                          return FadeInUp(
                            delay: Duration(milliseconds: index * 50),
                            child: _CardWidget(
                              card: cards[index],
                              onTap: () => _onCardTap(cards[index]),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (gameWon) _buildVictoryOverlay(),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return FadeInDown(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 20.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _StatItem(label: 'MOVES', value: moves.toString()),
            SizedBox(width: 40.w),
            _StatItem(label: 'MATCHES', value: '$matches / ${symbols.length}'),
          ],
        ),
      ),
    );
  }

  Widget _buildVictoryOverlay() {
    return Positioned.fill(
      child: Container(
        color: Colors.black.withOpacity(0.8),
        child: FadeIn(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                'assets/lottiejson/loginanimation.json', // Reusing a lottie if available or just text
                height: 300.h,
              ),
              Text(
                'VICTORY!',
                style: GoogleFonts.poppins(
                  fontSize: 64.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                'Completed in $moves moves',
                style: GoogleFonts.poppins(
                  fontSize: 24.sp,
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
              SizedBox(height: 48.h),
              ElevatedButton(
                onPressed: _startNewGame,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6366F1),
                  padding: EdgeInsets.symmetric(horizontal: 48.w, vertical: 20.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Text(
                  'Play Again',
                  style: GoogleFonts.poppins(fontSize: 18.sp, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 14.sp,
            color: Colors.white.withOpacity(0.6),
            letterSpacing: 2,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 32.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}

class _CardWidget extends StatelessWidget {
  final MemoryCard card;
  final VoidCallback onTap;

  const _CardWidget({required this.card, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 600),
        switchInCurve: Curves.easeOutBack,
        switchOutCurve: Curves.easeInBack,
        transitionBuilder: (child, animation) {
          return RotationYTransition(animation: animation, child: child);
        },
        child: card.isFlipped || card.isMatched
            ? Container(
                key: const ValueKey(true),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: const Color(0xFF6366F1).withOpacity(0.5),
                    width: 2.w,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6366F1).withOpacity(0.3),
                      blurRadius: 15.r,
                      spreadRadius: 1.r,
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  card.content,
                  style: TextStyle(fontSize: 40.sp, shadows: [
                    Shadow(
                      color: Colors.white.withOpacity(0.5),
                      blurRadius: 10.r,
                    )
                  ]),
                ),
              )
            : Container(
                key: const ValueKey(false),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF312E81), Color(0xFF1E1B4B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.1),
                    width: 1.w,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 10.r,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.rocket_launch,
                        color: Colors.white.withOpacity(0.2),
                        size: 32.sp,
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

class RotationYTransition extends AnimatedWidget {
  const RotationYTransition({
    super.key,
    required Animation<double> animation,
    required this.child,
  }) : super(listenable: animation);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final Animation<double> animation = listenable as Animation<double>;
    final rotationValue = animation.value * 3.1415926535; // Pi
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.001)
        ..rotateY(rotationValue),
      child: rotationValue > 1.570796 // Pi/2
          ? Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()..rotateY(3.1415926535),
              child: child,
            )
          : child,
    );
  }
}
