class game.entities.RobotBatCyclops extends game.entities.Entity implements game.entities.IEntity
{
   var frameCount = 0;
   var actionFrame = 0;
   var actionNext = "neutral";
   var chasing = false;
   var chargeDistance = 0;
   var chargeMaxDistance = 350;
   var charging = false;
   var hitPoints = 50;
   var malfunctioning = false;
   var fleeing = false;
   var hitType = "charge";
   function RobotBatCyclops($char)
   {
      super($char);
      game.entities.RobotBatCyclops.__instance = this;
      this.char.onEnterFrame = null;
      this.char.avatar.onEnterFrame = null;
      delete this.char.onEnterFrame;
      delete this.char.avatar.onEnterFrame;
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
      this.InitAggro();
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
      switch($state)
      {
         case "neutral":
            this.actionCurrent = "neutral";
            this.NextAction("attacking", 40);
            break;
         case "alert":
            this.NextAction("attacking", 5);
            break;
         case "attacking":
            this.actionCurrent = "attacking";
            this.AttackPlayer();
            break;
         case "hurt":
            this.actionCurrent = "hurt";
            this.NextAction("attacking", 40);
            break;
         case "running":
            this.actionCurrent = "running";
            break;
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
      this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this, this.Charge);
   }
   function Charge() /*: 4 */
   {
      this.charging = true;
      com.greensock.TweenLite.to(this.char, 0.5, {_x: game.entities.EntityManager.player.char._x + 200, _y: game.entities.EntityManager.player.char._y - 200});
   }
   function Exit() /*: 6 */
   {
      if(this.fleeing == false)
      {
         delete this.char.onEnterFrame;
         delete this.char.avatar.onEnterFrame;
         game.entities.EntityManager.player.char.avatar.completeEvent("LSCaveContinued");
         com.greensock.TweenLite.to(this.char, 5, {_x: _root.camera.scene.batExit._x, _y: _root.camera.scene.batExit._y, ease: com.greensock.easing.Linear.easeNone});
         this.fleeing = true;
         _root.camera.scene.exitClick._visible = true;
      }
   }
   static function RunAway()
   {
      _root.trc("Run Away!");
      game.entities.RobotBatCyclops.__instance.SetState("running");
      game.entities.RobotBatCyclops.__instance.Exit();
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
      if(game.util.FromPlayer.Distance(this.char) <= 400)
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
         this.SetState("running");
         this.Exit();
      }
   }
}
