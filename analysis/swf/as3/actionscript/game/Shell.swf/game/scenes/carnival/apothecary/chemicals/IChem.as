package game.scenes.carnival.apothecary.chemicals
{
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import nape.callbacks.CbType;
   import nape.phys.Body;
   
   public interface IChem
   {
      
      function get body() : Body;
      
      function set bondPoint(param1:Point) : void;
      
      function get bondPoint() : Point;
      
      function set compound(param1:Compound) : void;
      
      function get compound() : Compound;
      
      function get bodyDisplay() : DisplayObject;
      
      function set reactsWith(param1:Class) : void;
      
      function get reactsWith() : Class;
      
      function checkForCollisions() : void;
      
      function removeCollisions() : void;
      
      function get thisClass() : Class;
      
      function changeCBType(param1:CbType) : void;
      
      function get allowedReactions() : int;
      
      function get reactions() : Vector.<Object>;
      
      function set position(param1:String) : void;
      
      function get position() : String;
      
      function set reactive(param1:Boolean) : void;
      
      function get reactive() : Boolean;
      
      function set leftBondOffset(param1:Point) : void;
      
      function get leftBondOffset() : Point;
      
      function set rightBondOffset(param1:Point) : void;
      
      function get rightBondOffset() : Point;
      
      function bondOffset(param1:Point) : void;
      
      function resetBondOffset() : void;
      
      function set leftBondRotation(param1:Number) : void;
      
      function get leftBondRotation() : Number;
      
      function set rightBondRotation(param1:Number) : void;
      
      function get rightBondRotation() : Number;
      
      function bondRotation(param1:Number) : void;
      
      function resetBondRotation() : void;
   }
}

