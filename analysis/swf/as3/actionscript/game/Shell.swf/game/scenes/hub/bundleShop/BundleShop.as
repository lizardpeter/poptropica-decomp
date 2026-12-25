package game.scenes.hub.bundleShop
{
   import ash.core.Entity;
   import engine.components.Motion;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.Dialog;
   import game.components.entity.collider.ZoneCollider;
   import game.components.hit.Zone;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Proud;
   import game.data.bundles.BundleData;
   import game.data.scene.characterDialog.DialogData;
   import game.managers.BundleManager;
   import game.scene.template.PlatformerGameScene;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.Utils;
   
   public class BundleShop extends PlatformerGameScene
   {
      
      private var allBundlesPurchased:Boolean = false;
      
      private var _bundlesManager:BundleManager;
      
      public function BundleShop()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/hub/bundleShop/";
         super.init(container);
      }
      
      override public function destroy() : void
      {
         this.shellApi.eventTriggered.remove(this.eventTriggered);
         super.destroy();
      }
      
      override public function loaded() : void
      {
         if(!shellApi.getManager(BundleManager))
         {
            shellApi.addManager(new BundleManager());
         }
         this.shellApi.eventTriggered.add(this.eventTriggered);
         var bundleClip:MovieClip = super.getAsset("bundle_showcase.swf");
         var bundleGroup:BundleShowcase = new BundleShowcase(super._hitContainer,bundleClip);
         bundleGroup.ready.addOnce(setupScene);
         this.addChildGroup(bundleGroup);
         this.setupShopBrowsing();
      }
      
      private function setupShopBrowsing() : void
      {
         var zone:Zone = null;
         var entity:Entity = this.getEntityById("shopZone");
         if(entity)
         {
            trace("Entity");
            zone = entity.get(Zone);
            if(zone)
            {
               trace("Zone");
               zone.entered.add(this.startShopping);
               zone.exitted.add(this.stopShopping);
               this.shellApi.inputEntity.add(new ZoneCollider());
               this.shellApi.inputEntity.add(new Motion());
            }
         }
      }
      
      private function startShopping(zoneID:String, colliderID:String) : void
      {
         if(colliderID == "input")
         {
            SceneUtil.setCameraPoint(this,484,0);
         }
      }
      
      private function stopShopping(zoneID:String, colliderID:String) : void
      {
         if(colliderID == "input")
         {
            SceneUtil.setCameraTarget(this,this.player);
         }
      }
      
      private function setupScene(bundleShowcase:BundleShowcase) : void
      {
         _bundlesManager = shellApi.getManager(BundleManager) as BundleManager;
         bundleShowcase.onBundlePurchased.add(onBundlePurchased);
         var ownerClip:DisplayObjectContainer = EntityUtils.getDisplayObject(this.getEntityById("owner"));
         DisplayUtils.moveToOverUnder(ownerClip,EntityUtils.getDisplayObject(super.player),false);
         DisplayUtils.moveToOverUnder(bundleShowcase.groupContainer,ownerClip,false);
         this.setupShopOwner();
         super.loaded();
         this.setupShopBrowsing();
      }
      
      private function eventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var owner:Entity = null;
         if(event == "proud_pose")
         {
            owner = this.getEntityById("owner");
            CharUtils.setAnim(owner,Proud);
         }
      }
      
      private function setupShopOwner() : void
      {
         var owner:Entity = this.getEntityById("owner");
         var dialog:Dialog = owner.get(Dialog);
         dialog.replaceKeyword("[PlayerName]",this.shellApi.profileManager.active.avatarName);
         if(!this.shellApi.checkEvent("talked_to_shop_owner"))
         {
            dialog.say("welcome");
         }
         else if(this.checkIfAllPurchased())
         {
            dialog.sayById("social");
         }
         else
         {
            dialog.sayById("special");
            SceneUtil.addTimedEvent(this,new TimedEvent(30,0,this.sayRecomendDialog));
         }
      }
      
      private function onBundlePurchased(bundleData:BundleData) : void
      {
         var owner:Entity = this.getEntityById("owner");
         var dialog:Dialog = owner.get(Dialog);
         if(bundleData.free)
         {
            dialog.sayById("purchase");
         }
         else
         {
            dialog.sayById("free");
         }
         shellApi.track("BundlePurchased",bundleData.id);
         this.checkIfAllPurchased();
      }
      
      private function sayRecomendDialog() : void
      {
         var activeBundleId:String = null;
         var index2:int = 0;
         var purchased:Boolean = false;
         var string:String = null;
         var bundleData:BundleData = null;
         if(this.allBundlesPurchased)
         {
            return;
         }
         var owner:Entity = this.getEntityById("owner");
         var dialog:Dialog = owner.get(Dialog);
         var unownedBundleIds:Array = [];
         var ownedBundleIds:Array = this.shellApi.profileManager.active.bundlesOwned;
         var index1:int = _bundlesManager.totalActiveBundles - 1;
         while(index1 > -1)
         {
            purchased = false;
            activeBundleId = _bundlesManager.actveBundleDLCDatas[index1].id;
            index2 = ownedBundleIds.length - 1;
            while(index2 > -1)
            {
               if(activeBundleId == String(ownedBundleIds[index2]))
               {
                  purchased = true;
                  break;
               }
               index2--;
            }
            if(!purchased)
            {
               unownedBundleIds.push(activeBundleId);
            }
            index1--;
         }
         if(unownedBundleIds.length > 0)
         {
            string = DialogData(dialog.getDialog("recommend")).dialog;
            bundleData = _bundlesManager.getBundleData(unownedBundleIds[Utils.randInRange(0,unownedBundleIds.length - 1)]);
            if(bundleData)
            {
               string = string.replace("[BundleName]",bundleData.title);
               dialog._manualSay = string;
            }
         }
      }
      
      private function checkIfAllPurchased() : Boolean
      {
         var activeBundleId:String = null;
         var index2:int = 0;
         var purchased:Boolean = false;
         var ownedBundleIds:Array = this.shellApi.profileManager.active.bundlesOwned;
         var index1:int = _bundlesManager.totalActiveBundles - 1;
         index1;
         while(index1 > -1)
         {
            purchased = false;
            activeBundleId = _bundlesManager.actveBundleDLCDatas[index1].id;
            index2 = ownedBundleIds.length - 1;
            while(index2 > -1)
            {
               if(activeBundleId == String(ownedBundleIds[index2]))
               {
                  purchased = true;
                  break;
               }
               index2--;
            }
            if(!purchased)
            {
               return false;
            }
            index1--;
         }
         this.allBundlesPurchased = true;
         this.shellApi.triggerEvent("bundles_all_purchased");
         return true;
      }
   }
}

