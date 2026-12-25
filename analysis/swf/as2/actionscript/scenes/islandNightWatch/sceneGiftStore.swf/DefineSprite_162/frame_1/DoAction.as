function popCan()
{
   var _loc3_;
   if(!bPopped)
   {
      _root.char.action("celebrate");
      _loc3_ = 0;
      while(emitterMC["item" + _loc3_] != undefined)
      {
         emitterMC["item" + _loc3_].removeMovieClip();
         _loc3_ = _loc3_ + 1;
      }
      pop(popFrames);
      bPopped = true;
      this.onRollOver = null;
   }
}
function pop(iFrames)
{
   var _loc5_;
   var _loc4_;
   var _loc2_;
   var _loc3_;
   var _loc1_;
   if(iFrames > 0)
   {
      _loc5_ = minItemsFrame + Math.round(Math.random() * (maxItemsFrame - minItemsFrame));
      if(bPopWithBonusCard)
      {
         trace("showing bonusCard");
         _loc4_ = emitterMC.attachMovie("cardMC","card" + emitterMC.getNextHighestDepth(),emitterMC.getNextHighestDepth());
         bPopWithBonusCard = false;
         _loc4_.itemSpeed = minItemSpeed + Math.random() * (maxItemSpeed - minItemSpeed);
         _loc4_._rotation = Math.random() * 360;
         _loc4_._x = 6 - Math.random() * 12;
         _loc4_.projectionAngle = (110 - Math.random() * 40) * 3.141592653589793 / 180;
         _loc4_.xSpeed = Math.cos(_loc4_.projectionAngle) * _loc4_.itemSpeed;
         _loc4_.ySpeed = (- Math.sin(_loc4_.projectionAngle)) * _loc4_.itemSpeed;
         _loc4_.onEnterFrame = updateProjectedItem;
         _loc4_.rotationSpeed = 10 - Math.random() * 20;
         _loc4_.bItemIsCard = true;
      }
      _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         _loc3_ = Math.ceil(Math.random() * 4);
         _loc1_ = emitterMC.attachMovie("confetti" + _loc3_,"item" + emitterMC.getNextHighestDepth(),emitterMC.getNextHighestDepth());
         _loc1_.itemSpeed = minItemSpeed + Math.random() * (maxItemSpeed - minItemSpeed);
         _loc1_._rotation = Math.random() * 360;
         _loc1_._x = 6 - Math.random() * 12;
         _loc1_.projectionAngle = (110 - Math.random() * 40) * 3.141592653589793 / 180;
         _loc1_.xSpeed = Math.cos(_loc1_.projectionAngle) * _loc1_.itemSpeed;
         _loc1_.ySpeed = (- Math.sin(_loc1_.projectionAngle)) * _loc1_.itemSpeed;
         _loc1_.onEnterFrame = updateProjectedItem;
         _loc1_.rotationSpeed = 10 - Math.random() * 20;
         _loc2_ = _loc2_ + 1;
      }
      setTimeout(pop,50,iFrames - 1);
   }
   else if(emitterMC.card0 != null && emitterMC.card0 != undefined)
   {
      emitterMC.card0.swapDepths(emitterMC.getNextHighestDepth());
   }
   if(iFrames == popFrames)
   {
      lidMC.itemSpeed = minItemSpeed + Math.random() * (maxItemSpeed - minItemSpeed);
      lidMC.projectionAngle = (110 - Math.random() * 40) * 3.141592653589793 / 180;
      lidMC.xSpeed = Math.cos(lidMC.projectionAngle) * lidMC.itemSpeed;
      lidMC.ySpeed = (- Math.sin(lidMC.projectionAngle)) * lidMC.itemSpeed;
      lidMC.rotationSpeed = 10 - Math.random() * 20;
      lidMC.bItemIsLid = true;
      lidMC.onEnterFrame = updateProjectedItem;
   }
}
function showAsPopped()
{
   bPopped = true;
   this.onRollOver = null;
   var _loc4_ = popFrames * (maxItemsFrame + minItemsFrame) / 2;
   i = 0;
   var _loc3_;
   var _loc2_;
   while(i < _loc4_)
   {
      _loc3_ = Math.ceil(Math.random() * 4);
      _loc2_ = emitterMC.attachMovie("confetti" + _loc3_,"item" + emitterMC.getNextHighestDepth(),emitterMC.getNextHighestDepth());
      _loc2_._y = 135 + Math.random() * 15;
      _loc2_._x = 150 - Math.random() * 300;
      i++;
   }
   lidMC._y = 145;
   lidMC._x = 150 - Math.random() * 300;
   trace("lidY = " + lidMC._y);
}
function updateProjectedItem()
{
   if(this._y < floorY)
   {
      this._x += this.xSpeed;
      this.ySpeed += gravity;
      this._y += this.ySpeed;
      this._rotation += this.rotationSpeed;
   }
   else
   {
      this.onEnterFrame = null;
      this.stop();
      if(this.bItemIsLid)
      {
         this._rotation = 0;
      }
      if(this.bItemIsCard)
      {
         trace("card stopped!");
         this._parent._parent._parent.gScene.showCard(this._x,this._y);
         this._visible = false;
      }
   }
}
var popFrames = 7;
var maxItemsFrame = 16;
var minItemsFrame = 8;
var floorY = 150;
var maxItemSpeed = 20;
var minItemSpeed = 12;
var gravity = 0.8;
var bPopped = false;
var bPopWithBonusCard = false;
