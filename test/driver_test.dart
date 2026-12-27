import 'package:is_driver_vocabulary/is_driver_vocabulary.dart';
import 'package:is_logbook_vocabulary/is_logbook_vocabulary.dart'
    show DriverName;
import 'package:is_trajectory_os_user_vocabulary/is_trajectory_os_user_vocabulary.dart'
    show Agency, FileDriverUser, NumberedSuit, OneUser, ProgramDriverUser;
import 'package:test/test.dart';

final suit3 = NumberedSuit.parse('enspyr-suit-3')!;
final webDriver = DriverName.parse('web-driver')!;
final chatGptDriver = DriverName.parse('chat-gpt-driver')!;

void main() {
  test("a suit's program and file drivers are named for their OS users, "
      'agency first, and read back to their suits', () {
    final programDriver3 = ProgramDriver(ProgramDriverUser.of(suit3)).name;
    final fileDriver3 = FileDriver(FileDriverUser.of(suit3)).name;
    expect(programDriver3.name, 'enspyr-program-driver-suit-3');
    expect(fileDriver3.name, 'enspyr-file-driver-suit-3');
    expect(ProgramDriver.named(programDriver3)?.suit, suit3);
    expect(FileDriver.named(fileDriver3)?.suit, suit3);
    final rootProgram = ProgramDriver(
      ProgramDriverUser.ofRoot(Agency.parse('hart')!),
    );
    expect(rootProgram.name.name, 'hart-program-driver-root');
    expect(ProgramDriver.named(rootProgram.name)?.suit, OneUser.root);
    expect(ProgramDriver.named(webDriver), isNull);
    expect(ProgramDriver.named(fileDriver3), isNull);
    expect(FileDriver.named(programDriver3), isNull);
  });

  test(
    'the web driver is named web-driver, and only that name reads as it',
    () {
      expect(WebDriver.web.name, webDriver);
      expect(WebDriver.named(webDriver), WebDriver.web);
      expect(WebDriver.named(chatGptDriver), isNull);
    },
  );

  test('the xflow driver is named xflow-driver, and only that name reads '
      'as it', () {
    final xflowDriver = DriverName.parse('xflow-driver')!;
    expect(XflowDriver.xflow.name, xflowDriver);
    expect(XflowDriver.named(xflowDriver), XflowDriver.xflow);
    expect(XflowDriver.named(webDriver), isNull);
    expect(WebDriver.named(xflowDriver), isNull);
  });

  test('a model driver is declared by name, never by another kind of '
      "driver's name", () {
    expect(ModelDriver.declared(chatGptDriver)?.name, chatGptDriver);
    expect(ModelDriver.declared(webDriver), isNull);
    expect(ModelDriver.declared(XflowDriver.xflow.name), isNull);
    expect(
      ModelDriver.declared(ProgramDriver(ProgramDriverUser.of(suit3)).name),
      isNull,
    );
    expect(
      ModelDriver.declared(FileDriver(FileDriverUser.of(suit3)).name),
      isNull,
    );
  });

  test('drivers are equal by name', () {
    expect(
      FileDriver(FileDriverUser.of(suit3)),
      FileDriver.named(FileDriver(FileDriverUser.of(suit3)).name),
    );
    expect(
      ModelDriver.declared(chatGptDriver),
      ModelDriver.declared(chatGptDriver),
    );
  });
}
