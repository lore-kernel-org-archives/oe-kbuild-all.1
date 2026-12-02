Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185486;
	b=p4lz9AmSs73i7efeP4TS0J/5xj8+HE+90y9HZvq5c+AGBC23gGfvhWfLKGJZsB+z/YRF
	 7v6iJSMTTfGbjbTZzOGJRTlvPJNuEQfC9g+E3FpBJEMrglCvCn1L1nXEHE34sis3E4g9l
	 R4fl69bMdYRmwuHSGpNf48XawwUWKKUNIXlPYkVkacptE9iyADxGfFrCtTmC7sJZDuxrD
	 Cpn78BRubnuMEsbm0IdWO6zqDdRIwf2+8a2NgC//44IzhgpnvNaHAT+2N5TO6J/9Jh4AG
	 Ag/uWBGb8WxKdL5hhLycrUvjoOfp2q4ZDnPXPrDae/W7X9MMz1dQvmz9asd8lCjV7MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185486;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=oiF6b+l8ptVQqlGCmj3KApVs1haoIJrsxRfNPzrROH4=;
	b=I519TAq4zPUyHjrrVH2lYofth16X9xy5iFvSuyneAgxuQXB1pNskuNvcrya8BuNmBkKJ
	 Hq+VY2fNkPAloYd/cUjNe483gVUeEQUoJ5qErfSCeQ77Rzou5rTlAgk+bJ9WJ6rvlb8kA
	 VSDp6OFmc2IPnWf30dJYn1CM2mNEX9rb7VQoqdx/GKWiNjCPbFxUH4P0gTj3txlKsR6/a
	 WOXkY9585SIpWk21LxhCcBRWgnkKYzJNap9IstdACC6bVpFJ9hDubOVdAHYhPut5w5JgV
	 h19FJGu3nkB5pgifykyhe5kT3Pet7Y8+0r+eTjQmFwqkCGQZQGMTYeyEGTnj3y5/Llg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jzjv1PHC;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A3B606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 04:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86A3B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jzjv1PHC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796185484; x=1827721484;
  h=date:from:to:cc:subject:message-id;
  bh=oiF6b+l8ptVQqlGCmj3KApVs1haoIJrsxRfNPzrROH4=;
  b=Jzjv1PHCQibkS1X3w+LZ3qs1A7A+qN2eGbHLq4HMj4shPo18O9sQSwum
   VJQ3VMthQgc9tT5MiopaifW5jlpyjdIflFtw393gEF+SyZQJwI0hakQZ3
   1rG+Jv38BUSSdxS3TRN+y0TF8lkNkBtOoVDKUKo8C54vKqhJCf9yF2Y4C
   CvvQaWwPx+nxxP6aaHnxv8ClKEr333FtwqRcIdkr7hKrC7V4UL6xrrjxJ
   Ka9ancmnMRmmmQZjRPoclF9u+eJkP5jPYIECO+OxnpuU2day4zjuNFFag
   DdE+NmkcMeZ5mSBRQBRFLkY8B8ldhGp0kT4qGW2QFfYDCdLRa1k2H9mO0
   w==;
X-CSE-ConnectionGUID: CukuTmAMRXi2Vvv4xZWjfg==
X-CSE-MsgGUID: Sk5JZxGiR9Gru+DlpJWZeA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5004197"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5004197"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:24:43 -0800
X-CSE-ConnectionGUID: 84M4p9ByQZCvsQL5tCDlbQ==
X-CSE-MsgGUID: bzuGLmRJSO+7aE+TtwU2sw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13519402"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 01 Dec 2026 20:24:42 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYbtY-000000002kE-3H43;
	Wed, 02 Dec 2026 04:24:40 +0000
Date: Wed, 02 Dec 2026 05:24:27 +0100
From: kernel test robot <lkp@intel.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [paulmckrcu:dev 22/23] kernel/smp.c:51:33: warning: unused
 variable 'trigger_backtrace'
Message-ID: <20261202052007.zMdoI42e-lkp@intel.com>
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
config: hexagon-randconfig-2200-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202052007.zMdoI42e-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202052007.zMdoI42e-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202052007.zMdoI42e-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> kernel/smp.c:51:33: warning: unused variable 'trigger_backtrace' [-Wunused-variable]
      51 | static DEFINE_PER_CPU(atomic_t, trigger_backtrace);
         |                                 ^~~~~~~~~~~~~~~~~
   include/linux/percpu-defs.h:109:31: note: expanded from macro 'DEFINE_PER_CPU'
     109 |         DEFINE_PER_CPU_SECTION(type, name, "")
         |                                      ^~~~
   include/linux/percpu-defs.h:98:37: note: expanded from macro 'DEFINE_PER_CPU_SECTION'
      98 |         __PCPU_ATTRS(sec) __typeof__(type) name
         |                                            ^~~~
   1 warning generated.


vim +/trigger_backtrace +51 kernel/smp.c

    50	
  > 51	static DEFINE_PER_CPU(atomic_t, trigger_backtrace);
    52	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
