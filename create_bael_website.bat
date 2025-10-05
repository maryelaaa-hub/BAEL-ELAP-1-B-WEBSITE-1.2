@echo off
setlocal

:: Create project folder
mkdir BAEL_ELAP_1B_Website
cd BAEL_ELAP_1B_Website

:: Copy logo image (make sure CTU_new_logo.png is in same folder as .bat)
copy "..\CTU_new_logo.png" CTU_new_logo.png >nul 2>&1

:: Create index.html
echo ^<html^> > index.html
echo ^<head^> >> index.html
echo     ^<title^>BAEL ELAP 1-B^</title^> >> index.html
echo     ^<link rel="stylesheet" href="style.css"^> >> index.html
echo ^</head^> >> index.html
echo ^<body^> >> index.html

:: Add clickable link above heading - Replace URL and text as needed
echo     ^<a href="https://www.ctu.edu.ph" target="_blank" style="font-family: 'Times New Roman'; font-size: 18px; color: blue; text-decoration: underline; display: block; margin-bottom: 15px;"^>Visit the official site here^</a^> >> index.html

echo     ^<h1 id="universityHeader"^>Cebu Technological University^</h1^> >> index.html
echo     ^<img src="CTU_new_logo.png" alt="CTU Logo" width="200"^> >> index.html
echo     ^<hr class="separator"^> >> index.html
echo     ^<h2 id="editableHeader" contenteditable="true"^>BAEL ELAP 1-B^</h2^> >> index.html

:: Add 3 columns below
echo     ^<div class="column-container"^> >> index.html
echo         ^<a href="#" class="column-item"^>ABOUT US^</a^> >> index.html
echo         ^<a href="#" class="column-item"^>CONTACT^</a^> >> index.html
echo         ^<a href="#" class="column-item"^>INTENTION^</a^> >> index.html
echo     ^</div^> >> index.html

echo     ^<script src="script.js"^>^</script^> >> index.html
echo ^</body^> >> index.html
echo ^</html^> >> index.html

:: Create style.css
echo body { background-color: white; font-family: "Times New Roman", Times, serif; text-align: center; margin-top: 50px; } > style.css
echo h1 { font-size: 42px; color: black; margin-bottom: 10px; } >> style.css
echo img { margin: 20px 0; } >> style.css
echo hr.separator { width: 60%%; border: 2px solid #ccc; margin: 30px auto; } >> style.css
echo h2 { font-size: 36px; color: #4B5320; cursor: text; } >> style.css

:: Column styles
echo .column-container { display: flex; justify-content: center; gap: 50px; margin-top: 40px; } >> style.css
echo .column-item { text-decoration: none; font-weight: bold; font-size: 18px; color: #2F4F2F; } >> style.css
echo .column-item:hover { text-decoration: underline; } >> style.css

:: Create script.js
echo const header = document.getElementById("editableHeader"); > script.js
echo header.addEventListener("input", () => { document.title = header.innerText; }); >> script.js

:: Open the website
start index.html

endlocal
