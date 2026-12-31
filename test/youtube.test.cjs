const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const test = require('node:test');
const vm = require('node:vm');

test('click or keyboard activation replaces the thumbnail, modifier-click follows the link', () => {
  const listeners = {};
  let player, focused, prevented;
  const source = 'https://www.youtube-nocookie.com/embed/FRxrnyYaNuc?autoplay=1&playsinline=1&start=90';
  const link = {
    dataset: {player: source},
    getAttribute: () => 'Play 16 ants on a circle',
    closest: () => null,
    replaceWith(frame) { player = frame; }
  };
  vm.runInNewContext(fs.readFileSync(path.join(__dirname, '../assets/js/main.js'), 'utf8'), {
    window: {matchMedia: () => ({matches: true})},
    document: {
      getElementById: () => null,
      querySelector: () => null,
      addEventListener(key, callback) { listeners[key] = callback; },
      createElement(tag) { return {tag, focus() { focused = true; }}; }
    },
    console: {log() {}}
  });

  const event = {
    button: 0,
    target: {closest: selector => selector === 'a.youtube-play[data-player]' ? link : null},
    preventDefault() { prevented = true; }
  };
  listeners.click({...event, metaKey: true});
  listeners.click({...event, ctrlKey: true});
  listeners.click({...event, target: {closest: () => null}});
  assert.equal(player, undefined);
  assert.equal(prevented, undefined);
  listeners.click(event);
  assert.ok(prevented && focused);
  assert.equal(player.tag, 'iframe');
  assert.equal(player.title, 'Play 16 ants on a circle');
  assert.equal(player.src, source);
  assert.ok(player.allowFullscreen);
  assert.match(player.allow, /autoplay/);
});
