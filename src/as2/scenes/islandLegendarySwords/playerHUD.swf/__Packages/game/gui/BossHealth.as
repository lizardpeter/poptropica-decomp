class game.gui.BossHealth extends MovieClip
{
   function BossHealth()
   {
      super();
   }
   static function InitMC($mc)
   {
      game.gui.BossHealth.__instance = $mc;
      game.gui.BossHealth.origY = game.gui.BossHealth.__instance._y;
      game.gui.BossHealth.__instance._visible = false;
   }
   static function ShowMC()
   {
      game.gui.BossHealth.__instance._visible = true;
   }
   static function SetHealth($healthMax)
   {
      game.gui.BossHealth.healthMax = $healthMax;
      game.gui.BossHealth.health = $healthMax;
      game.gui.BossHealth.lastHealth = $healthMax;
   }
   static function UpdateHealth($health) /*: 6 1 */
   {
      game.gui.BossHealth.health = $health;
      var _loc2_ = game.gui.BossHealth.health / game.gui.BossHealth.healthMax;
      if($health < game.gui.BossHealth.lastHealth)
      {
         game.gui.BossHealth.__instance._y += 4;
         com.greensock.TweenLite.to(game.gui.BossHealth.__instance.bar, 1, {_width: 180 * _loc2_, ease: com.greensock.easing.Elastic.easeOut});
         com.greensock.TweenLite.to(game.gui.BossHealth.__instance, 0.5, {_y: game.gui.BossHealth.origY, ease: com.greensock.easing.Elastic.easeOut});
      }
      game.gui.BossHealth.lastHealth = $health;
      game.gui.BossHealth.__instance.arc.play();
      if($health <= 0)
      {
         game.gui.BossHealth.HideMC();
      }
   }
   static function ReturnMC()
   {
      return game.gui.BossHealth.__instance;
   }
   static function HideMC()
   {
      game.gui.BossHealth.__instance._visible = false;
   }
}
