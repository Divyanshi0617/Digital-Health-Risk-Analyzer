@REM ----------------------------------------------------------------------------
@REM Licensed to the Apache Software Foundation (ASF)
@REM Maven Wrapper script for Windows
@REM ----------------------------------------------------------------------------

@IF "%__MVNW_ARG0__%"=="" SET __MVNW_ARG0__=%~f0
@SET __MVNW_CMD__=
@SET __MVNW_ERROR__=
@SET __MVNW_PSMODULEP_SAVE=%PSModulePath%
@SET PSModulePath=
@FOR /F "usebackq tokens=1* delims==" %%A IN (`where /F java.exe 2^>NUL`) DO @SET "__MVNW_CMD__=%%~A"
@IF NOT DEFINED __MVNW_CMD__ @SET __MVNW_ERROR__=java not found
@IF DEFINED __MVNW_ERROR__ (
  @ECHO %__MVNW_ERROR__%
  @SET PSModulePath=%__MVNW_PSMODULEP_SAVE%
  @EXIT /B 1
)
@SET PSModulePath=%__MVNW_PSMODULEP_SAVE%
@SET MVNW_REPOURL=https://repo.maven.apache.org/maven2
@SET WRAPPER_JAR="%~dp0\.mvn\wrapper\maven-wrapper.jar"

@IF NOT EXIST %WRAPPER_JAR% (
  powershell -Command "&{"^
    "$webclient = New-Object System.Net.WebClient;"^
    "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12;"^
    "$webclient.DownloadFile('%MVNW_REPOURL%/org/apache/maven/wrapper/maven-wrapper/3.2.0/maven-wrapper-3.2.0.jar', '%WRAPPER_JAR%')"^
    "}"
)

"%__MVNW_CMD__%" ^
  -classpath %WRAPPER_JAR% ^
  "-Dmaven.multiModuleProjectDirectory=%~dp0" ^
  org.apache.maven.wrapper.MavenWrapperMain %*
