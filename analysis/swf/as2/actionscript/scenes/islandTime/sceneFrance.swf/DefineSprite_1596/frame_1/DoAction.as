this.onRelease = function()
{
   var _loc5_;
   var _loc4_;
   if(_parent.red5)
   {
      _parent.useTargetControl = true;
      if(_parent.server)
      {
         _parent.server.call("moveTo",null,Math.round(this._x),Math.round(this._y));
         _parent.cancelExit = false;
      }
      this.onEnterFrame = function()
      {
         if(Math.abs(this._x - _parent.char._x) < 40 && Math.abs(this._y - _parent.char._y) < 40)
         {
            _parent.char.exitRoom(this);
            delete this.onEnterFrame;
         }
         if(_parent.cancelExit)
         {
            _parent.cancelExit = false;
            delete this.onEnterFrame;
         }
      };
   }
   else if(MMORoom)
   {
      door = this;
      _loc5_ = new LoadVars();
      _loc4_ = new LoadVars();
      _loc5_.onLoad = function(success)
      {
         if(success)
         {
            if(this.allowed == "true")
            {
               door._parent.useTargetControl = true;
               door._parent.char.clickTarget(door._x,door._y);
               door.onEnterFrame = function()
               {
                  if(Math.abs(_parent.char._x - this._x) < 200)
                  {
                     _parent.char.maxSpeed += (_parent.char.walkMaxSpeed - _parent.char.maxSpeed) / 4;
                  }
                  else
                  {
                     _parent.char.maxSpeed = _parent.char.runMaxSpeed;
                  }
                  if(Math.abs(this._x - _parent.char._x) < 40 && Math.abs(this._y - _parent.char._y) < 40)
                  {
                     _parent.char.exitRoom(this);
                     delete this.onEnterFrame;
                  }
                  if(_parent.useTargetControl == false || _parent.char.targetX != this._x || _parent.char.targetY != this._y)
                  {
                     delete this.onEnterFrame;
                  }
               };
            }
            else
            {
               _root.showNotification("Sorry, this building is temporarily closed… check back later!",door);
            }
         }
         else
         {
            _root.showNotification("Sorry, this building is temporarily closed… check back later!",door);
         }
      };
      _loc4_.rand = Math.random();
      _loc4_.sendAndLoad(_root.getPrefix() + "/MMORooms.php",_loc5_,"POST");
   }
   else
   {
      _parent.useTargetControl = true;
      _parent.char.clickTarget(this._x,this._y);
      this.onEnterFrame = function()
      {
         if(Math.abs(_parent.char._x - this._x) < 200)
         {
            _parent.char.maxSpeed += (_parent.char.walkMaxSpeed - _parent.char.maxSpeed) / 4;
         }
         else
         {
            _parent.char.maxSpeed = _parent.char.runMaxSpeed;
         }
         if(Math.abs(this._x - _parent.char._x) < 40 && Math.abs(this._y - _parent.char._y) < 40)
         {
            _parent.char.exitRoom(this);
            delete this.onEnterFrame;
         }
         if(_parent.useTargetControl == false || _parent.char.targetX != this._x || _parent.char.targetY != this._y)
         {
            delete this.onEnterFrame;
         }
      };
   }
};
this.onRollOver = function()
{
   if(angle == 360)
   {
      _root.pointer.gotoAndStop("exit3D");
   }
   else
   {
      _root.pointer.gotoAndStop("exit");
      _root.pointer.exit._rotation = angle;
      _root.pointer.exit._xscale = scale;
   }
   _root.pointer.labelFld.text = labelText;
};
