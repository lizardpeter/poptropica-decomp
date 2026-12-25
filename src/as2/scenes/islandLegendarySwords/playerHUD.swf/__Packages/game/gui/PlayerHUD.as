class game.gui.PlayerHUD extends MovieClip
{
   static var MAX_HEALTH = 100;
   static var crystalNum = 0;
   static var timeCount = 0;
   static var timeTotal = 0;
   static var refresh = false;
   static var defeated = false;
   function PlayerHUD()
   {
      super();
   }
   static function Init($tip)
   {
      function movieLoaded(mc)
      {
         _root.trc("mc: " + mc);
         game.gui.PlayerHUD.playerHUD = mc;
         game.gui.PlayerHUD.InitHUD();
         if($tip != null)
         {
            game.gui.PlayerHUD.ToolTip($tip, 4);
         }
         loader.removeListener(listener);
         delete loader;
         delete this.onLoadInit;
      }
      _root.navBar.btnMap._visible = false;
      _root.trc("-- player HUD initiating --");
      var loader = new MovieClipLoader();
      var listener = new Object();
      loader.addListener(listener);
      listener.onLoadInit = movieLoaded;
      game.gui.PlayerHUD.phHolder = _root.createEmptyMovieClip("pHealth", _root.popupBackDepth - 5);
      game.gui.PlayerHUD.phHolder._x = 25;
      game.gui.PlayerHUD.phHolder._y = 20;
      _root.trc(game.gui.PlayerHUD.phHolder);
      _root.trc(loader);
      loader.loadClip("scenes/islandLegendarySwords/playerHUD.swf", game.gui.PlayerHUD.phHolder);
   }
   static function ShowHUD()
   {
      game.gui.PlayerHUD.playerHUD.swords._visible = true;
      game.gui.PlayerHUD.playerHUD.crystals._visible = true;
      game.gui.PlayerHUD.playerHUD.sword._visible = true;
      game.gui.PlayerHUD.playerHUD.swords.menu.swordDisplay.SortAndDisplay();
      _root.trc("----------- Hud now Visible ----------");
   }
   static function InitHUD() /*: 4 */
   {
      _root.trc("--{" + game.gui.PlayerHUD.refresh);
      if(game.gui.PlayerHUD.refresh == undefined || game.gui.PlayerHUD.refresh == false)
      {
         _root.trc("--{Init Hud without refresh!}--");
         if(_root.camera.scene.char.avatar.FunBrain_so.data.LS_PlayerHealth != null)
         {
            game.gui.PlayerHUD.lastHealth = _root.camera.scene.char.avatar.FunBrain_so.data.LS_PlayerHealth;
         }
         else
         {
            game.gui.PlayerHUD.lastHealth = 100;
            _root.camera.scene.char.avatar.FunBrain_so.data.LS_PlayerHealth = 100;
            game.objects.CrystalManager.playerCrystalNum = 5;
            game.gui.PlayerHUD.playerHUD.crystals.crystalCount = game.objects.CrystalManager.playerCrystalNum;
            _root.camera.scene.char.avatar.FunBrain_so.data.LS_crystalNum = game.objects.CrystalManager.playerCrystalNum;
         }
      }
      else if(_root.camera.scene.char.avatar.FunBrain_so.data["LS_PlayerHealth_SAVE" + _root.camera.scene.roomName] != null)
      {
         _root.trc("--{Refreshed Scene! Read from saved PlayerHealth at beginning of the scene!}--");
         game.gui.PlayerHUD.lastHealth = _root.camera.scene.char.avatar.FunBrain_so.data["LS_PlayerHealth_SAVE" + _root.camera.scene.roomName];
         _root.camera.scene.char.avatar.FunBrain_so.data.LS_PlayerHealth = game.gui.PlayerHUD.lastHealth;
      }
      else
      {
         _root.trc("--{New Scene! Read from PlayerHealth SO!}--");
         game.gui.PlayerHUD.lastHealth = _root.camera.scene.char.avatar.FunBrain_so.data.LS_PlayerHealth;
         _root.camera.scene.char.avatar.FunBrain_so.data["LS_PlayerHealth_SAVE" + _root.camera.scene.roomName] = game.gui.PlayerHUD.lastHealth;
      }
      game.gui.PlayerHUD.savedHealth = game.gui.PlayerHUD.lastHealth;
      game.entities.EntityManager.player.hitPoints = game.gui.PlayerHUD.lastHealth;
      game.gui.PlayerHUD.origY = game.gui.PlayerHUD.playerHUD.sword._y;
      if(game.gui.PlayerHUD.refresh == undefined || game.gui.PlayerHUD.refresh == false)
      {
         game.gui.PlayerHUD.playerHUD.crystals.crystalCount = game.objects.CrystalManager.GetCrystalNum();
      }
      else if(_root.camera.scene.char.avatar.FunBrain_so.data["LS_CrystalNum_SAVE" + _root.camera.scene.roomName] != null)
      {
         _root.trc("--{Refreshed Scene! Read from saved CrystalNum at beginning of the scene!}--");
         game.gui.PlayerHUD.playerHUD.crystals.crystalCount = _root.camera.scene.char.avatar.FunBrain_so.data["LS_CrystalNum_SAVE" + _root.camera.scene.roomName];
         _root.camera.scene.char.avatar.FunBrain_so.data.LS_crystalNum = game.gui.PlayerHUD.playerHUD.crystals.crystalCount;
      }
      else
      {
         _root.trc("--{New Scene! Read from CrystalNum SO!}--");
         game.gui.PlayerHUD.playerHUD.crystals.crystalCount = game.objects.CrystalManager.GetCrystalNum();
         _root.camera.scene.char.avatar.FunBrain_so.data["LS_CrystalNum_SAVE" + _root.camera.scene.roomName] = game.gui.PlayerHUD.playerHUD.crystals.crystalCount;
      }
      game.gui.PlayerHUD.crystalNum = game.gui.PlayerHUD.playerHUD.crystals.crystalCount;
      game.objects.CrystalManager.playerCrystalNum = game.gui.PlayerHUD.crystalNum;
      _root.trc("<><> Crystal Num: " + game.gui.PlayerHUD.crystalNum + " : " + game.objects.CrystalManager.playerCrystalNum);
      game.objects.CrystalManager.savedCrystalNum = game.gui.PlayerHUD.playerHUD.crystals.crystalCount;
      game.gui.PlayerHUD.playerHUD.crystals.button.onRollOver = function() /*: 4 */
      {
         _root.pointer.gotoAndStop("click");
         com.greensock.TweenLite.to(game.gui.PlayerHUD.playerHUD.crystals.crystal, 0.3, {_xscale: 120, _yscale: 120});
      };
      game.gui.PlayerHUD.playerHUD.crystals.button.onRollOut = function() /*: 4 */
      {
         _root.pointer.gotoAndStop("arrow");
         com.greensock.TweenLite.to(game.gui.PlayerHUD.playerHUD.crystals.crystal, 0.3, {_xscale: 100, _yscale: 100});
      };
      game.gui.PlayerHUD.playerHUD.crystals.button.onRelease = game.gui.PlayerHUD.UseCrystal;
      game.gui.PlayerHUD.ttY = game.gui.PlayerHUD.playerHUD.toolTip._y;
      game.gui.PlayerHUD.playerHUD.toolTip._y += 75;
      if(!_root.camera.scene.char.avatar.checkEvent("LSSword1"))
      {
         game.gui.PlayerHUD.playerHUD.crystals._visible = false;
         game.gui.PlayerHUD.playerHUD.sword._visible = false;
         game.gui.PlayerHUD.playerHUD.swords._visible = false;
      }
      if(game.gui.PlayerHUD.lastHealth > 0)
      {
         game.gui.PlayerHUD.UpdateHealth(game.gui.PlayerHUD.lastHealth);
      }
      else
      {
         _root.trc(" &&&& Refresh Stats!");
         game.gui.PlayerHUD.lastHealth = 100;
         game.entities.EntityManager.player.hitPoints = game.gui.PlayerHUD.lastHealth;
         game.gui.PlayerHUD.UpdateHealth(game.gui.PlayerHUD.lastHealth);
         game.objects.CrystalManager.playerCrystalNum = 5;
         game.gui.PlayerHUD.playerHUD.crystals.crystalCount = game.objects.CrystalManager.playerCrystalNum;
         _root.camera.scene.char.avatar.FunBrain_so.data.LS_crystalNum = game.objects.CrystalManager.playerCrystalNum;
      }
      game.gui.BossHealth.InitMC(game.gui.PlayerHUD.playerHUD.bossHealth);
      if(_root.char.avatar.checkEvent("LSSword1") || game.gui.SwordSelection.checkItem(3245))
      {
         _root.trc("SHOW HUD!");
         game.gui.PlayerHUD.ShowHUD();
      }
      else
      {
         _root.trc("DON'T SHOW HUD!:" + game.gui.SwordSelection.checkItem(3245));
      }
      _root.trc("-- player HUD initiated!--");
   }
   static function ToolTip($tip, $time) /*: 6 4 5 */
   {
      _root.trc("-- TOOLTIP: " + $tip + " --");
      game.gui.PlayerHUD.playerHUD.toolTip._y = game.gui.PlayerHUD.ttY + 75;
      game.gui.PlayerHUD.playerHUD.toolTip.gotoAndStop($tip);
      game.gui.PlayerHUD.tween = new com.greensock.TweenLite(game.gui.PlayerHUD.playerHUD.toolTip, 1, {_y: game.gui.PlayerHUD.ttY, ease: com.greensock.easing.Elastic.easeOut});
      game.gui.PlayerHUD.timeTotal = $time * 30;
      game.gui.PlayerHUD.timeCount = 0;
      game.gui.PlayerHUD.playerHUD.toolTip.onEnterFrame = null;
      game.gui.PlayerHUD.playerHUD.toolTip.onEnterFrame = mx.utils.Delegate.create(game.gui.PlayerHUD.playerHUD.toolTip, game.gui.PlayerHUD.HoldTip);
   }
   static function HoldTip() /*: 2 */
   {
      game.gui.PlayerHUD.timeCount++;
      if(game.gui.PlayerHUD.timeCount >= game.gui.PlayerHUD.timeTotal)
      {
         game.gui.PlayerHUD.playerHUD.toolTip.onEnterFrame = null;
         game.gui.PlayerHUD.tween = new com.greensock.TweenLite(game.gui.PlayerHUD.playerHUD.toolTip, 1, {_y: game.gui.PlayerHUD.ttY + 75});
      }
   }
   static function GetCrystal()
   {
      game.objects.CrystalManager.playerCrystalNum++;
      game.gui.PlayerHUD.playerHUD.crystals.crystalCount = game.objects.CrystalManager.playerCrystalNum;
      _root.camera.scene.char.avatar.FunBrain_so.data.LS_crystalNum = game.objects.CrystalManager.playerCrystalNum;
      game.gui.PlayerHUD.PopCrystal();
   }
   static function UseCrystal()
   {
      if(game.gui.PlayerHUD.playerHUD.crystals.crystalCount > 0 && game.gui.PlayerHUD.lastHealth < 100)
      {
         game.entities.EntityManager.player.UpdateHealth(20);
         game.gui.PlayerHUD.PopCrystal();
         game.objects.CrystalManager.playerCrystalNum--;
         game.gui.PlayerHUD.playerHUD.crystals.crystalCount = game.objects.CrystalManager.playerCrystalNum;
         _root.camera.scene.char.avatar.FunBrain_so.data.LS_crystalNum = game.objects.CrystalManager.playerCrystalNum;
      }
   }
   static function PopCrystal() /*: 4 */
   {
      game.gui.PlayerHUD.playerHUD.crystals.crystal._xscale = 120;
      game.gui.PlayerHUD.playerHUD.crystals.crystal._yscale = 120;
      com.greensock.TweenLite.to(game.gui.PlayerHUD.playerHUD.crystals.crystal, 1, {_xscale: 100, _yscale: 100, ease: com.greensock.easing.Elastic.easeOut});
      game.gui.PlayerHUD.playerHUD.crystals.crystal.shine.gotoAndPlay(2);
   }
   static function UpdateHealth($amount) /*: 7 2 */
   {
      var _loc3_ = $amount / game.gui.PlayerHUD.MAX_HEALTH;
      if($amount < game.gui.PlayerHUD.lastHealth)
      {
         game.gui.PlayerHUD.playerHUD.sword._y += 4;
         com.greensock.TweenLite.to(game.gui.PlayerHUD.playerHUD.sword.health.bar, 1, {_width: 181 * _loc3_, ease: com.greensock.easing.Elastic.easeOut});
         com.greensock.TweenLite.to(game.gui.PlayerHUD.playerHUD.sword, 0.5, {_y: game.gui.PlayerHUD.origY, ease: com.greensock.easing.Elastic.easeOut});
      }
      else if($amount > game.gui.PlayerHUD.lastHealth)
      {
         com.greensock.TweenLite.to(game.gui.PlayerHUD.playerHUD.sword.health.bar, 0.5, {_width: 181 * _loc3_});
         game.gui.PlayerHUD.playerHUD.sword.health.shine.gotoAndPlay(2);
      }
      else
      {
         game.gui.PlayerHUD.playerHUD.sword.health.bar._width = 181 * _loc3_;
      }
      game.gui.PlayerHUD.lastHealth = $amount;
      _root.camera.scene.char.avatar.FunBrain_so.data.LS_PlayerHealth = game.gui.PlayerHUD.lastHealth;
      if($amount <= 0)
      {
         game.gui.PlayerHUD.Defeat();
      }
   }
   static function ShowSwords()
   {
      game.gui.PlayerHUD.playerHUD.swords.menu.swordDisplay.SortAndDisplay();
      game.gui.PlayerHUD.playerHUD.swords.menu.storePointer.play();
      game.gui.PlayerHUD.playerHUD.swords.play();
   }
   static function GetSword2()
   {
      game.gui.SwordSelection.SelectSwordByName("pSwish02");
      game.gui.PlayerHUD.playerHUD.swords.menu.swordDisplay.SortAndDisplay();
      game.gui.PlayerHUD.playerHUD.swords.play();
   }
   static function Defeat()
   {
      var cd = 0;
      var cdMax = 10;
      if(game.gui.PlayerHUD.defeated != true)
      {
         game.Controls.KillKeys();
         _root.camera.onEnterFrame = function()
         {
            cd++;
            if(cd >= cdMax)
            {
               _root.camera.scene.char.avatar.FunBrain_so.data.LS_crystalNum = game.objects.CrystalManager.savedCrystalNum;
               _root.camera.scene.char.avatar.FunBrain_so.data.LS_PlayerHealth = game.gui.PlayerHUD.savedHealth;
               game.objects.CrystalManager.RevertCrystals();
               _root.popup("LegendarySwords/Lose.swf", true, false, true);
            }
         };
         game.gui.PlayerHUD.defeated = true;
      }
   }
}
