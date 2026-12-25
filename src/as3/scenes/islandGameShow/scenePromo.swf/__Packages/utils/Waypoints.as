class utils.Waypoints
{
   var _following = false;
   function Waypoints()
   {
      this._points = new Array();
      this._index = 0;
   }
   function follow(points, loop) /*: 4 3 2 */
   {
      this._index = 0;
      this._points = points.slice();
      this._destination = this._points[0];
      this._loop = loop;
      this._following = true;
   }
   function end()
   {
      this._following = false;
   }
   function next()
   {
      if(this._index < this._points.length - 1)
      {
         this._index++;
      }
      else if(this._loop)
      {
         this._index = 0;
      }
      else
      {
         this.end();
         return null;
      }
      this._destination = this._points[this._index];
      return this._destination;
   }
   function get destination()
   {
      return this._destination;
   }
   function get following()
   {
      return this._following;
   }
}
