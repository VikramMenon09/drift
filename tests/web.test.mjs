import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import path from 'node:path';

const root = path.join(path.dirname(fileURLToPath(import.meta.url)), '..');
const swift = readFileSync(path.join(root, 'main.swift'), 'utf8');
const web = await import('../web/shaders.js');

const swiftNames = [...swift.matchAll(/^\s*\("([^"]+)",\s*"f_[a-z]+"\)/gm)].map((m) => m[1]);

test('web exposes nine designs with unique ids', () => {
  assert.equal(web.WALLPAPERS.length, 9);
  const ids = web.WALLPAPERS.map((w) => w.id);
  assert.equal(new Set(ids).size, ids.length);
});

test('web display names match Swift WALLPAPERS in order', () => {
  assert.equal(swiftNames.length, 9);
  assert.deepEqual(web.WALLPAPERS.map((w) => w.name), swiftNames);
});

test('SPEED, BRIGHTNESS, FPS match main.swift', () => {
  const num = (re) => Number(swift.match(re)[1]);
  assert.equal(web.SPEED, num(/^let SPEED: Float = ([\d.]+)/m));
  assert.equal(web.BRIGHTNESS, num(/^let BRIGHTNESS: Float = ([\d.]+)/m));
  assert.equal(web.FPS, num(/^let FPS = (\d+)/m));
});

test('TINT matches main.swift', () => {
  const m = swift.match(/^let TINT:[^=]*=\s*\(([^)]+)\)/m);
  assert.deepEqual(m[1].split(',').map(Number), web.TINT);
});

test('every fragment shader has version header and main', () => {
  for (const { id } of web.WALLPAPERS) {
    const src = web.fragmentSource(id);
    assert.ok(src.includes('#version 300 es'), `${id}: missing #version 300 es`);
    assert.ok(src.includes('void main'), `${id}: missing void main`);
  }
});
