Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798062521;
	b=yka/NSi/X7UGRgdHaIcmGF1Qmmfltbd3RwEDB+Pvk7kk1H518OJeCn4MmKQOUsNeOaXE
	 OeXjxZ37jg6aczV6GdiYnHnRpdDFGg9JdkGoB4kTbdvX1uAw/OOy3IIv0QSS8Lr3i1uYd
	 2tbwA5JwQLn6d+2UQoOyX9dx+/5NZKa1002lSo1BGCAHyykUTq/Tx2fION4EYbsWFJaPy
	 Qm8xzGROC2tBIZcrXSif7YBt+/s/NHb79xVqIkEARBZ4afGAn0nADd0cZEvkS2tDEotWX
	 JOvQgscVYw3nS/cQpViRIkFf+t1iVbzjB/eapSfVXidNRHb/eXTHgXZl4MHJcjOn3NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798062521;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TfklYTCL6JHPDxRoOVxLQ+bneCYBZ24hDonBWxvgFRQ=;
	b=1eSR7JHmp9ANb/UgMY3w85DFUgqvVBH98v/c88d6yD+kuwrCBo8fO32137Oj2j3pMNjh
	 AlTtW1NYwBQRehLD259xI02qHGqQ6x+vU1zCuvC+zV0hLPQNWobKVpvZpdYdPEfOi0sB1
	 CrvTTQ5Vy1yH+5GM8u2ChHCvApkGptbIyV4TntKTS8QszxXYCJtiGjg4Y9yTQrKCpIy9M
	 +b9icyXC3fA5ntShvuEja2cZdmPBwcki5AQeW7kfiK3jHteTBHr4diMCTr3py0UrxMeV2
	 kUwYEjx1NE61T3y9wH7I0F7EDAzm7lPCtOylNV6+5gSdBTflpYjlBRuIZVNHyVcaOGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="KUXBEBs/";
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08731606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 21:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08731606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KUXBEBs/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798062521; x=1829598521;
  h=date:from:to:cc:subject:message-id;
  bh=ZHNwUWyqW/5v/iL5XcN+YMwwKpTsTlWoqD4WM3U/YEA=;
  b=KUXBEBs/ob2AiMpcezAF1xg4+R+BlIg9iwihjSAPibGKMN3IR+GgmdAH
   z4Q17CVX5mbMCjGRT33Y3uf/ak8K5WRpvCxaLNNh9WhItk/lP8rRVH5NU
   KIVF6YJ56URKV/sAHmGzqGyPkVMdjIR63sivtpBX3zkxS+oPQHXZ/PPv3
   gKttv4kpDV1+0tTHTG076XNt+LG7pCc0ZLTRMUmrGF0jDT2GJq6LvrEQW
   c1ZopdpE5zRlxavwHiDHYT7aOqmCeklDSkkVA9H41YhAcaqPHuix4qhmw
   l9UMnF1BhOKxrtB2veUvzTE71dXXqYmNwk4fsxdhhE4fPxImZpGvjLrM3
   g==;
X-CSE-ConnectionGUID: w4jm7WDvTBCTCQ+bkoe77Q==
X-CSE-MsgGUID: UI0/7RMiQ1G8ahO7YXZx+g==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="246754"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="246754"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 13:48:41 -0800
X-CSE-ConnectionGUID: 1BxMrYm0RV+vdjf4vhJt+g==
X-CSE-MsgGUID: 1OVYaKG5RtS8GczD8PSyNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19287560"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 23 Dec 2026 13:48:39 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgUCK-000000001UR-48n8;
	Wed, 23 Dec 2026 21:48:36 +0000
Date: Wed, 23 Dec 2026 22:47:44 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 0/18]
 arch/x86/events/amd/uncore.c:629:10: sparse: sparse: incorrect type in
 initializer (different address spaces)
Message-ID: <20261223224159.5i0QSU1M-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   24ed9ed6cd5a870ca1d9053c5df39830c31aa767
commit: 47242b11922f1e9f40965412cac5c110c50c5b35 [0/18] perf/x86/amd/uncore: Move discovery and registration
config: x86_64-randconfig-2302-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223224159.5i0QSU1M-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223224159.5i0QSU1M-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223224159.5i0QSU1M-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> arch/x86/events/amd/uncore.c:629:10: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got union amd_uncore_info * @@
   arch/x86/events/amd/uncore.c:629:10: sparse:     expected void const [noderef] __percpu *__vpp_verify
   arch/x86/events/amd/uncore.c:629:10: sparse:     got union amd_uncore_info *
   arch/x86/events/amd/uncore.c:758:10: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got union amd_uncore_info * @@
   arch/x86/events/amd/uncore.c:758:10: sparse:     expected void const [noderef] __percpu *__vpp_verify
   arch/x86/events/amd/uncore.c:758:10: sparse:     got union amd_uncore_info *
>> arch/x86/events/amd/uncore.c:875:30: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected union amd_uncore_info *[noderef] info @@     got union amd_uncore_info [noderef] __percpu * @@
   arch/x86/events/amd/uncore.c:875:30: sparse:     expected union amd_uncore_info *[noderef] info
   arch/x86/events/amd/uncore.c:875:30: sparse:     got union amd_uncore_info [noderef] __percpu *
>> arch/x86/events/amd/uncore.c:909:43: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void [noderef] __percpu *__pdata @@     got union amd_uncore_info *[noderef] info @@
   arch/x86/events/amd/uncore.c:909:43: sparse:     expected void [noderef] __percpu *__pdata
   arch/x86/events/amd/uncore.c:909:43: sparse:     got union amd_uncore_info *[noderef] info
   arch/x86/events/amd/uncore.c:932:35: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void [noderef] __percpu *__pdata @@     got union amd_uncore_info *[noderef] info @@
   arch/x86/events/amd/uncore.c:932:35: sparse:     expected void [noderef] __percpu *__pdata
   arch/x86/events/amd/uncore.c:932:35: sparse:     got union amd_uncore_info *[noderef] info
   arch/x86/events/amd/uncore.c:389:39: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got union amd_uncore_info * @@
   arch/x86/events/amd/uncore.c:389:39: sparse:     expected void const [noderef] __percpu *__vpp_verify
   arch/x86/events/amd/uncore.c:389:39: sparse:     got union amd_uncore_info *
>> arch/x86/events/amd/uncore.c:389:39: sparse: sparse: dereference of noderef expression
   arch/x86/events/amd/uncore.c:389:39: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got union amd_uncore_info * @@
   arch/x86/events/amd/uncore.c:389:39: sparse:     expected void const [noderef] __percpu *__vpp_verify
   arch/x86/events/amd/uncore.c:389:39: sparse:     got union amd_uncore_info *
>> arch/x86/events/amd/uncore.c:389:39: sparse: sparse: dereference of noderef expression
   arch/x86/events/amd/uncore.c:629:10: sparse: sparse: dereference of noderef expression
   arch/x86/events/amd/uncore.c:396:39: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got union amd_uncore_info * @@
   arch/x86/events/amd/uncore.c:396:39: sparse:     expected void const [noderef] __percpu *__vpp_verify
   arch/x86/events/amd/uncore.c:396:39: sparse:     got union amd_uncore_info *
   arch/x86/events/amd/uncore.c:396:39: sparse: sparse: dereference of noderef expression
   arch/x86/events/amd/uncore.c:758:10: sparse: sparse: dereference of noderef expression
   arch/x86/events/amd/uncore.c:396:39: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got union amd_uncore_info * @@
   arch/x86/events/amd/uncore.c:396:39: sparse:     expected void const [noderef] __percpu *__vpp_verify
   arch/x86/events/amd/uncore.c:396:39: sparse:     got union amd_uncore_info *
   arch/x86/events/amd/uncore.c:396:39: sparse: sparse: dereference of noderef expression
   arch/x86/events/amd/uncore.c:876:22: sparse: sparse: dereference of noderef expression
   arch/x86/events/amd/uncore.c:908:21: sparse: sparse: dereference of noderef expression
   arch/x86/events/amd/uncore.c:909:37: sparse: sparse: dereference of noderef expression
   arch/x86/events/amd/uncore.c:910:25: sparse: sparse: dereference of noderef expression
   arch/x86/events/amd/uncore.c:929:22: sparse: sparse: dereference of noderef expression
   arch/x86/events/amd/uncore.c:932:29: sparse: sparse: dereference of noderef expression
   arch/x86/events/amd/uncore.c:933:17: sparse: sparse: dereference of noderef expression

vim +629 arch/x86/events/amd/uncore.c

   610	
   611	static
   612	void amd_uncore_df_ctx_scan(struct amd_uncore *uncore, unsigned int cpu)
   613	{
   614		union cpuid_0x80000022_ebx ebx;
   615		union amd_uncore_info info;
   616	
   617		if (!boot_cpu_has(X86_FEATURE_PERFCTR_NB))
   618			return;
   619	
   620		info.split.aux_data = 0;
   621		info.split.num_pmcs = NUM_COUNTERS_NB;
   622		info.split.cid = topology_die_id(cpu);
   623	
   624		if (pmu_version >= 2) {
   625			ebx.full = cpuid_ebx(EXT_PERFMON_DEBUG_FEATURES);
   626			info.split.num_pmcs = ebx.split.num_df_pmc;
   627		}
   628	
 > 629		*per_cpu_ptr(uncore->info, cpu) = info;
   630	}
   631	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
