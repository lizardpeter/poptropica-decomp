class game.objects.HealthCrystal extends game.objects.GameObject implements game.objects.IDestructable
{
   var hits;
   var hitsMax;
   var mc;
   var soName;
   var ttShown = false;
   function HealthCrystal($mc, $hits)
   {
      super($mc);
      this.soName = _root.camera.scene.roomName + $mc._name;
      if(game.gui.PlayerHUD.refresh == undefined || game.gui.PlayerHUD.refresh == false)
      {
         _root.trc("--{Init Crystal without refresh!}--");
         if(_root.camera.scene.char.avatar.FunBrain_so.data["LS_crystal_" + this.soName] != null)
         {
            this.hits = _root.camera.scene.char.avatar.FunBrain_so.data["LS_crystal_" + this.soName];
         }
         else
         {
            this.hits = $hits;
            _root.camera.scene.char.avatar.FunBrain_so.data["LS_crystal_" + this.soName] = this.hits;
         }
      }
      else
      {
         _root.trc("--{Refresh Crystal!}--");
         this.hits = $hits;
         _root.camera.scene.char.avatar.FunBrain_so.data["LS_crystal_" + this.soName] = this.hits;
      }
      game.objects.CrystalManager.SaveCrystal(this.soName);
      this.hitsMax = $hits;
      this.UpdateAppearance();
   }
   function Init()
   {
   }
   function WhoAmI()
   {
      _root.trc("I am a Health Crystal");
   }
   function GetMC()
   {
      return this.mc;
   }
   function GetEObject()
   {
      return new Object();
   }
   function TakeDamage()
   {
      if(!_root.camera.scene.char.avatar.checkEvent("LSCrystalHit") && this.ttShown == false)
      {
         game.gui.PlayerHUD.ToolTip("crystal2",4);
         _root.camera.scene.char.avatar.completeEvent("LSCrystalHit");
         this.ttShown = true;
      }
      if(this.hits > 0)
      {
         game.gui.PlayerHUD.GetCrystal();
      }
      this.Hit();
      this.hits = this.hits - 1;
      _root.camera.scene.char.avatar.FunBrain_so.data["LS_crystal_" + this.soName] = this.hits;
      _root.trc(_root.camera.scene.char.avatar.FunBrain_so.data["LS_crystal_" + this.soName]);
      this.UpdateAppearance();
   }
   function UpdateAppearance()
   {
      var _loc2_ = this.hits / this.hitsMax;
      if(this.hits <= 0)
      {
         this.mc.gotoAndStop(4);
         game.entities.EntityManager.RemoveDestructable(this);
      }
      else if(_loc2_ < 0.3)
      {
         this.mc.gotoAndStop(3);
      }
      else if(_loc2_ < 0.6)
      {
         this.mc.gotoAndStop(2);
      }
   }
   function Hit()
   {
      com.greensock.TweenLite.to(this.mc,0,{tint:16777215});
      com.greensock.TweenLite.to(this.mc,0.2,{tint:null});
   }
   function Destroy()
   {
      return new Object();
   }
}
