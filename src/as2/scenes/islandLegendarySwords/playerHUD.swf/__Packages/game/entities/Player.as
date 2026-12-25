class game.entities.Player extends game.entities.Entity
{
   var strikes = 0;
   function Player($char)
   {
      super($char);
      game.entities.Player.__instance = this;
      _root.camera.scene.swordType = "pSwish01";
      _root.camera.scene.swordRating = 2;
   }
   function EquipSword()
   {
      this.char.charState = null;
      this.char.avatar.item._visible = true;
      _root.trc("EQUIP SWORD:" + _root.camera.scene.swordType);
      this.char.avatar.loadPart("item", _root.camera.scene.swordType);
      _root.camera.scene.swordEquipped = true;
      game.Controls.InitKeys();
   }
   static function SwapSword()
   {
      game.entities.Player.__instance.char.avatar.loadPart("item", _root.camera.scene.swordType);
   }
   function Stun($from)
   {
      var _loc3_ = 10;
      var _loc4_ = -6;
      if($from.hitType)
      {
         switch($from.hitType)
         {
            case "laser":
               _root.trc("Hit From Laser!");
               this.UpdateHealth(-10);
               break;
            case "charge":
               _root.trc("Hit from Charge!");
               _loc3_ = 16;
               _loc4_ = -8;
               this.UpdateHealth(-10);
               break;
            case "charge2":
               _root.trc("Hit from Charge2!");
               _loc3_ = 20;
               _loc4_ = -9;
               this.UpdateHealth(-15);
               break;
            case "missile":
               _root.trc("hit from Missile!");
               this.UpdateHealth(-10);
               break;
            case "growl":
               _root.trc("hit from growl!");
               this.UpdateHealth(-5);
               _loc3_ = 30;
               _loc4_ = -14;
               break;
            case "rocketExplode":
               _root.trc("hit from Rocket!");
               this.UpdateHealth(-15);
               _loc4_ = -20;
               _loc3_ = 10;
               break;
            case "rock":
               _root.trc("hit from Rock!");
               this.UpdateHealth(-15);
               _loc4_ = -20;
               _loc3_ = 10;
               break;
            case "bossStrike":
               _root.trc("Hit from bossStrike!");
               _loc3_ = 50 * $from.dir;
               _loc4_ = -19;
               this.UpdateHealth(-30);
               break;
            case "bossStun":
               _root.trc("Hit from bossStun!");
               _loc3_ = 25 * $from.dir;
               _loc4_ = -10;
               this.UpdateHealth(-15);
               break;
            case "spiderBite":
               _root.trc("Hit from spiderBite!");
               this.UpdateHealth(-5);
               $from.HitChar(false);
               _loc3_ = 8;
               _loc4_ = -8;
               break;
            case "bat":
               _root.trc("Hit from spiderBite!");
               this.UpdateHealth(-3);
               $from.HitChar(false);
               _loc3_ = 8;
               _loc4_ = -8;
               break;
         }
      }
      this.Hit();
      this.char.action("hurt");
      if(this.char.jumping == false && this.char.charState != "jump")
      {
         this.char.jumping = true;
         this.char.charState = "jump";
         this.char.hurting = true;
         this.char.ground = _root.camera.scene.baseGround;
         this.char.Static = true;
         this.char.avatar.onEnterFrame = mx.utils.Delegate.create(this, this.Recover);
      }
      if(this.FaceChar($from) == "right")
      {
         this.char.vSpeed = _loc4_;
         this.char.speed = _loc3_;
      }
      else
      {
         this.char.vSpeed = _loc4_;
         this.char.speed = -_loc3_;
      }
   }
   function KnockDown($from)
   {
      this.Hit();
   }
   function UpdateHealth($amount)
   {
      this.hitPoints += $amount;
      if(this.hitPoints > 100)
      {
         this.hitPoints = 100;
      }
      else if(this.hitPoints < 0)
      {
         this.hitPoints = 0;
      }
      game.gui.PlayerHUD.UpdateHealth(this.hitPoints);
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
      }
   }
   function FaceChar($from)
   {
      var _loc2_ = this.char._x - $from._x;
      if(_loc2_ > 0)
      {
         this.char._xscale = this.char.charScale;
         return "right";
      }
      else
      {
         this.char._xscale = -this.char.charScale;
         return "left";
      }
   }
   function Hit() /*: 3 */
   {
      com.greensock.TweenLite.to(this.char, 0, {tint: 16777215});
      com.greensock.TweenLite.to(this.char, 0.2, {tint: null});
   }
   function TakeDamage($amount)
   {
   }
   function Init()
   {
   }
   function WhoAmI()
   {
      _root.trc("I am a Player");
   }
}
