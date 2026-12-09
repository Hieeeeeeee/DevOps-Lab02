const http = require('node:http');

const port = Number(process.env.PORT ?? 3000);
const host = process.env.HOST ?? '127.0.0.1';

const server = http.createServer((request, response) => {
  if (request.method !== 'GET' || request.url !== '/') {
    response.writeHead(404, { 'Content-Type': 'application/json; charset=utf-8' });
    response.end(JSON.stringify({ error: 'Not found' }));
    return;
  }

  response.writeHead(200, { 'Content-Type': 'application/json; charset=utf-8' });
  response.end(JSON.stringify({
    message: 'Hello from Docker!',
    lab: 'DevOps Lab 2 — Lean Principle',
    timestamp: new Date().toISOString(),
    node_version: process.version,
    platform: process.platform,
  }));
});

server.listen(port, host, () => {
  console.log(`HTTP server: http://${host}:${server.address().port}`);
  console.log(`Node.js ${process.version} on ${process.platform}`);
});
