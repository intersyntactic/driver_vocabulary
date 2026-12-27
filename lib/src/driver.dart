import 'package:is_logbook_vocabulary/is_logbook_vocabulary.dart'
    show DriverName;
import 'package:is_trajectory_os_user_vocabulary/is_trajectory_os_user_vocabulary.dart'
    show FileDriverUser, ProgramDriverUser, Suit;

/// A driver an allow is addressed to, by what it serves, so an
/// allow's case fixes which kind of driver takes it. A driver's name is the OS
/// user of the driver unit that serves it.
sealed class Driver {
  const Driver();

  /// This driver's name, as an allow's driver line writes it.
  DriverName get name;

  @override
  bool operator ==(Object other) => other is Driver && other.name == name;

  @override
  int get hashCode => name.hashCode;

  @override
  String toString() => name.name;
}

/// The driver that serves one suit's files, reads and writes, as its OS
/// [user].
final class FileDriver extends Driver {
  const FileDriver(this.user);

  /// [name] as a file driver; null unless it is one.
  static FileDriver? named(DriverName name) =>
      switch (FileDriverUser.parse(name.name)) {
        final user? => FileDriver(user),
        null => null,
      };

  final FileDriverUser user;

  /// The suit whose files it serves.
  Suit get suit => user.suit;

  @override
  DriverName get name => _driverNamed(user.name);
}

/// The driver that serves one suit's programs, starts, as its OS [user].
/// The flight director addresses a program action from the proposal's
/// suit through this, never from an entry a driver wrote.
final class ProgramDriver extends Driver {
  const ProgramDriver(this.user);

  /// [name] as a program driver; null unless it is one.
  static ProgramDriver? named(DriverName name) =>
      switch (ProgramDriverUser.parse(name.name)) {
        final user? => ProgramDriver(user),
        null => null,
      };

  final ProgramDriverUser user;

  /// The suit whose programs it starts.
  Suit get suit => user.suit;

  @override
  DriverName get name => _driverNamed(user.name);
}

/// A driver user's [name] as the driver's name, which is the same text.
DriverName _driverNamed(String name) =>
    DriverName.parse(name)!; // a driver user's name is a driver name's letters

/// The one driver that serves web requests and fetches, for every suit: one
/// driver sends both, since a fetch is a GET that keeps its body.
final class WebDriver extends Driver {
  const WebDriver._();

  static const web = WebDriver._();

  /// [name] as the web driver; null unless it is its name.
  static WebDriver? named(DriverName name) => name == web.name ? web : null;

  @override
  DriverName get name => DriverName.parse('web-driver')!; // a name's letters
}

/// The one driver that carries xflow's posts, for every suit: it takes a
/// post's allow and serves its body on the xflow stream, sending no web
/// request.
final class XflowDriver extends Driver {
  const XflowDriver._();

  static const xflow = XflowDriver._();

  /// [name] as the xflow driver; null unless it is its name.
  static XflowDriver? named(DriverName name) =>
      name == xflow.name ? xflow : null;

  @override
  DriverName get name => DriverName.parse('xflow-driver')!; // a name's letters
}

/// The model driver a model call's sign-in maps to, shared across suits.
/// Its name is not fixed here and has no form of its own, so no name reads
/// as a model driver by itself: one is a model driver only because the
/// deployment's list of model drivers declares it, or because the model
/// driver declares its own name.
final class ModelDriver extends Driver {
  const ModelDriver._(this.name);

  /// [name], which a deployment's list or the driver itself declares a model
  /// driver, as one; null when it is the name of another kind of driver.
  /// Never call this on a name read from an entry: check that name against
  /// the declared model drivers instead.
  static ModelDriver? declared(DriverName name) =>
      FileDriver.named(name) == null &&
          ProgramDriver.named(name) == null &&
          WebDriver.named(name) == null &&
          XflowDriver.named(name) == null
      ? ModelDriver._(name)
      : null;

  @override
  final DriverName name;
}
