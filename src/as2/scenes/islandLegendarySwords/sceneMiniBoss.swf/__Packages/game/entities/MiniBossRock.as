class game.entities.MiniBossRock extends game.entities.Entity implements game.entities.IEntity
{
   var frameCount = 0;
   var actionFrame = 0;
   var actionNext = "neutral";
   var state = "nuetral";
   var stopChasing = false;
   var hitPoints = 1000;
   var malfunctioning = false;
   var intro = true;
   static var dying = false;
   static var attacking = false;
   static var haveRock = false;
   static var angry = false;
   static var rageNum = 0;
   static var buildRage = true;
   static var superThrow = false;
   static var moving = false;
   static var startMove = false;
   static var hurting = false;
   static var dieFCount = 0;
   function MiniBossRock($char)
   {
      super($char);
      game.entities.MiniBossRock.schar = $char;
      game.entities.MiniBossRock.__instance = this;
      game.entities.MiniBossRock.origX = this.char._x;
   }
   function Init()
   {
      var _loc2_ = game.entities.EntityManager.player.GetChar();
      delete this.char.onRollOver;
      delete this.char.onPress;
      this.SetState("intro");
      this.InitAction();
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
         case "intro":
            _root.camera.scene.FocusCamera(this.char);
            this.char.avatar.gotoAndPlay("idleStance_withoutBoulder");
            this.NextAction("proud", 30);
            game.gui.BossHealth.SetHealth(this.hitPoints);
            game.gui.BossHealth.ShowMC();
            break;
         case "neutral":
            game.entities.MiniBossRock.buildRage = true;
            if(this.intro == true)
            {
               _root.camera.scene.ResetCamera();
               this.intro = false;
            }
            this.char.avatar.gotoAndPlay("idleStance_withoutBoulder");
            this.NextAction("pickUpRock", 30);
            break;
         case "moveBack":
            if(game.entities.MiniBossRock.startMove == false)
            {
               game.entities.MiniBossRock.startMove = true;
               this.char.onEnterFrame = mx.utils.Delegate.create(this, this.MoveBack);
            }
            this.char.avatar.gotoAndPlay("rollForward_noBoulder");
            break;
         case "pickUpRock":
            this.char.avatar.gotoAndPlay("pick_up_boulder");
            if(random(2) == 0)
            {
               this.NextAction("throwRock", 60);
            }
            else
            {
               this.NextAction("chainThrow", 60);
            }
            break;
         case "pickUpRock2":
            this.char.avatar.gotoAndPlay("pick_up_boulder");
            this.NextAction("throwRock", 60);
            break;
         case "proud":
            this.char.avatar.gotoAndPlay("flexing");
            this.NextAction("pickUpRock2", 60);
            break;
         case "showMembership":
            _root.popup("LegendarySwords/ls_tbc.swf", true, false, true);
            break;
         case "throwRock":
            this.FaceChar();
            this.char.avatar.gotoAndPlay("throw_boulder");
            this.NextAction("neutral", 60);
            break;
         case "chainThrow":
            this.FaceChar();
            this.char.avatar.gotoAndPlay("throw_boulder_fast");
            this.NextAction("neutral", 90);
            break;
         case "superThrow":
            game.entities.MiniBossRock.superThrow = true;
            this.char.avatar.gotoAndPlay("throw_boulder_SuperFast");
            this.NextAction("exhaust", 90);
            this.char.onEnterFrame = mx.utils.Delegate.create(this, this.ThrowBack);
            break;
         case "chase":
            _root.camera.scene.ResetCamera();
            this.stopChasing = false;
            this.char.avatar.gotoAndPlay("rolling");
            this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this, this.ChasePlayer);
            break;
         case "vengeful":
            game.entities.MiniBossRock.buildRage = false;
            game.entities.MiniBossRock.rageNum = 0;
            game.entities.MiniBossRock.angry = true;
            this.char.avatar.gotoAndPlay("angry_tantrum");
            game.entities.MiniBossRock.hurting = false;
            this.NextAction("superThrow", 30);
            break;
         case "exhaust":
            game.entities.MiniBossRock.moving = true;
            game.entities.MiniBossRock.superThrow = false;
            game.entities.MiniBossRock.angry = false;
            _root.trc("exhausted!");
            this.char.avatar.stop();
            this.char.avatar.gotoAndPlay("exhausted");
            this.NextAction("moveBack", 90);
            break;
         case "hurt":
            game.entities.MiniBossRock.hurting = true;
            this.NextAction("vengeful", 30);
            break;
         case "shrugg":
            _root.trc("moving:" + game.entities.MiniBossRock.moving);
            if(game.entities.MiniBossRock.haveRock == false && game.entities.MiniBossRock.moving == false)
            {
               this.NextAction("pickUpRock", 30);
            }
            else if(game.entities.MiniBossRock.haveRock == true && game.entities.MiniBossRock.moving == false)
            {
               if(random(2) == 0)
               {
                  this.NextAction("throwRock", 30);
               }
               else
               {
                  this.NextAction("chainThrow", 30);
               }
            }
            if(game.entities.MiniBossRock.moving == true)
            {
               this.NextAction("moveBack", 30);
            }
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
      game.entities.MiniBossRock.__instance.Hit();
      game.entities.MiniBossRock.__instance.TakeDamage(15);
      game.entities.MiniBossRock.__instance.SetState("hurt");
   }
   function Stun()
   {
      if(game.entities.MiniBossRock.attacking != true && game.entities.MiniBossRock.angry != true && game.entities.MiniBossRock.dying != true)
      {
         if(game.entities.MiniBossRock.dying != true)
         {
            if(game.entities.MiniBossRock.rageNum < 10)
            {
               if(game.entities.MiniBossRock.buildRage == true)
               {
                  game.entities.MiniBossRock.rageNum++;
               }
            }
            else
            {
               this.SetState("vengeful");
            }
         }
      }
      this.Hit();
   }
   function KnockBack()
   {
      if(game.entities.MiniBossRock.attacking != true && game.entities.MiniBossRock.angry != true && game.entities.MiniBossRock.dying != true)
      {
         if(game.entities.MiniBossRock.haveRock == true)
         {
            this.char.avatar.gotoAndPlay("hitReaction_withBoulder");
            if(game.entities.MiniBossRock.hurting != true)
            {
               this.SetState("hurt");
            }
         }
         else
         {
            this.char.avatar.gotoAndPlay("hitReaction_withoutBoulder");
            this.SetState("shrugg");
         }
      }
      this.Hit();
   }
   function SuperKnockBack()
   {
      if(game.entities.MiniBossRock.attacking != true && game.entities.MiniBossRock.angry != true && game.entities.MiniBossRock.dying != true)
      {
         if(game.entities.MiniBossRock.haveRock == true)
         {
            this.char.avatar.gotoAndPlay("hitReaction_withBoulder");
            if(game.entities.MiniBossRock.hurting != true)
            {
               this.SetState("hurt");
            }
         }
         else
         {
            this.char.avatar.gotoAndPlay("hitReaction_withoutBoulder");
            this.SetState("shrugg");
         }
      }
      this.Hit();
   }
   function KnockUp()
   {
      if(game.entities.MiniBossRock.attacking != true && game.entities.MiniBossRock.angry != true && game.entities.MiniBossRock.dying != true)
      {
         if(game.entities.MiniBossRock.rageNum < 10)
         {
            if(game.entities.MiniBossRock.buildRage == true)
            {
               game.entities.MiniBossRock.rageNum++;
            }
         }
         else
         {
            this.SetState("vengeful");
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
   function ThrowBack()
   {
      if(game.entities.MiniBossRock.superThrow == true)
      {
         if(this.FaceChar() == "left")
         {
            this.char._x -= 2;
         }
         else
         {
            this.char._x += 2;
         }
      }
      else
      {
         this.char.onEnterFrame = null;
         delete this.char.onEnterFrame;
      }
   }
   function MoveBack()
   {
      if(this.char._x < game.entities.MiniBossRock.origX)
      {
         this.char._x += 3;
      }
      else
      {
         this.char._x -= 3;
      }
      if(Math.abs(this.char._x - game.entities.MiniBossRock.origX) < 3)
      {
         this.char.onEnterFrame = null;
         delete this.char.onEnterFrame;
         game.entities.MiniBossRock.moving = false;
         game.entities.MiniBossRock.startMove = false;
         this.SetState("neutral");
      }
   }
   function FaceChar()
   {
      var _loc2_ = this.char._x - game.entities.EntityManager.player.char._x;
      if(_loc2_ > 0)
      {
         this.char._xscale = 100;
         return "right";
      }
      else
      {
         this.char._xscale = -100;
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
      _root.trc("NextAction:" + $actionNext);
      this.actionNext = $actionNext;
      this.actionFrame = this.frameCount + $framesTillAction;
   }
   function ScanForPlayer()
   {
      if(game.util.FromPlayer.Distance(this.char) <= 200)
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
      game.entities.MiniBossRock.dying = true;
      this.char.avatar.gotoAndPlay("bodyShock_withoutBoulder");
      this.malfunctioning = true;
      this.electrocute = _root.camera.scene.attachMovie("Electrocute2", String("elec" + random(9999)), _root.camera.scene.getNextHighestDepth());
      this.electrocute.blendMode = "overlay";
      this.electrocute._x = this.char._x;
      this.electrocute._y = this.char._y - 30;
      this.electrocute._xscale = 150;
      this.electrocute._yscale = 250;
      this.electrocute.onEnterFrame = mx.utils.Delegate.create(this, this.StickElec);
      this.char.avatar.onEnterFrame = null;
      this.char.onEnterFrame = mx.utils.Delegate.create(this, this.EnsureDie);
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
   function EnsureDie()
   {
      game.entities.MiniBossRock.dieFCount++;
      if(game.entities.MiniBossRock.dieFCount >= 90)
      {
         this.Die();
      }
   }
   function Die()
   {
      this.char.charState = null;
      delete this.char.avatar.onEnterFrame;
      delete this.char.onEnterFrame;
      this.char.avatar.onEnterFrame = null;
      this.char.onEnterFrame = null;
      this.char.avatar.gotoAndPlay("Death_withoutBoulder");
      delete this.electrocute.onEnterFrame;
      this.electrocute.removeMovieClip();
      game.entities.EntityManager.RemoveEnemy(this);
   }
}
