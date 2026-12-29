#!/usr/bin/env bash
# Test for the skills system in this folder.
set -u

PROJ="$(cd "$(dirname "$0")/.." && pwd)"
SKILLS_DIR="$PROJ/skills"

expected_skills="comfy-build
comfy-build-authoring
comfy-build-failures
comfy-build-pins
comfy-deploy
comfy-deploy-failures"

failures=0

check() {
  if [ "$2" = "0" ]; then
    echo "PASS: $1"
  else
    echo "FAIL: $1"
    failures=$((failures + 1))
  fi
}

# 1. every expected skill has a SKILL.md with valid frontmatter
for name in $expected_skills; do
  f="$SKILLS_DIR/$name/SKILL.md"
  if [ ! -f "$f" ]; then
    echo "FAIL: missing $f"
    failures=$((failures + 1))
    continue
  fi
  front=$(awk '/^---$/{c++} c==1' "$f")
  name_in=$(printf '%s\n' "$front" | sed -n 's/^name:[[:space:]]*//p')
  desc_in=$(printf '%s\n' "$front" | sed -n 's/^description:[[:space:]]*//p')
  ok=0
  [ "$name_in" = "$name" ] && ok=1
  if [ -z "$desc_in" ]; then ok=0; fi
  if [ "$ok" = "1" ]; then
    echo "PASS: $name has valid frontmatter"
  else
    echo "FAIL: $name frontmatter (name='$name_in' description='$desc_in')"
    failures=$((failures + 1))
  fi
done

# 2. skill list prints exactly the expected names
actual=$(cd "$PROJ" && ./skill list)
expected=$(printf '%s\n' $expected_skills | sort)
if [ "$actual" = "$expected" ]; then
  echo "PASS: skill list output"
else
  echo "FAIL: skill list output"
  echo "expected: $expected"
  echo "actual: $actual"
  failures=$((failures + 1))
fi

# 3. skill show prints the SKILL.md of a skill
out=$(cd "$PROJ" && ./skill show comfy-build)
if printf '%s' "$out" | grep -q "^name: comfy-build$"; then
  echo "PASS: skill show comfy-build"
else
  echo "FAIL: skill show comfy-build"
  failures=$((failures + 1))
fi

# 4. skill path prints the skill directory
p=$(cd "$PROJ" && ./skill path comfy-deploy)
if [ "$p" = "$SKILLS_DIR/comfy-deploy" ]; then
  echo "PASS: skill path comfy-deploy"
else
  echo "FAIL: skill path comfy-deploy ($p)"
  failures=$((failures + 1))
fi

# 5. USAGE.md mentions every skill name
for name in $expected_skills; do
  if grep -q "$name" "$PROJ/USAGE.md"; then
    echo "PASS: USAGE.md mentions $name"
  else
    echo "FAIL: USAGE.md missing $name"
    failures=$((failures + 1))
  fi
done

if [ "$failures" -gt 0 ]; then
  echo "$failures test(s) failed"
  exit 1
fi
echo "All tests passed"
