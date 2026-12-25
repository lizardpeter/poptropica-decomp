class code.day2.PlayerBat extends MovieClip
{
   var _char;
   var _scene;
   var dX;
   var dY;
   var onEnterFrame;
   var wing1;
   var wing2;
   var t = 0;
   var deltaT = 0.6;
   var mouseDown = false;
   var controlling = true;
   var exiting = false;
   function PlayerBat()
   {
      super();
      this.wing2._xscale = -100;
   }
   function Init($char)
   {
      this._char = $char;
      this._scene = _root.camera.scene;
      this._x = this._char._x;
      this._y = this._char._y - 45;
      this._scene.panChar = this;
      this.onEnterFrame = mx.utils.Delegate.create(this,this.Update);
   }
   function TakeHit()
   {
      function BatBack()
      {
         _root.trc("RESET BAT");
         _root.camera.scene.day2content.charBat.RegainControl();
      }
      this.LoseControl();
      com.greensock.TweenLite.to(this,0.6,{_x:this._x + (random(100) - 50),_y:this._y + (random(100) - 50),onComplete:BatBack});
   }
   function LoseControl()
   {
      _root.trc("LOSE CONTROL!");
      com.greensock.TweenLite.killTweensOf(this);
      this.controlling = false;
   }
   function RegainControl()
   {
      _root.trc("REGAIN CONTROL");
      this.dX = this._x;
      this.dY = this._y;
      this.controlling = true;
   }
   function Update()
   {
      this.t += this.deltaT;
      this.wing1._rotation = 40 * Math.sin(this.t);
      this.wing2._rotation = - this.wing1._rotation;
      if(this.controlling == true)
      {
         if(this.mouseDown == true)
         {
            this.dX = this._scene._xmouse;
            this.dY = this._scene._ymouse;
            if(this.FlyDir() == "left")
            {
               this._xscale = -100;
               this._rotation = -10;
            }
            else
            {
               this._xscale = 100;
               this._rotation = 10;
            }
            this.deltaT = 1.1;
         }
         com.greensock.TweenLite.to(this,1,{_x:this.dX,_y:this.dY,_rotation:0,deltaT:0.6});
      }
   }
   function FlyToExit($target)
   {
      function ExitScene()
      {
         _root.camera.scene.char.exitRoom($target);
      }
      this.exiting = true;
      this.dX = $target._x;
      this.dY = $target._y - $target._height / 2;
      com.greensock.TweenLite.to(this,1,{_x:this.dX,_y:this.dY,_rotation:0,deltaT:0.6,onComplete:ExitScene});
   }
   function FlyDir()
   {
      if(this.dX < this._x)
      {
         return "left";
      }
      return "right";
   }
}
