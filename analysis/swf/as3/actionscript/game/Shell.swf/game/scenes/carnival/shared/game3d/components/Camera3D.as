package game.scenes.carnival.shared.game3d.components
{
   import ash.core.Component;
   import flash.geom.Vector3D;
   
   public class Camera3D extends Component
   {
      
      private static var NextId:int = 0;
      
      private var _id:int = Camera3D.NextId++;
      
      public var location:Vector3D;
      
      public var axisX:Vector3D = new Vector3D(1,0,0);
      
      public var axisY:Vector3D = new Vector3D(0,1,0);
      
      public var axisZ:Vector3D = new Vector3D(0,0,1);
      
      public var active:Boolean = true;
      
      public var axisAlignedCamera:Boolean = true;
      
      public var _frustum:Frustum;
      
      public function Camera3D(x:Number = 0, y:Number = 0, z:Number = 0)
      {
         this.location = new Vector3D(x,y,z);
         super();
      }
      
      public function getScaleAtCameraZ(cz:Number) : Number
      {
         return this._frustum.focus_dist / (this._frustum.focus_dist - cz);
      }
      
      public function get id() : int
      {
         return this._id;
      }
   }
}

