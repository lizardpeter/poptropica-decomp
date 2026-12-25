package game.data.specialAbility.character
{
   import ash.core.Entity;
   import flash.geom.Point;
   import game.creators.scene.HitCreator;
   import game.data.scene.hit.HazardHitData;
   
   public class PlaceHazard extends PlaceObject
   {
      
      public var _knockBackVelocity:Array = new Array(400,400);
      
      public var _velocityByHitAngle:Boolean = true;
      
      public var _slipThrough:Boolean = false;
      
      public var _hitAudioFile:String;
      
      public function PlaceHazard()
      {
         super();
      }
      
      override protected function additionalSetup(groundEntity:Entity) : void
      {
         var hitCreator:HitCreator = new HitCreator();
         hitCreator.showHits = true;
         var hazardHitData:HazardHitData = new HazardHitData();
         hazardHitData.knockBackVelocity = new Point(_knockBackVelocity[0],_knockBackVelocity[1]);
         hazardHitData.knockBackCoolDown = 0.75;
         hazardHitData.velocityByHitAngle = _velocityByHitAngle;
         hazardHitData.slipThrough = _slipThrough;
         var hazardHit:Entity = hitCreator.createHit(_clip,"hazard",hazardHitData,super.group,true,true);
         if(_hitAudioFile)
         {
            hitCreator.addAudioToHit(hazardHit,_hitAudioFile);
         }
         hitCreator.createHit(_clip,"platform",null,super.group,true,true);
      }
   }
}

