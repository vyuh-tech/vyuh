import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';

class NetworkContentBuilder<T> extends StatefulWidget {
  final Future<T?> Function() future;

  final Widget Function(BuildContext, T) builder;

  const NetworkContentBuilder(
      {super.key, required this.future, required this.builder});

  @override
  State<NetworkContentBuilder<T>> createState() =>
      _NetworkContentBuilderState<T>();
}

class _NetworkContentBuilderState<T> extends State<NetworkContentBuilder<T>> {
  Future<T?>? _future;

  @override
  void initState() {
    super.initState();

    _future = widget.future();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: _buildNetworkContent()),
        Positioned(
          right: 8,
          bottom: 8,
          child: FloatingActionButton(
            mini: true,
            backgroundColor:
                Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
            onPressed: () {
              setState(() {
                _future = widget.future();
              });
            },
            child: const Icon(Icons.refresh),
          ),
        ),
      ],
    );
  }

  Widget _buildNetworkContent() {
    return FutureBuilder(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return vyuh.widgetBuilder.errorView(
            context,
            title: 'Failed to load content',
            error: snapshot.error,
          );
        }

        if (!snapshot.hasData) {
          return vyuh.widgetBuilder.contentLoader(context);
        }

        final content = snapshot.data;
        if (content == null || (content is List && content.isEmpty)) {
          return const Center(
            child: Text('No content to display'),
          );
        }

        return widget.builder(context, content as T);
      },
    );
  }
}
