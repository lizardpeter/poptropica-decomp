package game.scenes.lands.shared.monsters
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Spatial;
   import game.scenes.lands.shared.classes.TileSelector;
   
   public class MonsterFollow extends Component
   {
      
      public const TARGET_ENTITY:int = 1;
      
      public const TARGET_TILE:int = 2;
      
      public var targetMode:int;
      
      public var _tileTarget:TileSelector;
      
      public var _target:Entity;
      
      public var _targetSpatial:Spatial;
      
      public var _distCheckTime:Number;
      
      public var _destCheckTime:Number;
      
      public var _maxDistanceSqr:Number = 250000;
      
      public var _arriveDistanceSqr:Number = 20;
      
      public var player_dx:Number;
      
      public var player_dy:Number;
      
      public function MonsterFollow(theTarget:Entity)
      {
         super();
         this._target = theTarget;
         this.targetMode = 1;
      }
      
      public function set tileTarget(tileSel:TileSelector) : void
      {
         this._tileTarget = tileSel;
         this.targetMode = 2;
      }
      
      public function get tileTarget() : TileSelector
      {
         return this._tileTarget;
      }
      
      public function set target(e:Entity) : void
      {
         this._target = e;
         this._targetSpatial = e.get(Spatial) as Spatial;
         this.targetMode = 1;
      }
      
      public function get target() : Entity
      {
         return this._target;
      }
      
      public function clearTarget() : void
      {
         this.targetMode = 0;
         this._targetSpatial = null;
         this._target = null;
      }
   }
}

