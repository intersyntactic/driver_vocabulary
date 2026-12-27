# is_driver_vocabulary

The drivers an allow is addressed to, each by what it serves. A driver's
name is the OS user of the driver unit that serves it.

| Case | Name | Serves |
|---|---|---|
| `FileDriver` | `<agency>-file-driver-<suit>` | one suit's files |
| `ProgramDriver` | `<agency>-program-driver-<suit>` | one suit's programs |
| `WebDriver.web` | `web-driver` | web requests and fetches, for every suit |
| `XflowDriver.xflow` | `xflow-driver` | xflow's posts, for every suit |
| `ModelDriver` | none of its own | model calls for the sign-ins mapped to it |

Each case with a name of its own reads back with `named`, which returns null
for any other name. A model driver has no name form, so no name reads as one
by itself: `ModelDriver.declared` is only for a name that a deployment's list
of model drivers, or the model driver itself, declares. Check a name read
from an entry against that list; never call `declared` on it.
