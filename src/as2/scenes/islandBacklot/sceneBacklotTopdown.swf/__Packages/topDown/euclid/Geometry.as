class topDown.euclid.Geometry
{
   function Geometry()
   {
   }
   function testHit(g)
   {
      if(g instanceof topDown.euclid.Rect)
      {
         return this.testRect(g);
      }
      else if(g instanceof topDown.euclid.Circle)
      {
         return this.testCircle(g);
      }
      else
      {
      }
   }
   function getMoment()
   {
      return 1;
   }
   function orient()
   {
   }
   function getWidth()
   {
      return 0;
   }
   function getHeight()
   {
      return 0;
   }
   function scale()
   {
   }
   function rotate()
   {
   }
   function translate()
   {
   }
   function testRect()
   {
      return null;
   }
   function testCircle()
   {
      return null;
   }
}
