class ChaseNpc
{
   static var WAIT = 1;
   static var CHASE = 2;
   static var FLEE = 4;
   static var TRIPPED = 8;
   static var SLOWED = 16;
   static var DAZED = 32;
   static var Pants = [1, 2, 3, "bartholdi", "baseball", "basketball", "biker", "birthday_3", "blueknight", "boardwalk_boy"];
   static var PantsF = ChaseNpc.Pants.concat([9, 13, 14, "distressedmom", "girlskirt4", "frenchpol1"]);
   static var Shirts = [3, 4, 5, 6, 11, 12, 13, 14, 15, 16, 17, "bartenderpub", "biker", "bluetie", "hobo", "miner2", "fortunehunter2", "frenchman2", "mtcleveland", "wktwn03", "surlydartman"];
   static var ShirtsF = [3, 4, 5, 6, 7, 11, 12, 13, "biker", "pinkV", 23, "wktwn01", "wktwn02"];
   function ChaseNpc(char)
   {
      this.myChar = char;
      this.curState = ChaseNpc.WAIT;
   }
   function init(isCharlie)
   {
      if(isCharlie)
      {
         ChaseNpc.Charlie = this;
         this.myChar.createNPC(0, 0, 0, 0, "specific", 1, null, 15854560, 14865262, "open", "wkcharlie", "bags", 1, "wkcharlie", "wkcharlie", "wkcharlie", 1, 1, "wkcharlie", 1);
         this.myChar.runMaxSpeed = 12;
      }
      else
      {
         this.makeRandom();
      }
      this.myChar.avatar.nextFrame();
      this.myChar.interaction = "none";
      this.myChar.walkMaxSpeed = 2;
      this.myChar.canRun = true;
   }
   function doStart()
   {
      delete this.myChar.onPress;
      delete this.myChar.onRelease;
      delete this.myChar.onRollOver;
   }
   function doGrief()
   {
      this.myChar.clickTarget(this.myChar._x, this.myChar._y);
      this.myChar.action("grief");
   }
   function setRunSpeed(s)
   {
      this.myChar.runMaxSpeed = s;
   }
   function follow(char)
   {
      this.myChar.followPlayer(char);
      this.curState = ChaseNpc.WAIT;
      this.timer = -1;
   }
   function chase()
   {
      this.myChar.clickClipTarget(ChaseNpc.Charlie.getChar());
      this.curState = ChaseNpc.CHASE;
   }
   function flee(goalX)
   {
      this.curState = ChaseNpc.FLEE;
      this.myChar.maxSpeed = this.myChar.runMaxSpeed;
      this.myChar.clickTarget(goalX, this.myChar._y);
   }
   function doHit(hitState)
   {
      if(hitState == ChaseNpc.TRIPPED)
      {
         this.myChar.trackingClip = false;
         this.myChar.hitChar(10, -2, this.myChar.speed / 4, null);
      }
      else if(hitState == ChaseNpc.SLOWED)
      {
         this.timer = 40;
         this.myChar.runMaxSpeed -= 5;
         this.myChar.talking = true;
         this.myChar.avatar.head.eyes.gotoAndStop("angry");
         this.myChar.avatar.head.mouth.gotoAndStop("angry");
      }
      else if(hitState == ChaseNpc.DAZED)
      {
         this.myChar.speed = 0;
         this.myChar.trackingClip = false;
         this.myChar.targetX = this.myChar._x;
         this.myChar.action("dizzy");
      }
      this.curState = hitState;
   }
   function doDizzy()
   {
      this.myChar.speed = 0;
      this.myChar.trackingClip = false;
      this.myChar.targetX = this.myChar._x;
      this.myChar.action("dizzy");
      this.timer = 62;
      this.curState = ChaseNpc.WAIT;
   }
   function wait()
   {
      this.myChar.trackingClip = this.myChar.tracking = false;
      this.myChar.targetX = this.myChar._x;
      this.myChar.targetY = this.myChar.ground;
      this.myChar.speed = 0;
      this.curState = ChaseNpc.WAIT;
   }
   function doSlowed()
   {
      if(this.timer-- <= 0)
      {
         this.myChar.runMaxSpeed += 5;
         this.myChar.talking = false;
         this.chase();
         return true;
      }
      return false;
   }
   function doTripped()
   {
      if(this.myChar.hurting == true)
      {
         return false;
      }
      this.chase();
      return true;
   }
   function attack(char)
   {
      if(char._x > this.myChar._x)
      {
         this.myChar._xscale = -this.myChar.charScale;
      }
      else
      {
         this.myChar._xscale = this.myChar.charScale;
      }
      this.myChar.action("attack");
      this.wait();
   }
   function makeRandom()
   {
      var _loc2_ = this.myChar.avatar;
      _loc2_.normalboypants = ChaseNpc.Pants;
      _loc2_.normalgirlpants = ChaseNpc.PantsF;
      _loc2_.normalboyshirt = ChaseNpc.Shirts;
      _loc2_.normalgirlshirt = ChaseNpc.ShirtsF;
      this.myChar.createNPC(0, 0, 0, 0, "random", undefined, "normal");
   }
   function get _x()
   {
      return this.myChar._x;
   }
   function get _y()
   {
      return this.myChar._y;
   }
   function getChar()
   {
      return this.myChar;
   }
}
