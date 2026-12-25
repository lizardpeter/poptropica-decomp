class code.DartGame.GameObjects.DartboardSection
{
   function DartboardSection(container, value) /*: 4 3 2 */
   {
      this._container = container;
      this._value = value;
   }
   function get value()
   {
      return this._value;
   }
   function sectionContains(testPoint)
   {
      return this._container.hitTest(testPoint.x, testPoint.y, true);
   }
   function getLocation()
   {
      return new flash.geom.Point(this._container._x, this._container._y);
   }
}
