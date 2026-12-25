class game.entities.Entity extends MovieClip
{
   var eObject = {};
   function Entity($char)
   {
      super();
      com.greensock.plugins.TweenPlugin.activate([com.greensock.plugins.TintPlugin]);
      this.char = $char;
      this.savedCharOEF = this.char.onEnterFrame;
      this.savedAvatarOEF = this.char.avatar.onEnterFrame;
      this.eObject.char = $char;
      this.eObject.hp = 100;
      this.eObject.hits = 0;
      this.eObject.invuln = false;
      this.eObject.stunned = false;
      this.eObject.attacking = false;
      this.eObject.state = "neutral";
   }
   function get hit()
   {
      return this.char;
   }
   function GetChar()
   {
      return this.char;
   }
   function GetEObject()
   {
      return this.eObject;
   }
   function AttackPlayer()
   {
      _root.trc("Attacking Player");
   }
   function ApproachPlayer()
   {
      if(this.FaceChar() == "right")
      {
         this.char.clickTarget(game.entities.EntityManager.player.char._x + (150 + random(50)), game.entities.EntityManager.player.char._y);
      }
      else
      {
         this.char.clickTarget(game.entities.EntityManager.player.char._x - (150 + random(50)), game.entities.EntityManager.player.char._y);
      }
   }
   function Attack()
   {
   }
   function StopCharEF()
   {
      delete this.char.onEnterFrame;
   }
   function RestoreCharEF()
   {
      this.char.onEnterFrame = this.savedCharOEF;
   }
   function FaceChar()
   {
      var _loc2_ = this.char._x - game.entities.EntityManager.player.char._x;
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
   function Stun()
   {
      this.char.action("hitReact1");
      this.Hit();
   }
   function KnockBack()
   {
      this.char.action("hitReact1");
      this.Hit();
   }
   function Hit() /*: 3 */
   {
      com.greensock.TweenLite.to(this.char, 0, {tint: 16777215});
      com.greensock.TweenLite.to(this.char, 0.2, {tint: null});
      this.FaceChar();
   }
   function AttackPoint(eObject)
   {
      var _loc2_ = {};
      if(this.char._x > game.entities.EntityManager.player.char._x)
      {
         _loc2_.x = this.char._x + 70;
         this.char._xscale = Math.abs(this.char._xscale);
      }
      else
      {
         _loc2_.x = this.char._x - 70;
         this.char._xscale = Math.abs(this.char._xscale) * -1;
      }
      _loc2_.y = this.char._y;
      return _loc2_;
   }
   function AttackThresh(eObject)
   {
      if(Math.abs(this.char._x - game.entities.EntityManager.player.char._x) < 100 && Math.abs(this.char._y - game.entities.EntityManager.player.char._y) < 30)
      {
         return true;
      }
      else
      {
         return false;
      }
   }
   function Strike()
   {
   }
   function TakeDamage($amount)
   {
   }
   function Die()
   {
   }
}
