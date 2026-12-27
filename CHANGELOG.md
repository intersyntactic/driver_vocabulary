## 0.1.0

- `Driver` and its cases, moved from is_driver_unit_take_loop: `FileDriver`,
  `ProgramDriver`, `WebDriver`, and `ModelDriver`.
- `XflowDriver`, named `xflow-driver`, which carries xflow's posts.
- `ModelDriver.declared` replaces `ModelDriver.named`: a name is a model
  driver only when a deployment's list or the driver itself declares it, and
  never just because it is no other kind's name.
