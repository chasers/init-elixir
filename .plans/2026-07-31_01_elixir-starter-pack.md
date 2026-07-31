# Elixir project starter pack (extracted from smolquery)

Turn `init-elixir` into a "Hello Elixir World" template repo carrying all the
project scaffolding we set up in `~/Dev/supabase/smolquery`, minus anything
smolquery-specific (skills/, the smolsqls tracker, service-layer arch rules).

App name: `:init_elixir` / module `InitElixir` (matches repo dir; README
documents how to rename when starting a real project).

## What gets extracted

- [x] `mix.exs` — deps (credo, ex_slop, mix_audit, dialyxir, ex_dna, reach),
      `precommit` + `ci` aliases, dialyzer PLT paths, `preferred_cli_env`
- [x] `.formatter.exs`
- [x] `.credo.exs` — stock config + `{ExSlop, []}` plugin
- [x] `.ex_dna.exs`
- [x] `.reach.exs` — generic: keep the project-wide `String.to_atom` ban;
      drop smolquery's service layers (document layering in AGENTS.md instead)
- [x] `.reach.baseline.json` — regenerated for this codebase
- [x] `.gitignore` — stock mix ignores + `/.claude/` + `/priv/plts/`
- [x] `.github/workflows/ci.yml` — checks (mix ci) / tests / dialyzer jobs,
      deps + PLT caching, OTP 29.0.2 / Elixir 1.20.2
- [x] `.github/workflows/release.yml` — auto-release on `mix.exs` version bump
- [x] `lib/init_elixir.ex` + `lib/init_elixir/application.ex` — hello world
      with supervision tree
- [x] `test/init_elixir_test.exs` + `test/test_helper.exs` (excludes
      `:integration` by default)
- [x] `AGENTS.md` — generic version: quality gates, reach/ex_dna tooling
      guide, Elixir guidelines, test conventions
- [x] `CONTRIBUTING.md` — dev setup, quality gate, PR + release flow
- [x] `README.md` — what the template includes + how to use it (rename steps)

## Not extracted (smolquery-specific)

- `skills/` (smolsqls query CLI + tracker skill), `.claude/` local config,
  tracker coordination sections in docs, service-boundary arch policy

## Improvements over the smolquery original (worth backporting)

- `preferred_cli_env` moved from `def project` to `def cli` — the project
  form is deprecated in Mix 1.20 and warned on every mix invocation.
- ExSlop checks actually enabled: the stock `.credo.exs` declares an explicit
  `checks.enabled` list, which discards plugin defaults — the plugin was
  registered but ran 0 checks. Appended
  `Enum.map(ExSlop.recommended_checks(), &{&1, []})` to `enabled`
  (69 → 100 checks).

## Verification

- [x] `mix deps.get` + `mix test` green
- [x] `mix precommit` green
- [x] regenerate `.reach.baseline.json`, then `mix ci` green
- [x] `git init` (no commit — user's call)
