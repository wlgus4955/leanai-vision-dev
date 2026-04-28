

import { defineConfig as _vite_defineConfig } from 'vite'

import _vitejsPluginReact_react, { reactCompilerPreset as _vitejsPluginReact_reactCompilerPreset } from '@vitejs/plugin-react'

import _rolldownPluginBabel_babel from '@rolldown/plugin-babel'

import {
	fileURLToPath as _url_fileURLToPath,
	URL as _url_URL,
} from 'url';



export default _vite_defineConfig(
    {
        plugins: 
        [
            _vitejsPluginReact_react(),
            _rolldownPluginBabel_babel(
                {
                    presets: [_vitejsPluginReact_reactCompilerPreset()] 
                }
            )
        ],
        build:
        {
            sourcemap: false,
            chunkSizeWarningLimit: 2000,
        },
        server:
        {
            host: '0.0.0.0',
            allowedHosts: true,
            strictPort: true,
            open: false,
            port: 8938,
            watch:
            {
                usePolling: true
            }
        },
        resolve:
		{
			alias:
			{
				"@App": _url_fileURLToPath(new _url_URL('./src', import.meta.url)),
				"@assets": _url_fileURLToPath(new _url_URL('./src/assets',import.meta.url)),
				"@_Component": _url_fileURLToPath(new _url_URL('./src/_Component', import.meta.url)),
			},
		},
    }
);
