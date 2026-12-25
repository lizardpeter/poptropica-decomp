class game.entities.SpiderBotLarge extends game.entities.Entity implements game.entities.IEntity
{
   var frameCount = 0;
   var actionFrame = 0;
   var actionNext = "neutral";
   var state = "nuetral";
   var stopChasing = false;
   var hitPoints = 100;
   var malfunctioning = false;
   static var l = 0;
   static var dying = false;
   static var attacking = false;
   static var charging = false;
   var hitType = "spiderBite";
   static var hurting = false;
   var chasing = false;
   function SpiderBotLarge($char)
   {
      super($char);
      game.entities.SpiderBotLarge.schar = $char;
      game.entities.SpiderBotLarge.__instance = this;
      this.char._visible = false;
      this.char.__instance = this;
   }
   function Init()
   {
      var _loc1_ = game.entities.EntityManager.player.GetChar();
   }
   function Activate()
   {
      this.InitAggro();
   }
   function InitAggro()
   {
      this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this, this.ScanForPlayer);
   }
   function Reset()
   {
      this.char._y = game.entities.EntityManager.player.char._y;
      this.char._x = game.entities.EntityManager.player.char._x + (random(100) - 50);
      this.char._y -= 500;
      this.SetState("webDrop");
      this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this, this.Action);
   }
   function InitAction()
   {
      _root.trc("init action");
      this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this, this.Action);
   }
   function SetState($state) /*: 5 3 */
   {
      this.state = $state;
      switch($state)
      {
         case "webDrop":
            _root.trc("WEB DROP");
            this.char.avatar.gotoAndPlay("webDrop");
            this.char.onEnterFrame = mx.utils.Delegate.create(this, this.WebDrop);
            this.NextAction("hopDown", 90);
            this.DrawWeb();
            break;
         case "hopDown":
            _root.trc("HOP DOWN");
            com.greensock.TweenLite.to(this.line_mc, 1, {_alpha: 0});
            this.char.avatar.gotoAndPlay("spinOut");
            this.char.onEnterFrame = this.savedCharOEF;
            this.char.gotoAndPlay("activate");
            this.NextAction("jump", 60);
            break;
         case "neutral":
            this.char.avatar.gotoAndPlay("stance");
            break;
         case "aggressive":
            break;
         case "attacking":
            this.FaceChar();
            this.char.avatar.gotoAndPlay("laserAttack");
            this.NextAction("taunt2", 50);
            break;
         case "jump":
            this.JumpAtPlayer();
            this.NextAction("jump", 50);
            break;
         case "chase":
            _root.trc("give chase");
            this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this, this.ChasePlayer);
            break;
         case "stopCharge":
            break;
         case "vengeful":
            game.entities.SpiderBotLarge.attacking = true;
            break;
         case "hurt":
            game.entities.SpiderBotLarge.hurting = true;
            break;
         case "die":
            this.Die();
            break;
      }
      this.eObject.state = $state;
   }
   function DrawWeb()
   {
      this.line_mc = _root.camera.scene.createEmptyMovieClip(String("line_mcR" + random(999999)), this.getNextHighestDepth());
      this.line_mc._x = this.char._x - 5;
      this.line_mc._y = this.char._y - 47;
      this.line_mc.origY = 0;
      this.line_mc.lineStyle(3, 5790009, 100);
      this.line_mc.moveTo(0, 0);
      this.line_mc.lineTo(0, -300);
   }
   function WebDrop()
   {
      this.char._y += 3;
      this.line_mc.lineTo(0, (this.line_mc.origY += 3));
   }
   function JumpAtPlayer()
   {
      this.char.avatar.gotoAndPlay("jumpUp");
      this.char.vSpeed = -20;
      this.HitChar(true);
      if(this.FaceChar() == "left")
      {
         this.char.speed = 10;
      }
      else
      {
         this.char.speed = -10;
      }
   }
   function HitChar($turnOn)
   {
      if($turnOn == true)
      {
         this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this, this.CheckHit);
      }
      else
      {
         this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this, this.Action);
      }
   }
   function CheckHit()
   {
      if(this.char.hitTest(game.entities.EntityManager.player.char.avatar.hit))
      {
         game.entities.EntityManager.player.Stun(this);
      }
      if(this.char.vSpeed == 0)
      {
         this.HitChar(false);
      }
   }
   function ChasePlayer()
   {
      _root.trc("C");
      if(this.chasing != true && game.util.FromPlayer.Distance(this.char) > 50)
      {
         _root.trc("START CHASING");
         this.char.avatar.gotoAndPlay("walk");
         this.char.followPlayer(game.entities.EntityManager.player.char);
         this.chasing = true;
      }
      else if(Math.abs(this.char._y - game.entities.EntityManager.player.char._y) > 20)
      {
         _root.trc("JUMP UP");
         this.char.followPlayer(game.entities.EntityManager.player.char);
         this.chasing = true;
      }
      else
      {
      }
   }
   function Stun()
   {
      if(game.entities.SpiderBotLarge.attacking != true)
      {
         if(this.char.vSpeed == 0)
         {
            this.char.avatar.gotoAndPlay("hitReact_ground");
         }
         else
         {
            this.char.vSpeed = -10;
            if(this.FaceChar() == "left")
            {
               this.char.speed = -30;
            }
            else
            {
               this.char.speed = 30;
            }
            this.char.avatar.gotoAndPlay("hitReact_air");
         }
         if(game.entities.SpiderBotLarge.hurting != true)
         {
            this.SetState("hurt");
         }
      }
      this.Hit();
   }
   function KnockBack()
   {
      if(game.entities.SpiderBotLarge.attacking != true)
      {
         this.char.avatar.gotoAndPlay("hitReact");
         if(game.entities.SpiderBotLarge.hurting != true)
         {
            this.SetState("hurt");
         }
      }
      this.Hit();
   }
   function SuperKnockBack()
   {
      if(game.entities.SpiderBotLarge.attacking != true)
      {
         this.char.avatar.gotoAndPlay("hitReact");
         if(game.entities.SpiderBotLarge.hurting != true)
         {
            this.SetState("hurt");
         }
      }
      this.Hit();
   }
   function KnockUp()
   {
      if(game.entities.SpiderBotLarge.attacking != true)
      {
         this.char.avatar.gotoAndPlay("hitReact");
         if(game.entities.SpiderBotLarge.hurting != true)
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
   function FaceChar()
   {
      var _loc2_ = this.char._x - game.entities.EntityManager.player.char._x;
      if(_loc2_ > 0)
      {
         this.char._xscale = 100;
         this.char.avatar.body.gotoAndStop("right");
         return "right";
      }
      else
      {
         this.char._xscale = -100;
         this.char.avatar.body.gotoAndStop("left");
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
      if(game.util.FromPlayer.Distance(this.char) <= 400)
      {
         game.entities.EntityManager.NewAggroEnemy(this);
         this.char._y = game.entities.EntityManager.player.char._y;
         this.char._x = game.entities.EntityManager.player.char._x + (random(100) - 50);
         this.char._y -= 500;
         this.char._visible = true;
         if(_root.camera.scene.showSpider == false)
         {
            _root.camera.scene.ShowSpider(this.char);
         }
         this.SetState("webDrop");
         this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this, this.Action);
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
      if(game.util.FromPlayer.Distance(this.char) > 800)
      {
         this.Reset();
      }
   }
   function WhoAmI()
   {
      _root.trc("I am a MiniBoss Laser");
   }
   function TakeDamage($amount)
   {
      _root.trc("take damage: " + $amount);
      this.hitPoints -= $amount;
      _root.trc("Health:" + this.hitPoints);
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
      game.entities.SpiderBotLarge.dying = true;
      this.char.avatar.gotoAndPlay("bodyShock");
      this.malfunctioning = true;
      this.electrocute = _root.camera.scene.attachMovie("Electrocute2", String("elec" + random(9999)), _root.camera.scene.getNextHighestDepth());
      this.electrocute.blendMode = "overlay";
      this.electrocute._x = this.char._x;
      this.electrocute._y = this.char._y - 30;
      this.electrocute.onEnterFrame = mx.utils.Delegate.create(this, this.StickElec);
      this.char.avatar.onEnterFrame = null;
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
      delete this.electrocute.onEnterFrame;
      this.electrocute.removeMovieClip();
      game.entities.EntityManager.RemoveEnemy(this);
   }
}
