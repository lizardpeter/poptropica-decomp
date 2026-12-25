class code.Goat extends MovieClip
{
   var STAND_TIME;
   var WALK_TIME;
   var dir;
   var maxX;
   var minX;
   var noWalk;
   var onEnterFrame;
   var originalX;
   var velocity;
   var walking;
   function Goat()
   {
      super();
      this.noWalk = false;
      this.setWalkRange();
      this.originalX = this._x;
      this.walking = false;
      this.velocity = 4;
      this.WALK_TIME = 5;
      this.STAND_TIME = 6;
      this.gotoAndStop("stand");
      this.onEnterFrame = this.moveFunction;
      _global.setTimeout(mx.utils.Delegate.create(this,this.walk),this.getStandTime());
   }
   function setWalkRange()
   {
      if(_root.scene[this._parent._name + "WalkRange"])
      {
         this.minX = _root.scene[this._parent._name + "WalkRange"].minX;
         this.maxX = _root.scene[this._parent._name + "WalkRange"].maxX;
      }
      else
      {
         this.minX = 200;
         this.maxX = 200;
      }
      if(this.maxX + this.minX <= 100)
      {
         this.noWalk = true;
      }
   }
   function walk()
   {
      if(!this.noWalk)
      {
         this.gotoAndStop("walk");
         this.getDir();
         this.setDir();
         this.walking = true;
      }
      _global.setTimeout(mx.utils.Delegate.create(this,this.stand),this.getWalkTime());
   }
   function stand()
   {
      this.walking = false;
      this.gotoAndStop("bleet");
      _global.setTimeout(mx.utils.Delegate.create(this,this.walk),this.getStandTime());
   }
   function moveFunction()
   {
      if(this.walking)
      {
         if(this._x < this.originalX - this.minX)
         {
            this.dir = 1;
            this.setDir();
         }
         else if(this._x > this.originalX + this.maxX)
         {
            this.dir = 0;
            this.setDir();
         }
         if(this.dir == 1)
         {
            this._x += this.velocity;
         }
         else
         {
            this._x -= this.velocity;
         }
      }
   }
   function setDir()
   {
      if(this.dir == 1)
      {
         this._xscale = -100;
      }
      else
      {
         this._xscale = 100;
      }
   }
   function getDir()
   {
      this.dir = random(2);
      return this.dir;
   }
   function getWalkTime()
   {
      return random(this.WALK_TIME) * 1000;
   }
   function getStandTime()
   {
      return (random(this.STAND_TIME) + 2) * 1000;
   }
}
