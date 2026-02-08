#!/bin/bash

# Install dependencies
npm install

# Build the project
npm run build

# Copy web.config to dist
cp web.config dist/
