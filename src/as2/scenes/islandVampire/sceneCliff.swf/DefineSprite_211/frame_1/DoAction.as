var char = _root.camera.scene.char;
var branch = _root.camera.scene.branch;
var vSpeed = 0;
var speed = 0;
this.onEnterFrame = function()
{
   if(this._parent._parent._visible)
   {
      if(_root.camera.scene.hiding == false)
      {
         if(char.hit.hitTest(this))
         {
            if(!char.hurting)
            {
               char.airControl = false;
               char.mouseFollow = false;
               _root.showSound("chomp", char._x, char._y, 4);
               char.ground = _root.camera.scene.baseGround;
               char.currentHit = null;
               char.jumping = true;
               char.charState = "jump";
               char.avatar.gotoAndPlay("hurt");
               char.spin = -12;
               char.vSpeed = -25;
               char.speed = -20;
               char.hurting = true;
               if(this._parent._parent._currentframe == 157)
               {
                  this._parent.gotoAndPlay("howl");
               }
            }
         }
         if(this._parent._parent == _root.camera.scene.wolf3)
         {
            if(this._parent._currentframe == 115)
            {
               this._parent.gotoAndPlay("growl");
            }
         }
      }
      if(branch._currentFrame > 13)
      {
         _root.trc(this._x);
         if(branch.hit.hitTest(this))
         {
            _root.camera.scene.shakeScene(10);
            this._parent.gotoAndPlay("hit");
            this._parent._parent.stop();
            if(this._parent._parent._xscale == 100)
            {
               speed = 5;
               vSpeed = -20;
            }
            else
            {
               speed = -5;
               vSpeed = -20;
            }
            this.onEnterFrame = function()
            {
               this._parent._y += vSpeed;
               this._parent._x += speed;
               vSpeed += 2;
               if(this._parent._y > _root.camera.scene.baseGround + 200)
               {
                  this._parent._visible = false;
                  this._parent.stop();
                  delete this.onEnterFrame;
               }
            };
         }
      }
   }
};
