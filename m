Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247508;
	b=V4FM1JUWh42HAvh2t2cevmyk+ofaGAT8AHW+WyZNDosZuGoIMoWWzKAgvp8DctBoBao6
	 NCNNH+6V4oAagTDYDXsq7TS7xzV+jc22rJcAHW1oKU32n3ld3WCXoi6gT2w7NMa4uR0v6
	 AyIJ5bqoFBl9BVeJB6SJwjxdofcoe+YEJjeFL1s0U+bcfKm8LhnT09lOuXeYVVG+z+u/o
	 vRQC+Z/88Ufp4ATNzpmnapy1mDol2ffkss/f6gNmTXvsr5W2bLd2j28exsjSWK3n0vu8I
	 7nd6SEKbdrvYkW4p15uHBhOyBgiliEtYRCu4QOk802fZBEl/V0lat2JC9O5d2dgctYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247508;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dD8PpUO8vxKNabfGACEEwl7AZTwBi8Y/6Y5Ci5YHDRM=;
	b=CL3umLrlUmreivPgZT1TTaQyADoa6fPmjXGqrSeeTevrBDms/jnjSQTB+Mo2g/2oWoaq
	 mYSavshqj3lAxM3l85/TCDbYZhNSxdNdabD7onYhU+AHiGjwohvUnN09F9Hmd9aK9RAx/
	 jevG5Mk6gu07L0eIkusxOQFK882c0QuQr/O7sBbKd+OwPIrI5FpI5MxV5gn7ATh1MhjP6
	 NE8VK6xAxJwMZab6vu9w9pbGF+k9D9CxAstDJihlaSGaXAQYIF6UIriKN1+gqJL8box5j
	 G0siUP8CqZDexNTYuyAqy9+ZdyOYY/2zzbZfdOFpuGN+b0cMgYPsW2Ll1n8IhL2dwWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c8Dm+2Ih;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2204606A33D
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 21:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2204606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c8Dm+2Ih
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796247508; x=1827783508;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=dD8PpUO8vxKNabfGACEEwl7AZTwBi8Y/6Y5Ci5YHDRM=;
  b=c8Dm+2IhhdS4/XFeTWBk9n6ya0rQXchOvuiKdyIt/jvwQq6O13id7LJs
   V84nt5//TcXb6IgCxmCK8HlRBKpOBMTZzsEX/e0xGaouyg4m+Iw4FQFVa
   6wPm0qJRPmOgjzkRGsBEp8Yxpxr1gGcy8CgoUIjUv553NEvdNyk/8L+L3
   6Gt1AmtYMbTCXV9Pmucr3ReEffBNmejhvqxXIsKhx4wYUlTA3pXIzGuvV
   hQsCNMyRaxaMTYeWAkWhnbCG4RPbCM40ceB8ESWbxgEoyp5ZqALSy78e0
   TIV3dsxlkwPEza62uNcujY1Kiwv+hemjBa9A7W3UwIjLq72waccUZPKWD
   w==;
X-CSE-ConnectionGUID: 2+VLj68ySQimQ3X16mtyKQ==
X-CSE-MsgGUID: BxZBvvFARmad/dW3xVd+yg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5089527"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5089527"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 13:38:27 -0800
X-CSE-ConnectionGUID: I3Zp79P0S8eBoricFJIlEQ==
X-CSE-MsgGUID: qjhCkXX6RkiReIDHYHpFFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="15378462"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 02 Dec 2026 13:38:26 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYs1w-000000003EA-0eEa;
	Wed, 02 Dec 2026 21:38:24 +0000
Date: Wed, 02 Dec 2026 22:38:18 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh"?= <linux@weissschuh.net>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/vdso-no-fallback 10/14]
 arch/powerpc/kernel/vdso/vgettimeofday.c:31:16: error: implicit declaration
 of function '__cvdso_clock_getres_time32_data'; did you mean
 '__cvdso_clock_gettime32_data'?
Message-ID: <20261202223701.XBRt2sJO-lkp@intel.com>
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
commit: 4fe1b6a2207053025ce8664d0b4e3de312a9c5b8 [10/14] ppc
config: powerpc64-allnoconfig-bpf (https://download.01.org/0day-ci/archive/=
20261202/20261202223701.XBRt2sJO-lkp@intel.com/config)
compiler: powerpc64-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261202/20261202223701.XBRt2sJO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202223701.XBRt2sJO-lkp=
@intel.com/

All errors (new ones prefixed by >>):

   arch/powerpc/kernel/vdso/vgettimeofday.c: In function '__c_kernel_clock_=
getres':
>> arch/powerpc/kernel/vdso/vgettimeofday.c:31:16: error: implicit declarat=
ion of function '__cvdso_clock_getres_time32_data'; did you mean '__cvdso_c=
lock_gettime32_data'? [-Wimplicit-function-declaration]
      31 |         return __cvdso_clock_getres_time32_data(vd, clock_id, re=
s);
         |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                __cvdso_clock_gettime32_data
   arch/powerpc/kernel/vdso/vgettimeofday.c: In function '__c_kernel_clock_=
getres_time64':
>> arch/powerpc/kernel/vdso/vgettimeofday.c:44:16: error: implicit declarat=
ion of function '__cvdso_clock_getres_data'; did you mean '__cvdso_clock_ge=
ttime_data'? [-Wimplicit-function-declaration]
      44 |         return __cvdso_clock_getres_data(vd, clock_id, res);
         |                ^~~~~~~~~~~~~~~~~~~~~~~~~
         |                __cvdso_clock_gettime_data


vim +31 arch/powerpc/kernel/vdso/vgettimeofday.c

ce7d8056e38b770f arch/powerpc/kernel/vdso32/vgettimeofday.c Christophe Lero=
y 2020-11-27  27 =20
e01abc70af38e245 arch/powerpc/kernel/vdso/vgettimeofday.c   Thomas Wei=C3=
=9Fschuh 2026-07-02  28  int __c_kernel_clock_getres(clockid_t clock_id, st=
ruct old_timespec32 *res,
223970df2bff4caa arch/powerpc/kernel/vdso/vgettimeofday.c   Thomas Wei=C3=
=9Fschuh 2025-02-04  29  			    const struct vdso_time_data *vd)
d0e3fc69d00d1f50 arch/powerpc/kernel/vdso32/vgettimeofday.c Christophe Lero=
y 2020-11-27  30  {
e01abc70af38e245 arch/powerpc/kernel/vdso/vgettimeofday.c   Thomas Wei=C3=
=9Fschuh 2026-07-02 @31  	return __cvdso_clock_getres_time32_data(vd, clock=
_id, res);
d0e3fc69d00d1f50 arch/powerpc/kernel/vdso32/vgettimeofday.c Christophe Lero=
y 2020-11-27  32  }
e01abc70af38e245 arch/powerpc/kernel/vdso/vgettimeofday.c   Thomas Wei=C3=
=9Fschuh 2026-07-02  33  #endif /* CONFIG_COMPAT_32BIT_TIME */
d0e3fc69d00d1f50 arch/powerpc/kernel/vdso32/vgettimeofday.c Christophe Lero=
y 2020-11-27  34 =20
e01abc70af38e245 arch/powerpc/kernel/vdso/vgettimeofday.c   Thomas Wei=C3=
=9Fschuh 2026-07-02  35  int __c_kernel_clock_gettime64(clockid_t clock, st=
ruct __kernel_timespec *ts,
223970df2bff4caa arch/powerpc/kernel/vdso/vgettimeofday.c   Thomas Wei=C3=
=9Fschuh 2025-02-04  36  			       const struct vdso_time_data *vd)
ce7d8056e38b770f arch/powerpc/kernel/vdso32/vgettimeofday.c Christophe Lero=
y 2020-11-27  37  {
e01abc70af38e245 arch/powerpc/kernel/vdso/vgettimeofday.c   Thomas Wei=C3=
=9Fschuh 2026-07-02  38  	return __cvdso_clock_gettime_data(vd, clock, ts);
ce7d8056e38b770f arch/powerpc/kernel/vdso32/vgettimeofday.c Christophe Lero=
y 2020-11-27  39  }
759a1f97373f2577 arch/powerpc/kernel/vdso/vgettimeofday.c   Thomas Wei=C3=
=9Fschuh 2026-01-14  40 =20
759a1f97373f2577 arch/powerpc/kernel/vdso/vgettimeofday.c   Thomas Wei=C3=
=9Fschuh 2026-01-14  41  int __c_kernel_clock_getres_time64(clockid_t clock=
_id, struct __kernel_timespec *res,
759a1f97373f2577 arch/powerpc/kernel/vdso/vgettimeofday.c   Thomas Wei=C3=
=9Fschuh 2026-01-14  42  				   const struct vdso_time_data *vd)
759a1f97373f2577 arch/powerpc/kernel/vdso/vgettimeofday.c   Thomas Wei=C3=
=9Fschuh 2026-01-14  43  {
759a1f97373f2577 arch/powerpc/kernel/vdso/vgettimeofday.c   Thomas Wei=C3=
=9Fschuh 2026-01-14 @44  	return __cvdso_clock_getres_data(vd, clock_id, re=
s);
759a1f97373f2577 arch/powerpc/kernel/vdso/vgettimeofday.c   Thomas Wei=C3=
=9Fschuh 2026-01-14  45  }
f061fb03ee611c56 arch/powerpc/kernel/vdso32/vgettimeofday.c Christophe Lero=
y 2022-01-21  46  #endif
ce7d8056e38b770f arch/powerpc/kernel/vdso32/vgettimeofday.c Christophe Lero=
y 2020-11-27  47 =20

:::::: The code at line 31 was first introduced by commit
:::::: e01abc70af38e245caca2276f7b59c639176c557 powerpc/vdso: Respect COMPA=
T_32BIT_TIME

:::::: TO: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
:::::: CC: Thomas Gleixner <tglx@kernel.org>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
