class GridCell
{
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
      for(var _loc2_ = this.objects.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.objects[_loc2_] == obj)
         {
            this.objects.splice(_loc2_, 1);
            return;
         }
      }
   }
   function getObjects()
   {
      return this.objects;
   }
}
