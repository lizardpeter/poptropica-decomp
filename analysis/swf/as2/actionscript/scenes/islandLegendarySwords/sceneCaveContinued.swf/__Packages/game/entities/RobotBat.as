class game.entities.RobotBat extends game.entities.Entity implements game.entities.IEntity
{
   var actionCurrent;
   var char;
   var randX;
   var randY;
   var savedAvatarOEF;
   var savedCharOEF;
   var frameCount = 0;
   var actionFrame = 0;
   var actionNext = "neutral";
   var chasing = false;
   var chargeDistance = 0;
   var chargeMaxDistance = 350;
   var charging = false;
   var hitPoints = 30;
   var malfunctioning = false;
   var fleeing = false;
   var split = false;
   var hitType = "bat";
   function RobotBat($char)
   {
      super($char);
      this.char.onEnterFrame = null;
      this.char.avatar.onEnterFrame = null;
      delete this.char.onEnterFrame;
      delete this.char.avatar.onEnterFrame;
      this.randX = random(50) - 25;
      this.randY = random(50) - 25;
      this.char.avatar._x = this.randX;
      this.char.avatar._y = this.randY;
      game.entities.EntityManager.NewAggroEnemy(this);
   }
   function Init()
   {
      var _loc2_ = game.entities.EntityManager.player.GetChar();
      delete this.char.onRollOver;
      delete this.char.onPress;
      this.char.onEnterFrame = this.savedCharOEF;
      this.char.avatar.onEnterFrame = this.savedAvatarOEF;
   }
   function Activate()
   {
      _root.trc("Bat Activated!");
   }
   function InitAggro()
   {
      this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this,this.ScanForPlayer);
   }
   function InitAction()
   {
      this.char._visible = true;
      this.SetState("attacking");
      this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this,this.Action);
   }
   function SetState($state)
   {
      switch($state)
      {
         case "neutral":
            this.actionCurrent = "neutral";
            this.NextAction("attacking",random(10) + 60);
            break;
         case "alert":
            this.NextAction("attacking",5);
            break;
         case "attacking":
            this.actionCurrent = "attacking";
            this.AttackPlayer();
            break;
         case "hurt":
            this.actionCurrent = "hurt";
            this.NextAction("attacking",40);
            break;
         case "running":
            this.actionCurrent = "running";
      }
      this.eObject.state = $state;
   }
   function NextAction($actionNext, $framesTillAction)
   {
      this.actionNext = $actionNext;
      this.actionFrame = this.frameCount + $framesTillAction;
   }
   function AttackPlayer()
   {
      this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this,this.Charge);
   }
   function Charge()
   {
      this.charging = true;
      com.greensock.TweenLite.to(this.char,1,{_x:game.entities.EntityManager.player.char._x,_y:game.entities.EntityManager.player.char._y - 80});
      if(this.char.hitTest(game.entities.EntityManager.player.char.avatar.hit))
      {
         game.entities.EntityManager.player.Stun(this);
         this.chasing = false;
         this.char.following = false;
         this.char.avatar.onEnterFrame = null;
         this.SetState("neutral");
         this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this,this.Action);
      }
      var _loc2_ = false;
   }
   function SplitBat()
   {
      if(this.split == false)
      {
      }
   }
   function Exit()
   {
      if(this.fleeing == false)
      {
         com.greensock.TweenLite.to(this.char,5,{_x:_root.camera.scene.batExit._x,_y:_root.camera.scene.batExit._y,ease:com.greensock.easing.Linear.easeNone});
         this.fleeing = true;
         game.entities.EntityManager.RemoveEnemy(this);
         if(game.entities.EntityManager.enemies.length <= 1)
         {
            _root.trc("Bats Left: " + game.entities.EntityManager.enemies.length);
            game.entities.RobotBatCyclops.RunAway();
         }
      }
   }
   function ChasePlayer()
   {
   }
   function CorrectLettering($direction)
   {
   }
   function Stun()
   {
      this.SetState("hurt");
      this.Hit();
   }
   function KnockBack()
   {
      this.SetState("hurt");
      this.Hit();
   }
   function SuperKnockBack()
   {
      this.SetState("hurt");
      this.Hit();
   }
   function KnockUp()
   {
      this.SetState("hurt");
      this.Hit();
   }
   function UpdateCoords($char)
   {
      $char.targetX = $char._x;
      $char.targetY = $char._y;
      $char.Static = true;
   }
   function ScanForPlayer()
   {
      if(game.util.FromPlayer.Distance(this.char) <= 10000)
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
      _root.trc("I am a Robot Bat");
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
   function Die()
   {
      this.char.charState = null;
      this.char.onEnterFrame = null;
      this.char.avatar.onEnterFrame = null;
      delete this.char.onEnterFrame;
      delete this.char.avatar.onEnterFrame;
      var _loc3_ = _root.camera.scene.attachMovie("ExplodeRobotBat",String("explode" + random(9999)),_root.camera.scene.getNextHighestDepth());
      _loc3_._x = this.char._x + this.randX;
      _loc3_._y = this.char._y + this.randY;
      this.char._visible = false;
      game.entities.EntityManager.RemoveEnemy(this);
      if(game.entities.EntityManager.enemies.length <= 1)
      {
         _root.trc("Bats Left: " + game.entities.EntityManager.enemies.length);
         game.entities.RobotBatCyclops.RunAway();
         game.util.Camera.FocusCamera(game.entities.RobotBatCyclops.__instance.char,4,"HurtTooltip");
      }
   }
}
