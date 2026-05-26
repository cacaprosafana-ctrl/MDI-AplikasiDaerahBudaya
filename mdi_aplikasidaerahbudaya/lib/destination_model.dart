// lib/models/destination_model.dart

class Destination {
  final String id;
  final String name;
  final String description;
  final String fullDescription;
  final String imageUrl;
  final List<String> galleryImages;
  final double rating;
  final int reviewCount;
  final String address;
  final String category;
  final String ticketPrice;
  final String operationalHours;
  final List<String> facilities;
  final double distance;
  final bool isOpen;
  final List<Review> reviews;
  final double latitude;
  final double longitude;

  Destination({
    required this.id,
    required this.name,
    required this.description,
    required this.fullDescription,
    required this.imageUrl,
    required this.galleryImages,
    required this.rating,
    required this.reviewCount,
    required this.address,
    required this.category,
    required this.ticketPrice,
    required this.operationalHours,
    required this.facilities,
    required this.distance,
    required this.isOpen,
    required this.reviews,
    required this.latitude,
    required this.longitude,
  });
}

class Review {
  final String id;
  final String userName;
  final String userAvatar;
  final double rating;
  final String comment;
  final String date;
  final String destinationId;

  Review({
    required this.id,
    required this.userName,
    required this.userAvatar,
    required this.rating,
    required this.comment,
    required this.date,
    required this.destinationId,
  });
}

class CulinaryItem {
  final String id;
  final String name;
  final String imageUrl;
  final double rating;
  final String category;
  final List<String> tags;
  final String description;
  final String priceRange;
  final String location;

  CulinaryItem({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.category,
    required this.tags,
    required this.description,
    required this.priceRange,
    required this.location,
  });
}

class EventItem {
  final String id;
  final String name;
  final String imageUrl;
  final String date;
  final String location;
  final String time;
  final String description;
  final bool isUpcoming;

  EventItem({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.date,
    required this.location,
    required this.time,
    required this.description,
    required this.isUpcoming,
  });
}

class QuizQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String imageUrl;

  QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.imageUrl,
  });
}

class UserProfile {
  final String name;
  final String email;
  final String avatarUrl;
  final int visitedCount;
  final int quizPoints;
  final List<VisitHistory> visitHistory;

  UserProfile({
    required this.name,
    required this.email,
    required this.avatarUrl,
    required this.visitedCount,
    required this.quizPoints,
    required this.visitHistory,
  });
}

class VisitHistory {
  final String destinationId;
  final String destinationName;
  final String imageUrl;
  final String visitDate;
  final double rating;

  VisitHistory({
    required this.destinationId,
    required this.destinationName,
    required this.imageUrl,
    required this.visitDate,
    required this.rating,
  });
}