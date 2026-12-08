Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766534;
	b=ukTyaF9Rv95rXeE4sNADR7PzQQXox8gPkiBOdGCr6GnHaaw7YK53k+LBzq7K2DTI7C4P
	 irHBs9WayCqcK31+lOj2rOXxSPS8Cs21RoIOtwPEdqPJxY9U0xohS+QAs9nhBF7enG3/L
	 2fqujwuL0RjkiLzzgAa2JjQIgFaa2C5JRuWVYAWc+MfVLt0V7047xJnYPkWHDoh6JaTaY
	 XKimxhbDtY5FuB46XkTvhYsyBXfzO5Guw7TyuCGoo3sv5wQtA8TnM7P1hj1J5Udm/jl5N
	 jab++hk4LW8N78mGzmP4RLpEHK7dterOhv8XV+jGTPQ+qAiDbSMc8fsZ1Xy8RjFLFdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766534;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vTQoCNVgWlQJsrQvpKeYD5z9IeYe1nccTM9uzPUwkrc=;
	b=Tm3I6OnSOhErSJnK3LK30nfAxBfFuQJnNP6cHAUWf1vwUVn6FI4vfwmAyRJ7ZdqXCFBj
	 g975kVxeHmEDzDPcVMcNJgOFF9TsQGGLq14zO3zOVZwxDTGVo2OGwajpgwu0wwmVQ4h+D
	 WBssK74JDCHUNdKQkd3IC8+dTpRHqIxOMpcuv/QXAjrqJa2MrD7X/tNTd3A1VptSG2/xw
	 d5POfVfHZA1b22hdrIZQZ7oMhyH3iTamSU6q7KorunYL2CzjCOdCiexWuawmmtAZtCC+0
	 ovEeygGPX2C2H6Lz9x/usVG2ne/T/LIwHayan3bjJBDLd8f+3YKw77V8H2S/5ksJz5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P8B7yjxE;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8ADE606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 21:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8ADE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P8B7yjxE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796766534; x=1828302534;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=vTQoCNVgWlQJsrQvpKeYD5z9IeYe1nccTM9uzPUwkrc=;
  b=P8B7yjxEMVboBiNFF8DswBr9aam5/v+qflzes+goAk6iLYBpB6hDcaeU
   fOgGqHnercik3WPSQfHMCVkc3fHOilmXyoa2UUCLJwtPcuvN+6KDYK1Mp
   VPbGjMW1E6so+jkLAZAg+8v9D6t606TgHdwUV+I46vTWITjY0a+i6/luN
   my1D/lOnUVTgjxejmh6jM89lO8mDy/D+Tpp/L72Eee/v7V4Z2nCqDHpR5
   MoitmFrjKVU2k94hqzZ2ciA4zQk+UAfChYhpRzxcnGU59S0118zkjFyij
   THQ8rhRXic8/60RIN35ddnBzZHIB6YocAmNz5i3EL/RplCA+n8IIfyrkt
   A==;
X-CSE-ConnectionGUID: R0wJTU4vQFGJEz5aLYN3EQ==
X-CSE-MsgGUID: 9WnCWebfQgG4H2/zkFuRQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5726001"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5726001"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:48:05 -0800
X-CSE-ConnectionGUID: pgYDra3DQF+shC/8kY6GyA==
X-CSE-MsgGUID: LuyxLt55TdKDLRdjJTV7iQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16824982"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 08 Dec 2026 13:48:04 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb32Y-000000000lz-2S9X;
	Tue, 08 Dec 2026 21:48:02 +0000
Date: Tue, 08 Dec 2026 22:47:48 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 0/15]
 kernel/sched/core.c:7946:12: warning: array index -1 is before the beginning
 of the array
Message-ID: <20261208223738.UutMgSZH-lkp@intel.com>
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

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   6879a63785721ba6f44813c01a5c6998b5f52b60
commit: 658dc70320d9c61652fc8b1bc761085e0641386c [0/15] ANDROID: sched: Re-=
apply patch to export a few scheduler symbols for vendor modules
config: x86_64-randconfig-2103-20261208 (https://download.01.org/0day-ci/ar=
chive/20261208/20261208223738.UutMgSZH-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933=
e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261208/20261208223738.UutMgSZH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208223738.UutMgSZH-lkp=
@intel.com/

All warnings (new ones prefixed by >>):

   In file included from <built-in>:3:
   In file included from include/linux/compiler_types.h:171:
   include/linux/compiler-clang.h:28:9: warning: '__SANITIZE_ADDRESS__' mac=
ro redefined [-Wmacro-redefined]
      28 | #define __SANITIZE_ADDRESS__
         |         ^
   <built-in>:353:9: note: previous definition is here
     353 | #define __SANITIZE_ADDRESS__ 1
         |         ^
   kernel/sched/core.c:2597:12: warning: no previous prototype for function=
 '__migrate_task' [-Wmissing-prototypes]
    2597 | struct rq *__migrate_task(struct rq *rq, struct rq_flags *rf,
         |            ^
   kernel/sched/core.c:2597:1: note: declare 'static' if the function is no=
t intended to be used outside of this translation unit
    2597 | struct rq *__migrate_task(struct rq *rq, struct rq_flags *rf,
         | ^
         | static=20
   kernel/sched/core.c:3530:8: error: call to undeclared function 'stop_two=
_cpus'; ISO C99 and later do not support implicit function declarations [-W=
implicit-function-declaration]
    3530 |         ret =3D stop_two_cpus(arg.dst_cpu, arg.src_cpu, migrate_=
swap_stop, &arg);
         |               ^
>> kernel/sched/core.c:7946:12: warning: array index -1 is before the begin=
ning of the array [-Warray-bounds]
    7946 |                                        preempt_modes[preempt_dyn=
amic_mode] : "undef",
         |                                        ^             ~~~~~~~~~~~=
~~~~~~~~~
   kernel/sched/core.c:7921:1: note: array 'preempt_modes' declared here
    7921 | const char *preempt_modes[] =3D {
         | ^
   3 warnings and 1 error generated.


vim +7946 kernel/sched/core.c

8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7924 =20
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7925  const char *pree=
mpt_model_str(void)
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7926  {
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7927  	bool brace =3D =
IS_ENABLED(CONFIG_PREEMPT_RT) &&
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7928  		(IS_ENABLED(CO=
NFIG_PREEMPT_DYNAMIC) ||
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7929  		 IS_ENABLED(CO=
NFIG_PREEMPT_LAZY));
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7930  	static char buf=
[128];
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7931 =20
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7932  	if (IS_ENABLED(=
CONFIG_PREEMPT_BUILD)) {
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7933  		struct seq_buf=
 s;
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7934 =20
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7935  		seq_buf_init(&=
s, buf, sizeof(buf));
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7936  		seq_buf_puts(&=
s, "PREEMPT");
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7937 =20
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7938  		if (IS_ENABLED=
(CONFIG_PREEMPT_RT))
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7939  			seq_buf_print=
f(&s, "%sRT%s",
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7940  				       brace=
 ? "_{" : "_",
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7941  				       brace=
 ? "," : "");
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7942 =20
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7943  		if (IS_ENABLED=
(CONFIG_PREEMPT_DYNAMIC)) {
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7944  			seq_buf_print=
f(&s, "(%s)%s",
3ebb1b6522392f Thomas Wei=C3=9Fschuh          2025-06-26  7945  				       =
preempt_dynamic_mode >=3D 0 ?
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14 @7946  				       preem=
pt_modes[preempt_dynamic_mode] : "undef",
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7947  				       brace=
 ? "}" : "");
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7948  			return seq_bu=
f_str(&s);
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7949  		}
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7950 =20
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7951  		if (IS_ENABLED=
(CONFIG_PREEMPT_LAZY)) {
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7952  			seq_buf_print=
f(&s, "LAZY%s",
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7953  				       brace=
 ? "}" : "");
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7954  			return seq_bu=
f_str(&s);
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7955  		}
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7956 =20
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7957  		return seq_buf=
_str(&s);
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7958  	}
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7959 =20
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7960  	if (IS_ENABLED(=
CONFIG_PREEMPT_VOLUNTARY_BUILD))
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7961  		return "VOLUNT=
ARY";
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7962 =20
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7963  	return "NONE";
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7964  }
8bdc5daaa01e30 Sebastian Andrzej Siewior 2025-03-14  7965 =20

:::::: The code at line 7946 was first introduced by commit
:::::: 8bdc5daaa01e3054647d394d354762210ad88f17 sched: Add a generic functi=
on to return the preemption string

:::::: TO: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
:::::: CC: Peter Zijlstra <peterz@infradead.org>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
