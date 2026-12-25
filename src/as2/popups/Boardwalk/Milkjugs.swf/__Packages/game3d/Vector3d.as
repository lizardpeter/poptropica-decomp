class game3d.Vector3d
{
   function Vector3d(a, b, c) /*: 5 4 3 2 */
   {
      this.x = a;
      this.y = b;
      this.z = c;
   }
   function doAdd(a, b, c) /*: 5 4 3 2 */
   {
      this.x += a;
      this.y += b;
      this.z += c;
   }
   function add(v)
   {
      this.x += v.x;
      this.y += v.y;
      this.z += v.z;
   }
   function doScale(s)
   {
      this.x *= s;
      this.y *= s;
      this.z *= s;
   }
   function bounce(v, damp)
   {
      if(damp == null)
      {
         damp = 1;
      }
      var _loc3_ = (0 - (this.x * v.x + this.y * v.y + this.z * v.z)) * damp;
      this.x -= 2 * _loc3_ * v.x;
      this.y -= 2 * _loc3_ * v.y;
      this.z -= 2 * _loc3_ * v.z;
   }
   function bounceOn(a, b, c, damp) /*: 7 6 5 4 3 */
   {
      if(damp == null)
      {
         damp = 1;
      }
      var _loc2_ = (0 - (this.x * a + this.y * b + this.z * c)) * damp;
      this.x -= 2 * _loc2_ * a;
      this.y -= 2 * _loc2_ * b;
      this.z -= 2 * _loc2_ * c;
   }
   function dot(v)
   {
      return this.x * v.x + this.y * v.y + this.z * v.z;
   }
   function dotWith(a, b, c) /*: 5 4 3 2 */
   {
      return a * this.x + b * this.y + c * this.z;
   }
   function cross(v)
   {
      return new game3d.Vector3d(this.y * v.z - v.y * this.z, this.x * v.z - v.x * this.z, this.x * v.y - v.x * this.y);
   }
   function getSum(v)
   {
      return new game3d.Vector3d(this.x + v.x, this.y + v.y, this.z + v.z);
   }
   function getScale(s)
   {
      return new game3d.Vector3d(s * this.x, s * this.y, s * this.z);
   }
   function len()
   {
      return Math.sqrt(this.x * this.x + this.y * this.y + this.z * this.z);
   }
   function sqLen()
   {
      return this.x * this.x + this.y * this.y + this.z * this.z;
   }
}
