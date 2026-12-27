if errorlevel 1 (
    echo Generating the Laravel application key...
    php artisan key:generate
    if errorlevel 1 goto :fail
) else (
    echo Existing APP_KEY found; it will not be changed.
)

echo.
echo [4/5] Clearing cached configuration...
php artisan config:clear
if errorlevel 1 goto :fail

echo.
echo [5/5] Running database migrations...
php artisan migrate --force
if errorlevel 1 goto :fail

echo.
echo Setup completed. Starting the application...
echo Open http://127.0.0.1:8000 in your browser.
echo Press Ctrl+C to stop the development server.
echo.
php artisan serve
exit /b %errorlevel%

:fail
echo.
echo Setup could not be completed. Check the error above.
pause
exit /b 1
