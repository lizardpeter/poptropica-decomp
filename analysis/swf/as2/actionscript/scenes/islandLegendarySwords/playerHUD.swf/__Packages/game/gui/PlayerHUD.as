class game.gui.PlayerHUD extends MovieClip
{
   var onLoadInit;
   static var lastHealth;
   static var origY;
   static var phHolder;
   static var playerHUD;
   static var savedHealth;
   static var ttY;
   static var tween;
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
         playerHUD = mc;
         InitHUD();
         if($tip != null)
         {
            ToolTip($tip,4);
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
      phHolder = _root.createEmptyMovieClip("pHealth",_root.popupBackDepth - 5);
      phHolder._x = 25;
      phHolder._y = 20;
      _root.trc(phHolder);
      _root.trc(loader);
      loader.loadClip("scenes/islandLegendarySwords/playerHUD.swf",phHolder);
   }
   static function ShowHUD()
   {
      playerHUD.swords._visible = true;
      playerHUD.crystals._visible = true;
      playerHUD.sword._visible = true;
      playerHUD.swords.menu.swordDisplay.SortAndDisplay();
      _root.trc("----------- Hud now Visible ----------");
   }
   static function InitHUD()
   {
      _root.trc("--{" + refresh);
      if(refresh == undefined || refresh == false)
      {
         _root.trc("--{Init Hud without refresh!}--");
         if(_root.camera.scene.char.avatar.FunBrain_so.data.LS_PlayerHealth != null)
         {
            lastHealth = _root.camera.scene.char.avatar.FunBrain_so.data.LS_PlayerHealth;
         }
         else
         {
            lastHealth = 100;
            _root.camera.scene.char.avatar.FunBrain_so.data.LS_PlayerHealth = 100;
            game.objects.CrystalManager.playerCrystalNum = 5;
            playerHUD.crystals.crystalCount = game.objects.CrystalManager.playerCrystalNum;
            _root.camera.scene.char.avatar.FunBrain_so.data.LS_crystalNum = game.objects.CrystalManager.playerCrystalNum;
         }
      }
      else if(_root.camera.scene.char.avatar.FunBrain_so.data["LS_PlayerHealth_SAVE" + _root.camera.scene.roomName] != null)
      {
         _root.trc("--{Refreshed Scene! Read from saved PlayerHealth at beginning of the scene!}--");
         lastHealth = _root.camera.scene.char.avatar.FunBrain_so.data["LS_PlayerHealth_SAVE" + _root.camera.scene.roomName];
         _root.camera.scene.char.avatar.FunBrain_so.data.LS_PlayerHealth = lastHealth;
      }
      else
      {
         _root.trc("--{New Scene! Read from PlayerHealth SO!}--");
         lastHealth = _root.camera.scene.char.avatar.FunBrain_so.data.LS_PlayerHealth;
         _root.camera.scene.char.avatar.FunBrain_so.data["LS_PlayerHealth_SAVE" + _root.camera.scene.roomName] = lastHealth;
      }
      savedHealth = lastHealth;
      game.entities.EntityManager.player.hitPoints = lastHealth;
      origY = playerHUD.sword._y;
      if(refresh == undefined || refresh == false)
      {
         playerHUD.crystals.crystalCount = game.objects.CrystalManager.GetCrystalNum();
      }
      else if(_root.camera.scene.char.avatar.FunBrain_so.data["LS_CrystalNum_SAVE" + _root.camera.scene.roomName] != null)
      {
         _root.trc("--{Refreshed Scene! Read from saved CrystalNum at beginning of the scene!}--");
         playerHUD.crystals.crystalCount = _root.camera.scene.char.avatar.FunBrain_so.data["LS_CrystalNum_SAVE" + _root.camera.scene.roomName];
         _root.camera.scene.char.avatar.FunBrain_so.data.LS_crystalNum = playerHUD.crystals.crystalCount;
      }
      else
      {
         _root.trc("--{New Scene! Read from CrystalNum SO!}--");
         playerHUD.crystals.crystalCount = game.objects.CrystalManager.GetCrystalNum();
         _root.camera.scene.char.avatar.FunBrain_so.data["LS_CrystalNum_SAVE" + _root.camera.scene.roomName] = playerHUD.crystals.crystalCount;
      }
      crystalNum = playerHUD.crystals.crystalCount;
      game.objects.CrystalManager.playerCrystalNum = crystalNum;
      _root.trc("<><> Crystal Num: " + crystalNum + " : " + game.objects.CrystalManager.playerCrystalNum);
      game.objects.CrystalManager.savedCrystalNum = playerHUD.crystals.crystalCount;
      playerHUD.crystals.button.onRollOver = function()
      {
         _root.pointer.gotoAndStop("click");
         com.greensock.TweenLite.to(playerHUD.crystals.crystal,0.3,{_xscale:120,_yscale:120});
      };
      playerHUD.crystals.button.onRollOut = function()
      {
         _root.pointer.gotoAndStop("arrow");
         com.greensock.TweenLite.to(playerHUD.crystals.crystal,0.3,{_xscale:100,_yscale:100});
      };
      playerHUD.crystals.button.onRelease = UseCrystal;
      ttY = playerHUD.toolTip._y;
      playerHUD.toolTip._y += 75;
      if(!_root.camera.scene.char.avatar.checkEvent("LSSword1"))
      {
         playerHUD.crystals._visible = false;
         playerHUD.sword._visible = false;
         playerHUD.swords._visible = false;
      }
      if(lastHealth > 0)
      {
         UpdateHealth(lastHealth);
      }
      else
      {
         _root.trc(" &&&& Refresh Stats!");
         lastHealth = 100;
         game.entities.EntityManager.player.hitPoints = lastHealth;
         UpdateHealth(lastHealth);
         game.objects.CrystalManager.playerCrystalNum = 5;
         playerHUD.crystals.crystalCount = game.objects.CrystalManager.playerCrystalNum;
         _root.camera.scene.char.avatar.FunBrain_so.data.LS_crystalNum = game.objects.CrystalManager.playerCrystalNum;
      }
      game.gui.BossHealth.InitMC(playerHUD.bossHealth);
      if(_root.char.avatar.checkEvent("LSSword1") || game.gui.SwordSelection.checkItem(3245))
      {
         _root.trc("SHOW HUD!");
         ShowHUD();
      }
      else
      {
         _root.trc("DON\'T SHOW HUD!:" + game.gui.SwordSelection.checkItem(3245));
      }
      _root.trc("-- player HUD initiated!--");
   }
   static function ToolTip($tip, $time)
   {
      _root.trc("-- TOOLTIP: " + $tip + " --");
      playerHUD.toolTip._y = ttY + 75;
      playerHUD.toolTip.gotoAndStop($tip);
      tween = new com.greensock.TweenLite(playerHUD.toolTip,1,{_y:ttY,ease:com.greensock.easing.Elastic.easeOut});
      timeTotal = $time * 30;
      timeCount = 0;
      playerHUD.toolTip.onEnterFrame = null;
      playerHUD.toolTip.onEnterFrame = mx.utils.Delegate.create(playerHUD.toolTip,HoldTip);
   }
   static function HoldTip()
   {
      timeCount++;
      if(timeCount >= timeTotal)
      {
         playerHUD.toolTip.onEnterFrame = null;
         tween = new com.greensock.TweenLite(playerHUD.toolTip,1,{_y:ttY + 75});
      }
   }
   static function GetCrystal()
   {
      game.objects.CrystalManager.playerCrystalNum++;
      playerHUD.crystals.crystalCount = game.objects.CrystalManager.playerCrystalNum;
      _root.camera.scene.char.avatar.FunBrain_so.data.LS_crystalNum = game.objects.CrystalManager.playerCrystalNum;
      PopCrystal();
   }
   static function UseCrystal()
   {
      if(playerHUD.crystals.crystalCount > 0 && lastHealth < 100)
      {
         game.entities.EntityManager.player.UpdateHealth(20);
         PopCrystal();
         game.objects.CrystalManager.playerCrystalNum--;
         playerHUD.crystals.crystalCount = game.objects.CrystalManager.playerCrystalNum;
         _root.camera.scene.char.avatar.FunBrain_so.data.LS_crystalNum = game.objects.CrystalManager.playerCrystalNum;
      }
   }
   static function PopCrystal()
   {
      playerHUD.crystals.crystal._xscale = 120;
      playerHUD.crystals.crystal._yscale = 120;
      com.greensock.TweenLite.to(playerHUD.crystals.crystal,1,{_xscale:100,_yscale:100,ease:com.greensock.easing.Elastic.easeOut});
      playerHUD.crystals.crystal.shine.gotoAndPlay(2);
   }
   static function UpdateHealth($amount)
   {
      var _loc3_ = $amount / MAX_HEALTH;
      if($amount < lastHealth)
      {
         playerHUD.sword._y += 4;
         com.greensock.TweenLite.to(playerHUD.sword.health.bar,1,{_width:181 * _loc3_,ease:com.greensock.easing.Elastic.easeOut});
         com.greensock.TweenLite.to(playerHUD.sword,0.5,{_y:origY,ease:com.greensock.easing.Elastic.easeOut});
      }
      else if($amount > lastHealth)
      {
         com.greensock.TweenLite.to(playerHUD.sword.health.bar,0.5,{_width:181 * _loc3_});
         playerHUD.sword.health.shine.gotoAndPlay(2);
      }
      else
      {
         playerHUD.sword.health.bar._width = 181 * _loc3_;
      }
      lastHealth = $amount;
      _root.camera.scene.char.avatar.FunBrain_so.data.LS_PlayerHealth = lastHealth;
      if($amount <= 0)
      {
         Defeat();
      }
   }
   static function ShowSwords()
   {
      playerHUD.swords.menu.swordDisplay.SortAndDisplay();
      playerHUD.swords.menu.storePointer.play();
      playerHUD.swords.play();
   }
   static function GetSword2()
   {
      game.gui.SwordSelection.SelectSwordByName("pSwish02");
      playerHUD.swords.menu.swordDisplay.SortAndDisplay();
      playerHUD.swords.play();
   }
   static function Defeat()
   {
      var cd = 0;
      var cdMax = 10;
      if(defeated != true)
      {
         game.Controls.KillKeys();
         _root.camera.onEnterFrame = function()
         {
            cd++;
            if(cd >= cdMax)
            {
               _root.camera.scene.char.avatar.FunBrain_so.data.LS_crystalNum = game.objects.CrystalManager.savedCrystalNum;
               _root.camera.scene.char.avatar.FunBrain_so.data.LS_PlayerHealth = savedHealth;
               game.objects.CrystalManager.RevertCrystals();
               _root.popup("LegendarySwords/Lose.swf",true,false,true);
            }
         };
         defeated = true;
      }
   }
}
