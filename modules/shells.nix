pkgs:
with pkgs; {
  go = mkShellNoCC { packages = [ go gopls golangci-lint delve ]; };
  java = mkShellNoCC {
    packages = [ jdk27 maven jdt-language-server ];
    JAVA_HOME = jdk27.home;
  };
  python = mkShellNoCC {
    packages = [ (python3.withPackages (p: [ p.pytest p.httpx ])) uv ruff ];
  };
  node = mkShellNoCC { packages = [ nodejs_latest pnpm typescript ]; };
}
