
import { createRoot as _reactDomClient_createRoot } from 'react-dom/client';

import '@assets/fonts/font-index.css';
import './index.css';

import _Component_MainApp from './_Component_MainApp';


const element_Root=document.getElementById('root')!;

_reactDomClient_createRoot(
    element_Root
).render(
    <_Component_MainApp/>
);
