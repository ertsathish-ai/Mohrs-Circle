MOHR'S CIRCLE VIRTUAL LAB – VERSION 2.6
GitHub Pages-ready package

FILES
- index.html: Main browser-based virtual laboratory. Keep this file in the repository root with this exact name.
- vm_mohrs_circle_solver.m: Optional MATLAB companion script. The HTML virtual lab does not require MATLAB to run.

STUDENT WORKFLOW
1. Enter the plane-stress values and select Prepare experiment.
2. Complete all six stages. In Stage 3, complete all seven construction steps.
3. The numerical verification section remains locked until Stage 6 is reached.
4. Enter the student's name and registration number.
5. Independently calculate and enter all eight requested numerical answers.
6. Review the theoretical values and percentage errors.
7. Select Generate PDF report. In the browser print dialog, select Save as PDF.

ASSESSMENT GATE
- The report cannot be generated before all six stages are completed.
- Changing the stress inputs or rotation angle after completion locks the assessment again and clears the previous student entries. The student must restart and complete the experiment with the updated values.
- Restart and Reset also lock the assessment and clear student entries.

SCROLLING / NAVIGATION
- Previous, Next Step and Restart stages controls remain fixed at the bottom of the screen.
- After each Next Step or Previous action, the Mohr's Circle graph scrolls into view automatically.
- Reduced-motion browser settings are respected.

PDF REPORT CONTENT
- Vel Tech Multi Tech Dr. Rangarajan Dr. Sakunthala Engineering College
- Department of Mechanical Engineering
- 231ME421 - Strength of Materials
- Mohr's Circle Report
- Student name and registration number
- Input stresses, element angle, and automatically generated date/time
- Theoretical values, student calculations, and percentage errors
- Course In-charge Sign line

PUBLISH ON GITHUB PAGES
1. Extract this ZIP.
2. In the Mohrs-Circle repository, replace the existing index.html with this index.html. Keep it in the repository root (not inside another folder).
3. Keep or upload vm_mohrs_circle_solver.m if you want students to download the MATLAB companion.
4. Commit the changes and wait for the Pages deployment to complete.
5. Refresh the website. If the old version remains visible, use Ctrl+F5 to clear the browser cache.

PDF NOTE
The report uses the browser's native Print / Save as PDF feature. The student chooses Save as PDF in the print dialog. No server or external PDF library is required.
