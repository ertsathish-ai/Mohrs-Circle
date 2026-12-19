MOHR'S CIRCLE VIRTUAL LAB – GITHUB PAGES PACKAGE (VERSION 2.4)

Files:
- index.html: Main browser-based virtual laboratory. Keep this filename exactly as index.html.
- vm_mohrs_circle_solver.m: MATLAB companion calculation and plotting script.

Updates in Version 2.4:
1. Stage navigation controls remain fixed at the bottom of the screen while scrolling.
2. After Next Step or Previous, the Mohr's Circle graph automatically scrolls into view so students can see the update.
3. Coordinates are displayed beside points A and B. A = (sigma_x, +tau_xy), B = (sigma_y, -tau_xy), with values taken from the student's current inputs.
4. The observation tracker and CSV export from Version 2.3 are retained.

To publish:
1. Extract this ZIP file.
2. In the GitHub repository, replace the existing index.html with this index.html.
3. Keep the file in the repository root (not inside a subfolder).
4. Commit the change and wait for GitHub Pages deployment to complete.

The default example uses sigma_x = 80 MPa, sigma_y = 20 MPa, tau_xy = 30 MPa.
Therefore A = (80, 30) MPa and B = (20, -30) MPa.
If sigma_y is set to 80 MPa, B will correctly display as (80, -30) MPa.
