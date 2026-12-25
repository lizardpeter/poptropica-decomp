package game.data.scene
{
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class SceneData
   {
      
      public var cameraLimits:Rectangle;
      
      public var bounds:Rectangle;
      
      public var assets:Array;
      
      public var data:Array;
      
      public var prefix:String;
      
      public var layers:Dictionary;
      
      public var absoluteFilePaths:Array;
      
      public var prependTypePath:Boolean;
      
      public var saveLocation:Boolean = true;
      
      public var sceneType:String = "default";
      
      public var noCharacters:Boolean = false;
      
      public var actId:String;
      
      public var suppressFollower:Boolean = false;
      
      public var hasPlayer:Boolean = true;
      
      public var startPosition:Point;
      
      public var startDirection:String;
      
      public var playerScale:Number = NaN;
      
      public function SceneData()
      {
         super();
      }
   }
}

