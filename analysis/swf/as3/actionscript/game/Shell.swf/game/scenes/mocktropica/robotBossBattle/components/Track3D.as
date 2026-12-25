package game.scenes.mocktropica.robotBossBattle.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Spatial;
   
   public class Track3D extends Component
   {
      
      public var _trackSpatial:Spatial;
      
      public var _trackZ:ZDepthNumber;
      
      public var active:Boolean = false;
      
      public function Track3D(entity:Entity)
      {
         super();
         this.trackEntity(entity);
      }
      
      public function trackEntity(e:Entity) : void
      {
         this._trackSpatial = e.get(Spatial) as Spatial;
         this._trackZ = e.get(ZDepthNumber) as ZDepthNumber;
      }
   }
}

