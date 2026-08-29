import 'dart:math';
import 'package:geolocator/geolocator.dart';
import '../models/report.dart';
import '../models/warkari.dart';

class MatchService {
  static const Set<String> _stopwords = {
    'a', 'an', 'the', 'and', 'or', 'but', 'so', 'with', 'about', 'for', 'on', 'in',
    'at', 'of', 'to', 'from', 'by', 'is', 'are', 'was', 'were', 'has', 'have', 'had',
    'been', 'this', 'that', 'these', 'those', 'it', 'its', 'near', 'during', 'after',
    'under', 'over', 'into', 'without', 'me', 'my', 'you', 'your', 'he', 'his',
    'she', 'her', 'they', 'them', 'we', 'us', 'our', 'and', 'or', 'तो', 'आणि', 'पण',
    'चा', 'ची', 'चे', 'च्या', 'ला', 'त', 'वर', 'खाली', 'जवळ', 'मध्ये', 'बाहेर'
  };

  static const Set<String> _colorsVocabulary = {
    'black', 'red', 'blue', 'green', 'yellow', 'white', 'brown', 'grey', 'gray',
    'pink', 'orange', 'purple', 'gold', 'silver', 'saffron', 'kesari', 'cream', 'tan',
    'काळा', 'लाल', 'निळा', 'हिरवा', 'पिवळा', 'पांढरा', 'तपकिरी', 'राखाडी', 'गुलाबी',
    'नारंगी', 'जांभळा', 'सोनेरी', 'चांदी', 'भगवा', 'केसरी', 'क्रीम'
  };

  // Main scoring function
  static MatchCandidate? evaluateMatch(LostFoundReport lost, LostFoundReport found) {
    if (lost.kind == found.kind) return null; // Can't match lost with lost, or found with found

    final double tokenScore = _tokenOverlap(lost.description, found.description);
    final double colorScore = _colourMatch(lost.description, found.description);
    
    // Proximity: 1.0 under 2km, 0 over 20km
    double proxScore = 0.0;
    if (lost.lat != null && lost.lng != null && found.lat != null && found.lng != null) {
      final double dist = Geolocator.distanceBetween(lost.lat!, lost.lng!, found.lat!, found.lng!);
      if (dist <= 2000) {
        proxScore = 1.0;
      } else if (dist >= 20000) {
        proxScore = 0.0;
      } else {
        proxScore = 1.0 - (dist - 2000) / (20000 - 2000);
      }
    }

    // Time window: 1.0 same day, decaying
    double timeScore = 0.0;
    if (lost.occurredAt != null && found.occurredAt != null) {
      final double diffHours = (lost.occurredAt! - found.occurredAt!).abs() / (1000.0 * 60 * 60);
      if (diffHours <= 24) {
        timeScore = 1.0;
      } else if (diffHours >= 168) { // 7 days
        timeScore = 0.0;
      } else {
        timeScore = 1.0 - (diffHours - 24) / (168 - 24);
      }
    }

    final double totalScore = (0.40 * tokenScore) +
                              (0.25 * colorScore) +
                              (0.20 * proxScore) +
                              (0.15 * timeScore);

    if (totalScore < 0.45) return null;

    // Build plain-language reasons
    final List<String> reasons = [];
    if (tokenScore >= 0.5) reasons.add('description match');
    if (colorScore == 1.0) reasons.add('colour match');
    
    if (lost.lat != null && found.lat != null) {
      final double dist = Geolocator.distanceBetween(lost.lat!, lost.lng!, found.lat!, found.lng!);
      if (dist <= 2000) {
        reasons.add('found within 2 km');
      } else {
        reasons.add('found within ${(dist / 1000).toStringAsFixed(1)} km');
      }
    }
    
    if (lost.occurredAt != null && found.occurredAt != null) {
      final double diffHours = (lost.occurredAt! - found.occurredAt!).abs() / (1000.0 * 60 * 60);
      if (diffHours <= 24) {
        reasons.add('same day');
      } else {
        reasons.add('reported within ${(diffHours / 24).toStringAsFixed(0)} days');
      }
    }

    return MatchCandidate(
      lostId: lost.id,
      foundId: found.id,
      score: totalScore,
      reasons: reasons,
    );
  }

  // Check if a lost person matches any registered group member by name & age
  static Warkari? findMatchingGroupMember(LostFoundReport report, List<Warkari> members) {
    if (report.kind != ReportKind.lostPerson) return null;
    
    final reportTitleLower = report.title.toLowerCase();
    final reportDescLower = report.description.toLowerCase();
    
    for (final member in members) {
      final memberNameLower = member.name.toLowerCase();
      // Simple matching rule: check if name matches or contains words, and age matches closely (+/- 2 years)
      final nameWords = memberNameLower.split(RegExp(r'\s+'));
      bool nameMatched = false;
      for (final word in nameWords) {
        if (word.length > 3 && (reportTitleLower.contains(word) || reportDescLower.contains(word))) {
          nameMatched = true;
          break;
        }
      }

      if (nameMatched) {
        // Extract age from report text if possible, otherwise rely on matched flag
        // Let's check report description/title for numbers matching member's age
        final ageRegex = RegExp(r'\b\d{2}\b');
        final matches = ageRegex.allMatches('${report.title} ${report.description}');
        bool ageMatched = false;
        
        if (matches.isEmpty) {
          // If no age is written in the report, assume name match is enough for safety alert
          ageMatched = true;
        } else {
          for (final match in matches) {
            final int? reportedAge = int.tryParse(match.group(0) ?? '');
            if (reportedAge != null && (reportedAge - member.age).abs() <= 2) {
              ageMatched = true;
              break;
            }
          }
        }

        if (ageMatched) {
          return member;
        }
      }
    }
    return null;
  }

  // Tokenizer and Stopwords remover
  static Set<String> _tokenizeAndClean(String text) {
    final String cleanText = text
        .toLowerCase()
        .replaceAll(RegExp(r'[^\w\s\u0900-\u097F]'), ' '); // Keep Marathi Devanagari characters
    final List<String> rawTokens = cleanText.split(RegExp(r'\s+'));
    return rawTokens
        .where((t) => t.isNotEmpty && !_stopwords.contains(t))
        .toSet();
  }

  // Token Overlap score
  static double _tokenOverlap(String lost, String found) {
    final lostTokens = _tokenizeAndClean(lost);
    final foundTokens = _tokenizeAndClean(found);
    if (lostTokens.isEmpty) return 0.0;
    
    int matches = 0;
    for (final token in lostTokens) {
      if (foundTokens.contains(token)) {
        matches++;
      }
    }
    return matches / lostTokens.length;
  }

  // Extract Colors
  static Set<String> _extractColors(String text) {
    final String cleanText = text.toLowerCase().replaceAll(RegExp(r'[^\w\s\u0900-\u097F]'), ' ');
    final List<String> tokens = cleanText.split(RegExp(r'\s+'));
    return tokens.where((t) => _colorsVocabulary.contains(t)).toSet();
  }

  // Colour Match score
  static double _colourMatch(String lost, String found) {
    final lostColors = _extractColors(lost);
    final foundColors = _extractColors(found);
    if (lostColors.isEmpty || foundColors.isEmpty) return 0.5; // neutral
    return lostColors.intersection(foundColors).isNotEmpty ? 1.0 : 0.0;
  }
}
