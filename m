Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061799;
	b=AHFLW326gNPxh6Pwnrl0M1j7H8k/a2I1nQivvF3usTBHpgSZwku3Okb1K/RFZ6tnQMaG
	 yO0I+qUb8QSpa0Y1AWybZkkP2ABxcqHaGOqTjVfvCrEdFk8Q6823/ubhQWjwD4hvkm7xh
	 La5YSP8P6mHpZKWQOJhj3Oo/XuuY1ntSmzhZo66ALUXSPf04OicWCps8TlAN1b6BJ8HKy
	 HuJjPjaJltA4YxODYkb9ebA1O0LTEQoOafbr8FRhtVu4NDrxsuQmvRbEh6c1JwLS9qhKf
	 UzbG4jz5RYyu2FYthbqVeWEBQatzdbnTmjwEau6tsuc5amaJonLSbJlTt6sAuamZPTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061799;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=t93/LVhpmhy8Rq9epKO3dCOW9WH7M1lKovb79F+GXJM=;
	b=Nqq00dPqqL9lDQ4COj48dWrGUrxB/EUuqxV1MCMd60j3jE2oErps3N9LfWa3d0CR+dZa
	 Au11BsAfLnS6n0K//A/67L+HvC7A2tBcv4PsxsGnlBsnfncFHR/uyJ2RF33Buz7jclHji
	 /j/8dlfHHOQhknEUCjkdRFZfzjO9gdn3HrguPQCqgdEp/UJcl4+yopote9ja6gkhmM8hx
	 1cNywSbgqzk9oiL1FNS+TySzyIiWUDSXZh1rsuxW/eBmWFiWcJ5FO2IBTGP20qSO/pmSQ
	 AMOma2izkRBk8AAV7d7A8X1HqPdgv2fT+AU0EZufFYJkkFCQf/ZmuxnwGAt89nqW4eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZIEaOfjn;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154EA606A31C
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 18:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 154EA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZIEaOfjn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796061799; x=1827597799;
  h=date:from:to:cc:subject:message-id;
  bh=t93/LVhpmhy8Rq9epKO3dCOW9WH7M1lKovb79F+GXJM=;
  b=ZIEaOfjnNrOLZPx1zu1Gw1JHT2cz4/v2/5ImSPj7NbcJdl/dUGE6WmPJ
   y42hLru/XDD6oATOEaSvSlkh4jhMcGAazqS7+yw7zNi6kI0+mdKqaD8Gl
   wccVm1DyPfPaGZ5RLzI76+Hy3ID+WuRcPJmxT8+gm3j0PtsLWW2FXHNgC
   1npbEVB8T5hO+IxRUlmGXe1CGGhKMbpw95LRQ5FDN4emuC86pxGGXeJon
   fKUlKIB/YfsluSUDCxIdobr4FaQaQ2ddCLVUpFt3zbYAA+hAcNzh2FV1d
   mvsRCZv2adi5DQtfpVpjUYlQ8VL6jbES4v4FYL+0Zik/D6//CsG7npY88
   w==;
X-CSE-ConnectionGUID: mNVcye7dT0WA4Fwuz9NTMg==
X-CSE-MsgGUID: kEvSFLKwTp27lrC4i942oQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4809769"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4809769"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 10:03:18 -0800
X-CSE-ConnectionGUID: a2ZyREhPSruEF8V9hHGafA==
X-CSE-MsgGUID: P+W0cdHnTDu9fc0fYQZFNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13240171"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 30 Nov 2026 10:03:17 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY5ic-000000001QA-40Ct;
	Mon, 30 Nov 2026 18:03:14 +0000
Date: Mon, 30 Nov 2026 19:02:38 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 3/3]
 arch/arm64/kvm/hyp/nvhe/kvm_nvhe.o:(.debug_addr+0x1b388): undefined reference
 to `__kvm_nvhe__printk'
Message-ID: <20261130185648.FzAT9Muv-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   26f508eddabbba9ab7e7e4656d84ac4ec36bdca8
commit: 8d527eb781f02752d10090b058e00627f8aded7a [3/3] ANDROID: KVM: arm64: Drop unused sections from hypervisor
config: arm64-randconfig-2002-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130185648.FzAT9Muv-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130185648.FzAT9Muv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130185648.FzAT9Muv-lkp@intel.com/

All errors (new ones prefixed by >>):

   aarch64-linux-ld: aarch64-linux-ld: DWARF error: could not find abbrev number 30
>> arch/arm64/kvm/hyp/nvhe/kvm_nvhe.o:(.debug_addr+0x1b388): undefined reference to `__kvm_nvhe__printk'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
