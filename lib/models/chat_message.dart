class ChatMessage {
  final String id;
  final String content;
  final bool isUser;
  final DateTime timestamp;
  final List<ResourceItem>? resources;

  ChatMessage({
    required this.id,
    required this.content,
    required this.isUser,
    required this.timestamp,
    this.resources,
  });
}

class ResourceItem {
  final String title;
  final String subtitle;
  final ResourceType type;
  final String? url;

  ResourceItem({
    required this.title,
    required this.subtitle,
    required this.type,
    this.url,
  });
}

enum ResourceType { presentation, video, document, image }
