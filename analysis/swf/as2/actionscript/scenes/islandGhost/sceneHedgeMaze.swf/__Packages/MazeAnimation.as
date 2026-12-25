class MazeAnimation extends MovieClip
{
   var bitClip;
   var bitmap;
   var curState;
   var fader;
   var onEnterFrame;
   var turnDir;
   var view;
   var viewMatrix;
   static var NO_ANIM = 0;
   static var MOVING = 1;
   static var TURNING = 2;
   function MazeAnimation()
   {
      super();
      this._visible = false;
      this.curState = NO_ANIM;
   }
   function init(mazeView)
   {
      this.view = mazeView;
      this.viewMatrix = new flash.geom.Matrix();
      this.viewMatrix.tx = mazeView.MAX_PAN;
      this.viewMatrix.ty = mazeView.MAX_Y_PAN;
      this.bitmap = new flash.display.BitmapData(640 + 2 * mazeView.MAX_PAN,480 + 2 * mazeView.MAX_Y_PAN,false,0);
      this.bitClip = this.view.createEmptyMovieClip("mazeAnimClip",this.view.getNextHighestDepth());
      this.bitClip.swapDepths(this);
      this.bitClip._y = - this.view.MAX_Y_PAN;
      this.bitClip.attachBitmap(this.bitmap,1,null,true);
      this.bitClip._visible = false;
      this.fader._visible = false;
   }
   function endAnimation(nextState)
   {
      if(this.curState == MOVING)
      {
         delete this.onEnterFrame;
         this.view.endMove();
      }
      else if(this.curState == TURNING)
      {
         delete this.onEnterFrame;
         this.view.endTurn(this.turnDir);
      }
      this.curState = nextState;
   }
   function doForward()
   {
      this.endAnimation(MOVING);
      this.bitmap.draw(this.view,this.viewMatrix);
      this.bitClip._x = - this.view.MAX_PAN;
      this.bitClip._visible = true;
      this.hideView();
      this.fader._alpha = 0;
      this.fader._visible = this._visible = true;
      this.onEnterFrame = this.fadeIn;
   }
   function doScroll(dir)
   {
      this.endAnimation(TURNING);
      this.bitmap.draw(this.view,this.viewMatrix);
      this.fader._alpha = 0;
      this.fader._visible = this._visible = true;
      this.turnDir = dir;
      if(this.turnDir == this.view.RIGHT)
      {
         this.bitClip._x = - this.view.MAX_PAN - (640 + this.view.MAX_PAN);
         this.view._x += 640 + this.view.MAX_PAN;
      }
      else
      {
         this.bitClip._x = 640 + this.view.MAX_PAN;
         this.view._x -= 640 + this.view.MAX_PAN;
      }
      this.bitClip._visible = true;
      this.onEnterFrame = this.bitScroll;
   }
   function bitScroll()
   {
      this.view._x -= this.turnDir * 64;
      this.fader._x = - this.view._x;
      var _loc2_ = 3.141592653589793 * Math.abs(this.view._x) / (640 + this.view.MAX_PAN);
      this.fader._alpha = 90 * Math.sin(_loc2_);
      if(this.turnDir == this.view.RIGHT && this.view._x <= 0 || this.turnDir == this.view.LEFT && this.view._x >= 0)
      {
         this.view._x = 0;
         this.fader._visible = false;
         this.bitClip._visible = false;
         this.endAnimation(NO_ANIM);
      }
   }
   function hideView()
   {
      this.view.leftWall._visible = false;
      this.view.rightWall._visible = false;
      this.view.frontWall._visible = false;
      this.view.object0._visible = this.view.object1._visible = false;
      this.view.ground._visible = this.view.backdrop._visible = false;
   }
   function fadeIn()
   {
      this.fader._alpha += 6;
      var _loc2_;
      var _loc3_;
      if(this.fader._alpha >= 80)
      {
         this.bitClip._visible = false;
         this.view._xscale = this.view._yscale = 100;
         this.view._x = this.view._y = 0;
         this.view.displayRoom();
         this.onEnterFrame = this.fadeOut;
      }
      else
      {
         _loc2_ = (- this.view._x + 320) * 100 / this.view._xscale;
         _loc3_ = (- this.view._y + 240) * 100 / this.view._yscale;
         this.view._xscale = this.view._yscale += 2;
         this.view._x = 320 - _loc2_ * this.view._xscale / 100;
         this.view._y = 240 - _loc3_ * this.view._yscale / 100;
      }
   }
   function fadeOut()
   {
      this.fader._alpha -= 8;
      this.view.doUpdate();
      if(this.fader._alpha <= 0)
      {
         this.fader._alpha = 0;
         this.fader._visible = false;
         this._visible = false;
         this.endAnimation(NO_ANIM);
      }
   }
}
