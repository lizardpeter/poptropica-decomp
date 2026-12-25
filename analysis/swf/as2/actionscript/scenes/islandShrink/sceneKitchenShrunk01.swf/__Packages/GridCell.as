class GridCell
{
   var objects;
   var pos;
   function GridCell(i)
   {
      this.pos = i;
      this.objects = [];
   }
   function addObject(obj)
   {
      this.objects.push(obj);
   }
   function removeObject(obj)
   {
      var _loc2_ = this.objects.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.objects[_loc2_] == obj)
         {
            this.objects.splice(_loc2_,1);
            return undefined;
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function getObjects()
   {
      return this.objects;
   }
}
