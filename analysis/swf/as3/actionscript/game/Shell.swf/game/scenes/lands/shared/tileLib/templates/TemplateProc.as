package game.scenes.lands.shared.tileLib.templates
{
   public class TemplateProc
   {
      
      public var file:String;
      
      public var templateX:int;
      
      public var templateY:int;
      
      public function TemplateProc(fileName:String, x:int, y:int)
      {
         super();
         this.file = fileName;
         this.templateX = x;
         this.templateY = y;
      }
   }
}

