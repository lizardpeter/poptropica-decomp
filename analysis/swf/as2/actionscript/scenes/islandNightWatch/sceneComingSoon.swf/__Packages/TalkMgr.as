class TalkMgr
{
   var curSeq;
   var onTalkDone;
   var panMgr;
   var player;
   var talkSeq;
   function TalkMgr(scene, char, panner)
   {
      if(panner != null)
      {
         this.panMgr = panner;
      }
      else
      {
         this.panMgr = new PanMgr(scene);
      }
      this.player = char;
   }
   function doSingle(cmd, noPause)
   {
      this.talkSeq.length = 0;
      this.talkSeq.push(cmd);
      this.doNextSeq();
   }
   function doSequence(seq, noPause)
   {
      if(noPause != true)
      {
         _root.takeClick._visible = true;
         this.player.mouseFollow = false;
         this.player.airControl = false;
      }
      this.talkSeq = seq;
      this.doNextSeq();
   }
   function doCurSay()
   {
      this.curSeq.char.sayFunction = mx.utils.Delegate.create(this,this.sayDone);
      _root.manualSay(this.curSeq.char,this.curSeq.phrase);
   }
   function sayDone()
   {
      this.doNextSeq();
   }
   function doResume()
   {
      this.doNextSeq();
   }
   function doNextSeq()
   {
      if(this.talkSeq.length == 0)
      {
         this.onTalkDone();
         return undefined;
      }
      this.curSeq = this.talkSeq.shift();
      var _loc4_ = typeof this.curSeq;
      var _loc3_;
      if(_loc4_ == "object")
      {
         _loc3_ = this.curSeq.char;
         if(this.curSeq.pan == true || _root.camera._x + _loc3_._x < 0 || _root.camera._x + _loc3_._x > 640 || _root.camera._y + _loc3_._y < 0 || _root.camera._y + _loc3_._y > 480)
         {
            this.panMgr.waitPan(_loc3_,0,mx.utils.Delegate.create(this,this.doCurSay));
         }
         else
         {
            this.doCurSay();
         }
      }
      else if(_loc4_ == "function")
      {
         Function(this.curSeq)();
         this.doNextSeq();
      }
   }
   function setCallback(f)
   {
      this.onTalkDone = f;
   }
   function setPanMgr(pCtrl)
   {
      this.panMgr = pCtrl;
   }
   function getPanMgr()
   {
      return this.panMgr;
   }
}
