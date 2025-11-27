import 'dart:async';
import 'dart:isolate';
import 'dart:math';

void worker(SendPort mainSendPort) {
  final random = Random();
  final port = ReceivePort();

  mainSendPort.send(port.sendPort);

  Timer.periodic(const Duration(seconds: 1), (timer) {
    final number = random.nextInt(20) + 1;
    mainSendPort.send(number);
  });

  port.listen((message) {
    if (message == 'stop') {
      print('Worker: received stop, exiting...');
      Isolate.exit();
    }
  });
}

Future<void> main() async {
  final receivePort = ReceivePort();

  await Isolate.spawn(worker, receivePort.sendPort);

  SendPort? workerSendPort;
  int sum = 0;

  receivePort.listen((message) {
    if (message is SendPort) {
      workerSendPort = message;
      print('Main: got worker SendPort');
    } else if (message is int) {
      sum += message;
      print('Main: received $message, sum = $sum');
      if (sum > 100 && workerSendPort != null) {
        print('Main: sum > 100, sending stop...');
        workerSendPort!.send('stop');
      }
    }
  });
}
