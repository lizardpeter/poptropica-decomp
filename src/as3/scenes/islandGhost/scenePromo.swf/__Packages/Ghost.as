class Ghost extends entity.character.Character
{
   var _period = 0;
   var _state = "init";
   var _stateChangeWait = 0;
   var _target = null;
   var _halt = false;
   var STATE_WAIT = 70;
   function Ghost(clip, boundsMin, boundsMax)
   {
      super(clip);
      this._boundsMin = boundsMin;
      this._boundsMax = boundsMax;
      this._velocity = new flash.geom.Point();
      this._velocity.x = utils.Utils.pickRandomElement([utils.Utils.getRandomNumber(-1, -3), utils.Utils.getRandomNumber(1, 3)]);
      this._velocity.y = utils.Utils.pickRandomElement([utils.Utils.getRandomNumber(-1, -3), utils.Utils.getRandomNumber(1, 3)]);
      caurina.transitions.properties.ColorShortcuts.init();
   }
   function setup() /*: 8 */
   {
      super.setup();
      super.removeDefault();
      var _loc5_ = new flash.filters.GlowFilter(10014956, 1, 100, 100, 1.2, 1, true);
      var _loc4_ = new flash.filters.GlowFilter(6930174, 1, 20, 20, 1);
      var _loc6_ = new flash.filters.GlowFilter(14610686, 1, 6, 6, 4, 1, true);
      if(this._colors[0] != undefined)
      {
         _loc5_ = new flash.filters.GlowFilter(this._colors[0], 1, 100, 100, 1.2, 1, true);
      }
      if(this._colors[1] != undefined)
      {
         _loc4_ = new flash.filters.GlowFilter(this._colors[1], 1, 20, 20, 1);
      }
      if(this._colors[2] != undefined)
      {
         _loc6_ = new flash.filters.GlowFilter(this._colors[2], 1, 6, 6, 4, 1, true);
      }
      super.__get__clip().filters = [_loc5_, _loc4_, _loc6_];
      super.__get__clip()._alpha = 0;
      com.greensock.TweenLite.to(super.__get__clip(), 0.5, {_alpha: 80});
      _global.setTimeout(Delegate.create(this, this.start), 500);
   }
   function halt()
   {
      this._velocity = new flash.geom.Point(0, 0);
      this._halt = true;
   }
   function hide()
   {
      com.greensock.TweenLite.killTweensOf(super.__get__clip());
      super.__get__clip()._alpha = 0;
      super.__get__clip()._visible = false;
   }
   function show() /*: 5 */
   {
      super.__get__clip()._visible = true;
      super.__get__clip()._alpha = 0;
      com.greensock.TweenLite.to(super.__get__clip(), 0.5, {_alpha: 80, onComplete: Delegate.create(this, this.start)});
   }
   function nextState()
   {
      if(this._stateChangeWait <= 0)
      {
         if(this._state == "init")
         {
            this.__set__state("flee");
         }
         else if(this._state == "flee")
         {
            this.__set__state("captured");
         }
      }
   }
   function set state(state) /*: 13 3 */
   {
      if(state == "flee")
      {
         this._halt = false;
         this._stateChangeWait = this.STATE_WAIT;
         this._velocity.x = utils.Utils.pickRandomElement([utils.Utils.getRandomNumber(-7, -10), utils.Utils.getRandomNumber(7, 10)]);
         this._velocity.y = utils.Utils.pickRandomElement([utils.Utils.getRandomNumber(-7, -10), utils.Utils.getRandomNumber(7, 10)]);
      }
      else if(state == "captured")
      {
         this._stateChangeWait = this.STATE_WAIT;
         if(this._target != null)
         {
            com.greensock.TweenLite.to(super.__get__clip(), 0.75, {_x: this._target._x, _y: this._target._y});
            caurina.transitions.Tweener.addTween(this._target.avatar.item.active_obj, {time: 0.75, _color: 65484});
            caurina.transitions.Tweener.addTween(this._target.avatar.item.active_obj, {delay: 1, time: 0.5, _color: null});
         }
         com.greensock.TweenLite.to(super.__get__clip().avatar, 1, {_rotation: 720, _xscale: 0, _yscale: 0, onComplete: Delegate.create(this, this.hidden)});
      }
      this._state = state;
   }
   function update()
   {
      this._period += 0.1;
      if(this._state == "init")
      {
         this.move();
      }
      else if(this._state == "flee")
      {
         this.move();
      }
      if(this._stateChangeWait > 0)
      {
         this._stateChangeWait--;
      }
   }
   function hidden() /*: 5 */
   {
      this.dispatchEvent({type: "Hidden", id: super.__get__id()});
   }
   function move()
   {
      if(this._state != "captured")
      {
         _loc3_ = Math.sin(this._period) * 2;
         if(this._state == "flee")
         {
            _loc3_ = Math.sin(this._period) * 4;
         }
         super.__get__clip()._x += this._velocity.x;
         super.__get__clip()._y += this._velocity.y + _loc3_;
         if(!this._halt)
         {
            if(super.__get__clip()._x >= this._boundsMax.x)
            {
               this._velocity.x = utils.Utils.getRandomNumber(-7, -10);
            }
            else if(super.__get__clip()._x <= this._boundsMin.x)
            {
               this._velocity.x = utils.Utils.getRandomNumber(7, 10);
            }
            if(super.__get__clip()._y >= this._boundsMax.y)
            {
               this._velocity.y = utils.Utils.getRandomNumber(-7, -10);
            }
            else if(super.__get__clip()._y <= this._boundsMin.y)
            {
               this._velocity.y = utils.Utils.getRandomNumber(7, 10);
            }
         }
         if(this._velocity.x > 0)
         {
            super.__get__clip()._xscale = -100;
         }
         else
         {
            super.__get__clip()._xscale = 100;
         }
      }
   }
   function start()
   {
      super.__get__clip().avatar.gotoAndPlay("tread");
   }
   function get state()
   {
      return this._state;
   }
   function set colors(colors)
   {
      this._colors = colors;
   }
   function set target(target)
   {
      this._target = target;
   }
}
