Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240066;
	b=dLGpMXxDayLfTGuQecwDagJ53LuL3OFCFoeZuxTPnMZTa8taXATxl4xKIkQ3J1vbHyJd
	 9RdBmgA0tygiY0LPgLzdY26hecAMV9zY/qpN2+cwyoExVig6kWXbZ9OFpUvxDqXd+abX5
	 AE1g1kKAL30IvoRL9DTZo3WC2cYIFKAjxYcF2TC7JEET/9oqOwm/zGUvhlzYjlAtFF18W
	 Y+tqZs4Pug37FCKtDEiCn6JvN/vilbFqfjn1jFvit2GTR/cca6qsPKXVDBEg07k+vAP0n
	 Xyz2r+dFVFx2hJOSG0Nn3GuF8tOr736wcBMbGKhzvv10fMzNwPDTdmO9TGDWxrwrMtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240066;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6OjGfbDe2xcitRTkPAj5FtXfgTuMAaxMI2zIZfPRxhc=;
	b=LFApS6IDrI/bURh0Q4O/ukleT7lqo2JZv9qCZLtQwLvGqFDaZS1W+bMo6sjx4GmbP9ms
	 zimSSUj05DXKD+wjUyFei0GJoY0MiRgdO4C0067Kjvi5Kr5nq3K9lPjDlENIR3QmDKzzo
	 wQl43Wi7/p0o25beKuaICYO6ErqfRoi/MtW0EjccGfBtODt2H1w//qCYk0cafvVij4oVv
	 ekP7yFcF554SlkTih6zxGgS4okSMdEHISJQAM2dMPUvYHOykuUqC4+llPigkyQabLoihb
	 PZhYRRCNQipoDlt8ZpZqZGHexIrEwfxuOlyQf7luIN7Ey4LLqPapx2nFHQn5UnRvJ+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Db+ih1eX;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD5F606A322
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 19:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAD5F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Db+ih1eX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796240065; x=1827776065;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=6OjGfbDe2xcitRTkPAj5FtXfgTuMAaxMI2zIZfPRxhc=;
  b=Db+ih1eX9lIU0GbqDZiaXg/7YQ7W++im108IJkDSnDq6B3M3ZO9IvbO0
   ueiXBLHKDDSCZJVoTe98aWcVgjxXBpyL7a/p2V+VY/guHl5w2JaA/3ZxX
   +sVTlL7iJCUMtxonFnQ63lsRpjDXv10botbje6htq9rnsWOhCK+8tbtEM
   gABRIIJRgC7D6wN7T7zdSq1Fun202d36olBXx0MScc3pyZpIJ0dtobEBC
   k7j95kSj2WlsmlS4bwO+3A9sxtk6quMUCSPj/gKBImNfgMETfdwIyHBVU
   FWyPIOSXSu98mB2vGHwcq+Q78GwVfsPHgwvdjoN1UIP4fp3AiiJfIaQ1U
   w==;
X-CSE-ConnectionGUID: IUCGMAEsRXm6bfzeYc2ttw==
X-CSE-MsgGUID: zQss0AK2TKGwe5JutevQhQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5085093"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5085093"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:34:24 -0800
X-CSE-ConnectionGUID: DQGp4R+YSj2SsteOM/BY5g==
X-CSE-MsgGUID: 0016sjlvSCGPsAsTjAJ2hg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="15245489"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 02 Dec 2026 11:34:22 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYq5s-000000003AI-3UAN;
	Wed, 02 Dec 2026 19:34:20 +0000
Date: Wed, 02 Dec 2026 20:34:07 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh"?= <linux@weissschuh.net>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/vdso-no-fallback 10/14]
 arch/powerpc/kernel/vdso/vgettimeofday.c:31:9: error: call to undeclared
 function '__cvdso_clock_getres_time32_data'; ISO C99 and later do not support
 implicit function declarations
Message-ID: <20261202203040.4dcXfLnA-lkp@intel.com>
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

Hi Thomas,

First bad commit (maybe !=3D root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/l=
inux.git b4/vdso-no-fallback
head:   e7585172d6d3d2531251aa75b9e9d84b1634d58d
commit: 4fe1b6a2207053025ce8664d0b4e3de312a9c5b8 [10/14] ppc
config: powerpc-randconfig-2200-20261202 (https://download.01.org/0day-ci/a=
rchive/20261202/20261202203040.4dcXfLnA-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c=
1ec4a3095ab096dd780e84d7ab81f3d7ff)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261202/20261202203040.4dcXfLnA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202203040.4dcXfLnA-lkp=
@intel.com/

All errors (new ones prefixed by >>):

>> arch/powerpc/kernel/vdso/vgettimeofday.c:31:9: error: call to undeclared=
 function '__cvdso_clock_getres_time32_data'; ISO C99 and later do not supp=
ort implicit function declarations [-Wimplicit-function-declaration]
      31 |         return __cvdso_clock_getres_time32_data(vd, clock_id, re=
s);
         |                ^
   arch/powerpc/kernel/vdso/vgettimeofday.c:31:9: note: did you mean '__cvd=
so_clock_gettime32_data'?
   lib/vdso/gettimeofday.c:343:1: note: '__cvdso_clock_gettime32_data' decl=
ared here
     343 | __cvdso_clock_gettime32_data(const struct vdso_time_data *vd, cl=
ockid_t clock,
         | ^
>> arch/powerpc/kernel/vdso/vgettimeofday.c:44:9: error: call to undeclared=
 function '__cvdso_clock_getres_data'; ISO C99 and later do not support imp=
licit function declarations [-Wimplicit-function-declaration]
      44 |         return __cvdso_clock_getres_data(vd, clock_id, res);
         |                ^
   arch/powerpc/kernel/vdso/vgettimeofday.c:44:9: note: did you mean '__cvd=
so_clock_gettime_data'?
   lib/vdso/gettimeofday.c:324:1: note: '__cvdso_clock_gettime_data' declar=
ed here
     324 | __cvdso_clock_gettime_data(const struct vdso_time_data *vd, cloc=
kid_t clock,
         | ^
   2 errors generated.
   make[3]: *** [arch/powerpc/kernel/vdso/Makefile:96: arch/powerpc/kernel/=
vdso/vgettimeofday-32.o] Error 1 shuffle=3D825561857
   make[3]: Target 'include/generated/vdso32-offsets.h' not remade because =
of errors.
   make[2]: *** [arch/powerpc/Makefile:395: vdso_prepare] Error 2 shuffle=
=3D825561857
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:248: __sub-make] Error 2 shuffle=3D825561857
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2 shuffle=3D825561857
   make: Target 'prepare' not remade because of errors.

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for HOTPLUG_CPU
   Depends on [n]: SMP [=3Dy] && (PPC_PSERIES [=3Dn] || PPC_PMAC [=3Dn] || =
PPC_POWERNV [=3Dn] || FSL_SOC_BOOKE [=3Dn])
   Selected by [y]:
   - PM_SLEEP_SMP [=3Dy] && SMP [=3Dy] && (ARCH_SUSPEND_POSSIBLE [=3Dy] || =
ARCH_HIBERNATION_POSSIBLE [=3Dy]) && PM_SLEEP [=3Dy]


vim +/__cvdso_clock_getres_time32_data +31 arch/powerpc/kernel/vdso/vgettim=
eofday.c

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
