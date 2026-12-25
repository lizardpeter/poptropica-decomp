class Lever extends MovieClip
{
   static var UP = -1;
   static var DOWN = 1;
   var speed = 2;
   var minAngle = -40;
   var maxAngle = 40;
   function Lever()
   {
      super();
      this.onRollOver = _root.useArrow;
      this.onPress = this.doClick;
      this.myHit = this._parent[this._name + "Hit"];
      this.myHit.targetFunction = mx.utils.Delegate.create(this, this.doTurn);
   }
   function doClick()
   {
      this._parent.char.clickClipTarget(this.myHit);
   }
   function init(min, max, u, startState) /*: 6 5 4 3 2 */
   {
      this.minAngle = min;
      this.maxAngle = max;
      if(startState == null || startState == Lever.UP)
      {
         this.isDown = false;
         this._rotation = this.minAngle;
      }
      else
      {
         this.isDown = true;
         this._rotation = this.maxAngle;
      }
      this.dir = 0;
      this.user = u;
   }
   function doTurn()
   {
      this.user.startTurn();
      if(this.dir != 0)
      {
         this.dir = -this.dir;
         this.onEnterFrame = this.doUpdate;
         return;
      }
      if(this._rotation == this.maxAngle)
      {
         this.dir = Lever.UP;
      }
      else
      {
         this.dir = Lever.DOWN;
      }
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      this._rotation += this.dir;
      if(this._rotation <= this.minAngle)
      {
         delete this.onEnterFrame;
         this._rotation = this.minAngle;
         this.dir = 0;
         this.isDown = false;
         this.user.turnDone();
      }
      else if(this._rotation >= this.maxAngle)
      {
         delete this.onEnterFrame;
         this._rotation = this.maxAngle;
         this.dir = 0;
         this.isDown = true;
         this.user.turnDone();
      }
   }
   function setState(s)
   {
      if(s == Lever.UP)
      {
         this.isDown = false;
         this._rotation = this.minAngle;
      }
      else
      {
         this.isDown = true;
         this._rotation = this.maxAngle;
      }
   }
   function setUser(u)
   {
      this.user = u;
   }
   function disable()
   {
      delete this.onRollOver;
      delete this.onPress;
   }
   function enable()
   {
      this.onRollOver = _root.useArrow;
      this.onPress = this.doClick;
   }
}
