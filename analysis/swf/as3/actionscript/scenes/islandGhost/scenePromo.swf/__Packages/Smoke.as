class Smoke
{
   var _asset;
   var _clip;
   var _container;
   var _x;
   var _y;
   var _counter = 0;
   var _time = 0;
   var MAX_TIME = 12;
   function Smoke(container, x, y, asset)
   {
      this._container = container;
      this._asset = asset;
      this._clip = this._container.createEmptyMovieClip("smokeContainer",this._container.getNextHighestDepth());
      this._clip.onEnterFrame = Delegate.create(this,this.update);
      this._x = this._clip._x = x;
      this._y = this._clip._y = y;
   }
   function update()
   {
      if(this._counter == this._time)
      {
         this._counter = 0;
         this._time = utils.Utils.getRandomNumber(this.MAX_TIME * 0.25,this.MAX_TIME,Math.ceil);
         this.create();
      }
      for(var _loc2_ in this._clip)
      {
         this.move(this._clip[_loc2_]);
      }
      this._counter = this._counter + 1;
   }
   function create()
   {
      var _loc3_ = this._clip.getNextHighestDepth();
      var _loc2_ = this._clip.attachMovie("mistCloud","mistCloud" + _loc3_,_loc3_);
      _loc2_._xscale = _loc2_._yscale = 100 + Math.random() * 80;
      _loc2_._x += Math.random() * 16 - 8;
      _loc2_._y += Math.random() * 16 - 8;
      _loc2_.xVel = Math.random() * -3 + 1.5;
      _loc2_.yVel = Math.random() * 5 - 2;
   }
   function move(clip)
   {
      clip._x -= clip.xVel;
      clip._y -= clip.yVel;
      clip._rotation += clip.xVel * 2;
      clip._alpha -= 1;
      clip._xscale = clip._yscale = clip._xscale + 2;
      if(clip._alpha < 0)
      {
         clip.removeMovieClip();
      }
   }
}
