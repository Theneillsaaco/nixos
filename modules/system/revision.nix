{ inputs, ... }: {
  # nixos-version --configuration-revision
  system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;
}
