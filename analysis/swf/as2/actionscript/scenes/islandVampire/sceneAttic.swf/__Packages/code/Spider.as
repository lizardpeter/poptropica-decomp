class code.Spider extends MovieClip
{
   var _scene;
   var body;
   var bottom;
   var c;
   var onEnterFrame;
   var randTime;
   var thread;
   var top;
   var track;
   static var testHit = true;
   function Spider()
   {
      super();
      this._scene = this._parent;
      this.thread._height = this._y;
      this.track = this._scene["track" + this._name.split("spider")[1]];
      this.top = this.track._y;
      this.bottom = this.track._height + this.top;
      this.MoveSpider();
   }
   function MoveSpider()
   {
      this.c = 0;
      this.CreateRandTime();
      this.onEnterFrame = Delegate.create(this,this.Move);
   }
   function CreateRandTime()
   {
      this.randTime = Math.ceil(Math.random() * 70) + 30;
   }
   function Move()
   {
      this.thread._height = this._y;
      if(this.c == this.randTime)
      {
         com.greensock.TweenLite.to(this,2,{_y:Math.random() * (this.bottom - this.top) + this.top,ease:com.greensock.easing.Elastic.easeOut});
         this.c = 0;
         this.CreateRandTime();
      }
      else
      {
         this.c = this.c + 1;
      }
      if(testHit == true && this.body.hitTest(this._scene.day2content.charBat._x + _root.camera._x + _root._x,this._scene.day2content.charBat._y + _root.camera._y + _root._y,true))
      {
         testHit = false;
         this._scene.KnockBatBack();
      }
   }
   function UpdateThread()
   {
      trace(this.thread);
      this.thread._height = this._y;
   }
}
