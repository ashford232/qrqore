import 'package:material_ui/material_ui.dart';

Future<T?> showAppBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool isScrollControlled = true,
  bool isDismissible = true,
  bool enableDrag = true,
  bool useSafeArea = true,
  Color? backgroundColor,
  double? elevation,
  Clip? clip,
  ShapeBorder? shape,
}) {
  return showModalBottomSheet<T>(
    context: context,
    clipBehavior: clip,
    isScrollControlled: isScrollControlled,
    isDismissible: isDismissible,
    enableDrag: enableDrag,
    useSafeArea: useSafeArea,
    backgroundColor: backgroundColor?? Theme.of(context).colorScheme.surfaceContainer,
    elevation: elevation,
    shape:
        shape ??
        const ContinuousRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
    builder: (context) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 8),
          Container(
            width: 32,
            height: 4,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          Flexible(child: builder(context)),
        ],
      );
    },
  );
}
