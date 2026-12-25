class BossHead extends MovieClip
{
   static var SMILE = 1;
   static var RAM = 2;
   static var ANGRY = 3;
   static var SNARL = 4;
   static var HURT = 5;
   static var DEAD = 6;
   function BossHead()
   {
      super();
      this.gotoAndStop(BossHead.SMILE);
   }
   function init()
   {
   }
   function timeFace(i, t, nxt) /*: 5 4 3 2 */
   {
      this.doFace(i);
      this.timer = t;
      if(nxt == null)
      {
         this.nextFace = BossHead.SMILE;
      }
      else
      {
         this.nextFace = nxt;
      }
      this.onEnterFrame = this.doWait;
   }
   function doFace(i)
   {
      this.gotoAndStop(i);
      if(i == BossHead.SMILE)
      {
         SineAnim.DoAngleSine(this.eye0, 20, 0.1, 0, 20 * Math.random());
         SineAnim.DoAngleSine(this.eye1, 20, 0.1, 0, 20 * Math.random());
      }
      else if(i == BossHead.RAM)
      {
         SineAnim.PropSine(this.top, "_y", this.top._y, this.top._y - 20, 0.1);
      }
      else if(i == BossHead.ANGRY)
      {
         SineAnim.DoAngleSine(this.eye0, 14, 0.08, 0, 20 * Math.random());
         SineAnim.DoAngleSine(this.eye1, 14, 0.08, 0, 20 * Math.random());
      }
      else if(i == BossHead.SNARL)
      {
         this.top._y = -72;
         this.bot._y = 14;
         SineAnim.PropSine(this.top, "_y", -72, -104, 0.3);
         SineAnim.PropSine(this.bot, "_y", 14, 67, 0.3);
         this.timer = 60;
         this.onEnterFrame = this.holdSnarl;
      }
      else if(i == BossHead.HURT)
      {
         SineAnim.DoAngleSine(this.tent0, 20, 0.3, 0, 20 * Math.random());
         SineAnim.DoAngleSine(this.tent1, 20, 0.3, 0, 20 * Math.random());
         SineAnim.DoVerSine(this.top, 6, 0.3, this.top._y, 3.141592653589793);
         SineAnim.DoVerSine(this.bot, 6, 0.3, this.bot._y, 0);
         this.timer = 50;
         this.onEnterFrame = this.waitHurt;
      }
   }
   function holdSnarl()
   {
      if(--this.timer <= 0)
      {
         SineAnim.PropSine(this.top, "_y", -104, -72, 0.3);
         SineAnim.PropSine(this.bot, "_y", 67, 14, 0.3);
         this.onEnterFrame = this.endSnarl;
      }
   }
   function endSnarl()
   {
      if(this.top.onEnterFrame == null)
      {
         delete this.onEnterFrame;
         this.doFace(BossHead.SMILE);
         _root.camera.scene.ramDone();
      }
   }
   function waitHurt()
   {
      if(--this.timer <= 0)
      {
         this.doFace(BossHead.ANGRY);
         _root.camera.scene.ramDone();
         delete this.onEnterFrame;
      }
   }
   function doWait()
   {
      if(--this.timer <= 0)
      {
         this.doFace(this.nextFace);
         delete this.onEnterFrame;
      }
   }
   function doStart()
   {
      this.doFace(BossHead.SMILE);
   }
   function doStop()
   {
      var _loc2_ = undefined;
      for(var _loc3_ in this)
      {
         _loc2_ = this[_loc3_];
         if(typeof _loc2_ == "movieclip")
         {
            delete _loc2_.onEnterFrame;
         }
      }
   }
}
