MOHR'S CIRCLE VIRTUAL LAB – GITHUB PAGES PACKAGE (VERSION 2.3)

FILES
- index.html: Main interactive virtual lab. Keep this file in the repository root.
- vm_mohrs_circle_solver.m: MATLAB companion calculation and plotting script.
- README.txt: This file.

NEW IN VERSION 2.3
1. Point P has two dashed projection/tracking lines:
   - Vertical projection from P to the horizontal sigma axis. Read sigma_theta.
   - Horizontal projection from P to the vertical tau axis. Read tau_theta.
2. The coordinate beside P displays the calculated reference values.
3. Student observation inputs allow approximate graph readings to be entered.
4. The tracker compares graph readings with calculated values and reports percentage error.
5. Recorded observations can be exported to CSV for Excel.

ANGLE CONVENTION
For positive physical element rotation theta, point P moves clockwise on Mohr's Circle by 2 theta under the sign convention used in this lab. The signed Mohr rotation is -2 theta. The transformed coordinates are (sigma_theta, tau_theta).

PUBLISH ON GITHUB PAGES
1. Extract this ZIP.
2. Upload/replace index.html, vm_mohrs_circle_solver.m, and README.txt in the root of your public repository.
3. Commit changes to the main branch.
4. In Settings > Pages, select Deploy from a branch, main, and /(root).
5. Wait for the Pages deployment to complete, then open the published site.

The HTML lab runs in a modern browser. MATLAB is not required to use the web-based lab.
