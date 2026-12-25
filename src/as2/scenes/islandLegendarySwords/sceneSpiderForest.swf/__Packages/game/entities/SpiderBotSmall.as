class game.entities.SpiderBotSmall extends game.entities.Entity implements game.entities.IEntity
{
   var frameCount = 0;
   var actionFrame = 0;
   var actionNext = "neutral";
   var state = "nuetral";
   var stopChasing = false;
   var hitPoints = 20;
   var malfunctioning = false;
   static var l = 0;
   static var dying = false;
   static var attacking = false;
   static var charging = false;
   var smallSpider = true;
   var silkDown = false;
   static var hurting = false;
   var chasing = false;
   var hitType = "spiderBite";
   function SpiderBotSmall($char)
   {
      super($char);
      game.entities.SpiderBotSmall.schar = $char;
      game.entities.SpiderBotSmall.__instance = this;
      this.char.__instance = this;
      this.originalY = this.char._y;
      this.webName = random(9999999);
   }
   function Init()
   {
      var _loc2_ = game.entities.EntityManager.player.GetChar();
      delete this.char.onRollOver;
      delete this.char.onPress;
   }
   function Activate()
   {
   }
   function InitAggro()
   {
   }
   function InitAction()
   {
      _root.trc("init action");
      this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this, this.Action);
   }
   function DrawWeb()
   {
      var _loc2_ = this.char.createEmptyMovieClip(String("line_mcS" + this.webName), this.getNextHighestDepth());
      _loc2_._x = 0;
      _loc2_._y = 0;
      _loc2_.origY = 0;
      _loc2_.lineStyle(1, 5790009, 50);
      _loc2_.moveTo(0, 0);
      _loc2_.lineTo(0, -Math.abs(this.originalY - this.char._y));
   }
   function ExtendWeb($spider)
   {
      $spider.DrawWeb();
   }
   function SilkDown() /*: 6 */
   {
      if(this.silkDown == false)
      {
         this.char.avatar.gotoAndPlay("down");
         com.greensock.TweenLite.to(this.char, 3, {_y: game.entities.EntityManager.player.char._y - 70, ease: com.greensock.easing.Elastic.easeOut, onUpdate: this.ExtendWeb, onUpdateParams: [this]});
         this.silkDown = true;
         this.HitChar(true);
      }
   }
   function SilkUp() /*: 5 */
   {
      if(this.silkDown == true)
      {
         this.char.avatar.gotoAndPlay("up");
         com.greensock.TweenLite.to(this.char, 1, {_y: this.originalY, onUpdate: this.ExtendWeb, onUpdateParams: [this]});
         this.silkDown = false;
         this.HitChar(false);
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
         this.char.avatar.onEnterFrame = null;
      }
   }
   function CheckHit()
   {
      if(this.char.hitTest(game.entities.EntityManager.player.char.avatar.hit))
      {
         game.entities.EntityManager.player.Stun(this);
      }
   }
   function SetState($state)
   {
      this.state = $state;
      switch($state)
      {
         case "silkDown":
            _root.trc("silkDown");
            break;
         case "silkUp":
            _root.trc("silkUp");
            break;
         case "hurt":
            game.entities.SpiderBotSmall.hurting = true;
            break;
         case "die":
            this.Die();
            break;
      }
      this.eObject.state = $state;
   }
   function Stun()
   {
      if(game.entities.SpiderBotSmall.attacking != true)
      {
         if(game.entities.SpiderBotSmall.hurting != true)
         {
            this.SetState("hurt");
         }
      }
      this.Hit();
   }
   function KnockBack()
   {
      if(game.entities.SpiderBotSmall.attacking != true)
      {
         if(game.entities.SpiderBotSmall.hurting != true)
         {
            this.SetState("hurt");
         }
      }
      this.Hit();
   }
   function SuperKnockBack()
   {
      if(game.entities.SpiderBotSmall.attacking != true)
      {
         if(game.entities.SpiderBotSmall.hurting != true)
         {
            this.SetState("hurt");
         }
      }
      this.Hit();
   }
   function KnockUp()
   {
      if(game.entities.SpiderBotSmall.attacking != true)
      {
         if(game.entities.SpiderBotSmall.hurting != true)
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
      if(game.util.FromPlayer.Distance(this.char) <= 400)
      {
         game.entities.EntityManager.NewAggroEnemy(this);
         this.char._y = game.entities.EntityManager.player.char._y;
         this.char._x = game.entities.EntityManager.player.char._x + (random(100) - 50);
         this.char._y -= 500;
         this.char._visible = true;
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
         this.Die();
      }
   }
   function Malfunction()
   {
      this.Die();
   }
   function Die()
   {
      _root.trc("DIE!!");
      game.entities.SpiderManager.RemoveSpiderTrap(this);
      this.char.onEnterFrame = null;
      this.char.avatar.onEnterFrame = null;
      delete this.char.onEnterFrame;
      delete this.char.avatar.onEnterFrame;
      game.entities.EntityManager.RemoveEnemy(this);
   }
}
