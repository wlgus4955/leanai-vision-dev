

_STR_PREFIX__CUSTOM_HTTP_HEADER='X-Leanai-Vision-'
_HTTP_HEADER__DEVICE_ID=_STR_PREFIX__CUSTOM_HTTP_HEADER+'Device-Id'
_HTTP_HEADER__TIMESTAMP=_STR_PREFIX__CUSTOM_HTTP_HEADER+'Timestamp'



import sys
import os

if getattr(sys, 'frozen', False):
    _DIR__BASE=os.path.dirname(sys.executable)
else:
    _DIR__BASE=os.path.dirname(__file__)

_DIR__LOG_FILES= os.path.join(_DIR__BASE, 'logs')
_STR__GLOBAL_LOG_NAME='Global__Log'

from logging import(
    Logger as _logging_Logger,
    getLogger as _logging_getLogger,
    DEBUG as _DEBUG,
    Formatter as _logging_Formatter,
    StreamHandler as _logging_StreamHandler,
)
from logging.handlers import TimedRotatingFileHandler as _loggingHandlers_TimeRotatingFileHandler

class _Class_SingleTonLogger:
    _instance=None

    def __new__(cls):
        if cls._instance is None:
            cls._instance=super().__new__(cls)
            cls._instance._Void_SetupLogger()
        return cls._instance
    
    def _Void_SetupLogger(
        self
    )->None:
        if not os.path.exists(_DIR__LOG_FILES):
            os.makedirs(
                name=_DIR__LOG_FILES,
                exist_ok=True
            )
        self._logger=_logging_getLogger(_STR__GLOBAL_LOG_NAME)
        self._logger.setLevel(_DEBUG)
        str_LogFormat='%(asctime)s | %(levelname)-8s | %(processName)s | %(message)s'
        var_Formatter=_logging_Formatter(str_LogFormat)
        var_ConsoleHandler=_logging_StreamHandler()
        var_ConsoleHandler.setFormatter(var_Formatter)
        dir_Logfile=os.path.join(_DIR__LOG_FILES, f'{_STR__GLOBAL_LOG_NAME}.log')
        var_FileHandler=_loggingHandlers_TimeRotatingFileHandler(
            filename=dir_Logfile,
            when='midnight',
            interval=1,
            backupCount=30,
            encoding='utf-8',
        )
        var_FileHandler.setFormatter(var_Formatter)
        self._logger.addHandler(var_ConsoleHandler)
        self._logger.addHandler(var_FileHandler)
        return None
    
    def Logger_GetLogger(
        self
    )->_logging_Logger:
        return self._logger

_LOGGER__GLOBAL=_Class_SingleTonLogger().Logger_GetLogger()

def Void_LogError(
    pa_Exception: Exception,
)->None:
    _LOGGER__GLOBAL.error(
        msg=pa_Exception,
        exc_info=True,
    )
    return None

def Void_LogWarning(
    pa_Exception: Exception,
)->None:
    _LOGGER__GLOBAL.warning(
        msg=pa_Exception,
        exc_info=True,
    )
    return None

def Void_LogInfo(
    pa_Exception: Exception,
)->None:
    _LOGGER__GLOBAL.info(
        msg=pa_Exception,
        exc_info=True,
    )
    return None



_STR_SCHEME__HTTP='http://'
_INT__RESPONSE_CODE__ACCEPTED_FOR_PROCESSING=202
_STR__RESPONCE__OK='OK'
_STR__RESPONSE__ACK='ACK'