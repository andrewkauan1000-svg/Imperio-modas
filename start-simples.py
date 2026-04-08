import subprocess
import webbrowser
import time

print('🚀 IMPÉRIO MODAS SIMPLE')
print('npm install...')
subprocess.run(['npm', 'install'])

print('npm run dev...')
time.sleep(3)
webbrowser.open('http://localhost:3000')

subprocess.run(['npm', 'run', 'dev'])
