class game.entities.RobotLaser extends game.entities.Entity implements game.entities.IEntity
{
   var char;
   var electrocute;
   var hitPoint;
   var savedAvatarOEF;
   var savedCharOEF;
   var frameCount = 0;
   var actionFrame = 0;
   var actionNext = "neutral";
   var chasing = false;
   var l = 0;
   var hitPoints = 100;
   var malfunctioning = false;
   function RobotLaser($char)
   {
      super($char);
      delete this.char.onEnterFrame;
      delete this.char.avatar.onEnterFrame;
      this.char.onEnterFrame = null;
      this.char.avatar.onEnterFrame = null;
      this.char.avatar.head.facial.eye.gotoAndStop("basicLaser_nuetral");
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
      _root.trc("Init Laser Robot: " + this.char._name);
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
            this.char.avatar.head.facial.eye.gotoAndStop("basicLaser_nuetral");
            break;
         case "alert":
            _root.manualSay(this.char,"Bur beep beep!!\nIntruder!!!");
            this.char.avatar.head.facial.eye.gotoAndStop("basicLaser_alert");
            this.FaceChar();
            this.char.action("alerted");
            this.NextAction("aggressive",30);
            break;
         case "aggressive":
            this.FaceChar();
            this.char.avatar.head.facial.eye.gotoAndStop("basicLaser_Aim");
            this.NextAction("attacking",50);
            break;
         case "attacking":
            this.char.avatar.head.facial.eye.gotoAndStop("basicLaser_Attack");
            this.char.action("kickBack");
            this.FireLaser();
            this.NextAction("chase",30);
            break;
         case "chase":
            this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this,this.ChasePlayer);
            break;
         case "vengeful":
            this.char.avatar.head.facial.eye.gotoAndStop("basicLaser_Aim");
            this.NextAction("attacking",30);
            break;
         case "sleep":
            this.char.avatar.head.facial.eye.gotoAndStop("basicLaser_sleep");
            break;
         case "hurt":
            this.char.avatar.head.facial.eye.gotoAndStop("basicLaser_HitReact");
            this.NextAction("aggressive",30);
            break;
         case "die":
            this.Die();
      }
      this.eObject.state = $state;
   }
   function FireLaser()
   {
      var _loc3_;
      if(this.char.charState != "jump" && this.char.charState != "walk" && this.char.charState != "run" && this.char.charState != "duck")
      {
         _loc3_ = _root.camera.scene.attachMovie("LaserBlast",String("lBlast" + this.l),_root.camera.scene.getNextHighestDepth());
         this.hitPoint = _root.camera.scene.attachMovie("laserHit",String("lHit" + this.l),_root.camera.scene.getNextHighestDepth());
         this.hitPoint.hitType = "laser";
         _loc3_._y = this.char._y - 78;
         this.hitPoint._y = this.char._y - 78;
         if(this.FaceChar() == "right")
         {
            _loc3_._x = this.char._x - 36;
            this.hitPoint._x = this.char._x - 36;
            _loc3_._xscale *= -1;
            this.hitPoint._xscale *= -1;
         }
         else
         {
            _loc3_._x = this.char._x + 36;
            this.hitPoint._x = this.char._x + 36;
         }
         this.l++;
         if(this.hitPoint.hitTest(game.entities.EntityManager.player.char))
         {
            game.entities.EntityManager.player.Stun(this.hitPoint);
         }
      }
   }
   function Stun()
   {
      this.char.action("hitReact1");
      this.SetState("hurt");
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
   function ChasePlayer()
   {
      if(this.chasing != true && game.util.FromPlayer.Distance(this.char) > 500)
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
         this.BackOff();
      }
   }
   function BackOff()
   {
      if(this.FaceChar() == "right")
      {
         this.char.clickTarget(game.entities.EntityManager.player.char._x + (250 + random(50)),game.entities.EntityManager.player.char._y);
      }
      else
      {
         this.char.clickTarget(game.entities.EntityManager.player.char._x - (250 + random(50)),game.entities.EntityManager.player.char._y);
      }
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
   function NextAction($actionNext, $framesTillAction)
   {
      this.actionNext = $actionNext;
      this.actionFrame = this.frameCount + $framesTillAction;
   }
   function ScanForPlayer()
   {
      if(game.util.FromPlayer.Distance(this.char) <= 300)
      {
         game.entities.EntityManager.NewAggroEnemy(this);
         this.char.avatar.onEnterFrame = null;
         this.SetState("alert");
         game.entities.EntityManager.AggroAttack();
      }
   }
   function Action()
   {
      this.frameCount++;
      if(this.frameCount == this.actionFrame)
      {
         this.SetState(this.actionNext);
      }
      var _loc3_;
      if(_root.camera.scene.rBarriers != null)
      {
         _loc3_ = 0;
         while(_loc3_ < _root.camera.scene.rBarriers.length)
         {
            if(this.char.hitTest(_root.camera.scene.rBarriers[_loc3_]))
            {
               if(this.FaceChar() == "right")
               {
                  this.char.clickTarget(game.entities.EntityManager.player.char._x - (250 + random(50)),game.entities.EntityManager.player.char._y);
               }
               else
               {
                  this.char.clickTarget(game.entities.EntityManager.player.char._x + (250 + random(50)),game.entities.EntityManager.player.char._y);
               }
            }
            _loc3_ = _loc3_ + 1;
         }
      }
   }
   function WhoAmI()
   {
      _root.trc("I am a Robot Laser");
   }
   function TakeDamage($amount)
   {
      this.hitPoints -= $amount;
      if(this.hitPoints <= 0)
      {
         if(this.malfunctioning)
         {
            this.Die();
         }
         else
         {
            this.Malfunction();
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
      this.char.avatar.onEnterFrame = null;
      this.InitAction();
      this.NextAction("die",50);
   }
   function StickElec()
   {
      this.electrocute._x = this.char._x;
      this.electrocute._y = this.char._y - 30;
   }
   function Die()
   {
      this.char.charState = null;
      this.char.onEnterFrame = null;
      this.char.avatar.onEnterFrame = null;
      delete this.char.onEnterFrame;
      delete this.char.avatar.onEnterFrame;
      var _loc3_ = _root.camera.scene.attachMovie("ExplodeLaserRobot",String("explode" + random(9999)),_root.camera.scene.getNextHighestDepth());
      _loc3_._x = this.char._x;
      _loc3_._y = this.char._y - 65;
      this.char._visible = false;
      delete this.electrocute.onEnterFrame;
      this.electrocute.removeMovieClip();
      game.entities.EntityManager.RemoveEnemy(this);
   }
}
