class ObjectManager
{
   var _numberOfObjects;
   function ObjectManager()
   {
      this._numberOfObjects = 0;
   }
   function getNewObjectID()
   {
      return this._numberOfObjects++;
   }
}
