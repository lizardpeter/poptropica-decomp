class game.gui.BossHealth extends MovieClip
{
   static var __instance;
   static var health;
   static var healthMax;
   static var lastHealth;
   static var origY;
   function BossHealth()
   {
      super();
   }
   static function InitMC($mc)
   {
      __instance = $mc;
      origY = __instance._y;
      __instance._visible = false;
   }
   static function ShowMC()
   {
      __instance._visible = true;
   }
   static function SetHealth($healthMax)
   {
      healthMax = $healthMax;
      health = $healthMax;
      lastHealth = $healthMax;
   }
   static function UpdateHealth($health)
   {
      health = $health;
      var _loc2_ = health / healthMax;
      if($health < lastHealth)
      {
         __instance._y += 4;
         com.greensock.TweenLite.to(__instance.bar,1,{_width:180 * _loc2_,ease:com.greensock.easing.Elastic.easeOut});
         com.greensock.TweenLite.to(__instance,0.5,{_y:origY,ease:com.greensock.easing.Elastic.easeOut});
      }
      lastHealth = $health;
      __instance.arc.play();
      if($health <= 0)
      {
         HideMC();
      }
   }
   static function ReturnMC()
   {
      return __instance;
   }
   static function HideMC()
   {
      __instance._visible = false;
   }
}
