var timeline = new com.greensock.TimelineMax();
timeline.append(new com.greensock.TweenMax(this, 0.3, {colorMatrixFilter: {contrast: 1.2, brightness: 1.2}, ease: com.greensock.easing.Back.easeOut}));
timeline.append(new com.greensock.TweenLite(this, 0.1, {_rotation: 0, _xscale: origScaleX, _yscale: origScaleY, colorMatrixFilter: {}}));
