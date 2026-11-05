@echo off
cd /d "%~dp0"
set MINI_APPS_ENVIRONMENT=production
call npx --yes @vkontakte/vk-miniapps-deploy@1.0.3
if errorlevel 1 goto fail
echo.
echo ================ GOTOVO ================
echo Copy the URLs printed above into the three URL fields
echo of the app settings, then press Save.
pause
exit /b 0

:fail
echo.
echo ================= NE POLUCHILOS =================
echo VK hosting otkazal (oshibka 22 ili 5).
echo.
echo Pochemu: slishkom chasto zaliivali segodnya, VK vremenno blokiruet.
echo.
echo Chto delat (2 varianta):
echo   1) Podozhdat 30-60 minut i zapustit DEPLOY.bat snova.
echo   2) BYSTRYY PUT, rabotaet srazu i adres ne menyaetsya:
echo      - otkroyte https://app.netlify.com/drop
echo      - peretashchite tuda PAPKU build iz etoy papki
echo      - poluchennyy adres vstavte v tri polya URL i nazhmite Save
pause
exit /b 1
