class DoorLever extends MovieClip
{
   var dest;
   var isStuck;
   var onEnterFrame;
   var onPress;
   var onRollOver;
   var radius;
   var maxAngle = 60;
   function DoorLever()
   {
      super();
      this.isStuck = true;
      this.radius = 0.8 * this._height;
      this._rotation = this.dest = - this.maxAngle;
      this.onRollOver = _root.useArrow;
      this.onPress = this.doPress;
   }
   function doPress()
   {
      var _loc2_ = this._parent.charTarget;
      _loc2_._x = this._x;
      _loc2_._y = this._parent.baseGround;
      _loc2_.targetFunction = mx.utils.Delegate.create(this,this.doArrive);
      this._parent.char.clickClipTarget(_loc2_);
   }
   function doArrive()
   {
      if(this.isStuck == true)
      {
         _root.manualSay(this._parent.char,"It won\'t budge.");
         this._parent.char.sayFunction = function()
         {
            delete this._parent.char.sayFunction;
            this._parent.rrNum = 0;
            this._parent.radioSquak("Looks like the inner door is jammed.");
         };
         return undefined;
      }
      _root.camera.scene.char.action("throw");
      this.dest = - this.dest;
      this.onEnterFrame = this.doRotate;
   }
   function doRotate()
   {
      if(this.dest > 0)
      {
         this._rotation += 2;
         if(this._rotation >= this.maxAngle)
         {
            this._rotation = this.maxAngle;
            delete this.onEnterFrame;
            this._parent.leverTurned();
         }
      }
      else
      {
         this._rotation -= 2;
         if(this._rotation <= this.dest)
         {
            this._rotation = this.dest;
            delete this.onEnterFrame;
            this._parent.leverTurned();
         }
      }
   }
}
