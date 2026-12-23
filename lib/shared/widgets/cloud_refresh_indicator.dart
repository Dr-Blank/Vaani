import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';

final _logger = Logger('Refresh');

/// How long the outcome icon shows before the indicator hides.
const refreshOutcomeDuration = Duration(milliseconds: 800);

/// Pull to refresh whose spinner stays until [onRefresh] is done, then turns
/// into a cloud with a tick ([Icons.cloud_done]) for a moment, or a crossed
/// cloud ([Icons.cloud_off]) when [onRefresh] threw.
///
/// [onRefresh] should finish when the server has answered, not when cached
/// data shows. A failure is not rethrown: the page shows it its own way.
class CloudRefreshIndicator extends HookWidget {
  const CloudRefreshIndicator({
    super.key,
    required this.onRefresh,
    required this.child,
  });

  final Future<void> Function() onRefresh;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final failed = useRef(false);
    return CustomRefreshIndicator(
      onRefresh: () async {
        try {
          await onRefresh();
          failed.value = false;
        } on Object catch (e, st) {
          _logger.info('Refresh failed', e, st);
          failed.value = true;
        }
      },
      durations: const RefreshIndicatorDurations(
        completeDuration: refreshOutcomeDuration,
      ),
      builder: (context, child, controller) => Stack(
        children: [
          child,
          PositionedIndicatorContainer(
            controller: controller,
            clipBehavior: Clip.hardEdge,
            child: ScaleTransition(
              scale: controller.isFinalizing
                  ? controller.clamp(0, 1)
                  : const AlwaysStoppedAnimation(1),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: controller.isComplete || controller.isFinalizing
                    ? _Outcome(
                        key: ValueKey(failed.value),
                        failed: failed.value,
                      )
                    : RefreshProgressIndicator(
                        semanticsLabel: MaterialLocalizations.of(context)
                            .refreshIndicatorSemanticLabel,
                        value: controller.isLoading
                            ? null
                            : controller.value.clamp(0, 1),
                      ),
              ),
            ),
          ),
        ],
      ),
      child: child,
    );
  }
}

/// The same circle as [RefreshProgressIndicator], holding the outcome icon.
class _Outcome extends StatelessWidget {
  const _Outcome({super.key, required this.failed});

  final bool failed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.all(4),
      child: SizedBox.square(
        dimension: 41,
        child: Material(
          type: MaterialType.circle,
          color:
              ProgressIndicatorTheme.of(context).refreshBackgroundColor ??
              Theme.of(context).canvasColor,
          elevation: 2,
          child: Icon(
            failed ? Icons.cloud_off : Icons.cloud_done,
            size: 22,
            color: failed ? colors.error : colors.primary,
            semanticLabel: failed ? 'Refresh failed' : 'Up to date',
          ),
        ),
      ),
    );
  }
}
