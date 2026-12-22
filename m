Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944534;
	b=r4s+UTnmghI1E7Nrx8bXOwp6B3TFpZExXspejtFQKiGOsZrCzDeCwCLaQ3pymjbCXfoF
	 5jZtG3TJd94Zb2aVaLD0kkQWop6T/SHD88Y++3r3qaLd13fFJQVCdcNmP0qBR09/H9PDj
	 McEOdcOOlEkI4ih3ilYR/LPW59873nkL2SowAfVP3Z1YOiYlUVW+uX5nz2XdTBRgEfTP+
	 53dHLQM6r89evMfAlsPKBghRsgEatNZoeVHYiKsKejn8p1/TU6RiI8qfuAw5sTjGGqNOc
	 11bPjMYPqjYD+CoGuKSh3k1NLGHkPpC2nFYcoGK81DIXoAJ72a9YiFzQ1O3uBmlBM6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944534;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+oslEgSSACp756US1UBivFMUWKwwbDcBWxNfChn/GWc=;
	b=InZ7mtu49mAXCMI5l/uY/3faoD7cWQRgJpADWkU98tRLTQ64utgB6ANaaTpmN8Y68AO/
	 vPl4MS8eIaT9w+mmhY14UgKDgtzWYrRM8Md67ECRj00LF+xWRJzCb0WDN4BvMy/rfBBsa
	 5mt7Vt61VBq80Iw41u6SHVJewvwl150ji22bFFtzD1FXkSnQPAla7nJeqO8DHkXvsqgDf
	 5cMilFgbVj+C4mlmxEYvFPwnDmOP33NrLjAqUj4mHnj8rEA1apd+NM9ubjtA+Y1KVgYQZ
	 eN5n6NrIGv0GY6VBalJsbIU+yDz78olJXtYcYmaIH90SVmOGsus/kFId/njML5lzONQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YpxNgLW2;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B7B606A334
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 13:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B7B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YpxNgLW2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797944534; x=1829480534;
  h=date:from:to:cc:subject:message-id;
  bh=+oslEgSSACp756US1UBivFMUWKwwbDcBWxNfChn/GWc=;
  b=YpxNgLW2eUQYMIr7vx/VXGsbpHD5ZdA0NxZ/WA2nD2cwHB0LYmOcTZ+M
   vFT211067JWE7n5KRtUfarqchBIAuX9oQz9ls6pgbfKgqBM0zaE8s7NVy
   Zp7OwmmcSftUC+G3t2GsDXMmjInBJNzNtsLMQZ5RkFV8/jQjEIq8q0mAR
   +CN5eTqlZfI8kTg8Wk+VMlQALZhfbgA01jHMoRj/9XHrCa5vTWUwrK+Cw
   rmdJ/pkKO8CPnKwzLwmdBDB1d8FqsMmEnlMhYEZmV8cNUhEjx/8Ttkdao
   MCDiHurRvJZrqC5QIWHEj1cJlgL0S2k9P5G+KsrL2AG67zchmq1JQqeSM
   Q==;
X-CSE-ConnectionGUID: DTXk0ZXETK6raLB71QshNQ==
X-CSE-MsgGUID: PqW3wWVpSMWYH1A1sI8xfg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6950932"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6950932"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 05:02:13 -0800
X-CSE-ConnectionGUID: jon4GC+6QiC09VgsYSjbxg==
X-CSE-MsgGUID: 3nnL6Ub6RPiNaqi+G4oC9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="16799566"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 22 Dec 2026 05:02:05 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfzVC-000000000ql-24vM;
	Tue, 22 Dec 2026 13:02:02 +0000
Date: Tue, 22 Dec 2026 14:01:59 +0100
From: kernel test robot <lkp@intel.com>
To: David Daney <david.daney@cavium.com>
Cc: oe-kbuild-all@lists.linux.dev, Ralf Baechle <ralf@linux-mips.org>,
 Carlos Munoz <cmunoz@caviumnetworks.com>
Subject: 
 [himanshujha199640-next:dependabot/pip/Documentation/sphinx/docutils-0.23.1
 4012/6703] arch/mips/include/asm/smp.h:32:29: error:
 'CONFIG_MIPS_NR_CPU_NR_MAP' undeclared here (not in a function); did you mean
 'CONFIG_CPU_RMAP'?
Message-ID: <20261222135624.rhH01QxF-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/himanshujha199640/linux-next dependabot/pip/Documentation/sphinx/docutils-0.23.1
head:   84e5773cd09bf48a2960f0e8372e9eb8e18a307a
commit: e79824d71155642f90141178bb278e3e97c9334f [4012/6703] MIPS: Allow __cpu_number_map to be larger than NR_CPUS
config: mips-bigsur_defconfig (https://download.01.org/0day-ci/archive/20261222/20261222135624.rhH01QxF-lkp@intel.com/config)
compiler: mips64-linux-gcc (GCC) 7.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222135624.rhH01QxF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222135624.rhH01QxF-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/smp.h:63:0,
                    from arch/mips/include/asm/cpu-type.h:12,
                    from arch/mips/include/asm/timex.h:19,
                    from include/linux/timex.h:65,
                    from include/linux/jiffies.h:9,
                    from include/linux/ktime.h:25,
                    from include/linux/timer.h:5,
                    from include/linux/workqueue.h:8,
                    from include/linux/rhashtable.h:26,
                    from include/linux/ipc.h:6,
                    from include/uapi/linux/sem.h:4,
                    from include/linux/sem.h:8,
                    from include/linux/compat.h:14,
                    from arch/mips/kernel/asm-offsets.c:11:
>> arch/mips/include/asm/smp.h:32:29: error: 'CONFIG_MIPS_NR_CPU_NR_MAP' undeclared here (not in a function); did you mean 'CONFIG_CPU_RMAP'?
    extern int __cpu_number_map[CONFIG_MIPS_NR_CPU_NR_MAP];
                                ^~~~~~~~~~~~~~~~~~~~~~~~~
                                CONFIG_CPU_RMAP
   make[2]: *** [./Kbuild:57: arch/mips/kernel/asm-offsets.s] Error 1
   make[2]: Target 'missing-syscalls' not remade because of errors.
   make[1]: *** [arch/mips/Makefile:422: archprepare] Error 2
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:145: sub-make] Error 2
   make: Target 'prepare' not remade because of errors.


vim +32 arch/mips/include/asm/smp.h

    29	
    30	/* Map from cpu id to sequential logical cpu number.  This will only
    31	   not be idempotent when cpus failed to come on-line.	*/
  > 32	extern int __cpu_number_map[CONFIG_MIPS_NR_CPU_NR_MAP];
    33	#define cpu_number_map(cpu)  __cpu_number_map[cpu]
    34	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
