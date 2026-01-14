import 'package:flutter/material.dart';
import '../models/chat_message.dart';

class JijiResponseCard extends StatelessWidget {
  final ChatMessage message;

  const JijiResponseCard({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Text(
                  'Jiji says',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildFormattedText(message.content),
                if (message.resources != null && message.resources!.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  ...message.resources!.map(
                    (resource) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: ResourceTile(resource: resource),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormattedText(String text) {
    final lines = text.split('\n');
    List<Widget> widgets = [];

    for (var line in lines) {
      if (line.trim().startsWith('•')) {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(left: 8, top: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: Colors.black54,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    line.trim().substring(1).trim(),
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      } else if (line.trim().isNotEmpty) {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: _buildRichText(line),
          ),
        );
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widgets,
    );
  }

  Widget _buildRichText(String text) {
    // Check for bold text pattern (text within parentheses that should be bold)
    final regex = RegExp(r'\(([^)]+)\)');
    final matches = regex.allMatches(text);

    if (matches.isEmpty) {
      return Text(
        text,
        style: TextStyle(
          fontSize: 15,
          color: Colors.grey[700],
          height: 1.5,
        ),
      );
    }

    List<TextSpan> spans = [];
    int lastEnd = 0;

    for (var match in matches) {
      // Text before the match
      if (match.start > lastEnd) {
        spans.add(TextSpan(
          text: text.substring(lastEnd, match.start),
          style: TextStyle(color: Colors.grey[700]),
        ));
      }

      // The matched text (with parentheses, bold)
      spans.add(TextSpan(
        text: text.substring(match.start, match.end),
        style: TextStyle(
          color: Colors.grey[800],
          fontWeight: FontWeight.w600,
        ),
      ));

      lastEnd = match.end;
    }

    // Remaining text after last match
    if (lastEnd < text.length) {
      spans.add(TextSpan(
        text: text.substring(lastEnd),
        style: TextStyle(color: Colors.grey[700]),
      ));
    }

    return RichText(
      text: TextSpan(
        style: const TextStyle(
          fontSize: 15,
          height: 1.5,
        ),
        children: spans,
      ),
    );
  }
}

class ResourceTile extends StatelessWidget {
  final ResourceItem resource;

  const ResourceTile({super.key, required this.resource});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          _buildIcon(),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  resource.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[800],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  resource.subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          _buildActionButton(),
        ],
      ),
    );
  }

  Widget _buildIcon() {
    IconData iconData;
    Color bgColor;
    Color iconColor;

    switch (resource.type) {
      case ResourceType.presentation:
        iconData = Icons.slideshow;
        bgColor = const Color(0xFFFF6B35).withOpacity(0.1);
        iconColor = const Color(0xFFFF6B35);
        break;
      case ResourceType.video:
        iconData = Icons.play_circle_filled;
        bgColor = const Color(0xFFFF0000).withOpacity(0.1);
        iconColor = const Color(0xFFFF0000);
        break;
      case ResourceType.document:
        iconData = Icons.description;
        bgColor = const Color(0xFF2196F3).withOpacity(0.1);
        iconColor = const Color(0xFF2196F3);
        break;
      case ResourceType.image:
        iconData = Icons.image;
        bgColor = const Color(0xFF4CAF50).withOpacity(0.1);
        iconColor = const Color(0xFF4CAF50);
        break;
    }

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        iconData,
        color: iconColor,
        size: 22,
      ),
    );
  }

  Widget _buildActionButton() {
    String buttonText;
    Color buttonColor;

    switch (resource.type) {
      case ResourceType.presentation:
        buttonText = 'Open';
        buttonColor = const Color(0xFF2DD4BF);
        break;
      case ResourceType.video:
        buttonText = 'Watch';
        buttonColor = const Color(0xFF2DD4BF);
        break;
      case ResourceType.document:
        buttonText = 'Read';
        buttonColor = const Color(0xFF2DD4BF);
        break;
      case ResourceType.image:
        buttonText = 'View';
        buttonColor = const Color(0xFF2DD4BF);
        break;
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          // Handle resource action
        },
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: buttonColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            buttonText,
            style: TextStyle(
              color: buttonColor,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }
}
