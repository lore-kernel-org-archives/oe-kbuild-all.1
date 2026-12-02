Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241926;
	b=quenH9IA2bGWxUnLxYSgZlED6zerUeiB4EDZbr7oax/nbHZHkBYPybgVyQqp0ViZZZMo
	 WLr3YuS5C4SKBXSwG4NPZdjy06P7tkVGE0ETjqmNki6S0cFbSbdr7B4oAflfKtNsSg5vi
	 +ugOIUY3T8Oj0/Hc4wjHD/A2JJ5SDqRL8Q5A/FKVMy+IokN4d8yO5mzRcL/p/1jh7GwcB
	 4NKX/YVRc4PcIcy5dG62Awu+qrjjifh5Q+Rv8VkTd8a1t5H5vzgdgUHl9I0ReLEwTE6ln
	 Npu4zjE7v1yaxJwNONqbnK/cUbTcwn+JXw29LdEjnIoVCdo7p8Onu/qso1wX2tUaxXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241926;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=sGsIz4Irnu/WlodO9zIP3FQtj0yk+izCDQiUdTkDsoQ=;
	b=5dCJ9YOdTeBwcnToSxdEnm088cSmuCTVZd/5aqVyAwCjHPVMWMw/ywEbY1mg6lmr/zXO
	 SNyf6hC5J79PAZYEczbjtYFVMCbCs7G0W/+kHqOs/117p7o9g+4MvmZqfZ2WIE58Js5gf
	 tGv3h4214+7VuzaRH6Dolr6qK1MLR7Tl0kLq/hmv0D5+bJu78GewwUHq4pFsKbIDt4NUJ
	 QYYnMlTFzrRdFWec8o6Stoc7ZmiBgUU8LwhqeNXaSr24EsVkecz7pdQ0aK+GlT7WgOhlF
	 5Mq6sqVKMDRe1fDUrawIA4JFAMrhyMU15rGtUJk8XSI+9KUpK0w62h8lLkBLOY11VXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WSdMwNZy;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9150A606A322
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 20:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9150A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WSdMwNZy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796241926; x=1827777926;
  h=date:from:to:cc:subject:message-id;
  bh=sGsIz4Irnu/WlodO9zIP3FQtj0yk+izCDQiUdTkDsoQ=;
  b=WSdMwNZyGP41TfeeFfT/MwJRCxHMxQBaEqi3RClEaum40mZEUcKxwG5U
   6Ahdr1JLfARr34ZlaJmkFDsquMi7C/sVmUup/hU3qxexj0T9qTHTONGXL
   JvWPx5R9zioAhNDeH8DYQ3uvIq7ol9rgA/tNuS8h+AfGUfECttaAGqjIb
   K/YNp7gNy08lcuGMFGUuKOb/zXEOvuUGal0WCMP2alD08m+RmSgBmTNoG
   GDvmRbTD14JCxdQ2edBcd20+mJhxNBtKVXQNVD4/m5l5KjpgSFiGmr9rd
   rWgidoTFrofT+YVE45xG/XLTvjPZZZBJdkTSqRp6nAJDDgbOXzODiQwda
   Q==;
X-CSE-ConnectionGUID: 2I2sJH+LRVOj5WZMP00Eew==
X-CSE-MsgGUID: hjO13DLpRzKiWo1zCEDn2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5180957"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5180957"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 12:05:25 -0800
X-CSE-ConnectionGUID: cFT+tsz6Qu2HJTnDo1/YjQ==
X-CSE-MsgGUID: 0HgkRAcfRBO379U/0CYYyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13838510"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 02 Dec 2026 12:05:23 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYqZt-000000003BG-2gMV;
	Wed, 02 Dec 2026 20:05:21 +0000
Date: Wed, 02 Dec 2026 21:05:15 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 6/6]
 arch/arm64/kvm/hyp/nvhe/clock.c:39:undefined reference to
 `__kvm_nvhe___lshrti3'
Message-ID: <20261202210418.HKG9lfXw-lkp@intel.com>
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
head:   ae01bac6d1d443381b039cd00c15a94501dd6c94
commit: 114bebe022eb61feb2f489efc6bc3161acb0ec0f [6/6] ANDROID: KVM: arm64: Add clock support in the nVHE hyp
config: arm64-randconfig-r2110-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202210418.HKG9lfXw-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202210418.HKG9lfXw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202210418.HKG9lfXw-lkp@intel.com/

All errors (new ones prefixed by >>):

   aarch64-linux-ld: Unexpected GOT/PLT entries detected!
   aarch64-linux-ld: Unexpected run-time procedure linkages detected!
   aarch64-linux-ld: arch/arm64/kvm/hyp/nvhe/kvm_nvhe.o: in function `trace_clock':
>> arch/arm64/kvm/hyp/nvhe/clock.c:39:(.hyp.text+0x12a14): undefined reference to `__kvm_nvhe___lshrti3'


vim +39 arch/arm64/kvm/hyp/nvhe/clock.c

    21	
    22	/*
    23	 * This clock is relying on host provided slope and epoch values to return
    24	 * something synchronized with the host. The downside is we can't trust the
    25	 * output which must not be used for anything else than debugging.
    26	 */
    27	u64 trace_clock(void)
    28	{
    29		u64 cyc = __arch_counter_get_cntpct() - trace_clock_data.epoch_cyc;
    30		__uint128_t ns;
    31	
    32		/*
    33		 * The host kernel can avoid the 64-bits overflow of the multiplication
    34		 * by updating the epoch value with a timer (see
    35		 * kernel/time/clocksource.c). The hypervisor doesn't have that option,
    36		 * so let's do a more costly 128-bits mult here.
    37		 */
    38		ns = (__uint128_t)cyc * trace_clock_data.mult;
  > 39		ns >>= trace_clock_data.shift;

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
