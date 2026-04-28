
import sys
import os



from time import sleep as _time_sleep

from picamera2 import Picamera2 as _picamera2_Picamera2
from io import BytesIO as _io_ByteIO
from requests import Session as _requests_Session
from datetime import datetime as _datetime_datetime
from json import loads as _json_loads

_HTTP_SCHEME='http://'
_SERVICE_NAME__GATEWAY='service--gateway'
# _SERVICE_NAME__GATEWAY='172.20.48.119'


_INT_PORT__GATEWAY=8933
# _INT_PORT__GATEWAY=8410

_URL_PREFIX__EDGE_NODE='/_EdgeNode'
_URL__GATEWAY=f'{_HTTP_SCHEME}{_SERVICE_NAME__GATEWAY}:{_INT_PORT__GATEWAY}{_URL_PREFIX__EDGE_NODE}'

_TUPLE__RESOULTION=(1280, 1280)
_FORMAT__CAPTURE='jpeg'
_HTTP_HEADER_KEY__CONTENT_TYPE='Content-Type'
_HTTP_HEADER_VALUE__IMAGE=f'image/{_FORMAT__CAPTURE}'

_STR_PREFIX__CUSTOM_HTTP_HEADER='X-Leanai-Vision-'
_HTTP_HEADER_KEY__DEVICE_ID=_STR_PREFIX__CUSTOM_HTTP_HEADER+'Device-Id'
_HTTP_HEADER_KEY__TIMESTAMP=_STR_PREFIX__CUSTOM_HTTP_HEADER+'Timestamp'

_FLOAT__REQUEST_TIMEOUT=600.0



_STR__NODE_NAME=None
_STR__DEVICE_ID=None

def _Void_InitializeConfig(
)->None:
    global _STR__NODE_NAME
    global _STR__DEVICE_ID
    str_envKey_NodeName='NODE_NAME'
    str_NodeName=os.environ.get(str_envKey_NodeName)
    assert str_NodeName!=None
    _STR__NODE_NAME=str_NodeName
    dir_ConfigMap='/etc/app-config'
    dir_ConfigToLoad=os.path.join(dir_ConfigMap, str_NodeName)
    configKey_DeviceId='DEVICE_ID'
    with open(
        file=dir_ConfigToLoad,
        mode='r',
    ) as scope_ConfigFile:
        str_Config=scope_ConfigFile.read()
        dict_Config=_json_loads(str_Config)
        _STR__DEVICE_ID=dict_Config[configKey_DeviceId]

_CAMERA=None

def _Void_InitializeCamera(
)->None:
    global _CAMERA
    var_Picamera2=_picamera2_Picamera2()
    var_Config=var_Picamera2.create_still_configuration(
        main={ 'size': _TUPLE__RESOULTION }
    )
    var_Picamera2.configure(var_Config)
    var_Picamera2.start()
    _time_sleep(2.0)
    _CAMERA=var_Picamera2
    return None



def Main(
)->None:
    _Void_InitializeConfig()
    _Void_InitializeCamera()
    var_Camera=_CAMERA
    var_HttpSession=_requests_Session()
    while True:
        byteIo_CaptureBuffer=_io_ByteIO()
        var_Camera.capture_file(
            file_output=byteIo_CaptureBuffer,
            format=_FORMAT__CAPTURE,
        )
        byteIo_CaptureBuffer.seek(0)
        str_Timestamp=_datetime_datetime.now().isoformat()
        dict_Headers={
            _HTTP_HEADER_KEY__CONTENT_TYPE: _HTTP_HEADER_VALUE__IMAGE,
            _HTTP_HEADER_KEY__DEVICE_ID: _STR__DEVICE_ID,
            _HTTP_HEADER_KEY__TIMESTAMP: str_Timestamp,
        }
        var_Response=var_HttpSession.post(
            url=_URL__GATEWAY+'/Image',
            data=byteIo_CaptureBuffer,
            headers=dict_Headers,
            timeout=_FLOAT__REQUEST_TIMEOUT,
        )
        _time_sleep(1.0)


if __name__=='__main__':
    Main()
    