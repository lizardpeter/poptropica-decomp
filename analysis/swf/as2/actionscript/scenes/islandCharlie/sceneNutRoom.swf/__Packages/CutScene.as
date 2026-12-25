class CutScene
{
   var char;
   var conveyers;
   var curPlayer;
   var curSqrl;
   var depthMgr;
   var mrsalt;
   var nutMeter;
   var panMgr;
   var phase;
   var scene;
   var sqrlMgr;
   var sqrls;
   var subphase;
   var talkMgr;
   var timer;
   var trashExit;
   var veruca;
   function CutScene(sc, sMgr, dMgr, pMgr, tMgr, conveys)
   {
      this.scene = sc;
      this.char = sc.char;
      this.veruca = sc.char2;
      this.mrsalt = sc.char1;
      this.nutMeter = sc.nutMeter;
      this.trashExit = sc.trashExit;
      this.depthMgr = dMgr;
      this.panMgr = pMgr;
      this.talkMgr = tMgr;
      this.conveyers = conveys;
      this.sqrls = sMgr.getSquirrels();
      this.sqrlMgr = sMgr;
      sMgr.addEventListener("squirrelsDone",mx.utils.Delegate.create(this,this.mainSequence));
      this.trashExit.addEventListener("onPlayerFall",mx.utils.Delegate.create(this,this.onPlayerFall));
   }
   function doStart()
   {
      this.timer = new WaitTimer(this.scene,this);
      this.phase = 1;
      var _loc3_;
      var _loc2_ = this.sqrls.length - 1;
      while(_loc2_ >= 0)
      {
         this.sqrls[_loc2_].swapDepths(this.depthMgr.getBackDepth());
         _loc2_ = _loc2_ - 1;
      }
      this.sqrlMgr.addListeners("onStateDone",mx.utils.Delegate.create(this,this.leapDone));
      this.sqrlMgr.setStateCount(5);
      this.sqrlMgr.doSequence(0,[[Squirrel.WAIT,20 * Math.random()],[Squirrel.LEAP]]);
      this.sqrlMgr.doSequence(1,[[Squirrel.WAIT,20 * Math.random()],[Squirrel.LEAP],[Squirrel.WAIT,20 * Math.random()],[Squirrel.RUN,this.veruca._x + 400,this.veruca._y]]);
      this.sqrlMgr.doSequence(2,[[Squirrel.WAIT,20 * Math.random()],[Squirrel.LEAP],[Squirrel.RUN,this.veruca._x + 200,this.veruca._y]]);
      this.sqrlMgr.doSequence(3,[[Squirrel.WAIT,20 * Math.random()],[Squirrel.LEAP],[Squirrel.CHASE,this.veruca]]);
      this.sqrlMgr.doSequence(4,[[Squirrel.WAIT,20 * Math.random()],[Squirrel.LEAP],[Squirrel.CHASE,this.veruca]]);
      this.sqrlMgr.doSequence(5,[[Squirrel.WAIT,20 * Math.random()],[Squirrel.LEAP],[Squirrel.RUN,this.veruca._x - 200,this.veruca._y]]);
      this.phase++;
   }
   function leapDone(evt)
   {
      if(evt.state != Squirrel.LEAP)
      {
         return undefined;
      }
      var _loc3_ = evt.target;
      if(this.veruca._x < _loc3_._x)
      {
         _loc3_.setFacing(-1);
      }
      else
      {
         _loc3_.setFacing(1);
      }
      _loc3_.removeEventListener("onStateDone",arguments.caller);
   }
   function mainSequence(evt)
   {
      if(this.phase == 1)
      {
         this.sqrlMgr.setStateCount(5);
         this.sqrls[4].chaseTarget(this.veruca);
         this.sqrls[3].chaseTarget(this.veruca);
         this.sqrls[5].runTo(this.veruca._x - 200,this.veruca._y);
         this.sqrls[2].runTo(this.veruca._x + 200,this.veruca._y);
         this.sqrls[1].runTo(this.veruca._x + 300,this.veruca._y);
      }
      else if(this.phase == 2)
      {
         this.pushTrash(this.veruca,this.sqrls[3]);
      }
      else if(this.phase == 3)
      {
         this.sqrls[3].swapDepths(this.mrsalt);
         this.talkMgr.doSingle({char:this.mrsalt,phrase:"Good gracious me! What a lot of\ngarbage there\'s going to be\ndown there today!",pan:true});
         this.talkMgr.onTalkDone = mx.utils.Delegate.create(this,this.mainSequence);
         this.curSqrl.runTo(1640,this.curSqrl._y);
      }
      else if(this.phase == 4)
      {
         delete this.talkMgr.onTalkDone;
         this.pushTrash(this.mrsalt,this.sqrls[2]);
      }
      else if(this.phase == 5)
      {
         this.panMgr.waitPan(this.char,0,mx.utils.Delegate.create(this,this.mainSequence));
      }
      else if(this.phase == 6)
      {
         this.sqrls[2].runTo(1400,this.char._y);
         this.sqrlMgr.setStateCount(3);
         this.sqrlMgr.doSequence(1,[[Squirrel.CHASE,this.char]]);
         this.sqrlMgr.doSequence(4,[[Squirrel.RUN,this.char._x + 150,this.char._y]]);
         this.sqrlMgr.doSequence(5,[[Squirrel.RUN,this.char._x - 150,this.char._y]]);
      }
      else if(this.phase == 7)
      {
         this.sqrls[1].faceTarget(this.char);
         this.sqrls[4].faceTarget(this.char);
         this.sqrls[5].faceTarget(this.char);
         this.subphase = 1;
         this.curPlayer = this.char;
         this.talkMgr.onTalkDone = mx.utils.Delegate.create(this,this.playerRun);
         this.talkMgr.doSingle({char:this.char,phrase:"All right, all right.",pan:true});
      }
      this.phase++;
   }
   function pushTrash(player, sqrl)
   {
      sqrl.swapDepths(this.depthMgr.getHighDepth());
      this.subphase = 1;
      this.curPlayer = player;
      this.curSqrl = sqrl;
      this.curPlayer.hurting = true;
      this.curPlayer.npc = false;
      this.curPlayer.avatar.gotoAndPlay("dizzy");
      this.curSqrl.addEventListener("onStateDone",mx.utils.Delegate.create(this,this.pushSequence));
      this.curSqrl.jumpTarget(player);
   }
   function pushSequence(evt)
   {
      if(this.subphase == 1)
      {
         this.subphase++;
      }
      else if(this.subphase == 2)
      {
         this.subphase++;
         this.curSqrl.pushTarget(this.curPlayer,424,this.curPlayer._y);
      }
      else if(this.subphase == 3)
      {
         this.subphase++;
         if(this.curPlayer == this.veruca)
         {
            this.timer.doWait(50,this.pushSequence);
            this.nutMeter.showBad();
         }
         else
         {
            this.pushSequence();
         }
         this.curSqrl.removeEventListener("onStateDone",arguments.caller);
      }
      else if(this.subphase == 4)
      {
         this.subphase++;
         this.timer.doWait(16,this.pushSequence);
         this.curSqrl.pushTarget(this.curPlayer,360,this.curPlayer._y);
      }
      else if(this.subphase == 5)
      {
         this.subphase++;
         this.curPlayer.vSpeed = -12;
         this.curPlayer.speed -= 10;
         this.curPlayer.jumping = true;
         this.curPlayer.hurting = true;
         this.curSqrl.setState(Squirrel.PUSH_OFF);
         this.scene.onEnterFrame = mx.utils.Delegate.create(this,this.pushSequence);
      }
      else if(this.subphase == 6)
      {
         if(this.trashExit.checkObj(this.curPlayer) == true)
         {
            delete this.scene.onEnterFrame;
         }
      }
   }
   function playerRun()
   {
      var _loc2_;
      if(this.subphase == 1)
      {
         _loc2_ = this.scene.standClip;
         _loc2_._x = 420;
         _loc2_._x = this.conveyers[1].getPlat()._y;
         _loc2_.targetFunction = mx.utils.Delegate.create(this,this.playerRun);
         this.char.clickClipTarget(_loc2_);
      }
      else if(this.subphase == 2)
      {
         this.nutMeter.showGood();
         this.scene.onEnterFrame = this.scene.standClip.targetFunction;
         delete this.scene.standClip.targetFunction;
         this.char.clickTarget(this.trashExit._x,this.trashExit._y - 200);
         this.scene.useTargetControl = true;
      }
      else if(this.trashExit.checkObj(this.char) == true)
      {
         delete this.scene.onEnterFrame;
      }
      this.subphase++;
   }
   function onPlayerFall(evt)
   {
      this.curPlayer._visible = false;
      delete this.curPlayer.onEnterFrame;
      if(this.curPlayer == this.char)
      {
         this.char.avatar.completeEvent("charlie_fellTrash");
         this.char.loadScene("TrashRoom",191,-18);
      }
      else
      {
         this.mainSequence();
      }
   }
}
