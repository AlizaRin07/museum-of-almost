// The Museum of Almost: a small custom ink player.
// Reads tags from the ink story to decide how each line is shown.
(function () {
  var story = new inkjs.Story(storyContent);
  var stage = document.getElementById('stage');
  var choicesEl = document.getElementById('choices');
  var STEP = 650;            // ms between lines
  var current = null;        // the exhibit being built
  var swap = null;           // card whose text is being redrawn in place

  function img(name, cls) {
    var i = document.createElement('img');
    i.src = name === 'lumen' ? 'assets/lumen_vest.png' : 'assets/' + name + '.svg'; i.alt = ''; if (cls) i.className = cls;
    return i;
  }
  function el(tag, cls, text) {
    var e = document.createElement(tag);
    if (cls) e.className = cls;
    if (text != null) e.textContent = text;
    return e;
  }
  function reveal(node, delay) {
    setTimeout(function () {
      node.classList.add('show');
      node.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
    }, delay);
  }
  function lineBox(node) {
    node.classList.add('line'); stage.appendChild(node); return node;
  }

  function parseTags(tags) {
    var out = {};
    tags.forEach(function (t) {
      var i = t.indexOf(':');
      if (i < 0) out[t.trim()] = true;
      else out[t.slice(0, i).trim()] = t.slice(i + 1).trim();
    });
    return out;
  }

  function continueStory() {
    var delay = 200;
    while (story.canContinue) {
      var text = story.Continue().trim();
      var tags = parseTags(story.currentTags);

      if (tags.CLEAR) { stage.innerHTML = ''; current = null; window.scrollTo(0, 0); }
      if (tags.scene) document.body.setAttribute('data-scene', tags.scene);
      if (tags.image) {
        if (tags.image === 'facade') reveal(lineBox(img('facade', 'img-facade')), delay);
        else if (tags.image === 'lumen') reveal(lineBox(img('lumen', 'img-lumen')), delay);
        delay += STEP / 2;
      }
      if (tags.coin) {
        var c = lineBox(el('div', 'coin'));
        c.appendChild(img(tags.coin === 'heads' ? 'coin_heads' : 'coin_tails'));
        reveal(c, delay); delay += 1400;
      }
      if (tags.reroll && current && current.el) swap = current;
      if (!text) continue;

      var node = null;
      if (tags.title) node = lineBox(el('h1', 'title', text));
      else if (tags.subtitle) node = lineBox(el('p', 'subtitle', text));
      else if (tags.heading) node = lineBox(el('div', 'heading', text));
      else if (tags.aside) node = lineBox(el('p', 'aside', text));
      else if (tags.coinresult) node = lineBox(el('p', 'coinresult', text));
      else if (tags.end) node = lineBox(el('p', 'end', text));
      else if (tags.lumen) {
        node = lineBox(el('div', 'lumen'));
        node.appendChild(img('lumen'));
        node.appendChild(el('div', 'bubble', text));
      }
      else if (tags.ticket) {
        node = lineBox(el('div', 'ticket'));
        node.appendChild(img('ticket'));
        node.appendChild(el('span', null, text));
      }
      else if (tags.reject) {
        node = lineBox(el('div', 'reject'));
        node.appendChild(el('span', null, text));
      }
      else if (tags.extitle && swap) {
        // same card, new text: clear the label and refill it without animation
        current = swap; swap = null;
        var lab2 = current.label;
        while (lab2.children.length > 1) lab2.removeChild(lab2.lastChild);
        lab2.firstChild.textContent = text;
        current.el.classList.remove('flash'); void current.el.offsetWidth; current.el.classList.add('flash');
        current.quick = true;
        continue;
      }
      else if (tags.extitle) {
        var ex = lineBox(el('div', 'exhibit'));
        var v = el('div', 'vitrine'); v.appendChild(img('vitrine'));
        var tag = el('div', 'objtag'); v.appendChild(tag);
        var lab = el('div', 'label');
        lab.appendChild(el('h3', null, text));
        ex.appendChild(v); ex.appendChild(lab);
        current = { label: lab, tag: tag, el: ex };
        node = ex;
      }
      else if (tags.object && current) {
        // 有对应的展品图就把图放进玻璃柜，没有就照旧写字
        var key = text.replace(/[\s、，,。.]/g, '');
        var src = (window.EXHIBIT_IMAGES || {})[key];
        current.tag.textContent = '';
        current.tag.classList.toggle('has-img', !!src);
        if (src) {
          var pic = document.createElement('img');
          pic.src = src; pic.alt = text; pic.className = 'objimg';
          current.tag.appendChild(pic);
        } else current.tag.textContent = text;
        continue;
      }
      else if (tags.label && current) {
        node = el('p', 'line', text); current.label.appendChild(node);
      }
      else if (tags.stamp && current) {
        node = el('div', 'stamp'); node.appendChild(img('stamp'));
        var b = el('b'); b.appendChild(document.createTextNode(text));
        b.appendChild(el('small', null, 'chance')); node.appendChild(b);
        current.label.appendChild(node);
        delay += STEP / 2;
      }
      else if (tags.instead && current) {
        node = el('p', 'line instead', text); current.label.appendChild(node);
      }
      else if (tags['postcard-head']) {
        current = { card: lineBox(el('div', 'postcard')) };
        current.card.appendChild(el('h2', null, text));
        current.list = el('ul'); current.card.appendChild(current.list);
        node = current.card;
      }
      else if (tags['postcard-item'] && current && current.list) {
        current.list.appendChild(el('li', null, text)); continue;
      }
      else if (tags['postcard-foot'] && current && current.card) {
        current.card.appendChild(el('p', 'foot', text)); continue;
      }
      else node = lineBox(el('p', null, text));

      if (current && current.quick && current.label && current.label.contains(node)) { node.classList.add('show'); delay = 200; continue; }
      reveal(node, delay);
      delay += STEP + Math.min(text.length * 12, 1300);
    }
    showChoices(delay);
  }

  function showChoices(delay) {
    choicesEl.innerHTML = '';
    var list = story.currentChoices;
    if (!list.length) {
      var again = el('button', null, 'Visit again (the collection will be different)');
      again.onclick = function () { location.reload(); };
      choicesEl.appendChild(again); reveal(again, delay);
      return;
    }
    list.forEach(function (ch, i) {
      var label = ch.text, cls = null;
      if (label.charAt(0) === '↻') { label = label.slice(1); cls = 'again'; }
      var btn = el('button', cls, label);
      btn.onclick = function () {
        choicesEl.innerHTML = '';
        if (current) current.quick = false;
        story.ChooseChoiceIndex(i);
        continueStory();
      };
      choicesEl.appendChild(btn);
      reveal(btn, delay + i * 120);
    });
  }

  continueStory();
})();
