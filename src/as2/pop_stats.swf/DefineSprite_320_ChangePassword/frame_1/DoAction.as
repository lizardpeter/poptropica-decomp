function bitOR(a, b) /*: 5 4 3 */
{
   var _loc1_ = a & 1 | b & 1;
   var _loc2_ = a >>> 1 | b >>> 1;
   return _loc2_ << 1 | _loc1_;
}
function bitXOR(a, b) /*: 5 4 3 */
{
   var _loc1_ = a & 1 ^ b & 1;
   var _loc2_ = a >>> 1 ^ b >>> 1;
   return _loc2_ << 1 | _loc1_;
}
function bitAND(a, b) /*: 5 4 3 */
{
   var _loc1_ = a & 1 & (b & 1);
   var _loc2_ = a >>> 1 & b >>> 1;
   return _loc2_ << 1 | _loc1_;
}
function addme(x, y) /*: 5 4 3 */
{
   var _loc1_ = (x & 65535) + (y & 65535);
   var _loc2_ = (x >> 16) + (y >> 16) + (_loc1_ >> 16);
   return _loc2_ << 16 | _loc1_ & 65535;
}
function rhex(num)
{
   str = "";
   for(j = 0; j <= 3; j++)
   {
      str += hex_chr.charAt(num >> j * 8 + 4 & 15) + hex_chr.charAt(num >> j * 8 & 15);
   }
   return str;
}
function str2blks_MD5(str)
{
   nblk = (str.length + 8 >> 6) + 1;
   blks = new Array(nblk * 16);
   for(i = 0; i < nblk * 16; i++)
   {
      blks[i] = 0;
   }
   for(i = 0; i < str.length; i++)
   {
      blks[i >> 2] |= str.charCodeAt(i) << (str.length * 8 + i) % 4 * 8;
   }
   blks[i >> 2] |= 128 << (str.length * 8 + i) % 4 * 8;
   var _loc2_ = str.length * 8;
   blks[nblk * 16 - 2] = _loc2_ & 255;
   blks[nblk * 16 - 2] |= (_loc2_ >>> 8 & 255) << 8;
   blks[nblk * 16 - 2] |= (_loc2_ >>> 16 & 255) << 16;
   blks[nblk * 16 - 2] |= (_loc2_ >>> 24 & 255) << 24;
   return blks;
}
function rol(num, cnt)
{
   return num << cnt | num >>> 32 - cnt;
}
function cmn(q, a, b, x, s, t) /*: 7 5 4 2 6 3 1 */
{
   return addme(rol(addme(addme(a, q), addme(x, t)), s), b);
}
function ff(a, b, c, d, x, s, t) /*: 8 6 1 3 2 7 5 4 */
{
   return cmn(bitOR(bitAND(b, c), bitAND(b ^ 4294967295.0, d)), a, b, x, s, t);
}
function gg(a, b, c, d, x, s, t) /*: 8 6 2 3 1 7 5 4 */
{
   return cmn(bitOR(bitAND(b, d), bitAND(c, d ^ 4294967295.0)), a, b, x, s, t);
}
function hh(a, b, c, d, x, s, t) /*: 8 6 1 3 2 7 5 4 */
{
   return cmn(bitXOR(bitXOR(b, c), d), a, b, x, s, t);
}
function ii(a, b, c, d, x, s, t) /*: 8 6 1 3 2 7 5 4 */
{
   return cmn(bitXOR(c, bitOR(b, d ^ 4294967295.0)), a, b, x, s, t);
}
function calcMD5(str)
{
   x = str2blks_MD5(str);
   a = 1732584193;
   b = -271733879;
   c = -1732584194;
   d = 271733878;
   var _loc1_ = undefined;
   for(i = 0; i < x.length; i += 16)
   {
      olda = a;
      oldb = b;
      oldc = c;
      oldd = d;
      _loc1_ = 0;
      a = ff(a, b, c, d, x[i + 0], 7, -680876936);
      d = ff(d, a, b, c, x[i + 1], 12, -389564586);
      c = ff(c, d, a, b, x[i + 2], 17, 606105819);
      b = ff(b, c, d, a, x[i + 3], 22, -1044525330);
      a = ff(a, b, c, d, x[i + 4], 7, -176418897);
      d = ff(d, a, b, c, x[i + 5], 12, 1200080426);
      c = ff(c, d, a, b, x[i + 6], 17, -1473231341);
      b = ff(b, c, d, a, x[i + 7], 22, -45705983);
      a = ff(a, b, c, d, x[i + 8], 7, 1770035416);
      d = ff(d, a, b, c, x[i + 9], 12, -1958414417);
      c = ff(c, d, a, b, x[i + 10], 17, -42063);
      b = ff(b, c, d, a, x[i + 11], 22, -1990404162);
      a = ff(a, b, c, d, x[i + 12], 7, 1804603682);
      d = ff(d, a, b, c, x[i + 13], 12, -40341101);
      c = ff(c, d, a, b, x[i + 14], 17, -1502002290);
      b = ff(b, c, d, a, x[i + 15], 22, 1236535329);
      a = gg(a, b, c, d, x[i + 1], 5, -165796510);
      d = gg(d, a, b, c, x[i + 6], 9, -1069501632);
      c = gg(c, d, a, b, x[i + 11], 14, 643717713);
      b = gg(b, c, d, a, x[i + 0], 20, -373897302);
      a = gg(a, b, c, d, x[i + 5], 5, -701558691);
      d = gg(d, a, b, c, x[i + 10], 9, 38016083);
      c = gg(c, d, a, b, x[i + 15], 14, -660478335);
      b = gg(b, c, d, a, x[i + 4], 20, -405537848);
      a = gg(a, b, c, d, x[i + 9], 5, 568446438);
      d = gg(d, a, b, c, x[i + 14], 9, -1019803690);
      c = gg(c, d, a, b, x[i + 3], 14, -187363961);
      b = gg(b, c, d, a, x[i + 8], 20, 1163531501);
      a = gg(a, b, c, d, x[i + 13], 5, -1444681467);
      d = gg(d, a, b, c, x[i + 2], 9, -51403784);
      c = gg(c, d, a, b, x[i + 7], 14, 1735328473);
      b = gg(b, c, d, a, x[i + 12], 20, -1926607734);
      a = hh(a, b, c, d, x[i + 5], 4, -378558);
      d = hh(d, a, b, c, x[i + 8], 11, -2022574463);
      c = hh(c, d, a, b, x[i + 11], 16, 1839030562);
      b = hh(b, c, d, a, x[i + 14], 23, -35309556);
      a = hh(a, b, c, d, x[i + 1], 4, -1530992060);
      d = hh(d, a, b, c, x[i + 4], 11, 1272893353);
      c = hh(c, d, a, b, x[i + 7], 16, -155497632);
      b = hh(b, c, d, a, x[i + 10], 23, -1094730640);
      a = hh(a, b, c, d, x[i + 13], 4, 681279174);
      d = hh(d, a, b, c, x[i + 0], 11, -358537222);
      c = hh(c, d, a, b, x[i + 3], 16, -722521979);
      b = hh(b, c, d, a, x[i + 6], 23, 76029189);
      a = hh(a, b, c, d, x[i + 9], 4, -640364487);
      d = hh(d, a, b, c, x[i + 12], 11, -421815835);
      c = hh(c, d, a, b, x[i + 15], 16, 530742520);
      b = hh(b, c, d, a, x[i + 2], 23, -995338651);
      a = ii(a, b, c, d, x[i + 0], 6, -198630844);
      d = ii(d, a, b, c, x[i + 7], 10, 1126891415);
      c = ii(c, d, a, b, x[i + 14], 15, -1416354905);
      b = ii(b, c, d, a, x[i + 5], 21, -57434055);
      a = ii(a, b, c, d, x[i + 12], 6, 1700485571);
      d = ii(d, a, b, c, x[i + 3], 10, -1894986606);
      c = ii(c, d, a, b, x[i + 10], 15, -1051523);
      b = ii(b, c, d, a, x[i + 1], 21, -2054922799);
      a = ii(a, b, c, d, x[i + 8], 6, 1873313359);
      d = ii(d, a, b, c, x[i + 15], 10, -30611744);
      c = ii(c, d, a, b, x[i + 6], 15, -1560198380);
      b = ii(b, c, d, a, x[i + 13], 21, 1309151649);
      a = ii(a, b, c, d, x[i + 4], 6, -145523070);
      d = ii(d, a, b, c, x[i + 11], 10, -1120210379);
      c = ii(c, d, a, b, x[i + 2], 15, 718787259);
      b = ii(b, c, d, a, x[i + 9], 21, -343485551);
      a = addme(a, olda);
      b = addme(b, oldb);
      c = addme(c, oldc);
      d = addme(d, oldd);
   }
   return rhex(a) + rhex(b) + rhex(c) + rhex(d);
}
function hex_md5(s)
{
   return binl2hex(core_md5(str2binl(s), s.length * chrsz));
}
function b64_md5(s)
{
   return binl2b64(core_md5(str2binl(s), s.length * chrsz));
}
function str_md5(s)
{
   return binl2str(core_md5(str2binl(s), s.length * chrsz));
}
function hex_hmac_md5(key, data)
{
   return binl2hex(core_hmac_md5(key, data));
}
function b64_hmac_md5(key, data)
{
   return binl2b64(core_hmac_md5(key, data));
}
function str_hmac_md5(key, data)
{
   return binl2str(core_hmac_md5(key, data));
}
function md5_vm_test()
{
   return hex_md5("abc") == "900150983cd24fb0d6963f7d28e17f72";
}
function core_md5(x, len)
{
   x[len >> 5] |= 128 << len % 32;
   x[(len + 64 >>> 9 << 4) + 14] = len;
   var _loc4_ = 1732584193;
   var _loc3_ = -271733879;
   var _loc2_ = -1732584194;
   var _loc1_ = 271733878;
   for(var _loc5_ = 0; _loc5_ < x.length; _loc5_ += 16)
   {
      _loc10_ = _loc4_;
      _loc9_ = _loc3_;
      _loc8_ = _loc2_;
      _loc7_ = _loc1_;
      _loc4_ = md5_ff(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 0], 7, -680876936);
      _loc1_ = md5_ff(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 1], 12, -389564586);
      _loc2_ = md5_ff(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 2], 17, 606105819);
      _loc3_ = md5_ff(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 3], 22, -1044525330);
      _loc4_ = md5_ff(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 4], 7, -176418897);
      _loc1_ = md5_ff(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 5], 12, 1200080426);
      _loc2_ = md5_ff(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 6], 17, -1473231341);
      _loc3_ = md5_ff(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 7], 22, -45705983);
      _loc4_ = md5_ff(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 8], 7, 1770035416);
      _loc1_ = md5_ff(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 9], 12, -1958414417);
      _loc2_ = md5_ff(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 10], 17, -42063);
      _loc3_ = md5_ff(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 11], 22, -1990404162);
      _loc4_ = md5_ff(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 12], 7, 1804603682);
      _loc1_ = md5_ff(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 13], 12, -40341101);
      _loc2_ = md5_ff(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 14], 17, -1502002290);
      _loc3_ = md5_ff(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 15], 22, 1236535329);
      _loc4_ = md5_gg(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 1], 5, -165796510);
      _loc1_ = md5_gg(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 6], 9, -1069501632);
      _loc2_ = md5_gg(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 11], 14, 643717713);
      _loc3_ = md5_gg(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 0], 20, -373897302);
      _loc4_ = md5_gg(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 5], 5, -701558691);
      _loc1_ = md5_gg(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 10], 9, 38016083);
      _loc2_ = md5_gg(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 15], 14, -660478335);
      _loc3_ = md5_gg(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 4], 20, -405537848);
      _loc4_ = md5_gg(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 9], 5, 568446438);
      _loc1_ = md5_gg(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 14], 9, -1019803690);
      _loc2_ = md5_gg(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 3], 14, -187363961);
      _loc3_ = md5_gg(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 8], 20, 1163531501);
      _loc4_ = md5_gg(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 13], 5, -1444681467);
      _loc1_ = md5_gg(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 2], 9, -51403784);
      _loc2_ = md5_gg(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 7], 14, 1735328473);
      _loc3_ = md5_gg(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 12], 20, -1926607734);
      _loc4_ = md5_hh(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 5], 4, -378558);
      _loc1_ = md5_hh(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 8], 11, -2022574463);
      _loc2_ = md5_hh(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 11], 16, 1839030562);
      _loc3_ = md5_hh(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 14], 23, -35309556);
      _loc4_ = md5_hh(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 1], 4, -1530992060);
      _loc1_ = md5_hh(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 4], 11, 1272893353);
      _loc2_ = md5_hh(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 7], 16, -155497632);
      _loc3_ = md5_hh(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 10], 23, -1094730640);
      _loc4_ = md5_hh(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 13], 4, 681279174);
      _loc1_ = md5_hh(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 0], 11, -358537222);
      _loc2_ = md5_hh(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 3], 16, -722521979);
      _loc3_ = md5_hh(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 6], 23, 76029189);
      _loc4_ = md5_hh(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 9], 4, -640364487);
      _loc1_ = md5_hh(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 12], 11, -421815835);
      _loc2_ = md5_hh(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 15], 16, 530742520);
      _loc3_ = md5_hh(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 2], 23, -995338651);
      _loc4_ = md5_ii(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 0], 6, -198630844);
      _loc1_ = md5_ii(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 7], 10, 1126891415);
      _loc2_ = md5_ii(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 14], 15, -1416354905);
      _loc3_ = md5_ii(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 5], 21, -57434055);
      _loc4_ = md5_ii(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 12], 6, 1700485571);
      _loc1_ = md5_ii(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 3], 10, -1894986606);
      _loc2_ = md5_ii(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 10], 15, -1051523);
      _loc3_ = md5_ii(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 1], 21, -2054922799);
      _loc4_ = md5_ii(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 8], 6, 1873313359);
      _loc1_ = md5_ii(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 15], 10, -30611744);
      _loc2_ = md5_ii(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 6], 15, -1560198380);
      _loc3_ = md5_ii(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 13], 21, 1309151649);
      _loc4_ = md5_ii(_loc4_, _loc3_, _loc2_, _loc1_, x[_loc5_ + 4], 6, -145523070);
      _loc1_ = md5_ii(_loc1_, _loc4_, _loc3_, _loc2_, x[_loc5_ + 11], 10, -1120210379);
      _loc2_ = md5_ii(_loc2_, _loc1_, _loc4_, _loc3_, x[_loc5_ + 2], 15, 718787259);
      _loc3_ = md5_ii(_loc3_, _loc2_, _loc1_, _loc4_, x[_loc5_ + 9], 21, -343485551);
      _loc4_ = safe_add(_loc4_, _loc10_);
      _loc3_ = safe_add(_loc3_, _loc9_);
      _loc2_ = safe_add(_loc2_, _loc8_);
      _loc1_ = safe_add(_loc1_, _loc7_);
   }
   return Array(_loc4_, _loc3_, _loc2_, _loc1_);
}
function md5_cmn(q, a, b, x, s, t) /*: 7 5 4 2 6 3 1 */
{
   return safe_add(bit_rol(safe_add(safe_add(a, q), safe_add(x, t)), s), b);
}
function md5_ff(a, b, c, d, x, s, t) /*: 8 6 1 3 2 7 5 4 */
{
   return md5_cmn(b & c | (b ^ 4294967295.0) & d, a, b, x, s, t);
}
function md5_gg(a, b, c, d, x, s, t) /*: 8 6 2 3 1 7 5 4 */
{
   return md5_cmn(b & d | c & (d ^ 4294967295.0), a, b, x, s, t);
}
function md5_hh(a, b, c, d, x, s, t) /*: 8 6 1 3 2 7 5 4 */
{
   return md5_cmn(b ^ c ^ d, a, b, x, s, t);
}
function md5_ii(a, b, c, d, x, s, t) /*: 8 6 1 3 2 7 5 4 */
{
   return md5_cmn(c ^ (b | d ^ 4294967295.0), a, b, x, s, t);
}
function core_hmac_md5(key, data)
{
   var _loc2_ = str2binl(key);
   if(_loc2_.length > 16)
   {
      _loc2_ = core_md5(_loc2_, key.length * chrsz);
   }
   var _loc3_ = Array(16);
   var _loc4_ = Array(16);
   for(var _loc1_ = 0; _loc1_ < 16; _loc1_++)
   {
      _loc3_[_loc1_] = _loc2_[_loc1_] ^ 909522486;
      _loc4_[_loc1_] = _loc2_[_loc1_] ^ 1549556828;
   }
   var _loc5_ = core_md5(_loc3_.concat(str2binl(data)), 512 + data.length * chrsz);
   return core_md5(_loc4_.concat(_loc5_), 640);
}
function safe_add(x, y) /*: 5 4 3 */
{
   var _loc1_ = (x & 65535) + (y & 65535);
   var _loc2_ = (x >> 16) + (y >> 16) + (_loc1_ >> 16);
   return _loc2_ << 16 | _loc1_ & 65535;
}
function bit_rol(num, cnt)
{
   return num << cnt | num >>> 32 - cnt;
}
function str2binl(str)
{
   var _loc3_ = Array();
   var _loc4_ = (1 << chrsz) - 1;
   for(var _loc1_ = 0; _loc1_ < str.length * chrsz; _loc1_ += chrsz)
   {
      _loc3_[_loc1_ >> 5] |= (str.charCodeAt(_loc1_ / chrsz) & _loc4_) << _loc1_ % 32;
   }
   return _loc3_;
}
function binl2str(bin)
{
   var _loc3_ = "";
   var _loc4_ = (1 << chrsz) - 1;
   for(var _loc1_ = 0; _loc1_ < bin.length * 32; _loc1_ += chrsz)
   {
      _loc3_ += String.fromCharCode(bin[_loc1_ >> 5] >>> _loc1_ % 32 & _loc4_);
   }
   return _loc3_;
}
function binl2hex(binarray)
{
   var _loc3_ = hexcase ? "0123456789ABCDEF" : "0123456789abcdef";
   var _loc4_ = "";
   for(var _loc1_ = 0; _loc1_ < binarray.length * 4; _loc1_++)
   {
      _loc4_ += _loc3_.charAt(binarray[_loc1_ >> 2] >> _loc1_ % 4 * 8 + 4 & 15) + _loc3_.charAt(binarray[_loc1_ >> 2] >> _loc1_ % 4 * 8 & 15);
   }
   return _loc4_;
}
function binl2b64(binarray)
{
   var _loc6_ = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
   var _loc4_ = "";
   for(var _loc2_ = 0; _loc2_ < binarray.length * 4; _loc2_ += 3)
   {
      _loc5_ = (binarray[_loc2_ >> 2] >> 8 * (_loc2_ % 4) & 255) << 16 | (binarray[_loc2_ + 1 >> 2] >> 8 * ((_loc2_ + 1) % 4) & 255) << 8 | binarray[_loc2_ + 2 >> 2] >> 8 * ((_loc2_ + 2) % 4) & 255;
      for(_loc1_ = 0; _loc1_ < 4; _loc1_++)
      {
         if(_loc2_ * 8 + _loc1_ * 6 > binarray.length * 32)
         {
            _loc4_ += b64pad;
         }
         else
         {
            _loc4_ += _loc6_.charAt(_loc5_ >> 6 * (3 - _loc1_) & 63);
         }
      }
   }
   return _loc4_;
}
function updateErrorText(error)
{
   passwordErrorTxt.text = error;
}
function updateEmail()
{
   if(emailBtn._alpha != 100)
   {
      return;
   }
   if(IparentEmail.text == "")
   {
      emailErrorTxt.text = "Please enter a Parent Email Address.";
      return;
   }
   if(!checkEmailString(IparentEmail.text))
   {
      emailErrorTxt.text = "The Parent Email address is not valid.";
      return;
   }
   parentEmailAccepted();
}
function checkParentEmailStatus()
{
   sender = new LoadVars();
   sender.login = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.login;
   sender.pass_hash = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.password;
   sender.dbid = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.dbid;
   sender.parent_email = IparentEmail.text;
   sender.action = "hasParentEmail";
   sender.sendAndLoad(com.poptropica.models.PopModelConst.prefix + "/store/password_recovery.php", gParentEmailStatusReciever, "POST");
}
function parentEmailAccepted()
{
   if(gLastParentEmailSent != IparentEmail.text)
   {
      gLastParentEmailSent = IparentEmail.text;
      sender = new LoadVars();
      sender.login = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.login;
      sender.pass_hash = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.password;
      sender.dbid = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.dbid;
      sender.parent_email = IparentEmail.text;
      sender.action = "insertParentEmail";
      sender.sendAndLoad(com.poptropica.models.PopModelConst.prefix + "/store/password_recovery.php", gParentEmailReciever, "POST");
      emailBtn._alpha = 40;
   }
   else
   {
      hideErrorMessage();
   }
}
function revealErrorMessage()
{
   emailBtn._alpha = 100;
   gWaitingForErrorMessage = false;
   _root.takeClick._visible = false;
   popController.setPointerDisplay("arrow");
   emailErrorTxt.text = gEmailStatusMessage;
}
function hideErrorMessage()
{
   if(!gWaitingForErrorMessage)
   {
      gWaitingForErrorMessage = true;
      emailBtn._alpha = 40;
      _root.takeClick._visible = true;
      gEmailStatusMessage = emailErrorTxt.text;
      emailErrorTxt.text = "";
      setTimeout(revealErrorMessage, ERROR_MESSAGE_TIMEOUT);
   }
}
function checkEmailString(email)
{
   var _loc3_ = "^[^@ ]+\\@[-\\d\\w]+(\\.[-\\d\\w]+)+$";
   var _loc2_ = "gim";
   var _loc1_ = new RegExp(_loc3_, _loc2_);
   return _loc1_.test(email);
}
function checkErrorMessage(error)
{
   if(error == "wrongpass" || error.charAt(0) == "w")
   {
      updateErrorText("Sorry, your password is incorrect.");
   }
   else if(error == "nologin" || error.charAt(0) == "n")
   {
      updateErrorText("Enter your name, please.");
   }
   else
   {
      updateErrorText("An error while connecting to database occurred. Try a bit later.");
   }
}
function isHere(where, what)
{
   what = getString(what);
   if(where.indexOf(what) != -1 || where.indexOf(what.split("").reverse().join("")) != -1)
   {
      return true;
   }
   return false;
}
function getString(str)
{
   for(var _loc3_ = str.length; str.charCodeAt(_loc3_ - 1) > 47 && str.charCodeAt(_loc3_ - 1) < 58 && _loc3_ > 0; _loc3_--)
   {
   }
   str = str.substr(0, _loc3_);
   for(var _loc2_ = 0; str.charCodeAt(_loc2_) > 47 && str.charCodeAt(_loc2_) < 58 && _loc2_ <= str.length; _loc2_++)
   {
   }
   return str.substr(_loc2_, str.length - _loc2_);
}
function memDataInit() /*: 6 */
{
   var _this = this;
   var _loc2_ = new LoadVars();
   var receiver = new LoadVars();
   receiver.onLoad = function(success)
   {
      var _loc2_ = receiver.memdate;
      var _loc1_ = receiver.renewdate;
      _this.processMemType(receiver.memstatus, _loc2_, _loc1_);
   };
   var _loc3_ = com.poptropica.models.PopModel.getInstance();
   _loc2_.login = uname_txt.text = _loc3_.poptropica_user.login;
   _loc2_.pass_hash = _loc3_.poptropica_user.password_hash;
   _loc2_.dbid = parseInt(_loc3_.db_id);
   trace("pop_stats memDataInit() uses prefix |" + com.poptropica.models.PopModelConst.prefix + "|");
   _loc2_.sendAndLoad(com.poptropica.models.PopModelConst.prefix + "/get_vindicia_mem_status.php", receiver, "POST");
}
function processMemType(type, memdate, renewdate) /*: 4 3 2 1 */
{
   switch(type)
   {
      case "expired":
         memstatus_txt.text = "Cancelled";
         renewmsg_txt.text = "Expired On";
         renewdate_txt.text = formatDate(memdate);
         buyBtn._visible = true;
         buyBtn.onRollOver = rollOverEvt;
         buyBtn.onRollOut = rollOutEvt;
         buyBtn.onPress = buyClick;
         break;
      case "active-renew":
         memstatus_txt.text = "Active";
         renewmsg_txt.text = "Will Renew On";
         renewdate_txt.text = formatDate(renewdate);
         cancelBtn._visible = true;
         cancelBtn.onRollOver = rollOverEvt;
         cancelBtn.onRollOut = rollOutEvt;
         cancelBtn.onPress = cancelClick;
         break;
      case "active-pending":
         memstatus_txt.text = "Active";
         renewmsg_txt.text = "Will Renew On";
         renewdate_txt.text = formatDate(renewdate);
         output_message._visible = true;
         output_message.output_txt.text = "Please check back in 24 hrs to cancel";
         break;
      case "active-norenew":
         memstatus_txt.text = "Active";
         renewmsg_txt.text = "Expires On";
         renewdate_txt.text = formatDate(memdate);
         renewBtn._visible = false;
         renewBtn.onRollOver = rollOverEvt;
         renewBtn.onRollOut = rollOutEvt;
         renewBtn.onPress = buyClick;
         break;
      case "notmember":
         memstatus_txt.text = "Nonmember";
         renewmsg_txt.text = "";
         renewdate_txt.text = "";
         buyBtn._visible = true;
         buyBtn.onRollOver = rollOverEvt;
         buyBtn.onRollOut = rollOutEvt;
         buyBtn.onPress = buyClick;
         break;
      default:
         memstatus_txt.text = type;
         break;
   }
}
function rollOverEvt()
{
   com.poptropica.controllers.PopController.getInstance().setPointerDisplay("click");
}
function rollOutEvt()
{
   com.poptropica.controllers.PopController.getInstance().setPointerDisplay("arrow");
}
function buyClick()
{
   getURL("store/buy-membership.html", "_blank");
}
function cancelClick()
{
   com.poptropica.controllers.PopController.getInstance().setPointerDisplay("arrow");
   cancelBtn.onPress = cancelBtn.onRollOver = cancelBtn.onRollOut = null;
   cancel_confirm._visible = true;
   cancel_confirm.noBtn.onRollOver = cancel_confirm.yesBtn.onRollOver = rollOverEvt;
   cancel_confirm.noBtn.onRollOut = cancel_confirm.yesBtn.onRollOut = rollOutEvt;
   cancel_confirm.noBtn.onPress = closeCancelPanel;
   cancel_confirm.yesBtn.onPress = sendCancelToServer;
}
function closeCancelPanel()
{
   com.poptropica.controllers.PopController.getInstance().setPointerDisplay("arrow");
   this.onPress = this.onRollOver = this.onRollOut = null;
   this._parent.yesBtn.onPress = this._parent.yesBtn.onRollOver = this._parent.yesBtn.onRollOut = null;
   this._parent._visible = false;
   this._parent._parent.cancelBtn.onRollOver = rollOverEvt;
   this._parent._parent.cancelBtn.onRollOut = rollOutEvt;
   this._parent._parent.cancelBtn.onPress = cancelClick;
}
function sendCancelToServer()
{
   com.poptropica.controllers.PopController.getInstance().setPointerDisplay("arrow");
   this.onPress = this.onRollOver = this.onRollOut = null;
   this._parent.noBtn.onPress = this._parent.noBtn.onRollOver = this._parent.noBtn.onRollOut = null;
   this._parent._visible = false;
   this._parent._parent.output_message._visible = true;
   if(this._parent.pass_confirm_txt.text == "")
   {
      this._parent._parent.output_message.output_txt.text = "You must re-enter your password";
      this._parent._parent.waitRemoveOutputMessage();
      return;
   }
   this._parent._parent.output_message.output_txt.text = "processing...";
   com.poptropica.controllers.PopController.getInstance().setPointerDisplay("loading");
   _this = this;
   var _loc2_ = new LoadVars();
   var receiver = new LoadVars();
   receiver.onLoad = function(success)
   {
      com.poptropica.controllers.PopController.getInstance().setPointerDisplay("arrow");
      if(success)
      {
         if(receiver.message)
         {
            _this._parent._parent.output_message.output_txt.text = "ERROR: " + receiver.message;
            _this._parent._parent.waitRemoveOutputMessage();
         }
         else
         {
            _this._parent._parent.output_message.output_txt.text = "Your membership auto-renewal is successfully cancelled";
            _this._parent._parent.cancelBtn._visible = false;
            _this._parent._parent.memstatus_txt.txt = "Cancelled";
            _this._parent._parent.renewmsg_txt.text = "Expires On";
         }
      }
      else
      {
         _this._parent._parent.output_message.output_txt.text = "Renewal cancellation failed";
         _this._parent._parent.waitRemoveOutputMessage();
      }
   };
   var _loc3_ = com.poptropica.models.PopModel.getInstance();
   _loc2_.login = uname_txt.text = _loc3_.poptropica_user.login;
   _loc2_.pass_hash = calcMD5(this._parent.pass_confirm_txt.text.toLowerCase());
   _loc2_.sendAndLoad(com.poptropica.models.PopModelConst.prefix + "/store/cancel.php", receiver, "POST");
}
function waitRemoveOutputMessage()
{
   my_int = setInterval(this, "removeOutputMessage", 4000);
}
function removeOutputMessage()
{
   clearInterval(my_int);
   output_message._visible = false;
   if(buyBtn._visible == true)
   {
      buyBtn.onRollOver = rollOverEvt;
      buyBtn.onRollOut = rollOutEvt;
      buyBtn.onPress = buyClick;
   }
   else if(cancelBtn._visible == true)
   {
      cancelBtn.onRollOver = rollOverEvt;
      cancelBtn.onRollOut = rollOutEvt;
      cancelBtn.onPress = cancelClick;
   }
   else if(renewBtn._visible == true)
   {
      renewBtn.onRollOver = rollOverEvt;
      renewBtn.onRollOut = rollOutEvt;
      renewBtn.onPress = buyClick;
   }
}
function formatDate(dateString)
{
   var _loc4_ = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
   var _loc3_ = dateString.split(" ");
   var _loc1_ = _loc3_[0].split("-");
   var _loc2_ = _loc4_[parseInt(_loc1_[1]) - 1];
   _loc2_ += " " + _loc1_[2];
   _loc2_ += ", " + _loc1_[0];
   return _loc2_;
}
stop();
var hex_chr = "0123456789abcdef";
var hexcase = 0;
var b64pad = "";
var chrsz = 8;
var popController = com.poptropica.controllers.PopController.getInstance();
_root.tabChildren = true;
bg.onPress = function()
{
};
bg.useHandCursor = false;
bg.onRollOver = function()
{
   popController.setPointerDisplay("arrow");
};
stop();
var sender = new LoadVars();
var receiver = new LoadVars();
var gParentEmailReciever = new LoadVars();
var gParentEmailStatusReciever = new LoadVars();
var gLastParentEmailSent;
Ipass.tabIndex = 1;
InewPass.tabIndex = 2;
InewPassRe.tabIndex = 3;
authBtn.tabIndex = 4;
Ipass.maxChars = 50;
InewPass.maxChars = 50;
InewPassRe.maxChars = 50;
checkParentEmailStatus();
receiver.onLoad = function()
{
   if(this.answer == "ok" || this.answer == "success")
   {
      _root.trackCampaign("", "StoreEvent", "ChangePasswordCompleted");
      _loc4_ = com.poptropica.models.PopModel.getInstance();
      _loc4_.__get__poptropica_user().__set__password_hash(sender.pass_hash_new);
      _loc3_ = SharedObject.getLocal("Char", "/");
      _loc3_.data.password = sender.pass_hash_new;
      _loc3_.flush();
      updateErrorText("Your password successfully changed.");
      authBtn._visible = false;
   }
   else
   {
      checkErrorMessage(this.answer);
      authBtn._visible = true;
   }
   popController.setPointerDisplay("arrow");
   _root.takeClick._visible = false;
};
authBtn.onRelease = function()
{
   authBtn._visible = false;
   if(Ipass.text == "")
   {
      updateErrorText("Enter your password, please.");
   }
   else if(InewPass.text == "")
   {
      updateErrorText("Enter your password, please.");
   }
   else if(InewPass.text.length < 5)
   {
      updateErrorText("Sorry, that password is too short.");
   }
   else if(InewPassRe.text == "")
   {
      updateErrorText("Retype your new password.");
   }
   else if(InewPassRe.text != InewPass.text)
   {
      updateErrorText("Sorry, passwords do not match.");
   }
   else if(Ipass.text == InewPass.text)
   {
      updateErrorText("Your new password matches the old one. Please choose a new password.");
   }
   else if(isHere(InewPass.text, Iname.text) || isHere(InewPass.text, "password"))
   {
      updateErrorText("Your new password is too easy to guess – please pick another.");
   }
   else
   {
      _root.takeClick._visible = true;
      sender.login = _root.camera.scene.char.avatar.loadLogin();
      sender.pass_hash = calcMD5(Ipass.text.toLowerCase());
      sender.pass_hash_new = calcMD5(InewPass.text.toLowerCase());
      sender.sendAndLoad(com.poptropica.models.PopModelConst.prefix + "/change_password.php", receiver, "POST");
   }
};
authBtn.onRollOver = _root.useArrow;
InewPassRe.onChanged = InewPass.onChanged = Ipass.onChanged = function()
{
   authBtn._visible = true;
   updateErrorText("");
};
IparentEmail.onChanged = function()
{
   emailErrorTxt.text = "";
};
backBtn.onPress = function()
{
   var _loc1_ = com.poptropica.models.PopModel.getInstance();
   var _loc2_ = com.poptropica.controllers.PopController.getInstance(_loc1_);
   _loc2_.removeFrameworkPopup();
};
backBtn.onRollOver = _root.useArrow;
emailBtn.onRollOver = _root.useArrow;
emailBtn.onRelease = updateEmail;
gParentEmailReciever.onLoad = function()
{
   emailBtn._alpha = 100;
   if(this.answer == "ok")
   {
      trace("Password accepted!");
      com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.parentEmail = IparentEmail.text;
      com.poptropica.models.PopModelConst.avatar.FunBrain_so.flush();
      checkParentEmailStatus();
   }
   else if(this.answer == "InvalidEmail")
   {
      emailErrorTxt.text = "We were unable to save this email address. Please try again.";
   }
   else
   {
      emailErrorTxt.text = "We were unable to save this email address. Please try again.";
   }
};
gParentEmailStatusReciever.onLoad = function()
{
   if(this.answer == "ok")
   {
      if(this.has_parent_email == "Verified" || this.has_parent_email == "Expired" || this.has_parent_email == "Pending")
      {
         emailErrorTxt.text = "Parent Email Request " + this.has_parent_email + ".";
         IparentEmail.text = this.parent_email;
      }
   }
   else
   {
      emailErrorTxt.text = "Database Error, Please try again later.";
   }
};
var gEmailStatusMessage = "";
var gWaitingForErrorMessage = false;
var ERROR_MESSAGE_TIMEOUT = 1100;
cancelBtn._visible = buyBtn._visible = renewBtn._visible = cancel_confirm._visible = output_message._visible = false;
memDataInit();
var my_int;
