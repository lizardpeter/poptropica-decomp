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
function parentEmailAccepted()
{
   gParentEmailSender = new LoadVars();
   gParentEmailSender.login = _root.char.avatar.FunBrain_so.data.login;
   gParentEmailSender.pass_hash = _root.char.avatar.FunBrain_so.data.password;
   gParentEmailSender.dbid = _root.char.avatar.FunBrain_so.data.dbid;
   gParentEmailSender.parent_email = _root.char.avatar.FunBrain_so.data.parentEmail;
   gParentEmailSender.action = "insertParentEmail";
   gParentEmailSender.sendAndLoad(_root.getPrefix() + "/password_recovery.php", gParentEmailReciever, "POST");
}
function tryRegister()
{
   trace("new lso access");
   var _loc7_ = SharedObject.getLocal("Char", "/");
   if(cannot._currentframe != 1)
   {
      return;
   }
   if(Iname.text == "")
   {
      out.text = "Enter a username, please";
      _root.trackCampaign("RegisterError", "EnterUserName");
      return;
   }
   if(Ipass.text == "")
   {
      out.text = "Enter your password, please";
      _root.trackCampaign("RegisterError", "EnterPassword");
      return;
   }
   else if(Ipass.text.length < 5)
   {
      out.text = "The password is too short";
      _root.trackCampaign("RegisterError", "PasswordToShort");
      return;
   }
   if(Iretype.text == "")
   {
      out.text = "Confirm your password, please";
      _root.trackCampaign("RegisterError", "NeedToConfirmPassword");
      return;
   }
   else if(Ipass.text != Iretype.text)
   {
      out.text = "The password and the retyped password don't match. Use the same password, please";
      _root.trackCampaign("RegisterError", "PasswordsDoNotMatch");
      return;
   }
   var _loc11_ = Iname.text;
   if(Ipass.text == utils.Utils.reverseString(_loc11_) || Ipass.text == "password" || Ipass.text == _loc11_ || utils.Utils.isNull(Ipass.text))
   {
      out.text = "The password is too easy to guess";
      _root.trackCampaign("RegisterError", "PasswordTooEasy");
      return;
   }
   var _loc13_ = IparentEmail.text;
   if(gMustProvideParentEmail)
   {
      optionalTxt.text = "(OPTIONAL)";
   }
   else
   {
      optionalTxt.text = "";
   }
   if(gMustProvideParentEmail && _loc13_ == "")
   {
      out.text = "Please enter a parent email address.";
      _root.trackCampaign("RegisterError", "EnterEmailAddress");
      return;
   }
   if(!checkEmailString(_loc13_) && (gMustProvideParentEmail || _loc13_.length > 0))
   {
      out.text = "The parent email address is not valid.";
      _root.trackCampaign("RegisterError", "ParentEmailNotValid");
      return;
   }
   var _loc10_ = "";
   var _loc12_ = "";
   if(_loc11_.length > 1)
   {
      _loc8_ = utils.Utils.reverseString(_loc11_);
      _loc14_ = undefined;
      for(_loc2_ = 0; _loc2_ < _loc8_.length; _loc2_++)
      {
         _loc14_ = _loc8_.charCodeAt(_loc2_);
         if(_loc8_.charCodeAt(_loc2_) > 47 && _loc8_.charCodeAt(_loc2_) < 58)
         {
            _loc10_ += _loc8_.charAt(_loc2_);
         }
         else
         {
            _loc12_ = _loc11_.slice(0, _loc11_.length - _loc10_.length);
            break;
         }
      }
      _loc10_ = utils.Utils.reverseString(_loc10_);
      if(_loc12_.length == 0)
      {
         _loc12_ = _loc10_.substr(0, 1);
         _loc10_ = _loc10_.substr(1);
      }
   }
   else
   {
      _loc12_ = _loc11_;
   }
   if(_loc12_ == undefined || _loc12_ == "" || utils.Utils.isNull(_loc12_))
   {
      out.text = "Please enter a different username.";
      _root.trackCampaign("RegisterError", "EnterNewUsername");
      return;
   }
   oldLogin = _loc7_.data.login;
   sender.login = _loc12_;
   sender.num = _loc10_;
   sender.pass_hash = calcMD5(Ipass.text.toLowerCase());
   if(com.poptropica.models.PopModel.getInstance().__get__isPartiallyRegistered())
   {
      partialLogin = _loc7_.data.login;
      sender.partial_login = partialLogin;
      trace("[registerFunctions] Partial User detected: sender.partial_login = " + sender.partial_login);
   }
   else
   {
      trace("[registerFunctions] Partial User NOT detected. login: " + _loc7_.data.login);
   }
   trace("register :: new user : " + sender.login + " / " + sender.num);
   if(_loc13_ == undefined)
   {
      _loc13_ = "";
   }
   sender.parent_email = _loc13_;
   sender.look = _root.camera.scene.char.avatar.loadLook();
   sender.inv = _root.camera.scene.char.avatar.loadFullInventory();
   if(sender.inv == undefined || sender.inv == null)
   {
      sender.inv = "";
   }
   sender.lastroom = _root.desc;
   sender.island = _root.island;
   sender.lastx = _loc7_.data[_root.desc + "xPos"];
   sender.lasty = _loc7_.data[_root.desc + "yPos"];
   sender.map = _root.camera.scene.char.avatar.loadVisited();
   _root.camera.scene.char.avatar.loadName();
   sender.fname = _loc7_.data.firstName;
   sender.lname = _loc7_.data.lastName;
   if(_loc7_.data.age != undefined)
   {
      sender.age = _loc7_.data.age;
   }
   else
   {
      ageVerifyPopup._visible = true;
      addAgeButtonEvents();
      _root.trackCampaign("RegisterError", "LoadedAgePopup");
      return;
   }
   sender.gender = _loc7_.data.gender;
   sender.picked = _root.camera.scene.char.avatar.loadFullRemovedItems();
   if(sender.picked == undefined)
   {
      sender.picked = "";
   }
   sender.games = _loc7_.data.games;
   if(sender.games == undefined)
   {
      sender.games = "";
   }
   sender.events_list = _root.camera.scene.char.avatar.loadFullEvents();
   if(sender.events_list == undefined)
   {
      sender.events_list = "";
   }
   var _loc15_ = _loc7_.data.userData;
   var _loc16_ = new Object();
   if(_loc15_)
   {
      sender.user_data = json.stringify(_loc15_);
   }
   else
   {
      sender.user_data = "";
   }
   var _loc9_ = "";
   for(var _loc3_ = 0; _loc3_ < _root.Games.length; _loc3_++)
   {
      _loc6_ = _loc7_.data[_root.Games[_loc3_] + "Score"];
      _loc4_ = _loc7_.data[_root.Games[_loc3_] + "Wins"];
      _loc5_ = _loc7_.data[_root.Games[_loc3_] + "Losses"];
      if(_loc6_ != undefined || _loc4_ != undefined || _loc5_ != undefined)
      {
         _loc4_ = _loc4_ == undefined ? 0 : _loc4_;
         _loc5_ = _loc5_ == undefined ? 0 : _loc5_;
         _loc6_ = _loc6_ == undefined ? 0 : _loc6_;
         if(_loc9_.length > 0)
         {
            _loc9_ += ";";
         }
         _loc9_ += _root.Games[_loc3_] + "," + _loc6_ + "," + _loc4_ + "," + _loc5_;
      }
   }
   sender.scores = _loc9_;
   if(sender.scores == undefined)
   {
      sender.scores = "";
   }
   sender.parent_email = _loc13_;
   savingGame._visible = true;
   savingGame.onPress = function()
   {
   };
   sender.sendAndLoad(_root.getPrefix() + "/reguser.php", receiver, "POST");
}
function saveLogin(Name)
{
   _root.camera.scene.char.avatar.saveLogin(Name);
}
function checkEmailString(email)
{
   var _loc3_ = "^[^@ ]+\\@[-\\d\\w]+(\\.[-\\d\\w]+)+$";
   var _loc2_ = "gim";
   var _loc1_ = new RegExp(_loc3_, _loc2_);
   return _loc1_.test(email);
}
function addAgeButtonEvents()
{
   trace("add age button events");
   var _loc2_ = this;
   ageVerifyPopup.btn6.onRelease = Delegate.create(_loc2_, addAgetoLSO, 6);
   ageVerifyPopup.btn7.onRelease = Delegate.create(_loc2_, addAgetoLSO, 7);
   ageVerifyPopup.btn8.onRelease = Delegate.create(_loc2_, addAgetoLSO, 8);
   ageVerifyPopup.btn9.onRelease = Delegate.create(_loc2_, addAgetoLSO, 9);
   ageVerifyPopup.btn10.onRelease = Delegate.create(_loc2_, addAgetoLSO, 10);
   ageVerifyPopup.btn11.onRelease = Delegate.create(_loc2_, addAgetoLSO, 11);
   ageVerifyPopup.btn12.onRelease = Delegate.create(_loc2_, addAgetoLSO, 12);
   ageVerifyPopup.btn13.onRelease = Delegate.create(_loc2_, addAgetoLSO, 13);
   ageVerifyPopup.btn14.onRelease = Delegate.create(_loc2_, addAgetoLSO, 14);
   ageVerifyPopup.btn15.onRelease = Delegate.create(_loc2_, addAgetoLSO, 15);
}
function addAgetoLSO(age)
{
   trace("add age to LSO");
   _root.trackCampaign("RegisterError", "AgePopupCompleted");
   var _loc2_ = SharedObject.getLocal("Char", "/");
   _loc2_.data.age = age;
   _loc2_.flush();
   ageVerifyPopup._visible = false;
   tryRegister();
}
stop();
var hex_chr = "0123456789abcdef";
var hexcase = 0;
var b64pad = "";
var chrsz = 8;
stop();
Iname.restrict = "!-~^%&;@";
Ipass.restrict = "!-~^%&;";
Iretype.restrict = "!-~^%&;";
_root.tabChildren = true;
Iname.tabIndex = 1;
Ipass.tabIndex = 2;
Iretype.tabIndex = 3;
IparentEmail.tabIndex = 4;
Iname.maxChars = 50;
Ipass.maxChars = 50;
Iretype.maxChars = 50;
IparentEmail.maxChars = 50;
var oldLogin;
var partialLogin = "";
var gMustProvideParentEmail = false;
var listnr = new Object();
listnr.onKeyUp = function()
{
   if(Key.getCode() == 13 && !savingGame._visible)
   {
      regBtn.onRelease();
   }
};
Key.addListener(listnr);
var json = new JSON();
delete this.onEnterFrame;
savingGame._visible = false;
ageVerifyPopup._visible = false;
var sender = new LoadVars();
var receiver = new LoadVars();
var gParentEmailReciever = new LoadVars();
var gParentEmailSender = new LoadVars();
suggest.text = "";
gParentEmailReciever.onLoad = function()
{
   if(this.answer == "ok")
   {
      startGame();
   }
   else if(this.answer == "InvalidEmail")
   {
   }
   else
   {
   }
};
receiver.onLoad = function(success)
{
   if(success)
   {
      if(this.answer == "ok")
      {
         _root.camera.scene.char.avatar.FunBrain_so.data.dbid = this.dbid;
         _root.camera.scene.char.avatar.FunBrain_so.data.Registred = true;
         if(_root.desc == "GlobalAS3Embassy")
         {
            _root.camera.scene.char.avatar.FunBrain_so.data.firstAs3Load = false;
         }
         userName = sender.login + sender.num;
         _root.camera.scene.char.avatar.saveLogin(this.login);
         _root.camera.scene.char.avatar.FunBrain_so.data.password = sender.pass_hash;
         com.poptropica.controllers.PopController.getInstance().successfulRegistration(this, sender.pass_hash);
         gotoAndStop("summary");
         _root.registerDone();
         com.poptropica.util.ScenePhotoManager.getInstance().loadPreregPhotos();
         com.poptropica.sections.friendsHub.FriendsViewCounter.startNewCounter("friends_profile");
         com.poptropica.sections.friendsHub.FriendsViewCounter.startNewCounter("hub");
      }
      else if(this.answer == "exists")
      {
         out.text = "sorry... that username is already taken! please type in a new one, or click on the name we've suggested below:";
         savingGame._visible = false;
         suggest.text = this.suggest;
      }
      else if(this.answer == "problem")
      {
         out.text = "An error while connecting to database occurred.\nTry a bit later";
         savingGame._visible = false;
      }
      else if(this.answer == "InvalidEmail")
      {
         out.text = "Invalid email address.  Please try another.";
         savingGame._visible = false;
      }
      else
      {
         out.text = "Please enter a different username.";
         savingGame._visible = false;
      }
   }
   else
   {
      out.text = "An error while connecting to database occurred.\nTry a bit later";
      savingGame._visible = false;
   }
   if(this.answer != "ok")
   {
      _root.trackCampaign("RegisterError", this.answer);
   }
};
regBtn.onRelease = function()
{
   tryRegister();
};
Iname.onChanged = function()
{
   if(this.text.indexOf("@") != -1)
   {
      cannot.play();
      this.text = this.text.substr(0, this.text.indexOf("@")) + this.text.substr(this.text.indexOf("@") + 1, this.text.length);
   }
   if(this.text.indexOf(" ") != -1)
   {
      this.text = this.text.substr(0, this.text.indexOf(" ")) + this.text.substr(this.text.indexOf(" ") + 1, this.text.length);
   }
   out.text = "";
   suggest.text = "";
};
Ipass.onChanged = Iretype.onChanged = function()
{
   out.text = "";
   suggest.text = "";
};
suggestBtn.onPress = function()
{
   if(suggest.text == "")
   {
      return;
   }
   Iname.text = suggest.text;
   out.text = "";
   suggest.text = "";
   _root.trackCampaign("RegisterError", "UsedSuggestedName");
};
