Overview

A Flutter-based dynamic form application for native mobile platforms (iOS/Android), designed for surveyors to create and manage forms configured via JSON. The app uses GetX for state management and follows clean architecture principles, with three main pages: Form List, Form, and Submission View.

Features





Form List Page: Displays a list of available forms loaded from JSON.



Form Page: Renders dynamic forms with sections and fields (Text, Dropdown, Checkbox, Yes/No, Image). Includes validation and a submit button.



Submission View Page: Displays submitted form data and saves submissions as JSON files in the app's document directory.



State Management: Uses GetX for reactive state management.



Storage: Uses path_provider to save submissions as JSON files in the app's document directory.



Image Upload: Uses image_picker for camera and gallery image selection, supporting single or multiple images.