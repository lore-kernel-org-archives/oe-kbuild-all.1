Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565467;
	b=zIWV4KcP1n9TIZGdipp5TPZ8F1GctfO/tdiUW1KfFPvO6Ldu9pZ0bSGI9XkvLcEUAYow
	 D6zFKxh1jpRq6Jgfve/1Gd6YNLJT5l9EQV8g0Yb1gelV9HKWqFC7uBcdZ5m8oUTz5xgK/
	 m19WbSfDAdOcHo+6dp7p4lCFSGD8Z7varejanlG4wonSQYKqV9TP/FbugmImWIGZlJEaz
	 9VFRNZTgXhbip/RgoOAe+jazab+zioq/DNDZKrOUdZ+sZRAv16KuHwFvzbgRvWmAHsrvM
	 3cl6bffclNuBKMw9Osa12l2kY3mNmFawiS1gL7d5TzWUPqqjnquGVwdQMyFREi8dbZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565467;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Cu68Jx0ZR9ZPj5rrdlLL/849IkXcdh1eMEQnGAlJj2g=;
	b=uv6H/ZvxfE6oVTdxnIHxFT0n3zDYe9Pvk4AzkEPE4JEd+1U8rnIEzBqu1gbY1y2B+J//
	 f1Ga//b8lee+emhkzpx1y3SvGUfKRaTvERsmebTZc0x4lcixFBQNsLP2XSoHQAJCE47Bg
	 fMNJG5PUyUetble+y0ygZ+NDSmL8RibUou02sONqrMsmzESCTRbxI2Zhnu5R0yD1kJipC
	 rGsv56xl50/tSfaomrqJ+HlkWcyY1dYG0nSm3ukyid4xef9VzuYMcEw/iG/GaY33twgC4
	 XcHonOtSCGxSW26OW3upu9fRDPYww2G17QbKUS3sn/+pbJ+2/7oIYmq5XzYWuQTCmRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KL2qWGCx;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E7E606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 17:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E7E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KL2qWGCx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798565466; x=1830101466;
  h=date:from:to:cc:subject:message-id;
  bh=Cu68Jx0ZR9ZPj5rrdlLL/849IkXcdh1eMEQnGAlJj2g=;
  b=KL2qWGCxMDPgqjO7WY8f/hubwaFFcKUsAF8QCc24uslk7w7szIqzT4Zs
   LLIzan/Pbn/abKzqpkAGnoBdaW8Pxxd1PMgm4BXO2yyuYBtNFdankyv+Q
   qL24lOdCfcnYAJywOCbdKvoQLY+vHxkLyQsmCb/HaAM7FsVuFt948dLIM
   S2OkBs3v/3hwhkOuWy3DbQrmPXxzCGT6rWp2LtoS3FkU1iczjEKq3z3XZ
   X6Jn5LR48eM9RlTFV1J6Tm5CAQwmpSWKov8X0HekYlU6f1JDoBtcfFWgp
   HzK0XXPbjpuQ0mv4AkqUzdKzCo8n/TNOG1HmaPmd17AaA/vVDpoMVBTaY
   Q==;
X-CSE-ConnectionGUID: GYAmVkt1SY6Taaws6tdamg==
X-CSE-MsgGUID: aVh4b3iiTNqYpFUbVLZVNw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7096030"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7096030"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 09:31:05 -0800
X-CSE-ConnectionGUID: M7vD0vN4TZa8DbDKhd2wEA==
X-CSE-MsgGUID: DLplqyY7SWKqMhigHWbYgg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="17311078"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 29 Dec 2026 09:31:04 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xib2L-000000004Hr-3UVM;
	Tue, 29 Dec 2026 17:31:01 +0000
Date: Tue, 29 Dec 2026 18:30:46 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android-mainline-riscv64]
 include/linux/pinctrl/consumer.h:110:10: error: use of undeclared identifier
 'ENOTSUPP'
Message-ID: <20261229182504.6ZifuRPf-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Mehmet,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android-mainline-riscv64
head:   b005a88f9e27bddf428602c3d55996b7e80d04d6
commit: b44aec87658e5d1882503ad1208ebf0b052f0ac0 pinctrl: make the CONFIG_PINCTRL=n gpio config stubs return -ENOTSUPP
date:   3 months ago
config: arm-randconfig-2002-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229182504.6ZifuRPf-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229182504.6ZifuRPf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b44aec87658e ("pinctrl: make the CONFIG_PINCTRL=n gpio config stubs return -ENOTSUPP")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229182504.6ZifuRPf-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/gpu/drm/tilcdc/tilcdc_drv.c:9:
>> include/linux/pinctrl/consumer.h:110:10: error: use of undeclared identifier 'ENOTSUPP'
     110 |         return -ENOTSUPP;
         |                 ^~~~~~~~
   include/linux/pinctrl/consumer.h:117:10: error: use of undeclared identifier 'ENOTSUPP'
     117 |         return -ENOTSUPP;
         |                 ^~~~~~~~
   In file included from drivers/gpu/drm/tilcdc/tilcdc_drv.c:14:
   In file included from include/drm/drm_atomic_helper.h:31:
   In file included from include/drm/drm_crtc.h:32:
   In file included from include/drm/drm_modes.h:33:
   In file included from include/drm/drm_connector.h:32:
   In file included from include/drm/drm_util.h:35:
   In file included from include/linux/interrupt.h:11:
   In file included from include/linux/hardirq.h:11:
   In file included from arch/arm/include/asm/hardirq.h:10:
   In file included from include/asm-generic/hardirq.h:17:
   In file included from include/linux/irq.h:589:
   In file included from include/linux/irqdesc.h:5:
   In file included from include/linux/irq_work.h:6:
   In file included from include/linux/rcuwait.h:6:
   In file included from include/linux/sched/signal.h:6:
   include/linux/signal.h:98:11: warning: array index 3 is past the end of the array (that has type 'unsigned long[2]') [-Warray-bounds]
      98 |                 return (set->sig[3] | set->sig[2] |
         |                         ^        ~
   arch/arm/include/asm/signal.h:17:2: note: array 'sig' declared here
      17 |         unsigned long sig[_NSIG_WORDS];
         |         ^
   In file included from drivers/gpu/drm/tilcdc/tilcdc_drv.c:14:
   In file included from include/drm/drm_atomic_helper.h:31:
   In file included from include/drm/drm_crtc.h:32:
   In file included from include/drm/drm_modes.h:33:
   In file included from include/drm/drm_connector.h:32:
   In file included from include/drm/drm_util.h:35:
   In file included from include/linux/interrupt.h:11:
   In file included from include/linux/hardirq.h:11:
   In file included from arch/arm/include/asm/hardirq.h:10:
   In file included from include/asm-generic/hardirq.h:17:
   In file included from include/linux/irq.h:589:
   In file included from include/linux/irqdesc.h:5:
   In file included from include/linux/irq_work.h:6:
   In file included from include/linux/rcuwait.h:6:
   In file included from include/linux/sched/signal.h:6:
   include/linux/signal.h:98:25: warning: array index 2 is past the end of the array (that has type 'unsigned long[2]') [-Warray-bounds]
      98 |                 return (set->sig[3] | set->sig[2] |
         |                                       ^        ~
   arch/arm/include/asm/signal.h:17:2: note: array 'sig' declared here
      17 |         unsigned long sig[_NSIG_WORDS];
         |         ^
   In file included from drivers/gpu/drm/tilcdc/tilcdc_drv.c:14:
   In file included from include/drm/drm_atomic_helper.h:31:
   In file included from include/drm/drm_crtc.h:32:
   In file included from include/drm/drm_modes.h:33:
   In file included from include/drm/drm_connector.h:32:
   In file included from include/drm/drm_util.h:35:
   In file included from include/linux/interrupt.h:11:
   In file included from include/linux/hardirq.h:11:
   In file included from arch/arm/include/asm/hardirq.h:10:
   In file included from include/asm-generic/hardirq.h:17:
   In file included from include/linux/irq.h:589:
   In file included from include/linux/irqdesc.h:5:
   In file included from include/linux/irq_work.h:6:
   In file included from include/linux/rcuwait.h:6:
   In file included from include/linux/sched/signal.h:6:
   include/linux/signal.h:114:11: warning: array index 3 is past the end of the array (that has type 'const unsigned long[2]') [-Warray-bounds]
     114 |                 return  (set1->sig[3] == set2->sig[3]) &&
         |                          ^         ~
   arch/arm/include/asm/signal.h:17:2: note: array 'sig' declared here
      17 |         unsigned long sig[_NSIG_WORDS];
         |         ^
   In file included from drivers/gpu/drm/tilcdc/tilcdc_drv.c:14:
   In file included from include/drm/drm_atomic_helper.h:31:
   In file included from include/drm/drm_crtc.h:32:
   In file included from include/drm/drm_modes.h:33:
   In file included from include/drm/drm_connector.h:32:
   In file included from include/drm/drm_util.h:35:
   In file included from include/linux/interrupt.h:11:
   In file included from include/linux/hardirq.h:11:
   In file included from arch/arm/include/asm/hardirq.h:10:
   In file included from include/asm-generic/hardirq.h:17:
   In file included from include/linux/irq.h:589:
   In file included from include/linux/irqdesc.h:5:
   In file included from include/linux/irq_work.h:6:
   In file included from include/linux/rcuwait.h:6:
   In file included from include/linux/sched/signal.h:6:
   include/linux/signal.h:114:27: warning: array index 3 is past the end of the array (that has type 'const unsigned long[2]') [-Warray-bounds]
     114 |                 return  (set1->sig[3] == set2->sig[3]) &&
         |                                          ^         ~
   arch/arm/include/asm/signal.h:17:2: note: array 'sig' declared here
      17 |         unsigned long sig[_NSIG_WORDS];
         |         ^
   In file included from drivers/gpu/drm/tilcdc/tilcdc_drv.c:14:
   In file included from include/drm/drm_atomic_helper.h:31:
   In file included from include/drm/drm_crtc.h:32:
   In file included from include/drm/drm_modes.h:33:
   In file included from include/drm/drm_connector.h:32:
   In file included from include/drm/drm_util.h:35:
   In file included from include/linux/interrupt.h:11:
   In file included from include/linux/hardirq.h:11:
   In file included from arch/arm/include/asm/hardirq.h:10:
   In file included from include/asm-generic/hardirq.h:17:
   In file included from include/linux/irq.h:589:


vim +/ENOTSUPP +110 include/linux/pinctrl/consumer.h

   105	
   106	static inline int
   107	pinctrl_gpio_get_config(struct gpio_chip *gc, unsigned int offset,
   108				unsigned long *config)
   109	{
 > 110		return -ENOTSUPP;
   111	}
   112	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
