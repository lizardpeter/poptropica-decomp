class ParticleStorm
{
   var _active;
   var _asset;
   var _clips;
   var _container;
   var MAX = 22;
   var GRAVITY = 3.5;
   var WIDTH = 640;
   function ParticleStorm(container, asset)
   {
      this._container = container;
      this._asset = asset;
      this._clips = new Array();
   }
   function end()
   {
      this._active = false;
   }
   function start()
   {
      this._active = true;
      this._container.onEnterFrame = Delegate.create(this,this.update);
   }
   function update()
   {
      if(this._active)
      {
         this.add();
      }
      this.move();
   }
   function add()
   {
      if(this._clips.length < this.MAX)
      {
         this.create();
      }
   }
   function move()
   {
      var _loc2_ = 0;
      for(var _loc3_ in this._clips)
      {
         if(this._clips[_loc3_]._visible == false)
         {
            if(!this._active)
            {
               _loc2_ = _loc2_ + 1;
            }
            else
            {
               this._clips[_loc3_]._visible = true;
            }
         }
         this.updateClip(this._clips[_loc3_],Number(_loc3_));
      }
      if(!this._active && this._clips.length == _loc2_)
      {
         this._container.onEnterFrame = null;
         this.resetAll();
      }
   }
   function resetAll()
   {
      for(var _loc2_ in this._clips)
      {
         this.reset(this._clips[_loc2_]);
      }
   }
   function reset(clip)
   {
      var _loc4_ = Math.random() * this.WIDTH;
      var _loc3_ = -40;
      clip._x = _loc4_;
      clip._y = _loc3_;
      clip.art._yscale = 100;
      clip.art._rotation = 0;
      clip.velX = Math.random() * -15 + 7.5;
      clip.velR = clip.velY = this.GRAVITY + Math.random() * 4;
      clip.period = 0;
      clip.shrink = true;
   }
   function create()
   {
      var _loc2_;
      var _loc3_ = this._container.getNextHighestDepth();
      _loc2_ = this._container.attachMovie(this._asset,this._asset + _loc3_,_loc3_);
      utils.ImageUtils.convertToBitmap(_loc2_.art);
      this.reset(_loc2_);
      this._clips.push(_loc2_);
   }
   function updateClip(clip, index)
   {
      var _loc3_ = clip.velX + Math.sin(clip.period) * 2;
      clip._x += _loc3_;
      clip._y += clip.velY;
      clip.period += 0.05;
      clip.art._rotation += _loc3_;
      if(clip.shrink && clip.art._yscale > 1)
      {
         clip.art._yscale -= Math.abs(_loc3_);
      }
      else if(!clip.shrink && clip.art._yscale < 100)
      {
         clip.art._yscale += Math.abs(_loc3_);
      }
      else
      {
         clip.shrink = !clip.shrink;
      }
      if(clip._x > 640 + clip._width * 2 || clip._x < (- clip._width) * 2 || clip._y > 480 + clip._height * 2)
      {
         this.reset(clip);
         if(!this._active)
         {
            clip._visible = false;
         }
      }
   }
}
