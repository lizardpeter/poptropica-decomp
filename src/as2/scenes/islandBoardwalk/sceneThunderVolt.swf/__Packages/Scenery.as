class Scenery extends entity.EntityManager
{
   var _totalBorderLayers = 4;
   var _borderOffset = 34;
   var speed = 1;
   function Scenery(foreground, background)
   {
      super(foreground, background);
      caurina.transitions.properties.ColorShortcuts.init();
   }
   function create()
   {
      var _loc3_ = super.__get__base().attachMovie("base", "base", super.__get__base().getNextHighestDepth());
      this._baseFloorContainer = super.__get__base().createEmptyMovieClip("baseFloorContainer", super.__get__base().getNextHighestDepth());
      utils.ImageUtils.convertToTiledBitmap(_loc3_, this._baseFloorContainer, this.width, this.height);
      this._floorContainer = super.__get__base().attachMovie("floor", "floor", super.__get__base().getNextHighestDepth());
      this._borderContainer = super.__get__base().createEmptyMovieClip("borders", super.__get__base().getNextHighestDepth());
      var _loc4_ = super.__get__base().createEmptyMovieClip("midgroundContainer", super.__get__base().getNextHighestDepth());
      var _loc5_ = super.__get__base().attachMovie("midground", "midground", super.__get__base().getNextHighestDepth());
      utils.ImageUtils.convertToTiledBitmap(_loc5_, _loc4_, this.width, this.height);
      this.addBorders();
      this._borderContainer._visible = super.__get__base().midgroundContainer._visible = false;
   }
   function setBackgroundFrame(frame)
   {
      this._floorContainer.gotoAndStop(frame);
   }
   function flashScreen() /*: 6 */
   {
      caurina.transitions.Tweener.addTween(super.__get__base(), {_brightness: 2, time: 0.01, transition: "linear"});
      caurina.transitions.Tweener.addTween(super.__get__base(), {delay: 0.01, _brightness: 0, time: 0.3, transition: "linear"});
   }
   function showBorder() /*: 6 */
   {
      this._borderContainer._alpha = 0;
      this._borderContainer._visible = true;
      super.__get__base().midgroundContainer._alpha = 0;
      super.__get__base().midgroundContainer._visible = true;
      caurina.transitions.Tweener.addTween(this._borderContainer, {_alpha: 100, time: 5, transition: "linear"});
      caurina.transitions.Tweener.addTween(super.__get__base().midgroundContainer, {_alpha: 100, time: 5, transition: "linear"});
      caurina.transitions.Tweener.addTween(this._floorContainer, {_alpha: 0, time: 5, transition: "linear"});
   }
   function hideBorder() /*: 7 */
   {
      caurina.transitions.Tweener.addTween(this._borderContainer, {_alpha: 0, time: 5, transition: "linear", onComplete: Delegate.create(this, this.borderHidden)});
      caurina.transitions.Tweener.addTween(super.__get__base().midgroundContainer, {_alpha: 0, time: 5, transition: "linear", onComplete: Delegate.create(this, this.borderHidden)});
      caurina.transitions.Tweener.addTween(this._floorContainer, {_alpha: 100, time: 5, transition: "linear"});
   }
   function borderHidden()
   {
      this._borderContainer._alpha = 0;
      this._borderContainer._visible = false;
      super.__get__base().midgroundContainer._alpha = 0;
      super.__get__base().midgroundContainer._visible = false;
   }
   function addBorders()
   {
      this._borderDepths = new Object();
      for(var _loc2_ = 0; _loc2_ < this._totalBorderLayers; _loc2_++)
      {
         this.addBorder(_loc2_);
      }
   }
   function addBorder(layer)
   {
      if(this._borderDepths == undefined)
      {
         this._borderDepths = new Object();
      }
      var _loc7_ = 4;
      var _loc8_ = "longEdge";
      var _loc9_ = undefined;
      var _loc10_ = undefined;
      var _loc4_ = (this._totalBorderLayers - (layer + 1)) * this._borderOffset;
      var _loc5_ = (this._totalBorderLayers - 1) * this._borderOffset;
      var _loc2_ = undefined;
      this._borderDepths["layer" + layer] = new Array();
      for(var _loc3_ = 0; _loc3_ < _loc7_; _loc3_++)
      {
         _loc2_ = new entity.Border(this._borderContainer, 0, 0, _loc8_);
         _loc2_.init();
         this._borderDepths["layer" + layer].push(_loc2_.__get__clip().getDepth());
         _loc2_.layer = layer;
         _loc2_.__set__brightness((layer + 1) / this._totalBorderLayers);
         switch(_loc3_)
         {
            case 0:
               _loc2_.__set__x(this.width * 0.5);
               _loc2_.__set__y(this.height - _loc4_);
               _loc2_.startX = this.width * 0.5;
               _loc2_.startY = this.height - _loc5_;
               _loc2_.endX = this.width * 0.5;
               _loc2_.endY = this.height + _loc2_.__get__clip()._height * 0.5;
               _loc2_.directionX = 0;
               _loc2_.directionY = 1;
               break;
            case 1:
               _loc2_.__set__x(this.width * 0.5);
               _loc2_.__set__y(_loc4_);
               _loc2_.__get__clip()._yscale = -100;
               _loc2_.startX = this.width * 0.5;
               _loc2_.startY = _loc5_;
               _loc2_.endX = this.width * 0.5;
               _loc2_.endY = -_loc2_.__get__clip()._height * 0.5;
               _loc2_.directionX = 0;
               _loc2_.directionY = -1;
               break;
            case 2:
               _loc2_.__set__x(_loc4_);
               _loc2_.__set__y(this.height * 0.5);
               _loc2_.__get__clip()._rotation = 90;
               _loc2_.startX = _loc5_;
               _loc2_.startY = this.height * 0.5;
               _loc2_.endX = -_loc2_.__get__clip()._width * 0.5;
               _loc2_.endY = this.height * 0.5;
               _loc2_.directionX = -1;
               _loc2_.directionY = 0;
               break;
            case 3:
               _loc2_.__set__x(this.width - _loc4_);
               _loc2_.__set__y(this.height * 0.5);
               _loc2_.__get__clip()._rotation = -90;
               _loc2_.startX = this.width - _loc5_;
               _loc2_.startY = this.height * 0.5;
               _loc2_.endX = this.width + _loc2_.__get__clip()._width * 0.5;
               _loc2_.endY = this.height * 0.5;
               _loc2_.directionX = 1;
               _loc2_.directionY = 0;
               break;
         }
         this.add(_loc2_);
      }
   }
   function add(border)
   {
      var _loc2_ = super.add(border);
      return _loc2_;
   }
   function update()
   {
      if(this._borderContainer._alpha > 0 && this._borderContainer._visible)
      {
         _loc5_ = super.getAll();
         _loc4_ = _loc5_.length;
         _loc3_ = undefined;
         while(_loc4_-- > 0)
         {
            _loc3_ = _loc5_[_loc4_];
            if(_loc3_.__get__mover().__get__velocity().x > 0 && _loc3_.__get__x() >= _loc3_.endX || _loc3_.__get__mover().__get__velocity().x < 0 && _loc3_.__get__x() <= _loc3_.endX || _loc3_.__get__mover().__get__velocity().y > 0 && _loc3_.__get__y() >= _loc3_.endY || _loc3_.__get__mover().__get__velocity().y < 0 && _loc3_.__get__y() <= _loc3_.endY)
            {
               this.resetBorders();
            }
            _loc3_.__set__speed(this.speed);
            _loc3_.update();
         }
      }
   }
   function resetBorders()
   {
      var _loc8_ = super.getAll();
      var _loc5_ = _loc8_.length;
      var _loc3_ = undefined;
      var _loc4_ = new Object();
      var _loc7_ = undefined;
      var _loc6_ = undefined;
      while(_loc5_-- > 0)
      {
         _loc3_ = _loc8_[_loc5_];
         if(_loc3_.layer == this._totalBorderLayers - 1)
         {
            _loc3_.reset();
            _loc3_.layer = 0;
         }
         else
         {
            _loc3_.layer++;
         }
         if(!_loc4_["layer" + _loc3_.layer])
         {
            _loc4_["layer" + _loc3_.layer] = 0;
         }
         _loc6_ = _loc4_["layer" + _loc3_.layer];
         _loc7_ = this._borderDepths["layer" + _loc3_.layer][_loc6_];
         _loc4_["layer" + _loc3_.layer]++;
         _loc3_.__get__clip().swapDepths(_loc7_);
      }
   }
}
