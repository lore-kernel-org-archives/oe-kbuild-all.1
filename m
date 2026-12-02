Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255557;
	b=deh3MoPfErjiJ0mWcb22mGSBqL55TAy7LHwgbqqZIqNO9dCqSua64haFQM9D0s4oS49+
	 GmYGTGOIgvfQyAn47UGBIarroU3C3JxraiSWiONZwdGf0MZJVO+waY3u4UxD/Myez88uF
	 5eOPKsCOoGRZZ7LF1M1DzInjjbixUrtbWgQm3+XJCsE8pgqsXBC4qq3gEzRK7UFmpLOFW
	 a2sjFQ3gRgDxz8Aw+PzIMzSSgb6F2NSMPLLJ4Fnb4r2UhMFPHccdNjUHfjQoF8ynsCHkb
	 d/OosztKnmDhQ52+4egoffZphQE1kkPid+Fg1JtbDXE/N1qjhmooaWNJy7unMxnluHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255557;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Idt3B+9ToCoVQrFNx/1z/+lnGbbGHVCxpf7ekb6V9/E=;
	b=zjHA+n0L9ufKbDBqMtFbJ8hyrfK6yGygfpIO3rJjyC7aC7siXSrn0l3v2U3NkgMhSsZm
	 DeMDJUiH5pKgFKcpsgDz50QfcOzj+mrbJORY68b4B5FXYZc1+xPQ4Dw/NdDhueNW9qM4I
	 COe53O6B54lC+uFXESyJjTzvmzP0CbZQXXGPJ4enXa4Q5n1cSBsB+VaX90NvGV+Gx9w3l
	 vHgfGTBAea6TZURDtjmpsE0MnjkdO/6k66EcxbpQPcXyIOUjhObSA1lJjtZsdFuzJCx4H
	 0ziolBkoDBWC3bM5wMrNxaTCn3peF7e1O5RVwSsIwg1tnMskZhqXG3PpQfLhj8Fj6SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UKATl9MR;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0276C606A322
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 23:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0276C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UKATl9MR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796255558; x=1827791558;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=Idt3B+9ToCoVQrFNx/1z/+lnGbbGHVCxpf7ekb6V9/E=;
  b=UKATl9MRgPwtWFwMm12s5c80MgRwSC6gwsbQdYQ0vG72BpDNn5PcIT9B
   QaLtC+dbHzo1i0IkSPRMJkuttaqt0yn5yuaVAidBudLD/pulfcTYSLy+6
   WIWEWDwZRKs4wLScxGt37hD6MIfFRsGHx/JBAgAyUMn/UIxHOK7OzNrEF
   5ClHdpBn7Jmy3kSx6B5l6Q7UzY0ekwwaKtJ7JGHO/rGNjPK/Nr75xeHkd
   Ud/3eiqWqwlhz1WpzD+Q5OEdCKgtrxEsCYAOvCag1XC7s2AthfJa3YmtI
   HCudyS5RMkZ74P96AdVdPS20zwxhfcSeAqjVeXVgKT2x+o9VE3scxnqDw
   A==;
X-CSE-ConnectionGUID: nNN45rFzQSePzKF179o9Rg==
X-CSE-MsgGUID: yTlpQGh1TZuNGzpWz9eXxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5204915"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5204915"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 15:52:36 -0800
X-CSE-ConnectionGUID: FHtF8/OnS3u5VVyNb9KN9w==
X-CSE-MsgGUID: mx7nRPeLTuu6CXbjxYfdQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="14046893"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 02 Dec 2026 15:52:34 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYu7j-000000003Ja-33Mx;
	Wed, 02 Dec 2026 23:52:31 +0000
Date: Thu, 03 Dec 2026 00:52:15 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh"?= <linux@weissschuh.net>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/vdso-no-fallback 14/14]
 ./arch/x86/entry/vdso/vdso32/../common/vclock_gettime.c:67:16: error:
 implicit declaration of function '__cvdso_clock_getres_time32'; did you mean
 '__vdso_clock_getres_time64'?
Message-ID: <20261203005109.VvMVrfbf-lkp@intel.com>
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
commit: e7585172d6d3d2531251aa75b9e9d84b1634d58d [14/14] x86
config: i386-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261=
203/20261203005109.VvMVrfbf-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261203/20261203005109.VvMVrfbf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203005109.VvMVrfbf-lkp=
@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/x86/entry/vdso/vdso32/vclock_gettime.c:1:
   ./arch/x86/entry/vdso/vdso32/../common/vclock_gettime.c: In function '__=
vdso_clock_getres':
>> ./arch/x86/entry/vdso/vdso32/../common/vclock_gettime.c:67:16: error: im=
plicit declaration of function '__cvdso_clock_getres_time32'; did you mean =
'__vdso_clock_getres_time64'? [-Wimplicit-function-declaration]
      67 |         return __cvdso_clock_getres_time32(clock, res);
         |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                __vdso_clock_getres_time64
   ./arch/x86/entry/vdso/vdso32/../common/vclock_gettime.c: In function '__=
vdso_clock_getres_time64':
>> ./arch/x86/entry/vdso/vdso32/../common/vclock_gettime.c:84:16: error: im=
plicit declaration of function '__cvdso_clock_getres'; did you mean '__vdso=
_clock_getres'? [-Wimplicit-function-declaration]
      84 |         return __cvdso_clock_getres(clock, ts);
         |                ^~~~~~~~~~~~~~~~~~~~
         |                __vdso_clock_getres


vim +67 ./arch/x86/entry/vdso/vdso32/../common/vclock_gettime.c

f3e839384164cf arch/x86/entry/vdso/vclock_gettime.c        Thomas Gleixner =
  2018-09-17  61 =20
7ac8707479886c arch/x86/entry/vdso/vclock_gettime.c        Vincenzo Frascin=
o 2019-06-21  62  int clock_gettime(clockid_t, struct old_timespec32 *)
2aae950b21e4bc arch/x86_64/vdso/vclock_gettime.c           Andi Kleen      =
  2007-07-21  63  	__attribute__((weak, alias("__vdso_clock_gettime")));
2aae950b21e4bc arch/x86_64/vdso/vclock_gettime.c           Andi Kleen      =
  2007-07-21  64 =20
f66501dc53e720 arch/x86/entry/vdso/vclock_gettime.c        Vincenzo Frascin=
o 2019-06-21  65  int __vdso_clock_getres(clockid_t clock, struct old_times=
pec32 *res)
f66501dc53e720 arch/x86/entry/vdso/vclock_gettime.c        Vincenzo Frascin=
o 2019-06-21  66  {
f66501dc53e720 arch/x86/entry/vdso/vclock_gettime.c        Vincenzo Frascin=
o 2019-06-21 @67  	return __cvdso_clock_getres_time32(clock, res);
f66501dc53e720 arch/x86/entry/vdso/vclock_gettime.c        Vincenzo Frascin=
o 2019-06-21  68  }
f66501dc53e720 arch/x86/entry/vdso/vclock_gettime.c        Vincenzo Frascin=
o 2019-06-21  69 =20
f66501dc53e720 arch/x86/entry/vdso/vclock_gettime.c        Vincenzo Frascin=
o 2019-06-21  70  int clock_getres(clockid_t, struct old_timespec32 *)
f66501dc53e720 arch/x86/entry/vdso/vclock_gettime.c        Vincenzo Frascin=
o 2019-06-21  71  	__attribute__((weak, alias("__vdso_clock_getres")));
1a4660da3130f7 arch/x86/entry/vdso/common/vclock_gettime.c Thomas Wei=C3=9Fs=
chuh  2026-07-02  72  #endif /* CONFIG_COMPAT_32BIT_TIME */
1a4660da3130f7 arch/x86/entry/vdso/common/vclock_gettime.c Thomas Wei=C3=9Fs=
chuh  2026-07-02  73 =20
1a4660da3130f7 arch/x86/entry/vdso/common/vclock_gettime.c Thomas Wei=C3=9Fs=
chuh  2026-07-02  74  int __vdso_clock_gettime64(clockid_t clock, struct __=
kernel_timespec *ts)
1a4660da3130f7 arch/x86/entry/vdso/common/vclock_gettime.c Thomas Wei=C3=9Fs=
chuh  2026-07-02  75  {
1a4660da3130f7 arch/x86/entry/vdso/common/vclock_gettime.c Thomas Wei=C3=9Fs=
chuh  2026-07-02  76  	return __cvdso_clock_gettime(clock, ts);
1a4660da3130f7 arch/x86/entry/vdso/common/vclock_gettime.c Thomas Wei=C3=9Fs=
chuh  2026-07-02  77  }
1a4660da3130f7 arch/x86/entry/vdso/common/vclock_gettime.c Thomas Wei=C3=9Fs=
chuh  2026-07-02  78 =20
1a4660da3130f7 arch/x86/entry/vdso/common/vclock_gettime.c Thomas Wei=C3=9Fs=
chuh  2026-07-02  79  int clock_gettime64(clockid_t, struct __kernel_timesp=
ec *)
1a4660da3130f7 arch/x86/entry/vdso/common/vclock_gettime.c Thomas Wei=C3=9Fs=
chuh  2026-07-02  80  	__attribute__((weak, alias("__vdso_clock_gettime64")=
));
21bbfd74044f77 arch/x86/entry/vdso/vclock_gettime.c        Thomas Wei=C3=9Fs=
chuh  2025-12-23  81 =20
21bbfd74044f77 arch/x86/entry/vdso/vclock_gettime.c        Thomas Wei=C3=9Fs=
chuh  2025-12-23  82  int __vdso_clock_getres_time64(clockid_t clock, struc=
t __kernel_timespec *ts)
21bbfd74044f77 arch/x86/entry/vdso/vclock_gettime.c        Thomas Wei=C3=9Fs=
chuh  2025-12-23  83  {
21bbfd74044f77 arch/x86/entry/vdso/vclock_gettime.c        Thomas Wei=C3=9Fs=
chuh  2025-12-23 @84  	return __cvdso_clock_getres(clock, ts);
21bbfd74044f77 arch/x86/entry/vdso/vclock_gettime.c        Thomas Wei=C3=9Fs=
chuh  2025-12-23  85  }
21bbfd74044f77 arch/x86/entry/vdso/vclock_gettime.c        Thomas Wei=C3=9Fs=
chuh  2025-12-23  86 =20

:::::: The code at line 67 was first introduced by commit
:::::: f66501dc53e72079045a6a17e023b41316ede220 x86/vdso: Add clock_getres(=
) entry point

:::::: TO: Vincenzo Frascino <vincenzo.frascino@arm.com>
:::::: CC: Thomas Gleixner <tglx@linutronix.de>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
