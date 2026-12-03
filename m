Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299698;
	b=Idb3gs7U+4sK9XHUG3UzIkyCHjKOgan9t0jTAna5f1osGiLD3mHRxucJKls+BtpFFO//
	 uoYOHCVwqMx2jhdXrB3AlChJ27PGiKEOn1Xw1g3Hdvy+UhMaVXF9GWbaex51vQ7XJgIRE
	 LHEC+OQYHGfodKrhJ5VWhVFCVel/a3D1ijRKYwoVy4Ugl676X3J9njBlLmDcyGrlFTKEt
	 Rix0syWeX+yp4v0LkJ2/8LbVpZ7wPvvn+V+BvuhZOaeEu5upWAsgysX21YHBOPrV2hmAK
	 pQpQw6OOzguYlDv37SkLABgidDaCR9Ow+du0MZclkMswIIFs/0EmKImDm1ttHCYSYpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299698;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=WxO6s1379SpktJIF9c1gWwMEBID/is6dKK9IdW8BAVk=;
	b=CxWD6B1k1pmfYj4jXN+MNdXsuv8mLHZYpi5/vhulRmqyRUi9PRhK27HRdLCray7fthnS
	 xUZJnt5ZGk/PTNOnEPgvUTK2nupHQQvcx1tpOc2on1bnb8pA42wW6ZcuZ21EASupiPx+c
	 do9nXnWYfbRs5bPDx6gwRdgGPTD4zvo1Oo9T9hr+D6MIp2LI7O2ItAQN8M8DJMlHFw1TU
	 jdSs5G0vTcF/KSwZNJXp4fOtBC39w6AXKYffSgLKclO1IeQgZwM7Xe05JhhSfZV6Jtyf+
	 ApUeFIm77ukYSH46Erhlmy+w9dkgJaBLq7/3NsFu/O1AOj8Ljy/oPC+n35F8888TObg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hO8cq59o;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCDC606A33E
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 12:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BCDC606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hO8cq59o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796299698; x=1827835698;
  h=date:from:to:cc:subject:message-id;
  bh=2tDIPzCK0srCQFd3M236ziDJYl4JoD6ZD7gXRn/BwRI=;
  b=hO8cq59oeFx7v0mXgJC+LFcxL1GzzBOZv7A8zN1y5YVbgQyyGhujmWPK
   aDinGVuEPQ2IReAU6pGeBrI2b/2fFv9ZE30WB698LDyBFUEG4ayPiIhqp
   p2+zieNC2Z50lMWLxeVnE+DoWey5dORfAXJYOeDSL0ctl55uCUSUjaz8p
   FkLmYcZTa2AUMgqC27VkRjMa+nnC9qoEn+n1JKWJqYnFkgNIg/LaX9Jht
   Uvqt09v1XXI71FpD1ZvN4+3FoX5eT716kG6lDIVdpArKMCB4VQruzTn4+
   wNvlocwjQ+HynHrt7/Oj6z+TWUqIvopX9aFDqpkP87muVIqe9J3St8+sJ
   Q==;
X-CSE-ConnectionGUID: zqbZgmJgRhOMY9YPdR+jsg==
X-CSE-MsgGUID: cPX4AV/pR32aX8ZuyzmQoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="10994"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="10994"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:08:02 -0800
X-CSE-ConnectionGUID: 07/jRtABSo6VGUvrQZMDhQ==
X-CSE-MsgGUID: /hnfaIquQyikSG6oZqj7wQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14065618"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 03 Dec 2026 04:08:01 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ5bT-000000003jC-15KO;
	Thu, 03 Dec 2026 12:07:59 +0000
Date: Thu, 03 Dec 2026 13:07:10 +0100
From: kernel test robot <lkp@intel.com>
To: Lachlan Michael <lachlan.michael@sony.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Jai Luthra <jai.luthra@ideasonboard.com>
Subject: [linux-next:master 5015/14229]
 drivers/media/i2c/imx908.c:1142:9: sparse: sparse: Initializer entry defined
 twice
Message-ID: <20261203130615.auFEmXkI-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   799dd936553182df5770dde7f38d94c8337df75a
commit: 4c636c9355ad5514bd9fa7808b38d5f4e4756901 [5015/14229] media: i2c: Add Sony IMX908 image sensor driver
config: hexagon-randconfig-r2309-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203130615.auFEmXkI-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203130615.auFEmXkI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203130615.auFEmXkI-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/media/i2c/imx908.c:1142:9: sparse: sparse: Initializer entry defined twice
   drivers/media/i2c/imx908.c:1143:9: sparse:   also defined here

vim +1142 drivers/media/i2c/imx908.c

  1140	
  1141	static const struct of_device_id imx908_of_ids[] = {
> 1142		{ .compatible = "sony,imx908" },
  1143		{ /* sentinel */ }
  1144	};
  1145	MODULE_DEVICE_TABLE(of, imx908_of_ids);
  1146	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
