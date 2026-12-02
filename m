Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186750;
	b=CWsOpMtVnp8PqUAuYBrPC9MJPUjUzcHmzNOBwGjENs26Sz2/ZgYj5k8Ze3fMaFq6sVkv
	 NJWGPPuLHBoyEbgMokxpyRqrdcrMo/hhZR2txQ7+uRSxRk/bT6qEyX+tsolRUsZL8N5k4
	 deYCqO0hdXREZr/Z6vgIaY6xsxVlP13opNrBURaGoeLEBKYadtvKgrUjrgUjabeWaZ2GL
	 jxBD+ltbnOZabf8Io8IksAkOpPJzQtsIp5wkOd+uby479oXJMrqiKn3C+xypJB9uCXSPU
	 7X1oUN+CRcbVi/oMcvXUa0BYK/LOsKM+XBc9uEg4qGZMofZhJ1D6rQxt232u9VhhLNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186750;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=erk1J2F3uIdP9h1KjyEPEgTd+st3dvQQTeb3+CDoLnc=;
	b=Eeu0U1FrRwj2I872cSp2jCR2sDpmz3DsnIgP/jduLsY/TiTbTvfBUF36KCdMuKjXS9rY
	 XPjFqse/hddHl/eFG/lWdvPiMqKII4fWL0vMDrsL0goSsnEjYnL5EHlUOn38jzasayFwN
	 4+51IBHRKEViFBUNOgssCDydY+b2rifwkwHdIk/GAdhCYezl35eCqWinPWwyzIB0NayFa
	 78+NaHk3Qilhc9qJHHRB+NP5prSA33h19ueGDvbyT7BdHqQva1oB6W4bqB2aAmYYIQTZv
	 reU3FROx8LZjV1DSTZUfPNo5pYvTg1bMQZrF9KxH79uqTGm2d2Q+AKw4w5tlKKwsX2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MLyJKmm8;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6745606A32C
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 04:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6745606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MLyJKmm8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796186750; x=1827722750;
  h=date:from:to:cc:subject:message-id;
  bh=erk1J2F3uIdP9h1KjyEPEgTd+st3dvQQTeb3+CDoLnc=;
  b=MLyJKmm8jewCbPqWjkF6xRP7lWdgTyOOA4bblb15yPrRmF80CE5vdclD
   SIYR3fUKAi9iPw76InAT4S8MBowJJoTq4nGPXfznohxvEu+sEfEajiruc
   onKcaeh8tJU7CPHdcAtdtCtPLPTEJe6X/u6GEjEsJ0x6vRSrVuhSWRpIN
   8O+cKPJtuYhknnbMPosqoipUGETVnuJ4cEKem5ubjmwI0EArW9zmloukH
   zndd4Njpw34hMcFf7f3ABcmROBvW6bd7WKk1XH37IBJ2OPi3xW49WTOwK
   6SAZVHuwy/jHr2oMHFosyFgUjpKLCQBWx0cA/eU3d7IozoF1v7v8aPG9G
   g==;
X-CSE-ConnectionGUID: 7+2YBOt0SQyetL8AR7yjfQ==
X-CSE-MsgGUID: wuJx3gVUQK6PixSzlMp1TQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4974335"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4974335"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:45:46 -0800
X-CSE-ConnectionGUID: utwvwPIySky0BcLgqdMcnQ==
X-CSE-MsgGUID: Df+QeThRQt68MZ+Tg8SRxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13370317"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 01 Dec 2026 20:45:45 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYcDu-000000002lo-3ict;
	Wed, 02 Dec 2026 04:45:42 +0000
Date: Wed, 02 Dec 2026 05:45:28 +0100
From: kernel test robot <lkp@intel.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [paulmckrcu:dev 22/23] kernel/smp.c:51:33: warning:
 'trigger_backtrace' defined but not used
Message-ID: <20261202054435.WxZDwx4v-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/paulmckrcu/linux dev
head:   0a3255f7d3b85740b4db8284f8166ebaad51ab4f
commit: db5b678e69180946315fed0f2c5d59e176fffb23 [22/23] smp: Avoid redundant stack traces
config: arc-randconfig-r2111-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202054435.WxZDwx4v-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202054435.WxZDwx4v-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202054435.WxZDwx4v-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from include/asm-generic/percpu.h:9,
                    from ./arch/arc/include/generated/asm/percpu.h:1,
                    from include/linux/irqflags.h:19,
                    from arch/arc/include/asm/smp.h:104,
                    from arch/arc/include/asm/cmpxchg.h:14,
                    from arch/arc/include/asm/atomic.h:13,
                    from include/linux/atomic.h:7,
                    from include/linux/llist.h:51,
                    from include/linux/smp_types.h:5,
                    from include/linux/irq_work_types.h:5,
                    from include/linux/irq_work.h:5,
                    from kernel/smp.c:10:
>> kernel/smp.c:51:33: warning: 'trigger_backtrace' defined but not used [-Wunused-variable]
    static DEFINE_PER_CPU(atomic_t, trigger_backtrace);
                                    ^~~~~~~~~~~~~~~~~
   include/linux/percpu-defs.h:98:37: note: in definition of macro 'DEFINE_PER_CPU_SECTION'
     __PCPU_ATTRS(sec) __typeof__(type) name
                                        ^~~~
   kernel/smp.c:51:8: note: in expansion of macro 'DEFINE_PER_CPU'
    static DEFINE_PER_CPU(atomic_t, trigger_backtrace);
           ^~~~~~~~~~~~~~


vim +/trigger_backtrace +51 kernel/smp.c

    50	
  > 51	static DEFINE_PER_CPU(atomic_t, trigger_backtrace);
    52	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
