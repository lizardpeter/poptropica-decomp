package game.managers.interfaces
{
   import game.data.dlc.DLCContentData;
   
   public interface IDLCValidator
   {
      
      function validateContent(param1:DLCContentData, param2:Function) : void;
   }
}

