// presentation/widgets/error_message_widget.dart

import 'package:flutter/material.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Cubits/Auth%20Cubits/auth-state.dart';


class ErrorMessageWidget extends StatelessWidget {
  final String message;
  final ErrorType type;
  
  const ErrorMessageWidget({
    super.key,
    required this.message,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _getBackgroundColor(),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _getBorderColor()),
      ),
      child: Row(
        children: [
          Icon(_getIcon(), color: _getIconColor(), size: 24),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: _getTextColor(),
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getBackgroundColor() {
    switch (type) {
      case ErrorType.validation:
        return Colors.orange.shade50;
      case ErrorType.network:
        return Colors.blue.shade50;
      case ErrorType.authentication:
      case ErrorType.server:
        return Colors.red.shade50;
      default:
        return Colors.grey.shade50;
    }
  }

  Color _getBorderColor() {
    switch (type) {
      case ErrorType.validation:
        return Colors.orange;
      case ErrorType.network:
        return Colors.blue;
      case ErrorType.authentication:
      case ErrorType.server:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Color _getIconColor() {
    switch (type) {
      case ErrorType.validation:
        return Colors.orange.shade700;
      case ErrorType.network:
        return Colors.blue.shade700;
      case ErrorType.authentication:
      case ErrorType.server:
        return Colors.red.shade700;
      default:
        return Colors.grey.shade700;
    }
  }

  Color _getTextColor() {
    return Colors.black87;
  }

  IconData _getIcon() {
    switch (type) {
      case ErrorType.validation:
        return Icons.warning_amber_rounded;
      case ErrorType.network:
        return Icons.wifi_off;
      case ErrorType.authentication:
        return Icons.lock_outline;
      case ErrorType.server:
        return Icons.error_outline;
      case ErrorType.notFound:
        return Icons.search_off;
      default:
        return Icons.info_outline;
    }
  }
}