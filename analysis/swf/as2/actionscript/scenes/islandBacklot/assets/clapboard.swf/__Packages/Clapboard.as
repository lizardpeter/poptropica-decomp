class Clapboard extends MovieClip
{
   var clapper;
   var fldScene;
   var fldTake;
   var omega;
   var onClapDone;
   var onEnterFrame;
   var timer;
   var turner;
   var minClapAngle = -25;
   var drag = 0.68;
   var start_theta = -73;
   function Clapboard()
   {
      super();
   }
   function init(sceneNum, doneFunc)
   {
      var _loc4_ = _root.camera.scene.char.avatar.FunBrain_so;
      var _loc3_ = _loc4_.data["backlotClapper" + sceneNum];
      if(_loc3_ == null || isNaN(_loc3_))
      {
         _loc4_.data["backlotClapper" + sceneNum] = _loc3_ = 1;
      }
      else
      {
         _loc3_ = _loc3_ + 1;
         _loc4_.data["backlotClapper" + sceneNum] = _loc3_;
      }
      this.clapper = this.turner.clapper;
      this.fldScene = this.turner.fldScene;
      this.fldTake = this.turner.fldTake;
      this.setCounts(sceneNum,_loc3_);
      if(doneFunc != null)
      {
         this.onClapDone = doneFunc;
      }
   }
   function setCounts(sceneNum, takeNum)
   {
      if(sceneNum < 10)
      {
         this.fldScene.text = "0" + sceneNum;
      }
      else
      {
         this.fldScene.text = String(sceneNum);
      }
      if(takeNum < 10)
      {
         this.fldTake.text = "0" + takeNum;
      }
      else
      {
         this.fldTake.text = String(takeNum);
      }
   }
   function setFields(scene, take)
   {
      this.fldScene.text = scene;
      this.fldTake.text = take;
   }
   function animateIn()
   {
      this.turner._rotation = this.start_theta;
      this.omega = 0;
      this.timer = 20;
      this.onEnterFrame = this.moveIn;
   }
   function moveIn()
   {
      this.omega = this.drag * (this.omega - this.turner._rotation / 8);
      this.turner._rotation += this.omega;
      if(Math.abs(this.turner._rotation) < 2 && Math.abs(this.omega) <= 2)
      {
         if(--this.timer <= 0)
         {
            this.onEnterFrame = this.lift;
         }
      }
   }
   function lift()
   {
      this.clapper._rotation += (this.minClapAngle - this.clapper._rotation) / 6;
      if(Math.abs(this.clapper._rotation - this.minClapAngle) < 2)
      {
         this.omega = 0;
         this.onEnterFrame = this.drop;
      }
   }
   function drop()
   {
      this.omega += (- this.clapper._rotation) / 8;
      this.clapper._rotation += this.omega;
      if(this.clapper._rotation >= -1)
      {
         this.turner._rotation += 1;
         this.omega = -2;
         this.onEnterFrame = this.impact;
      }
   }
   function impact()
   {
      this.omega = 0.84 * (this.omega - this.turner._rotation / 8);
      this.turner._rotation += this.omega;
      if(this.turner._rotation > 1 && Math.abs(this.omega) < 1)
      {
         this.onEnterFrame = this.moveOut;
      }
   }
   function moveOut()
   {
      this.turner._rotation += (this.start_theta - this.turner._rotation) / 12;
      if(Math.abs(this.turner._rotation - this.start_theta) < 2)
      {
         delete this.onEnterFrame;
         this.onClapDone();
      }
   }
}
