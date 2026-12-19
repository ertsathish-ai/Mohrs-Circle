VM Mechanical Engineering Virtual Laboratory – Mohr's Circle

FILES
1. vm_mohrs_circle_virtual_lab.html – browser-based, guided six-stage virtual laboratory.
2. vm_mohrs_circle_solver.m – MATLAB companion for stress transformation, Mohr's Circle,
   principal stresses, maximum in-plane shear stress and plots.

RUN THE WEB LAB
- Keep the HTML and MATLAB files in the same folder.
- Open vm_mohrs_circle_virtual_lab.html in Chrome, Edge or Firefox.
- Enter sigma_x, sigma_y and tau_xy in MPa.
- Select Prepare experiment.
- Use Next Step and Previous to move through the six stages. The stages do not advance automatically.
- Rotate the stress element using the angle field or slider. The transformed stress point is
  displayed on Mohr's Circle.
- The HTML application runs locally in a browser and does not require MATLAB or an internet connection.

SIX LEARNING STAGES
1. Introduction
2. Stress input
3. Construction of Mohr's Circle
4. Stress transformation
5. Principal stresses
6. Maximum shear stress

MATLAB
- Open vm_mohrs_circle_solver.m in MATLAB.
- Edit USER INPUTS near the top of the script.
- Run the script to display numerical results and plots.

SIGN CONVENTION AND EQUATIONS
- Tension is positive.
- Point A is (sigma_x, tau_xy); point B is (sigma_y, -tau_xy).
- C = (sigma_x + sigma_y)/2.
- R = sqrt([ (sigma_x - sigma_y)/2 ]^2 + tau_xy^2).
- sigma_1 = C + R; sigma_2 = C - R.
- tau_max (in-plane) = R.
- sigma_theta = C + [(sigma_x - sigma_y)/2] cos(2 theta) + tau_xy sin(2 theta).
- tau_theta = -[(sigma_x - sigma_y)/2] sin(2 theta) + tau_xy cos(2 theta).
- theta_p = 0.5 atan2(2 tau_xy, sigma_x - sigma_y).

VALIDATION EXAMPLE
sigma_x = 80 MPa, sigma_y = 20 MPa, tau_xy = 30 MPa.
Expected:
C = 50 MPa; R = 42.4264 MPa;
sigma_1 = 92.4264 MPa; sigma_2 = 7.5736 MPa;
maximum in-plane shear = 42.4264 MPa;
principal plane angle = 22.5 degrees (using the stated convention).

MODELLING NOTES / LIMITATIONS
- This is an educational plane-stress tool. It calculates in-plane principal stresses and
  maximum in-plane shear stress.
- It does not calculate the out-of-plane principal stress or the absolute maximum 3D shear
  stress. For plane stress, sigma_z = 0 may also need to be considered when evaluating
  three-dimensional principal stresses.
- The principal plane angle is reported from the original x-plane using the positive
  mathematical rotation convention. The equivalent principal plane is 90 degrees away.
- The browser tool is intended for learning and should not be used as a substitute for
  independent verification in engineering design.
