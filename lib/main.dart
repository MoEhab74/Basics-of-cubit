import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task1/cubits/counter_cubit/counter_cubit.dart';
import 'package:task1/cubits/counter_states.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    print('parent builder');
    return BlocProvider(
      // Provide the cubit
      create: (context) => CounterCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        // Integrate the cubit
        home: BlocBuilder<CounterCubit, CounterStates>(
          builder: (context, state) {
            print('child builder');
            int count = state.count;
            // int count = BlocProvider.of<CounterCubit>(context).state.count;
            return Scaffold(
              body: Center(
                child: Text('$count', style: const TextStyle(fontSize: 50)),
              ),
              floatingActionButton: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  FloatingActionButton(
                    onPressed: () {
                      // Trigger the cubit
                      // context.read<CounterCubit>().incrementCounter();
                      BlocProvider.of<CounterCubit>(context).incrementCounter();
                    },
                    child: const Icon(Icons.add),
                  ),
                  FloatingActionButton(
                    onPressed: () {
                      // Trigger the cubit
                      // context.read<CounterCubit>().decrementCounter();
                      BlocProvider.of<CounterCubit>(context).decrementCounter();
                    },
                    child: const Icon(Icons.remove),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
