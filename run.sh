#!/usr/bin/env bash
# Build and run the Wumpus World game.
set -e

cd "$(dirname "$0")"

# Use Homebrew's OpenJDK if it is installed, otherwise whatever java is on PATH.
JAVA_HOME_BREW="/opt/homebrew/opt/openjdk/bin"
if [ -x "$JAVA_HOME_BREW/javac" ]; then
  JAVAC="$JAVA_HOME_BREW/javac"
  JAVA="$JAVA_HOME_BREW/java"
else
  JAVAC="javac"
  JAVA="java"
fi

rm -rf bin
mkdir bin
"$JAVAC" -d bin $(find src -name "*.java")
"$JAVA" -cp bin:res gamePackage.Main
