class TrashCell
{
   static var LEFT = 1;
   static var RIGHT = 2;
   static var TOP = 4;
   static var BOTTOM = 8;
   function TrashCell(r, c) /*: 4 3 2 */
   {
      this.row = r;
      this.col = c;
      this.walls = 0;
   }
   function setObject(o)
   {
      this.obj = o;
   }
   function clearObject()
   {
      this.obj = null;
   }
   function getObject()
   {
      return this.obj;
   }
   function addWall(n)
   {
      this.walls |= n;
   }
   function getWalls()
   {
      return this.walls;
   }
}
