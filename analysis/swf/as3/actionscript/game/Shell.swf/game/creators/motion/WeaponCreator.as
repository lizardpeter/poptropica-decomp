package game.creators.motion
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import game.components.entity.Sleep;
   import game.components.hit.Gun;
   import game.components.hit.WeaponControl;
   import game.components.hit.WeaponControlInput;
   import game.components.hit.WeaponSlots;
   import game.components.motion.RotateControl;
   import game.components.motion.TargetSpatial;
   import game.scene.template.AudioGroup;
   import game.scene.template.GunData;
   
   public class WeaponCreator
   {
      
      private var _projectileCreator:ProjectileCreator;
      
      public function WeaponCreator(param1:ProjectileCreator)
      {
         super();
      }
      
      public function makeGun(param1:Entity, param2:GunData, param3:AudioGroup = null) : void
      {
         var _loc7_:RotateControl = null;
         var _loc6_:WeaponSlots = null;
         if(param2.allowSleep)
         {
            param1.add(new Sleep(!param2.makeActive,param2.ignoreOffscreenSleep));
         }
         var _loc4_:Gun = param2.gunComponent;
         var _loc5_:WeaponControl = new WeaponControl();
         if(_loc4_.type == null)
         {
            _loc4_.type = "gun";
         }
         _loc5_.lockWhenInputInactive = param2.lockWhenInputInactive;
         if(param2.fireKey)
         {
            param1.add(new WeaponControlInput(param2.fireKey));
         }
         _loc5_.fire = param2.autoFire;
         param1.add(_loc4_);
         if(param2.target != null)
         {
            _loc7_ = new RotateControl();
            _loc7_.origin = param1.get(Spatial);
            _loc7_.targetInLocal = param2.targetInLocal;
            _loc7_.ease = 0.8;
            param1.add(_loc7_);
            param1.add(new TargetSpatial(param2.target));
         }
         param1.add(_loc5_);
         param1.add(new Id(_loc4_.type));
         if(param2.interactions != null)
         {
            InteractionCreator.addToEntity(param1,param2.interactions);
         }
         if(param2.addToSlot)
         {
            _loc6_ = param1.get(WeaponSlots);
            if(_loc6_ == null)
            {
               _loc6_ = new WeaponSlots();
               param1.add(_loc6_);
            }
            _loc6_.slots[_loc4_.type] = param1;
            if(param2.makeActive)
            {
               _loc6_.active = param1;
               _loc4_.state = "active";
            }
            else
            {
               _loc4_.state = "inactive";
            }
         }
         else
         {
            _loc4_.state = "active";
         }
         if(param3)
         {
            param3.addAudioToEntity(param1);
         }
      }
   }
}

