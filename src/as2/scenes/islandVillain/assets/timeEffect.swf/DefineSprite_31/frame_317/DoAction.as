origScaleX = this._xscale;
origScaleY = this._yscale;
var timeline = new com.greensock.TimelineMax();
timeline.append(new com.greensock.TweenMax(this, 0.5, {_rotation: 40, _xscale: 120, _yscale: 120, colorMatrixFilter: {contrast: 1.5, brightness: 1.5}, ease: com.greensock.easing.Back.easeInOut}));
timeline.append(new com.greensock.TweenLite(this, 0.4, {_rotation: 0, _xscale: origScaleX, _yscale: origScaleY, colorMatrixFilter: {}}));
_root.camera.scene.resetStopWatch();
