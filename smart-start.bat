@echo off
echo ========================================
echo   YouTube Converter - Smart Startup
echo ========================================
echo.

echo Checking system requirements...
echo.

REM Check if Python and yt-dlp are available
python --version >nul 2>&1
if errorlevel 1 (
    echo [WARNING] Python not found. Ultra-fast mode unavailable.
    set PYTHON_AVAILABLE=false
) else (
    echo [OK] Python is installed
    yt-dlp --version >nul 2>&1
    if errorlevel 1 (
        echo [WARNING] yt-dlp not found. Installing...
        pip install yt-dlp
        yt-dlp --version >nul 2>&1
        if errorlevel 1 (
            echo [WARNING] yt-dlp installation failed. Using standard mode.
            set YTDLP_AVAILABLE=false
        ) else (
            echo [OK] yt-dlp installed successfully
            set YTDLP_AVAILABLE=true
        )
    ) else (
        echo [OK] yt-dlp is available
        set YTDLP_AVAILABLE=true
    )
)

echo.
echo Installing Node.js dependencies...
npm install

echo.
echo ========================================
echo   Choose Your Speed Mode
echo ========================================
echo.
echo 1. ULTRA FAST (requires yt-dlp) - Fastest when working
echo 2. RELIABLE (recommended) - Best balance of speed/compatibility  
echo 3. STANDARD (works everywhere) - Most compatible fallback
echo 4. ALL SERVERS - Run multiple servers for redundancy
echo.

if "%YTDLP_AVAILABLE%"=="true" (
    echo Recommendation: Choose option 1 or 4 for best performance
) else (
    echo Recommendation: Choose option 2 (reliable server)
)

echo.
set /p choice="Enter your choice (1, 2, 3, or 4): "

if "%choice%"=="1" (
    if "%YTDLP_AVAILABLE%"=="true" (
        echo.
        echo Starting ULTRA FAST server on http://localhost:3001
        echo.
        npm run ultra-fast
    ) else (
        echo.
        echo [ERROR] yt-dlp not available. Starting reliable server instead.
        echo.
        npm run reliable
    )
) else if "%choice%"=="2" (
    echo.
    echo Starting RELIABLE server on http://localhost:3002
    echo.
    npm run reliable
) else if "%choice%"=="3" (
    echo.
    echo Starting STANDARD server on http://localhost:3000
    echo.
    npm start
) else if "%choice%"=="4" (
    echo.
    echo Starting ALL servers...
    echo ULTRA FAST: http://localhost:3001
    echo RELIABLE: http://localhost:3002
    echo STANDARD: http://localhost:3000
    echo.
    start cmd /k "echo Starting Ultra-Fast Server && npm run ultra-fast"
    timeout /t 2 /nobreak >nul
    start cmd /k "echo Starting Reliable Server && npm run reliable"
    timeout /t 2 /nobreak >nul
    echo Starting Standard Server in this window...
    npm start
) else (
    echo Invalid choice. Starting reliable server (recommended).
    npm run reliable
)

echo.
pause
