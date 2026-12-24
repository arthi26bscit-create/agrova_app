import 'package:flutter/material.dart';

class FarmingTradition {
  final String id;
  final String title;
  final String region;
  final String category;
  final String season;
  final String summary;
  final String description;
  final List<String> keySteps;
  final String culturalNote;
  final IconData icon;
  final Color accentColor;
  final int readMinutes;
  final String? imagePath;

  const FarmingTradition({
    required this.id,
    required this.title,
    required this.region,
    required this.category,
    required this.season,
    required this.summary,
    required this.description,
    required this.keySteps,
    required this.culturalNote,
    required this.icon,
    required this.accentColor,
    required this.readMinutes,
    this.imagePath,
  });
}

class SeasonalEvent {
  final String monthRange;
  final String seasonName;
  final String festival;
  final String region;
  final String activity;
  final String culturalMeaning;
  final Color color;
  final IconData icon;

  const SeasonalEvent({
    required this.monthRange,
    required this.seasonName,
    required this.festival,
    required this.region,
    required this.activity,
    required this.culturalMeaning,
    required this.color,
    required this.icon,
  });
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}
