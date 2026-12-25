import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/counter_model.dart';

class CounterActions extends StatelessWidget {
  const CounterActions({super.key});

  void increment(BuildContext context) {
    final counter = Provider.of<CounterModel>(context, listen: false);
    counter.increment();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FloatingActionButton(
          heroTag: 'reset_btn',
          onPressed: () {
            Provider.of<CounterModel>(context, listen: false).reset();
          },
          tooltip: 'Reset',
          child: const Icon(Icons.refresh),
        ),
        const SizedBox(width: 12),
        FloatingActionButton(
          heroTag: 'increment_btn',
          onPressed: () => increment(context),
          tooltip: 'Increment',
          child: const Icon(Icons.add),
        ),
      ],
    );
  }
}
