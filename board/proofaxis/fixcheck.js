const fs=require("fs");let s=fs.readFileSync("check2.js","utf8");
s=s.replace(/f: "d548[0-9a-f]+"/,'f: "081c8f332d7cb1711f4e4c8b3af14c7e9b02ded63d607c7ea2d8c3000c8ffe61"');
s=s.replace("final `1796839549-9f8f` (20:05)","final `1796839549-9f8f` (20:05), then a small edit `1796839693-cd06` (20:08) restoring the user's hand edit (empty list pills, made at 1796838679-993f) that the 20:05 build had refilled");
s=s.replace('["Construction mark removed','["User\'s hand edit kept: list pills empty", html.includes(\'<span style="{{f.pill}}"><br></span>\')],\n  ["Construction mark removed');
fs.writeFileSync("check2.js",s);
