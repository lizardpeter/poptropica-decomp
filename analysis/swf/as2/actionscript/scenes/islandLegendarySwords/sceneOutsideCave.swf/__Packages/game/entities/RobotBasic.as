class game.entities.RobotBasic extends game.entities.Entity implements game.entities.IEntity
{
   var actionCurrent;
   var char;
   var chargeSpeed;
   var electrocute;
   var facing;
   var hitPoint;
   var savedAvatarOEF;
   var savedCharOEF;
   var frameCount = 0;
   var actionFrame = 0;
   var actionNext = "neutral";
   var chasing = false;
   var chargeDistance = 0;
   var chargeMaxDistance = 350;
   var charging = false;
   var hitPoints = 100;
   var malfunctioning = false;
   var hitType = "charge";
   function RobotBasic($char)
   {
      super($char);
      delete this.char.onEnterFrame;
      delete this.char.avatar.onEnterFrame;
      this.char.onEnterFrame = null;
      this.char.avatar.onEnterFrame = null;
      this.char.avatar.head.facial.mouth.gotoAndStop("Mouth_nuetral");
      this.char.avatar.head.facial.eyes.gotoAndStop("Eyes_nuetral");
      this.char.avatar.stop();
      delete this.char.onRollOver;
      delete this.char.onPress;
      this.char._visible = false;
   }
   function Init()
   {
      this.char._visible = true;
      var _loc3_ = game.entities.EntityManager.player.GetChar();
      this.char.avatar.play();
      this.char.onEnterFrame = this.savedCharOEF;
      this.char.avatar.onEnterFrame = this.savedAvatarOEF;
      this.SetState("neutral");
      _root.trc("Init Basic Robot: " + this.char._name);
   }
   function Activate()
   {
      this.InitAggro();
   }
   function InitAggro()
   {
      this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this,this.ScanForPlayer);
   }
   function InitAction()
   {
      this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this,this.Action);
   }
   function SetState($state)
   {
      switch($state)
      {
         case "neutral":
            this.char.avatar.head.facial.mouth.gotoAndStop("Mouth_nuetral");
            this.char.avatar.head.facial.eyes.gotoAndStop("Eyes_nuetral");
            this.actionCurrent = "neutral";
            break;
         case "alert":
            this.char.avatar.head.facial.mouth.gotoAndStop("Mouth_alert");
            this.char.avatar.head.facial.eyes.gotoAndStop("Eyes_alert");
            _root.manualSay(this.char,"Bur beep beep!!\nIntruder!!!");
            this.actionCurrent = "alert";
            this.FaceChar();
            this.char.action("alerted");
            this.NextAction("aggressive",30);
            break;
         case "aggressive":
            this.charging = false;
            this.char.avatar.head.facial.mouth.gotoAndStop("Mouth_attackStance");
            this.char.avatar.head.facial.eyes.gotoAndStop("Eyes_attackStance");
            this.char.action("fightStanceStart");
            this.actionCurrent = "aggressive";
            this.FaceChar();
            this.NextAction("attacking",60);
            break;
         case "attacking":
            this.char.avatar.head.facial.mouth.gotoAndStop("Mouth_attack");
            this.char.avatar.head.facial.eyes.gotoAndStop("Eyes_attackStance");
            this.actionCurrent = "attacking";
            this.AttackPlayer();
            break;
         case "vengeful":
            this.charging = false;
            this.char.avatar.head.facial.mouth.gotoAndStop("Mouth_revengeAttackStance");
            this.char.avatar.head.facial.eyes.gotoAndStop("Eyes_attackStance");
            this.char.action("fightStanceStart");
            this.actionCurrent = "vengeful";
            this.FaceChar();
            this.NextAction("attacking",15);
            break;
         case "sleep":
            this.char.avatar.head.facial.mouth.gotoAndStop("Mouth_sleep");
            this.char.avatar.head.facial.eyes.gotoAndStop("Eyes_sleep");
            this.actionCurrent = "sleep";
            break;
         case "hurt":
            this.char.avatar.head.facial.mouth.gotoAndStop("Mouth_hitReaction");
            this.char.avatar.head.facial.eyes.gotoAndStop("Eyes_HitReaction");
            this.actionCurrent = "hurt";
            this.FaceChar();
            this.NextAction("vengeful",30);
            break;
         case "die":
            this.Die();
            break;
         case "die2":
            this.Die2();
      }
      this.eObject.state = $state;
   }
   function SpeakAnimation($turnOn)
   {
      if($turnOn == true)
      {
         this.char.avatar.head.facial.mouth.gotoAndStop("Mouth_talk");
      }
      else
      {
         this.char.avatar.head.facial.mouth.gotoAndStop("Mouth_nuetral");
      }
   }
   function NextAction($actionNext, $framesTillAction)
   {
      this.actionNext = $actionNext;
      this.actionFrame = this.frameCount + $framesTillAction;
   }
   function AttackPlayer()
   {
      this.char.action("attackRun");
      if(this.FaceChar() == "right")
      {
         this.chargeSpeed = -9;
         this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this,this.Charge);
      }
      else
      {
         this.chargeSpeed = 9;
         this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this,this.Charge);
      }
      this.hitPoint = _root.camera.scene.attachMovie("chargeHit",String("chargeHit" + random(9999)),_root.camera.scene.getNextHighestDepth());
      this.hitPoint._x = this.char._x;
      this.hitPoint._y = this.char._y;
      this.hitPoint.hitType = "charge";
   }
   function Charge()
   {
      this.charging = true;
      if(this.char.charState == "jump" && this.char.vSpeed == 0)
      {
         this.chargeDistance = 0;
         this.hitPoint.removeMovieClip();
         this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this,this.ChasePlayer);
      }
      else
      {
         this.hitPoint._x = this.char._x;
         this.hitPoint._y = this.char._y;
      }
      if(this.hitPoint.hitTest(game.entities.EntityManager.player.char))
      {
         game.entities.EntityManager.player.Stun(this.hitPoint);
         this.hitPoint.removeMovieClip();
         this.chasing = false;
         this.char.following = false;
         this.char.avatar.onEnterFrame = null;
         this.SetState("aggressive");
         this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this,this.Action);
      }
      this.char._x += this.chargeSpeed;
      this.chargeDistance += Math.abs(this.chargeSpeed);
      this.UpdateCoords(this.char);
      if(this.chargeDistance >= this.chargeMaxDistance)
      {
         this.hitPoint.removeMovieClip();
         this.chargeDistance = 0;
         this.charging = false;
         this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this,this.ChasePlayer);
      }
   }
   function ChasePlayer()
   {
      if(this.chasing != true && game.util.FromPlayer.Distance(this.char) > 400)
      {
         this.char.followPlayer(game.entities.EntityManager.player.char);
         this.chasing = true;
      }
      else if(Math.abs(this.char._y - game.entities.EntityManager.player.char._y) > 20)
      {
         this.char.followPlayer(game.entities.EntityManager.player.char);
         this.chasing = true;
      }
      else
      {
         this.chasing = false;
         this.char.following = false;
         this.char.avatar.onEnterFrame = null;
         this.SetState("aggressive");
         this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this,this.Action);
      }
   }
   function FaceChar()
   {
      var _loc2_ = this.char._x - game.entities.EntityManager.player.char._x;
      if(_loc2_ > 0)
      {
         this.char._xscale = this.char.charScale;
         this.facing = "right";
         this.CorrectLettering(this.facing);
         return "right";
      }
      this.char._xscale = - this.char.charScale;
      this.facing = "left";
      this.CorrectLettering(this.facing);
      return "left";
   }
   function CorrectLettering($direction)
   {
      switch(this.actionCurrent)
      {
         case "alert":
            if($direction == "right")
            {
               this.char.avatar.head.facial.mouth.alert.gotoAndStop(1);
            }
            else
            {
               this.char.avatar.head.facial.mouth.alert.gotoAndStop(2);
            }
            break;
         case "aggressive":
            this.char.Static = false;
            if($direction == "right")
            {
               this.char.avatar.head.facial.mouth.fite.gotoAndStop(1);
            }
            else
            {
               this.char.avatar.head.facial.mouth.fite.gotoAndStop(2);
            }
            break;
         case "vengeful":
            this.char.Static = false;
            if($direction == "right")
            {
               this.char.avatar.head.facial.mouth.grr.gotoAndStop(1);
            }
            else
            {
               this.char.avatar.head.facial.mouth.grr.gotoAndStop(2);
            }
            break;
         case "hurt":
            this.char.Static = true;
            if($direction == "right")
            {
               this.char.avatar.head.facial.mouth.ouch.gotoAndStop(1);
            }
            else
            {
               this.char.avatar.head.facial.mouth.ouch.gotoAndStop(2);
            }
         default:
            return;
      }
   }
   function Stun()
   {
      if(this.charging != true)
      {
         this.char.action("hitReact1");
         this.SetState("hurt");
      }
      this.Hit();
   }
   function KnockBack()
   {
      this.char.action("hitReact2");
      this.SetState("hurt");
      this.Hit();
      this.char.jumping = true;
      this.char.charState = "jump";
      this.char.hurting = true;
      this.char.ground = _root.camera.scene.baseGround;
      if(this.FaceChar() == "right")
      {
         this.char.speed = 10;
         this.char.vSpeed = -6;
      }
      else
      {
         this.char.speed = -10;
         this.char.vSpeed = -6;
      }
      this.char.Static = true;
      this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this,this.Recover);
   }
   function SuperKnockBack()
   {
      this.char.action("hitReact2");
      this.SetState("hurt");
      this.Hit();
      this.char.jumping = true;
      this.char.charState = "jump";
      this.char.hurting = true;
      this.char.ground = _root.camera.scene.baseGround;
      if(this.FaceChar() == "right")
      {
         this.char.speed = 70;
         this.char.vSpeed = -7;
      }
      else
      {
         this.char.speed = -70;
         this.char.vSpeed = -7;
      }
      this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this,this.Recover);
   }
   function KnockUp()
   {
      this.char.action("hitReact2");
      this.SetState("hurt");
      this.Hit();
      this.char.vSpeed = -30;
   }
   function UpdateCoords($char)
   {
      $char.targetX = $char._x;
      $char.targetY = $char._y;
      $char.Static = true;
   }
   function Recover()
   {
      this.UpdateCoords(this.char);
      if(this.char.hurting == false)
      {
         this.char.speed = 0;
         this.char.avatar.onEnterFrame = null;
         this.InitAction();
      }
   }
   function ScanForPlayer()
   {
      if(game.util.FromPlayer.Distance(this.char) <= 300)
      {
         game.entities.EntityManager.NewAggroEnemy(this);
         this.char.avatar.onEnterFrame = null;
         game.entities.EntityManager.AggroAttack();
      }
   }
   function Action()
   {
      this.frameCount++;
      if(this.frameCount == this.actionFrame)
      {
         this.char.maxSpeed = this.char.walkMaxSpeed;
         this.SetState(this.actionNext);
      }
   }
   function WhoAmI()
   {
      _root.trc("I am a Robot Basic");
   }
   function TakeDamage($amount)
   {
      this.hitPoints -= $amount;
      if(this.hitPoints <= 0)
      {
         if(this.malfunctioning)
         {
            this.Die2();
         }
         else
         {
            this.Malfunction2();
         }
      }
   }
   function Malfunction()
   {
      this.char.action("bodyShock");
      this.char.Static = true;
      this.malfunctioning = true;
      this.electrocute = _root.camera.scene.attachMovie("Electrocute",String("elec" + random(9999)),_root.camera.scene.getNextHighestDepth());
      this.electrocute.blendMode = "overlay";
      this.electrocute._x = this.char._x;
      this.electrocute._y = this.char._y - 30;
      this.electrocute.onEnterFrame = mx.utils.Delegate.create(this,this.StickElec);
      this.char.avatar.onEnterFrame = this.savedAvatarOEF;
      this.InitAction();
      this.NextAction("die",50);
   }
   function Malfunction2()
   {
      this.char.charState = null;
      this.char.avatar.loadPart("overshirt","LSword_robot4",undefined,true);
      this.char.avatar.loadPart("facial","LSword_robot4",mx.utils.Delegate.create(this,this.malfunction2Ready),true);
      this.malfunctioning = true;
      this.char.Static = true;
      this.char.avatar.body.skinShape._alpha = 0;
      this.char.avatar.head.headSkin._alpha = 0;
   }
   function malfunction2Ready()
   {
      this.char.action("bodyShock");
      this.electrocute = _root.camera.scene.attachMovie("Electrocute",String("elec" + random(9999)),_root.camera.scene.getNextHighestDepth());
      this.electrocute.blendMode = "overlay";
      this.electrocute._x = this.char._x;
      this.electrocute._y = this.char._y - 30;
      this.electrocute.onEnterFrame = mx.utils.Delegate.create(this,this.StickElec);
      this.char.avatar.onEnterFrame = this.savedAvatarOEF;
      this.InitAction();
      this.NextAction("die2",50);
      this.char.avatar.head.eyes.gotoAndStop(1);
      this.char.avatar.head.facial.mouth.gotoAndStop("Mouth_hitReaction");
      this.char.avatar.body.skinShape._alpha = 0;
      this.char.avatar.head.headSkin._alpha = 0;
   }
   function StickElec()
   {
      this.electrocute._x = this.char._x;
      this.electrocute._y = this.char._y - 30;
   }
   function Die()
   {
      this.char.onEnterFrame = null;
      this.char.avatar.onEnterFrame = null;
      delete this.char.onEnterFrame;
      delete this.char.avatar.onEnterFrame;
      this.actionCurrent = "neutral";
      var _loc3_ = _root.camera.scene.attachMovie("ExplodeBasicRobot",String("explode" + random(9999)),_root.camera.scene.getNextHighestDepth());
      _loc3_._x = this.char._x;
      _loc3_._y = this.char._y - 65;
      this.char._visible = false;
      delete this.electrocute.onEnterFrame;
      this.electrocute.removeMovieClip();
      game.entities.EntityManager.RemoveEnemy(this);
   }
   function Die2()
   {
      this.char.onEnterFrame = null;
      this.char.avatar.onEnterFrame = null;
      delete this.char.onEnterFrame;
      delete this.char.avatar.onEnterFrame;
      this.actionCurrent = "neutral";
      var _loc3_ = _root.camera.scene.attachMovie("DestroyBasicRobot",String("destroy" + random(9999)),_root.camera.scene.getNextHighestDepth());
      _loc3_._x = this.char._x;
      _loc3_._y = this.char._y;
      this.char._visible = false;
      this.electrocute.removeMovieClip();
      game.entities.EntityManager.RemoveEnemy(this);
   }
}
