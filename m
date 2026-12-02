Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246907;
	b=ruKDVcxb45t0fZNlmNnN5xiQmR9J7qJOMNFarSG70N/gXkaPJeD9gppCNZ32ABrKXwvr
	 Cfn/FJibRbIl6GGzO8kYCwqnkFNizYHScfI8t6cuLBBO2H28Nn8Y7+liSAAUTqyiqd0xS
	 gGXKbWONV1Ldx26GWX/2Ts4PJyqnnrFgQ4M4xCzf4l4cbqZD3pW4Z3XvO0JeJXAQaazfq
	 W3I8fQg92OTw3RFOCcm+cfD1IrcQwJT4DYjDiDKyUjGjpDQegvvWKvhBxEP38Arg+sie0
	 a2qty8Es2KcUuyuNcictFOjQoYIGHsrpqrXr8ZvFHKY9r29B4wuwfBw+Twf4cVnysFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246907;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BGmqLFsYmSCNoBDnZXLNR3CY+Q9USoxkrFrVodQiVxk=;
	b=KiBU2pBgJAsbZbzuiQiMrFfnxbgccjkXLg3GdUCGNymTA2+Eiu1v+OO1FD3kciTgxp7y
	 reOTlj4vd9ybUDEF/luu+3BlMt14dsDTVbbCnlOQb1M7moRltMF53UtWCibVJeTKJd0TL
	 1PDalW2lc5nCRUyDOyyIbl5azl9EwV8iyXWVZdJxjZ9CEOlV06IE9SQ8oAkILPjqJtO+9
	 uysMlQQbNe+Xhwy0iySsQFb/nHFBeZk9JsbfY7xupMsxyGQ0m1Wax/7v8Qkxfkn6rbP/3
	 nF7xzMr/EfQYY+cCESu64lmKjcvLttmNnjwm9S+k7BMvS71Akb7SzslwmituzAz/JUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JmNpAOco;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57909606A32C
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 21:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57909606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JmNpAOco
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796246908; x=1827782908;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=BGmqLFsYmSCNoBDnZXLNR3CY+Q9USoxkrFrVodQiVxk=;
  b=JmNpAOcoWUUDWkShSvc3nn0zzbIrGzOSDcsaDMrTgLkcnGxe9V/aRa0C
   IRHikldAUfSCS8c2J7sfP5SZgKJ1qJAcPKkX8iK7ohXqZE2Xflb3Ni6YJ
   q+ewdmfnIi4YplF5/2mU9j7i0q5p3veVEMT8V6MlJKiIE0tYReffcjLRG
   Ff5RsiUsmLiWSPJI7H4xXagR4fkQVAurlhRp/+qibMtyDhopX4wkoD3Zo
   uyu4QA+mlv45HKHJiGYzRbK/NIhQoII4QkLXyKek+FpDggPFblLtqY1cB
   6khyHV9za1ZLWgRKPLjNYmA42l3Z0kf5HACgp7/xse0w0JNZCFpyV5DxV
   Q==;
X-CSE-ConnectionGUID: oiX1YQxcQ+qcUtUop05Mng==
X-CSE-MsgGUID: mUIGC70ISH22NnkpeLUpKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5260644"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5260644"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 13:28:27 -0800
X-CSE-ConnectionGUID: PspEGJHbTIG/BHaQk4AdKw==
X-CSE-MsgGUID: zOSHwsA+RS+Yn48WK86ZhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13929408"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 02 Dec 2026 13:28:25 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYrsF-000000003DC-1ngB;
	Wed, 02 Dec 2026 21:28:23 +0000
Date: Wed, 02 Dec 2026 22:27:46 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh"?= <linux@weissschuh.net>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/vdso-no-fallback 9/14]
 arch/mips/vdso/vgettimeofday.c:32:9: error: implicit declaration of function
 '__cvdso_clock_getres_time32'; did you mean '__vdso_clock_getres_time64'?
Message-ID: <20261202222528.02iWaC10-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/l=
inux.git b4/vdso-no-fallback
head:   e7585172d6d3d2531251aa75b9e9d84b1634d58d
commit: b9cc34c4c6ba96975e617cf1de2dd81c3fdebfde [9/14] mips
config: mips-randconfig-2200-20261202 (https://download.01.org/0day-ci/arch=
ive/20261202/20261202222528.02iWaC10-lkp@intel.com/config)
compiler: mips64-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261202/20261202222528.02iWaC10-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202222528.02iWaC10-lkp=
@intel.com/

All errors (new ones prefixed by >>):

   arch/mips/vdso/vgettimeofday.c: In function '__vdso_clock_getres':
>> arch/mips/vdso/vgettimeofday.c:32:9: error: implicit declaration of func=
tion '__cvdso_clock_getres_time32'; did you mean '__vdso_clock_getres_time6=
4'? [-Werror=3Dimplicit-function-declaration]
     return __cvdso_clock_getres_time32(clock_id, res);
            ^~~~~~~~~~~~~~~~~~~~~~~~~~~
            __vdso_clock_getres_time64
   arch/mips/vdso/vgettimeofday.c: In function '__vdso_clock_getres_time64':
>> arch/mips/vdso/vgettimeofday.c:44:9: error: implicit declaration of func=
tion '__cvdso_clock_getres'; did you mean '__vdso_clock_getres'? [-Werror=
=3Dimplicit-function-declaration]
     return __cvdso_clock_getres(clock, ts);
            ^~~~~~~~~~~~~~~~~~~~
            __vdso_clock_getres
   cc1: some warnings being treated as errors


vim +32 arch/mips/vdso/vgettimeofday.c

24640f233b4660 Vincenzo Frascino 2019-06-21  28 =20
abed3d826f2fb7 Vincenzo Frascino 2019-06-21  29  int __vdso_clock_getres(cl=
ockid_t clock_id,
abed3d826f2fb7 Vincenzo Frascino 2019-06-21  30  			struct old_timespec32 *=
res)
abed3d826f2fb7 Vincenzo Frascino 2019-06-21  31  {
abed3d826f2fb7 Vincenzo Frascino 2019-06-21 @32  	return __cvdso_clock_getr=
es_time32(clock_id, res);
abed3d826f2fb7 Vincenzo Frascino 2019-06-21  33  }
377e3f2d41309e Thomas Wei=C3=9Fschuh  2026-07-02  34  #endif /* CONFIG_COMP=
AT_32BIT_TIME */
abed3d826f2fb7 Vincenzo Frascino 2019-06-21  35 =20
1f66c45db33023 Vincenzo Frascino 2019-06-21  36  int __vdso_clock_gettime64=
(clockid_t clock,
1f66c45db33023 Vincenzo Frascino 2019-06-21  37  			   struct __kernel_time=
spec *ts)
1f66c45db33023 Vincenzo Frascino 2019-06-21  38  {
1f66c45db33023 Vincenzo Frascino 2019-06-21  39  	return __cvdso_clock_gett=
ime(clock, ts);
1f66c45db33023 Vincenzo Frascino 2019-06-21  40  }
1f66c45db33023 Vincenzo Frascino 2019-06-21  41 =20
bec06cd6a140ce Thomas Wei=C3=9Fschuh  2025-12-23  42  int __vdso_clock_getr=
es_time64(clockid_t clock, struct __kernel_timespec *ts)
bec06cd6a140ce Thomas Wei=C3=9Fschuh  2025-12-23  43  {
bec06cd6a140ce Thomas Wei=C3=9Fschuh  2025-12-23 @44  	return __cvdso_clock=
_getres(clock, ts);
bec06cd6a140ce Thomas Wei=C3=9Fschuh  2025-12-23  45  }
bec06cd6a140ce Thomas Wei=C3=9Fschuh  2025-12-23  46 =20

:::::: The code at line 32 was first introduced by commit
:::::: abed3d826f2fb723c61b1251720348a42357c4e5 mips: Add clock_getres entr=
y point

:::::: TO: Vincenzo Frascino <vincenzo.frascino@arm.com>
:::::: CC: Paul Burton <paul.burton@mips.com>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
