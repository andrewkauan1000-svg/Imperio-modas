#!/usr/bin/env python3
"""
Start simple Império Modas
"""

import subprocess
import webbrowser
import time
import os

print('🚀 IMPÉRIO MODAS - Iniciando...')
print('Aguarde 20s...')

try:
  subprocess.run(['npm', 'install'], check=True)
  print('✅ Dependências OK')
except:
  print('Usando npm run dev')

time.sleep(3)
webbrowser.open('http://localhost:3000')

subprocess.run(['npm', 'run', 'dev'])

