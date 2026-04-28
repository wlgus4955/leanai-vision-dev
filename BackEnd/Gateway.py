

import sys
import os

from fastapi import(
    FastAPI as _fastapi_FastAPI,
    Request as _fastapi_Request,
    Response as _fastapi_Response,
    Header as _fastapi_Header,
    BackgroundTasks as _fastapi_BackgroundTasks,
)
from numpy import(
    frombuffer as _numpy_frombuffer,
    uint8 as _numpy_uint8,
)
from contextlib import asynccontextmanager as _contextlib_asynccontextmanager
from io import BytesIO as _io_BytesIO
from SharedGlobal import(
    _HTTP_HEADER__DEVICE_ID,
    _HTTP_HEADER__TIMESTAMP,
    Void_LogInfo,
)



if getattr(sys, 'frozen', False):
    _DIR__BASE=os.path.dirname(sys.executable)
else:
    _DIR__BASE=os.path.dirname(__file__)

_DIR__IMAGE=os.path.join(_DIR__BASE, 'image')
if not os.path.exists(_DIR__IMAGE):
    os.makedirs(_DIR__IMAGE)



_APP__GATEWAY=_fastapi_FastAPI()

@_contextlib_asynccontextmanager
async def _Async_AppLifeSpan(
    pa_FastAPI_App: _fastapi_FastAPI
)->...:
    ...
    yield
    ...



def _BackgroundTask_SaveImageFile(
    pa_TimeStamp: str,
    pa_DeviceId: str,
    pa_ImageBytes: bytes,
)->None:
    dir_Save=os.path.join(_DIR__IMAGE, pa_DeviceId)
    if not os.path.exists(dir_Save):
        os.makedirs(dir_Save)
    dir_File=os.path.join(dir_Save, pa_TimeStamp)
    with open(
        file=dir_File,
        mode='wb',
    ) as scope_File:
        scope_File.write(pa_ImageBytes)
        print('Break')
        print('Break')

_URL_L1__EDGE_NODE='/_EdgeNode'
_URL_L2__USER='/_User'

@_APP__GATEWAY.post(
    path=_URL_L1__EDGE_NODE+'/Image'
)
async def _AsyncPost_Image(
    pa_Request: _fastapi_Request,
    pa_BackgroundTasks: _fastapi_BackgroundTasks,
    pa_HttpHeader_DeviceId: str=_fastapi_Header(alias=_HTTP_HEADER__DEVICE_ID),
    pa_HttpHeader_Timestamp: str=_fastapi_Header(alias=_HTTP_HEADER__TIMESTAMP),
)->_fastapi_Response:
    byteIo_ImageBuffer=_io_BytesIO()
    async for eachAsync_Chunk in pa_Request.stream():
        byteIo_ImageBuffer.write(eachAsync_Chunk)
    var_Image=byteIo_ImageBuffer.getvalue()
    str_DeviceId=pa_HttpHeader_DeviceId
    str_FileName=pa_HttpHeader_Timestamp.replace(':','-').replace('.','-')+'.jpg'
    pa_BackgroundTasks.add_task(
        _BackgroundTask_SaveImageFile,
        str_FileName,
        str_DeviceId,
        var_Image,
    )



def Main(
)->None:
    ...
    return None

if __name__=='__main__':
    Main()