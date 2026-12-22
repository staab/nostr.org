export PATH := "./node_modules/.bin:" + env_var('PATH')

dev:
  vite --host 0.0.0.0 --port 5293

build:
  rm -rf dist/
  mkdir dist/
  NODE_ENV=production node build.js
  sed '/for development/d; /src\/base.css/d' index.html > dist/index.html
  cp CNAME dist/
  cp -r public/* dist/
  touch dist/.nojekyll
