Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601446;
	b=RSnOT9YNh+O3h6mZw1R+p1uXWz1hkAbq+EHhxjbakqoS/vaFGbpE5YBxJWJg1vOq0tqD
	 hBWR3+I3fc4dItQq5xDiMim5T8Nu8b5/VGglzZBUuYvlSNumHwQ5LWMSeK31AYl73esFq
	 BGNCHU/NAgIkvauka3twl5PLaWI0iVDtQ43AOKwUPWUISqhd7eKFIVbyVeKChANG7nhXv
	 4RXqRBm2xzYzYrQip3AQ4dME4t967KXsl0KBD8GZhgVnTmt1xGvAot4pcvUWR2WelCwn+
	 8GbDJoZbPOMhoUzFsRTStiD5RbuWlh9zVAWgf2hLys9scDKLfWZJHJALPnRnRCNh+zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601446;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=e8bupz/rYNE+RnROG5pINvO63PfkO34dlnqYj3PtBKk=;
	b=l6mcKiF66AbSJHsnQBsI0wTBUDiQ8/mLkSws9Z9ITiogDJJSIttL8jmKPT/P4rwdFQJp
	 cp9oPkYlKqNhYIRynEeI/jG/rc31RFycwT2qI+wfFwOI6eCLB11dUsRXDuPkst497PxKa
	 Ybuch7S67BJ/WyqCGozg2QA2wJHpEeO0NhoGPtZLRCOq1yX4L9xovNpAjhnjq/aFYaZg9
	 Q8fv7byjno83fdre9AZ/lLoQSa9hEy/gjlTyY27AgeRhHAWeKa844ka+RGT0v8ysgnR/B
	 PumzaaI+lu7eVBpOTILtk6N4XVl6dqV9RhIgb3jpiVmQVB7jaRp+ZVdTxuI1nW4QouA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=URN4xjp3;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C4B606A326
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 23:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C4B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=URN4xjp3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796601446; x=1828137446;
  h=date:from:to:cc:subject:message-id;
  bh=e8bupz/rYNE+RnROG5pINvO63PfkO34dlnqYj3PtBKk=;
  b=URN4xjp3xmcEExbsN7XDbpjyes0w81Kn1m06EhP/BGKsWNt223KlbFHR
   5tDhR1pffu6hS+CLEYYpXP4j91oVaQH88uDInSyy6oFxfl0yT55H6kgJk
   kTF20PhLT+HFGdX6tNCWOM5ETyQX3M9mZLnUFBWpmW+7LSEeXAKYHZ8Rd
   nj13EiEzv6a4IyiZc9VURz3ApLSeCVljdz2oKMbe9QDZgq40b2dtepZ5a
   WRzh3wUNgL6nTYXDNBkbaw5qr2/ceeGAzq+MXuXFdcmejNiYFAF+4S8fN
   p+uuy8aspIeV2lN60zlBHx0txikC2J5J/dh9vgT90PXs5jV0Bf2guMYrx
   g==;
X-CSE-ConnectionGUID: x8ly0FjxSe+ZH+nnTDITqQ==
X-CSE-MsgGUID: M9AEaSWaTam9ma5Xq1gNow==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5607079"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5607079"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 15:57:25 -0800
X-CSE-ConnectionGUID: iQ7HKlKmQwWvBaeusfZfbw==
X-CSE-MsgGUID: mUkMSXtBR2yHGgkRDg9zcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14765814"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 06 Dec 2026 15:57:23 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaM6b-000000005H8-0zSE;
	Sun, 06 Dec 2026 23:57:21 +0000
Date: Mon, 07 Dec 2026 00:57:00 +0100
From: kernel test robot <lkp@intel.com>
To: David Woodhouse <dwmw@amazon.co.uk>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 x86@kernel.org, Thomas Gleixner <tglx@kernel.org>
Subject: [tip:timers/core 34/47] timekeeping.o:undefined reference to
 `__udivdi3'
Message-ID: <20261207004857.RXNm4tE5-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers/core
head:   fc9bb1facaa463c378537ce07feb6932ba08f6c2
commit: 740289e8596538a6b24ffca848bc4c997fa8bb71 [34/47] timekeeping: Reinstate proportional correction of ntp_error
config: microblaze-randconfig-2200-20261206 (https://download.01.org/0day-ci/archive/20261207/20261207004857.RXNm4tE5-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 15.3.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207004857.RXNm4tE5-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261207004857.RXNm4tE5-lkp@intel.com/

All errors (new ones prefixed by >>):

   microblaze-linux-ld: kernel/time/timekeeping.o: in function `accumulate_nsecs_to_secs.constprop.0':
>> timekeeping.o:(.text+0x48e4): undefined reference to `__udivdi3'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
