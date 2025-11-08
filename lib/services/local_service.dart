import '../models/user.dart' as app_models;
import '../models/post.dart';
import '../models/event.dart';
import 'mock_data_service.dart';

class LocalService {
  // Return current user
  static Future<app_models.User?> getCurrentUser() async {
    return Future.value(MockDataService.currentUser);
  }

  static Future<List<app_models.User>> getUsers() async {
    // MockDataService doesn't expose full User list; return empty list for now
    return Future.value([]);
  }

  static Future<app_models.User?> createUser(app_models.User user) async {
    // Not persisting in mock; return the passed user
    return Future.value(user);
  }

  static Future<app_models.User?> updateUser(String userId, Map<String, dynamic> updates) async {
    // No-op for mock
    return Future.value(MockDataService.currentUser);
  }

  static Future<bool> testConnection() async {
    // Always true for mock
    return Future.value(true);
  }

  static Future<void> testTables() async {
    // No-op for mock
    return Future.value();
  }

  // Posts
  static Future<List<Post>> getPosts() async {
    return Future.value(MockDataService.posts);
  }

  static Future<Post?> createPost(String content) async {
    final user = MockDataService.currentUser;
    final newPost = Post(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      author: user.name,
      major: user.major,
      avatar: user.name.substring(0, 2).toUpperCase(),
      time: 'Vừa xong',
      content: content,
      likes: 0,
      comments: 0,
      shares: 0,
      liked: false,
    );
    // Prepend to mock list (not persistent across runs)
    // Note: MockDataService.posts is const; we won't modify it. Just return new post.
    return Future.value(newPost);
  }

  static Future<bool> togglePostLike(String postId) async {
    // No-op: return true to indicate success
    return Future.value(true);
  }

  // Clubs, announcements, locations
  static Future<List<Map<String, dynamic>>> getClubs() async {
    return Future.value([]);
  }

  static Future<List<Map<String, dynamic>>> getAnnouncements() async {
    return Future.value(MockDataService.announcements.map((a) => {
      'id': a.id,
      'title': a.title,
      'department': a.department,
      'date': a.date,
      'priority': a.priority.index,
    }).toList());
  }

  static Future<List<Map<String, dynamic>>> getLocations() async {
    return Future.value(MockDataService.locations.map((l) => {
      'id': l.id,
      'name': l.name,
      'type': l.type,
      'building': l.building,
      'floor': l.floor,
      'popular': l.popular,
    }).toList());
  }

  // Events
  static Future<List<Event>> getEvents() async {
    return Future.value(MockDataService.events);
  }

  static Future<Event?> createEvent(Map<String, dynamic> eventData) async {
    // Create a minimal Event from eventData
    final newEvent = Event(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: eventData['title'] ?? '',
      date: eventData['date'] ?? '',
      time: eventData['time'] ?? '',
      location: eventData['location'] ?? '',
      organizer: MockDataService.currentUser.name,
      attendees: 0,
      category: eventData['category'] ?? '',
      image: eventData['image'] ?? '',
    );
    return Future.value(newEvent);
  }

  static Future<bool> joinEvent(String eventId) async {
    return Future.value(true);
  }

  static Future<bool> leaveEvent(String eventId) async {
    return Future.value(true);
  }

  // Questions & StudyGroups
  static Future<List<Question>> getQuestions() async {
    return Future.value(MockDataService.questions);
  }

  static Future<Question?> createQuestion(Map<String, dynamic> questionData) async {
    final newQuestion = Question(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      course: questionData['course'] ?? '',
      title: questionData['title'] ?? '',
      author: MockDataService.currentUser.name,
      replies: 0,
      time: 'Vừa xong',
      solved: false,
    );
    return Future.value(newQuestion);
  }

  static Future<List<StudyGroup>> getStudyGroups() async {
    return Future.value(MockDataService.studyGroups);
  }

  static Future<StudyGroup?> createStudyGroup(Map<String, dynamic> groupData) async {
    final newGroup = StudyGroup(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      course: groupData['course'] ?? '',
      name: groupData['name'] ?? '',
      members: 1,
      meetTime: groupData['meetTime'] ?? '',
      location: groupData['location'] ?? '',
    );
    return Future.value(newGroup);
  }

  // Auth stubs
  static Future<bool> signUp(String email, String password, Map<String, dynamic> userData) async {
    // Pretend success
    return Future.value(true);
  }

  static Future<bool> signIn(String email, String password) async {
    // Pretend success
    return Future.value(true);
  }

  static Future<void> signOut() async {
    return Future.value();
  }
}
