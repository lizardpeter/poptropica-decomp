class game.entities.MiniBossMissile extends game.entities.Entity implements game.entities.IEntity
{
   var frameCount = 0;
   var actionFrame = 0;
   var actionNext = "neutral";
   var state = "nuetral";
   var stopChasing = false;
   var hitPoints = 500;
   var malfunctioning = false;
   static var dying = false;
   static var attacking = false;
   static var hurting = false;
   function MiniBossMissile($char)
   {
      super($char);
      game.entities.MiniBossMissile.schar = $char;
      game.entities.MiniBossMissile.__instance = this;
      this.char.onEnterFrame = null;
      this.char.avatar.onEnterFrame = null;
      delete this.char.onEnterFrame;
      delete this.char.avatar.onEnterFrame;
      delete this.char.onRollOver;
      delete this.char.onPress;
   }
   function Init()
   {
      var _loc2_ = game.entities.EntityManager.player.GetChar();
      this.char.onEnterFrame = this.savedCharOEF;
      this.char.avatar.onEnterFrame = this.savedAvatarOEF;
      this.SetState("neutral");
   }
   static function ActivateStatic()
   {
      game.entities.MiniBossMissile.__instance.InitAggro();
   }
   function Activate()
   {
   }
   function InitAggro()
   {
      this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this, this.ScanForPlayer);
   }
   function InitAction()
   {
      this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this, this.Action);
   }
   function SetState($state)
   {
      this.state = $state;
      switch($state)
      {
         case "neutral":
            this.char.avatar.gotoAndPlay("stand");
            break;
         case "alert":
            this.Growl();
            this.NextAction("attacking", 50);
            break;
         case "aggressive":
            this.Growl();
            this.NextAction("attacking", 30);
            break;
         case "attacking":
            this.char.avatar.gotoAndPlay("attackLaunch");
            this.NextAction("chase", 90);
            break;
         case "chase":
            this.stopChasing = false;
            this.char.avatar.gotoAndPlay("rolling");
            this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this, this.ChasePlayer);
            break;
         case "vengeful":
            game.entities.MiniBossMissile.hurting = false;
            this.Growl();
            this.NextAction("attacking", 30);
            break;
         case "hurt":
            game.entities.MiniBossMissile.hurting = true;
            this.NextAction("vengeful", 30);
            break;
         case "die":
            this.Die();
            break;
      }
      this.eObject.state = $state;
   }
   function Growl()
   {
      function DelayHit()
      {
         c++;
         if(c >= hitDelay)
         {
            this.Strike();
         }
      }
      var hitDelay = 9;
      var c = 0;
      this.char.avatar.gotoAndPlay("growl");
      this.hitPoint = _root.camera.scene.attachMovie("growlHit", String("chargeHit" + random(9999)), _root.camera.scene.getNextHighestDepth());
      this.hitPoint._x = this.char._x;
      this.hitPoint._y = this.char._y;
      if(this.FaceChar() == "right")
      {
         this.hitPoint._xscale = -100;
      }
      this.hitPoint.hitType = "growl";
      this.char.onEnterFrame = mx.utils.Delegate.create(this, DelayHit);
   }
   function Strike()
   {
      delete this.char.onEnterFrame;
      if(this.hitPoint.hitTest(game.entities.EntityManager.player.char))
      {
         game.entities.EntityManager.player.Stun(this.hitPoint);
      }
   }
   static function HitFromRocket()
   {
      game.entities.MiniBossMissile.__instance.Hit();
      game.entities.MiniBossMissile.__instance.TakeDamage(15);
      game.entities.MiniBossMissile.__instance.SetState("hurt");
   }
   function Stun()
   {
      if(game.entities.MiniBossMissile.attacking != true && game.entities.MiniBossMissile.dying != true)
      {
         if(this.DirFromChar() == "right" && this.char._xscale == -100)
         {
            this.char.avatar.gotoAndPlay("hitReactSmall");
         }
         else if(this.DirFromChar() == "left" && this.char._xscale == 100)
         {
            this.char.avatar.gotoAndPlay("hitReactSmall");
         }
         else
         {
            this.char.avatar.gotoAndPlay("hitReactSmall_Back");
         }
         if(game.entities.MiniBossMissile.hurting != true)
         {
            this.SetState("hurt");
         }
      }
      this.Hit();
   }
   function KnockBack()
   {
      if(game.entities.MiniBossMissile.attacking != true && game.entities.MiniBossMissile.dying != true)
      {
         if(this.DirFromChar() == "right" && this.char._xscale == -100)
         {
            this.char.avatar.gotoAndPlay("hitReactSmall");
         }
         else if(this.DirFromChar() == "left" && this.char._xscale == 100)
         {
            this.char.avatar.gotoAndPlay("hitReactSmall");
         }
         else
         {
            this.char.avatar.gotoAndPlay("hitReactSmall_Back");
         }
         if(game.entities.MiniBossMissile.hurting != true)
         {
            this.SetState("hurt");
         }
      }
      this.Hit();
   }
   function SuperKnockBack()
   {
      if(game.entities.MiniBossMissile.attacking != true && game.entities.MiniBossMissile.dying != true)
      {
         if(this.DirFromChar() == "right" && this.char._xscale == -100)
         {
            this.char.avatar.gotoAndPlay("hitReactSmall");
         }
         else if(this.DirFromChar() == "left" && this.char._xscale == 100)
         {
            this.char.avatar.gotoAndPlay("hitReactSmall");
         }
         else
         {
            this.char.avatar.gotoAndPlay("hitReactSmall_Back");
         }
         if(game.entities.MiniBossMissile.hurting != true)
         {
            this.SetState("hurt");
         }
      }
      this.Hit();
   }
   function KnockUp()
   {
      if(game.entities.MiniBossMissile.attacking != true && game.entities.MiniBossMissile.dying != true)
      {
         if(this.DirFromChar() == "right" && this.char._xscale == -100)
         {
            this.char.avatar.gotoAndPlay("hitReactSmall");
         }
         else if(this.DirFromChar() == "left" && this.char._xscale == 100)
         {
            this.char.avatar.gotoAndPlay("hitReactSmall");
         }
         else
         {
            this.char.avatar.gotoAndPlay("hitReactSmall_Back");
         }
         if(game.entities.MiniBossMissile.hurting != true)
         {
            this.SetState("hurt");
         }
      }
      this.Hit();
   }
   function Hit() /*: 3 */
   {
      com.greensock.TweenLite.to(this.char, 0, {tint: 16777215});
      com.greensock.TweenLite.to(this.char, 0.2, {tint: null});
   }
   function ChasePlayer()
   {
      if(this.stopChasing != true)
      {
         if(game.util.FromPlayer.Distance(this.char) > 200)
         {
            if(this.FaceChar() == "left")
            {
               if(this.stopChasing != true)
               {
                  this.char._x += 5;
               }
            }
            else if(this.stopChasing != true)
            {
               this.char._x -= 5;
            }
         }
         else
         {
            this.stopChasing = true;
         }
      }
      else
      {
         this.SetState("aggressive");
         this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this, this.Action);
      }
   }
   function FaceChar()
   {
      var _loc2_ = this.char._x - game.entities.EntityManager.player.char._x;
      if(_loc2_ > 0)
      {
         this.char._xscale = -100;
         return "right";
      }
      else
      {
         this.char._xscale = 100;
         return "left";
      }
   }
   function DirFromChar()
   {
      var _loc2_ = this.char._x - game.entities.EntityManager.player.char._x;
      if(_loc2_ > 0)
      {
         return "right";
      }
      else
      {
         return "left";
      }
   }
   function BackOff()
   {
      if(this.FaceChar() == "right")
      {
         this.char.clickTarget(game.entities.EntityManager.player.char._x + (350 + random(50)), game.entities.EntityManager.player.char._y);
      }
      else
      {
         this.char.clickTarget(game.entities.EntityManager.player.char._x - (350 + random(50)), game.entities.EntityManager.player.char._y);
      }
   }
   function Recover()
   {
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
      if(game.util.FromPlayer.Distance(this.char) <= 10000)
      {
         game.entities.EntityManager.NewAggroEnemy(this);
         this.char.avatar.onEnterFrame = null;
         this.SetState("alert");
         game.entities.EntityManager.AggroAttack();
         game.gui.BossHealth.SetHealth(this.hitPoints);
         game.gui.BossHealth.ShowMC();
      }
   }
   function Action()
   {
      this.frameCount++;
      if(this.frameCount == this.actionFrame)
      {
         this.SetState(this.actionNext);
      }
   }
   function WhoAmI()
   {
      _root.trc("I am a MiniBoss Missile");
   }
   function TakeDamage($amount)
   {
      this.hitPoints -= $amount;
      game.gui.BossHealth.UpdateHealth(this.hitPoints);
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
      game.entities.MiniBossMissile.dying = true;
      this.char.avatar.gotoAndPlay("bodyShock");
      this.malfunctioning = true;
      this.electrocute = _root.camera.scene.attachMovie("Electrocute2", String("elec" + random(9999)), _root.camera.scene.getNextHighestDepth());
      this.electrocute.blendMode = "overlay";
      this.electrocute._x = this.char._x;
      this.electrocute._y = this.char._y - 30;
      this.electrocute._xscale = 200;
      this.electrocute._yscale = 150;
      this.electrocute.onEnterFrame = mx.utils.Delegate.create(this, this.StickElec);
      this.char.avatar.onEnterFrame = null;
      this.actionNext = null;
      this.state = null;
      this.InitAction();
      this.NextAction("die", 50);
   }
   function StickElec()
   {
      this.electrocute._x = this.char._x;
      this.electrocute._y = this.char._y - 30;
   }
   function Die()
   {
      this.char.charState = null;
      delete this.char.avatar.onEnterFrame;
      delete this.char.onEnterFrame;
      this.char.avatar.gotoAndPlay("death");
      _root.camera.scene.char.avatar.completeEvent("LSCliffsBoss");
      _root.camera.scene.char.avatar.FunBrain_so.data["LS_PlayerHealth_SAVE" + _root.camera.scene.roomName] = game.gui.PlayerHUD.lastHealth;
      _root.camera.scene.char.avatar.FunBrain_so.data["LS_CrystalNum_SAVE" + _root.camera.scene.roomName] = game.gui.PlayerHUD.playerHUD.crystals.crystalCount;
      delete this.electrocute.removeMovieClip();
      this.electrocute.removeMovieClip();
      game.entities.EntityManager.ActivateGroup(_root.camera.scene.enemiesS2);
      game.entities.EntityManager.RemoveEnemy(this);
   }
}
