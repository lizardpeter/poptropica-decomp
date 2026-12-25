class game.entities.MiniBossLaser extends game.entities.Entity implements game.entities.IEntity
{
   var frameCount = 0;
   var actionFrame = 0;
   var actionNext = "neutral";
   var state = "nuetral";
   var stopChasing = false;
   var hitPoints = 750;
   var malfunctioning = false;
   static var l = 0;
   static var dying = false;
   static var attacking = false;
   static var charging = false;
   static var hurting = false;
   function MiniBossLaser($char)
   {
      super($char);
      game.entities.MiniBossLaser.schar = $char;
      game.entities.MiniBossLaser.__instance = this;
   }
   function Init()
   {
      var _loc2_ = game.entities.EntityManager.player.GetChar();
      delete this.char.onRollOver;
      delete this.char.onPress;
      this.SetState("neutral");
   }
   function Activate()
   {
      this.InitAggro();
   }
   static function ActivateStatic()
   {
      game.entities.MiniBossLaser.__instance.char.avatar.gotoAndPlay("taunt");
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
            this.char.avatar.gotoAndPlay("stance");
            break;
         case "aggressive":
            this.char.avatar.gotoAndPlay("attackWarning");
            this.NextAction("attacking", 30);
            break;
         case "attacking":
            this.FaceChar();
            this.char.avatar.gotoAndPlay("laserAttack");
            this.NextAction("taunt2", 50);
            break;
         case "charge":
            this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this, this.Charge);
            break;
         case "stopCharge":
            this.char.avatar.gotoAndPlay("rollForwardStop");
            this.char.avatar.gotoAndPlay("laserAttack");
            this.NextAction("taunt", 30);
            break;
         case "taunt":
            game.entities.MiniBossLaser.attacking = true;
            this.FaceChar();
            game.entities.MiniBossLaser.hurting = false;
            this.char.avatar.gotoAndPlay("taunt");
            this.NextAction("aggressive", 30);
            break;
         case "taunt2":
            game.entities.MiniBossLaser.attacking = true;
            this.FaceChar();
            game.entities.MiniBossLaser.hurting = false;
            this.char.avatar.gotoAndPlay("taunt");
            this.NextAction("vengeful", 40);
            break;
         case "vengeful":
            game.entities.MiniBossLaser.attacking = true;
            this.char.avatar.gotoAndPlay("rollForwardStart");
            this.NextAction("charge", 15);
            break;
         case "hurt":
            game.entities.MiniBossLaser.hurting = true;
            this.NextAction("taunt2", 30);
            break;
         case "die":
            this.Die();
            break;
      }
      this.eObject.state = $state;
   }
   static function LaserBurst($interval)
   {
      var _loc4_ = _root.camera.scene.attachMovie("LaserBlast", String("lBlast" + game.entities.MiniBossLaser.l), _root.camera.scene.getNextHighestDepth());
      var _loc2_ = _root.camera.scene.attachMovie("laserHit", String("lHit" + game.entities.MiniBossLaser.l), _root.camera.scene.getNextHighestDepth());
      _loc2_.hitType = "laser";
      var _loc3_ = undefined;
      var _loc5_ = undefined;
      if($interval == 1)
      {
         _loc3_ = 124;
         _loc5_ = 95;
      }
      else if($interval == 2)
      {
         _loc3_ = 136;
         _loc5_ = 105;
      }
      else if($interval == 3)
      {
         _loc3_ = 148;
         _loc5_ = 95;
      }
      _loc4_._y = game.entities.MiniBossLaser.__instance.char._y - _loc5_;
      _loc2_._y = game.entities.MiniBossLaser.__instance.char._y - _loc5_;
      if(game.entities.MiniBossLaser.__instance.FaceChar() == "right")
      {
         _loc4_._x = game.entities.MiniBossLaser.__instance.char._x - _loc3_;
         _loc2_._x = game.entities.MiniBossLaser.__instance.char._x - _loc3_;
         _loc4_._xscale *= -1;
         _loc2_._xscale *= -1;
      }
      else
      {
         _loc4_._x = game.entities.MiniBossLaser.__instance.char._x + _loc3_;
         _loc2_._x = game.entities.MiniBossLaser.__instance.char._x + _loc3_;
      }
      game.entities.MiniBossLaser.l++;
      if(_loc2_.hitTest(game.entities.EntityManager.player.char))
      {
         game.entities.EntityManager.player.Stun(_loc2_);
      }
   }
   function Stun()
   {
      if(game.entities.MiniBossLaser.attacking != true && game.entities.MiniBossLaser.dying != true)
      {
         this.char.avatar.gotoAndPlay("hitReact");
         if(game.entities.MiniBossLaser.hurting != true)
         {
            this.SetState("hurt");
         }
      }
      this.Hit();
   }
   function KnockBack()
   {
      if(game.entities.MiniBossLaser.attacking != true && game.entities.MiniBossLaser.dying != true)
      {
         this.char.avatar.gotoAndPlay("hitReact");
         if(game.entities.MiniBossLaser.hurting != true)
         {
            this.SetState("hurt");
         }
      }
      this.Hit();
   }
   function SuperKnockBack()
   {
      if(game.entities.MiniBossLaser.attacking != true && game.entities.MiniBossLaser.dying != true)
      {
         this.char.avatar.gotoAndPlay("hitReact");
         if(game.entities.MiniBossLaser.hurting != true)
         {
            this.SetState("hurt");
         }
      }
      this.Hit();
   }
   function KnockUp()
   {
      if(game.entities.MiniBossLaser.attacking != true && game.entities.MiniBossLaser.dying != true)
      {
         this.char.avatar.gotoAndPlay("hitReact");
         if(game.entities.MiniBossLaser.hurting != true)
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
   function Charge()
   {
      if(game.entities.MiniBossLaser.charging != true)
      {
         game.entities.MiniBossLaser.chargeDir = this.FaceChar();
         game.entities.MiniBossLaser.charging = true;
         game.entities.MiniBossLaser.chargeHit = _root.camera.scene.attachMovie("chargeHit2", String("lHit" + game.entities.MiniBossLaser.l), _root.camera.scene.getNextHighestDepth());
         game.entities.MiniBossLaser.chargeHit._x = this.char._x;
         game.entities.MiniBossLaser.chargeHit._y = this.char._y;
         game.entities.MiniBossLaser.l++;
      }
      if(game.entities.MiniBossLaser.chargeDir == "left")
      {
         this.char._x += 10;
         game.entities.MiniBossLaser.chargeHit._xscale = 100;
      }
      else
      {
         this.char._x -= 10;
         game.entities.MiniBossLaser.chargeHit._xscale = -100;
      }
      if(game.entities.MiniBossLaser.charging == true)
      {
         game.entities.MiniBossLaser.chargeHit._x = this.char._x;
         game.entities.MiniBossLaser.chargeHit._y = this.char._y;
         game.entities.MiniBossLaser.chargeHit.hitType = "charge2";
         if(game.entities.MiniBossLaser.chargeHit.hitTest(game.entities.EntityManager.player.char))
         {
            game.entities.EntityManager.player.Stun(game.entities.MiniBossLaser.chargeHit);
            game.entities.MiniBossLaser.charging = false;
            game.entities.MiniBossLaser.attacking = false;
            game.entities.MiniBossLaser.chargeHit.removeMovieClip();
            this.SetState("stopCharge");
            this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this, this.Action);
         }
      }
      if(this.CharDir() != game.entities.MiniBossLaser.chargeDir)
      {
         game.entities.MiniBossLaser.charging = false;
         game.entities.MiniBossLaser.attacking = false;
         game.entities.MiniBossLaser.chargeHit.removeMovieClip();
         this.SetState("stopCharge");
         this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this, this.Action);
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
   function CharDir()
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
      if(game.util.FromPlayer.Distance(this.char) <= 500)
      {
         game.entities.EntityManager.NewAggroEnemy(this);
         this.char.avatar.onEnterFrame = null;
         this.SetState("taunt");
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
      _root.trc("I am a MiniBoss Laser");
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
      game.entities.MiniBossLaser.dying = true;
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
      delete this.electrocute.removeMovieClip();
      this.electrocute.removeMovieClip();
      game.entities.EntityManager.RemoveEnemy(this);
   }
}
