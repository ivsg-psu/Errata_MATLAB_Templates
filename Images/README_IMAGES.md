# README_IMAGES.md

IVSG template: README_IMAGES v1.1 (2026-12-10)

Images used in the repo's README.md go in this folder. Name each image after the function it shows (for example, fcn_Templates_calculatePathLength.png), and keep each one small: a screenshot of a demo figure is usually enough. Photos and other large files do not belong here.

Figures for the Markdown documents in `Documents/` (design notes, reviews, test results) go here too, so each document can show its figures where its text discusses them. Link them by a relative path from the document, for example:

    ![The halfway point on the path](../Images/script_demo_Templates_findHalfway_final.png)

GitHub and the Claude app's file pane show these images; VS Code's preview shows them only when the repo folder is open. Name each figure after what it shows, keep it small (a PNG of a figure, or a short GIF), and commit it with the document. Every file must stay under the repo's 20 MB limit; anything larger goes to `LargeData/`, which is never committed.
