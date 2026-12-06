Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556478;
	b=Ri20Ln2lQR43pTGBTemgJpCAhXC2xu9eD4ag4w5Lga5pVdcTmRQz7AwXk3HUL87rED5s
	 nj7jirONElMVQmsajCkzMssRZw9buXftJ6Afb2bUf8pBDNi78lFGu8anrrm7HaNzln1Ka
	 MkQme9oPLpqWwji50gReYNmGsfc8GjlEAyeM0KFYboHhYnLXYc0n56Tm+iuBpWEHcUw1k
	 TCDSU1m1nDkQbrB/AjNjHC6AA9hAVeHictcG4o4gr37us1u/h+NtWhseU62xsd4B+3IpY
	 HzkHTc+MP4B0x9jsjec3SMX5qzlDaBip1epHMKGBLaKlhaXSunX8pjzTXUJTejtWQSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556478;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=GteHu42lZIpLqAykokex+A65VOzwzHu5SmyXJ1y5/W0=;
	b=VOchawEMCaeNdYrvpwr6apfVNhOD92NnpcxfaQNjEnPGPEvQS8Fsb+WMCeWPG8C0/WSt
	 jlZ0vzkzr+FLQrxNRFK0DdtwYY0i2II4rzoeO87j4PX16PJTSQhhxTV1hvze68s+bTdGh
	 hGYgJCrJpMhBZThSIW5NKl5MUzI+JTlF0ptdg8OiPj7lqJ9OYu1/TfNPM7VNykS5ef7vO
	 5Ag10FwcW3d5T1177/hLZ67KGP746g0qu5g3peDFjNhOh3lxhSlBgFYhp2MQh6BnVOSdt
	 7ammvgjHzwL1D0qTd0bd0LM7Y/nDmZxPqOY3Z7YRXzZd2DW5W6k5SBbsMnK97o/eGAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=njPkh4Yu;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE608606A6A2
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE608606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=njPkh4Yu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556477; x=1828092477;
  h=date:from:to:cc:subject:message-id;
  bh=GteHu42lZIpLqAykokex+A65VOzwzHu5SmyXJ1y5/W0=;
  b=njPkh4Yu46M1gnOuExo23XiIrGAKfV8Ya0yU7D6M5Lo5kfsYGotyY3Zn
   TS/G9jt3BvQCPVLM8dM8a0PemIHNZTCicOB8uLyoFZdz3XGYoNvumiiBZ
   bGDGwM9ez+j6YiYMJReqaGTL3ouz+L2BuI663KOszkp82gRS+wv+GT0+A
   eXE5W2BGY+y1p3ApeBTKH3AppxhSJFfQzkOrIEO8vMeq3GLBh6QO3l3oG
   UOSwqBlQRKFrQ1rwIfEwjp9pCEzqVYEz6ZRykYEPuwl0HEq8lupSdUnNX
   qZuxUsMXKNlbi4yNfSPaPrgXZH/zDLodBjEHcVdQA6YKwoBtiOQuuld65
   Q==;
X-CSE-ConnectionGUID: rebmYgI4RVqyBbHyx0pxAA==
X-CSE-MsgGUID: yDlZ+DKiRZOzcFkD+B2dXw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498640"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498640"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:54 -0800
X-CSE-ConnectionGUID: 9IN+0PUcQvaZyF4Cj884sw==
X-CSE-MsgGUID: 6pTN9fUeRTin0tF48iS0AQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804006"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:27:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPH-000000004u7-1Zuv;
	Sun, 06 Dec 2026 11:27:51 +0000
Date: Sun, 06 Dec 2026 12:27:47 +0100
From: kernel test robot <lkp@intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Philipp Zabel <p.zabel@pengutronix.de>
Subject: drivers/reset/core.c:870:25: sparse: sparse: incorrect type
 in initializer (different base types)
Message-ID: <20261204142756.NAoLhgsY-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 78ebbff6d1a05ffc2062d90231b4720618a57147 reset: handle removing supplier before consumers
date:   9 months ago
config: sparc-randconfig-r2300-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204142756.NAoLhgsY-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 14.4.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204142756.NAoLhgsY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 78ebbff6d1a0 ("reset: handle removing supplier before consumers")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204142756.NAoLhgsY-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/reset/core.c:870:25: sparse: sparse: incorrect type in initializer (different base types) @@     expected void *__tmp @@     got struct reset_controller_dev * @@
   drivers/reset/core.c:870:25: sparse:     expected void *__tmp
   drivers/reset/core.c:870:25: sparse:     got struct reset_controller_dev *

vim +870 drivers/reset/core.c

   860	
   861	static void __reset_control_release(struct kref *kref)
   862	{
   863		struct reset_control *rstc = container_of(kref, struct reset_control,
   864							  refcnt);
   865		struct reset_controller_dev *rcdev;
   866	
   867		lockdep_assert_held(&reset_list_mutex);
   868	
   869		scoped_guard(srcu, &rstc->srcu) {
 > 870			rcdev = rcu_replace_pointer(rstc->rcdev, NULL, true);
   871			if (rcdev)
   872				reset_controller_remove(rcdev, rstc);
   873		}
   874	
   875		synchronize_srcu(&rstc->srcu);
   876		cleanup_srcu_struct(&rstc->srcu);
   877		kfree(rstc);
   878	}
   879	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
