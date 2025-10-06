#!/bin/bash

echo "Starting Number System Converter Flutter App..."
echo

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "Error: Flutter is not installed or not in PATH"
    echo "Please install Flutter from https://flutter.dev/docs/get-started/install"
    exit 1
fi

echo "Flutter found! Getting dependencies..."
flutter pub get

echo
echo "Starting the app..."
echo "Press Ctrl+C to stop the app"
echo

flutter run
