class code.dryads.Dryad extends MovieClip
{
   var aX;
   var aY;
   var graphic;
   var myGlowFilter;
   var onEnterFrame;
   var rand;
   var randScale;
   var target;
   var tween;
   var c = 0;
   var attached = false;
   var zooming = false;
   var t = 0;
   var baseX = 0;
   var baseY = 0;
   function Dryad()
   {
      super();
   }
   function Init($target)
   {
      this.myGlowFilter = new flash.filters.GlowFilter(16777113,1,15,15,1.2,2);
      this.filters = [this.myGlowFilter];
      com.greensock.OverwriteManager.init(com.greensock.OverwriteManager.AUTO);
      this.target = $target;
      this.onEnterFrame = this.Tick;
      this.rand = this.GetRand();
      this.randScale = Math.random() / 2 + 0.5;
      this._xscale *= this.randScale;
      this._yscale *= this.randScale;
      this.FlyToRandom();
   }
   function Init2($from)
   {
      this.myGlowFilter = new flash.filters.GlowFilter(16777113,1,15,15,1.2,2);
      this.filters = [this.myGlowFilter];
      com.greensock.OverwriteManager.init(com.greensock.OverwriteManager.AUTO);
      this.target = $from;
      this.onEnterFrame = this.Tick2;
      this.rand = this.GetRand();
      this.randScale = Math.random() / 2 + 0.5;
      this._xscale *= this.randScale;
      this._yscale *= this.randScale;
      this.FlyToRandom();
   }
   function GetRand()
   {
      return Math.ceil(Math.random() * 10) + 45;
   }
   function Tick()
   {
      if(this.attached == false)
      {
         if(this._x < this.target._x)
         {
            this._xscale = -50 * this.randScale;
         }
         else
         {
            this._xscale = 50 * this.randScale;
         }
         this.c++;
         if(this.c >= this.rand)
         {
            if(Math.random() > 0.4)
            {
               this.FlyToRandom();
            }
            else
            {
               this.Attack();
            }
            this.rand = this.GetRand();
            this.c = 0;
         }
      }
      else
      {
         this._x = this.target._x + this.aX;
         this._y = this.target._y + this.aY;
      }
      if(this.attached == false)
      {
         this.t += 0.2;
         this.graphic._y = this.baseY + 10 * Math.sin(this.t);
         this.graphic._x = this.baseX + 10 * Math.cos(this.t);
      }
   }
   function Tick2()
   {
      if(this._x < _root.camera.scene.char._x)
      {
         this._xscale = -50 * this.randScale;
      }
      else
      {
         this._xscale = 50 * this.randScale;
      }
      this.t += 0.2;
      this.graphic._y = this.baseY + 10 * Math.sin(this.t);
      this.graphic._x = this.baseX + 10 * Math.cos(this.t);
   }
   function RandFlyX($factor)
   {
      return this.target._x + (Math.ceil(Math.random() * 100) - 50) * $factor + this.target.speed * 19;
   }
   function RandFlyY($factor)
   {
      return this.target._y - 50 + ((Math.ceil(Math.random() * 100) - 50) * $factor + this.target.vSpeed * 15);
   }
   function FlyToRandom()
   {
      this.zooming = true;
      this.tween = new com.greensock.TweenMax(this,1.5,{bezierThrough:[{_x:this.RandFlyX(2),_y:this.RandFlyY(2)},{_x:this.RandFlyX(1.5),_y:this.RandFlyY(1.5)},{_x:this.RandFlyX(1),_y:this.RandFlyY(1)}],ease:com.greensock.easing.Quad.easeInOut,overwrite:0,onComplete:this.Attach,onCompleteParams:[this]});
   }
   function Attack()
   {
      this.zooming = true;
      this.tween = new com.greensock.TweenMax(this,1.5,{bezierThrough:[{_x:this.RandFlyX(1),_y:this.RandFlyY(1)},{_x:this.RandFlyX(0.6),_y:this.RandFlyY(0.6)},{_x:this.RandFlyX(0.2),_y:this.RandFlyY(0.2)}],ease:com.greensock.easing.Quad.easeInOut,overwrite:0,onComplete:this.Attach,onCompleteParams:[this]});
   }
   function PickOff()
   {
      _root.camera.scene.DryadOff();
      delete this.onEnterFrame;
      this.tween = new com.greensock.TweenMax(this,1.4,{bezierThrough:[{_x:this.RandFlyX(3),_y:this.RandFlyY(3)},{_x:this.RandFlyX(3),_y:this.RandFlyY(3)},{_x:this.RandFlyX(3),_y:-100}],ease:com.greensock.easing.Quad.easeInOut,overwrite:0,onComplete:this.Destroy,onCompleteParams:[this]});
   }
   function Attach($dryad)
   {
      if($dryad._parent._parent.char.hitTest($dryad._x + _root.camera._x + _root._x,$dryad._y + _root.camera._y + _root._y,true))
      {
         $dryad.attached = true;
         $dryad.aX = $dryad._x - $dryad.target._x;
         $dryad.aY = $dryad._y - $dryad.target._y;
         com.greensock.TweenMax.to($dryad,0.1,{colorMatrixFilter:{colorize:16711680,amount:0.3}});
         $dryad.onRollOver = $dryad.PickOff;
         $dryad.onPress = $dryad.PickOff;
         _root.camera.scene.DryadAttach();
      }
      else
      {
         $dryad.zooming = false;
      }
   }
   function Destroy($dryad)
   {
      code.dryads.DryadHolder.__instance.c--;
      $dryad.removeMovieClip();
   }
}
