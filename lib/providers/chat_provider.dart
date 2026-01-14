import 'package:flutter/foundation.dart';
import '../models/chat_message.dart';

class ChatProvider extends ChangeNotifier {
  final List<ChatMessage> _messages = [];
  bool _isLoading = false;
  String _currentQuery = '';

  List<ChatMessage> get messages => List.unmodifiable(_messages);
  bool get isLoading => _isLoading;
  String get currentQuery => _currentQuery;

  void updateQuery(String query) {
    _currentQuery = query;
    notifyListeners();
  }

  Future<void> sendMessage(String content) async {
    if (content.trim().isEmpty) return;

    final userMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content,
      isUser: true,
      timestamp: DateTime.now(),
    );

    _messages.add(userMessage);
    _isLoading = true;
    _currentQuery = '';
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 800));

    final aiResponse = _generateResponse(content);
    _messages.add(aiResponse);
    _isLoading = false;
    notifyListeners();
  }

  ChatMessage _generateResponse(String query) {
    final lowerQuery = query.toLowerCase();
    
    String responseText;
    List<ResourceItem>? resources;

    if (lowerQuery.contains('rag') || lowerQuery.contains('retrieval')) {
      responseText = '''Retrieval-Augmented Generation (RAG) combines search with large language models to improve the accuracy of generated answers by providing relevant information from external data sources.

• Retrieves data from external sources
• Uses a language model to generate answers using this data
• Enhances the accuracy of responses''';
      
      resources = [
        ResourceItem(
          title: 'Presentation on RAG',
          subtitle: 'PowerPoint Presentation',
          type: ResourceType.presentation,
        ),
        ResourceItem(
          title: 'What is RAG? Retrieval-Augmented...',
          subtitle: 'YouTube Video',
          type: ResourceType.video,
        ),
      ];
    } else if (lowerQuery.contains('ai') || lowerQuery.contains('artificial')) {
      responseText = '''Artificial Intelligence (AI) refers to the simulation of human intelligence in machines programmed to think and learn like humans.

• Machine Learning enables systems to learn from data
• Deep Learning uses neural networks for complex patterns
• Natural Language Processing helps machines understand text''';
      
      resources = [
        ResourceItem(
          title: 'Introduction to AI',
          subtitle: 'PowerPoint Presentation',
          type: ResourceType.presentation,
        ),
        ResourceItem(
          title: 'AI Fundamentals Course',
          subtitle: 'Video Series',
          type: ResourceType.video,
        ),
      ];
    } else if (lowerQuery.contains('machine learning') || lowerQuery.contains('ml')) {
      responseText = '''Machine Learning is a subset of AI that enables systems to automatically learn and improve from experience without being explicitly programmed.

• Supervised Learning uses labeled data
• Unsupervised Learning finds patterns in unlabeled data
• Reinforcement Learning learns through trial and error''';
      
      resources = [
        ResourceItem(
          title: 'ML Basics Presentation',
          subtitle: 'PowerPoint Presentation',
          type: ResourceType.presentation,
        ),
        ResourceItem(
          title: 'Machine Learning Tutorial',
          subtitle: 'YouTube Video',
          type: ResourceType.video,
        ),
      ];
    } else {
      responseText = '''I'd be happy to help you learn about "$query". This is an interesting topic that I can explain in detail.

• Let me know if you'd like more specific information
• I can provide resources and materials on this topic
• Feel free to ask follow-up questions''';
      
      resources = [
        ResourceItem(
          title: 'Related Learning Material',
          subtitle: 'Document',
          type: ResourceType.document,
        ),
      ];
    }

    return ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: responseText,
      isUser: false,
      timestamp: DateTime.now(),
      resources: resources,
    );
  }

  void clearMessages() {
    _messages.clear();
    notifyListeners();
  }
}
