class NutRoom extends MovieClip
{
   var char;
   var conveyer1;
   var conveyer2;
   var cutScene;
   var depthMgr;
   var hitMgr;
   var mrsalt;
   var npcsFell;
   var nutMeter;
   var onEnterFrame;
   var panMgr;
   var scene;
   var sqrlMgr;
   var talkMgr;
   var targetFunction;
   var trashExit;
   var veruca;
   var waitTalk;
   function NutRoom()
   {
      super();
   }
   function init(sc)
   {
      this.scene = sc;
      this.trashExit = sc.trashExit;
      this.nutMeter = sc.nutMeter;
      this.conveyer1 = sc.conveyer1;
      this.conveyer2 = sc.conveyer2;
      this.depthMgr = new DepthMgr(sc);
      if(this.char.avatar.checkEvent("charlie_fellTrash") == true)
      {
         this.npcsFell = true;
         this.trashExit.addEventListener("onPlayerFall",mx.utils.Delegate.create(this,this.charFell));
         this.waitTalk = false;
      }
      else
      {
         this.waitTalk = true;
      }
      this.initChars();
      this.panMgr = new PanMgr(sc,sc.createEmptyMovieClip("panCheck",this.depthMgr.getBackDepth()));
      this.talkMgr = new TalkMgr(sc,this.char,this.panMgr);
      this.hitMgr = new HitMgr([sc.conveyerHit1,sc.conveyerHit2,sc.groundHit],null,[this.trashExit,this.nutMeter]);
      this.sqrlMgr = new SquirrelMgr(sc);
      this.sqrlMgr.addListeners("onThrowNut",mx.utils.Delegate.create(this,this.onThrowNut));
      this.conveyer1.init(this.scene.conveyerHit1);
      this.conveyer2.init(this.scene.conveyerHit2);
      this.trashExit.init(this.depthMgr);
      this.nutMeter.swapDepths(this.depthMgr.getLowDepth());
      this.trashExit.swapDepths(this.depthMgr.getLowDepth());
      this.initWalnut();
   }
   function init2()
   {
      this.conveyer1.doStart(-6);
      this.conveyer2.doStart(-6);
      this.sqrlMgr.startSquirrels();
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      if(this.npcsFell == true)
      {
         if(this.char.waitExit != true && this.trashExit.checkObj(this.char) == true)
         {
            this.char.speed *= 0.4;
            this.char.airControl = this.char.mouseFollow = false;
            this.char.waitExit = true;
            _root.takeClick._visible = true;
         }
      }
      else
      {
         if(this.waitTalk)
         {
            this.tryVerucaTalk();
         }
         if(this.scene.walnut._visible == true && this.char._x <= this.scene.walnut._x && _root.takeClick._visible == false)
         {
            this.tryGetWalnut();
         }
      }
      this.hitMgr.doUpdate();
   }
   function charFell(evt)
   {
      this.trashExit.removeEventListener("onPlayerFall",arguments.caller);
      this.char.loadScene("TrashRoom",191,-18);
   }
   function tryVerucaTalk()
   {
      if(Math.abs(this.char._x - this.mrsalt._x) > 200)
      {
         return undefined;
      }
      this.waitTalk = false;
      this.conveyer1.getPlat().id = null;
      _root.takeClick._visible = true;
      this.char.mouseFollow = this.char.airControl = false;
      var _loc3_ = this.scene.createEmptyMovieClip("standClip",this.depthMgr.getBackDepth());
      _loc3_._x = this.veruca._x + 100;
      _loc3_._y = this.mrsalt._y;
      _loc3_.targetFunction = mx.utils.Delegate.create(this,this.doVerucaTalk);
      this.char.clickClipTarget(_loc3_);
   }
   function doVerucaTalk()
   {
      this.char._xscale = this.char.charScale;
      delete this.scene.standClip.targetFunction;
      var _loc2_ = [{char:this.veruca,phrase:"Hey, Daddy! I\'ve decided I\nwant a squirrel! Get me one\nof those squirrels!",pan:true},{char:this.mrsalt,phrase:"Don\'t be silly, sweetheart.\nThese all belong to Mr. Wonka."},{char:this.veruca,phrase:" I don’t care. I want one!"}];
      this.talkMgr.onTalkDone = mx.utils.Delegate.create(this,this.verucaRun);
      this.talkMgr.doSequence(_loc2_);
   }
   function verucaRun()
   {
      this.conveyer1.setTargetSpeed(0);
      this.conveyer2.setTargetSpeed(0);
      this.conveyer1.getPlat().id = "hit";
      this.scene.panChar = this.veruca;
      var _loc2_ = this.scene.standClip;
      _loc2_._y = this.conveyer1.getPlat()._y;
      _loc2_._x = this.scene.sq4._x + 80;
      this.veruca.checkHits = true;
      this.veruca.clickClipTarget(_loc2_);
      this.veruca.reachedTargetFunction = mx.utils.Delegate.create(this,this.verucaOnConveyer);
   }
   function verucaOnConveyer()
   {
      delete this.veruca.reachedTargetFunction;
      this.hitMgr.addObjs(this.sqrlMgr.getSquirrels());
      this.cutScene = new CutScene(this.scene,this.sqrlMgr,this.depthMgr,this.panMgr,this.talkMgr,[this.conveyer1,this.conveyer2]);
      this.cutScene.doStart();
   }
   function onThrowNut(evt)
   {
      var _loc4_ = evt.nut;
      var _loc2_ = this.depthMgr.getBackDepth();
      var _loc3_ = this.scene.attachMovie("Nut","nut" + _loc2_,_loc2_);
      _loc3_.init(_loc4_,evt.scale);
      this.hitMgr.addObj(_loc3_);
   }
   function tryGetWalnut()
   {
      _root.takeClick._visible = true;
      this.scene.walnut.targetFunction = function()
      {
         delete this.targetFunction;
         _root.takeClick._visible = false;
      };
      this.char.clickClipTarget(this.scene.walnut);
   }
   function initWalnut()
   {
      var _loc3_ = this.scene.walnut;
      if(this.char.avatar.checkItem(703) || this.char.avatar.checkEvent("charlie_rescuedVeruca"))
      {
         _loc3_._visible = false;
      }
      else
      {
         _loc3_.onRollOver = _root.useArrow;
         _loc3_.item = 703;
         _loc3_.id = "hit";
         _loc3_.funcName = "itemHit";
         _loc3_.hit = _loc3_;
         _loc3_.onRelease = function()
         {
            _root.camera.scene.char.clickClipTarget(this);
         };
      }
   }
   function initChars()
   {
      this.char = this.scene.char;
      this.mrsalt = this.scene.char1;
      this.veruca = this.scene.char2;
      this.mrsalt.swapDepths(this.depthMgr.getMidDepth());
      this.veruca.swapDepths(this.depthMgr.getMidDepth());
      this.char.swapDepths(this.depthMgr.getMidDepth());
      this.mrsalt._xscale = -100;
      this.mrsalt.interaction = this.veruca.interaction = "none";
      if(this.npcsFell == true)
      {
         this.mrsalt._visible = this.veruca._visible = false;
         delete this.mrsalt.onEnterFrame;
         delete this.veruca.onEnterFrame;
      }
   }
}
