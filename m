Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854618;
	b=amjRnJn8SWmtUIYtcwW51K99l8AG596/ZDcc1lY9FDRYkdBCreP4x6msJlqrHm+LuzPX
	 wV7SobMFwFb21KlQLCgpbZDk1wsgI4x/iFiwh/jUCTr4aLB3vd80fgdiUEqfR72m+SNIH
	 NnhK+IvFVNk3MvqMwgvJCwj3cB24QnyFduymlHwNavA29dUujjhdjdlaoiR6Iz6RECGSq
	 Qxm8afbZIy4AzC8l5q2GrSCJo0ip59irw40T+wOo+xy96tKUNZR4VolGmK2miAjs5AKqK
	 qEoToZCSYKgJAHVSR6oJSElGLFl1hdpMvjib7hlqJV3GgI+HrSLP4dncjQbrxgp+g/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854618;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=RItPgv75L+GKcY6I2WX7aG68Kf4/OrvC/Z/VmvQ6dqQ=;
	b=4xBrncIWWsASenu8omjI+WYGlEWqSM15VlviQ0EvEGxY0Ns3BSEF+8i18CZrKl1fORk+
	 jpKb18C1YK3QZGRgnjrs+TyCNjjEWQav/z0B1eAzS5eex+uwmbuwq+6t5f8jgt9bkJQVi
	 eKKWcBLCH78OOw5b6sHY+V3tBtM45u+vKhmX0mMD0b8JgkLmFsGzYAUmRBnjyZgWSzMH+
	 Lawx6qPgvgTH+OcFMVY4fKUjYdLaehP7jQ7sDrhy+VnGWtD7dnOAFsfznxGBibEDKwodj
	 u6YT1sdVgLPNXhSWQvDOlfq9ax8tZV80uC6QMNw1zyUchMssjEFZG/mFhD/MJoeHmsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HlglFE2M;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F21606A31A
	for <oe-kbuild-all@lists.linux.dev>; Mon, 21 Dec 2026 12:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F21606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HlglFE2M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797854619; x=1829390619;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=RItPgv75L+GKcY6I2WX7aG68Kf4/OrvC/Z/VmvQ6dqQ=;
  b=HlglFE2MzMeFjXBOsnsXJXXxL/YjgLoGqmzhMcyP16rOUORWbikfr8X7
   /yWwjEre0cLp9X2jUOCVcC83p4EygveUz0ntJPdATM8OOkRDaRmZv4f2k
   NhGXoOmICB3JJg7FwfQnkoton9lUJ4DMZI4iPXYb0FuN7nOF5IP8/Pmh8
   eM27fdmKPxvUtWz+/V57J2fN1PRgxhYpWk6KijYV63yseH/lnqnhkaXsq
   NDM7fivxbiLTv4AegdCC3dlShpB7nF+R/ABNL+sP/ArcHmO44kqHiRxqG
   ofuZSJUNj8A9xERZEPABCziQrl/XMzdRr1DxcSwVhzvJFGeuwNUd5dTy6
   g==;
X-CSE-ConnectionGUID: oTCcr0GXRXKkqFshRQzNLA==
X-CSE-MsgGUID: I4TmTOOARRG2yOUpecMKOw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="7003045"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7003045"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 04:03:38 -0800
X-CSE-ConnectionGUID: NEjChG5zRoW82X8sWgOITw==
X-CSE-MsgGUID: VQGEhQNETdutrawr2lSPrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18620124"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 21 Dec 2026 04:03:36 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfc73-000000000OZ-3L6i;
	Mon, 21 Dec 2026 12:03:33 +0000
Date: Mon, 21 Dec 2026 13:02:51 +0100
From: kernel test robot <lkp@intel.com>
To: "Stefan =?utf-8?Q?D=C3=B6singer"?= <stefandoesinger@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [stefandoesinger-zx297520:dlink 57/127]
 drivers/rpmsg/zx29_smd.c:119:38: sparse: sparse: incorrect type in argument 1
 (different address spaces)
Message-ID: <20261221125856.bKctgRua-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii

tree:   https://gitlab.com/stefandoesinger/zx297520-kernel dlink
head:   faf8fd9f8f904a2c3a4093248dcd41a78b37809b
commit: e0b9d5c60c65b3f549d85c29ba11bb9e02ace39e [57/127] Even more working rpmsg
config: arc-randconfig-r2310-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221125856.bKctgRua-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221125856.bKctgRua-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221125856.bKctgRua-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/rpmsg/zx29_smd.c:119:38: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *dst @@     got unsigned char [usertype] * @@
   drivers/rpmsg/zx29_smd.c:119:38: sparse:     expected void volatile [noderef] __iomem *dst
   drivers/rpmsg/zx29_smd.c:119:38: sparse:     got unsigned char [usertype] *
   drivers/rpmsg/zx29_smd.c:126:46: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *dst @@     got unsigned char [usertype] * @@
   drivers/rpmsg/zx29_smd.c:126:46: sparse:     expected void volatile [noderef] __iomem *dst
   drivers/rpmsg/zx29_smd.c:126:46: sparse:     got unsigned char [usertype] *
   drivers/rpmsg/zx29_smd.c:132:46: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *dst @@     got unsigned char [usertype] * @@
   drivers/rpmsg/zx29_smd.c:132:46: sparse:     expected void volatile [noderef] __iomem *dst
   drivers/rpmsg/zx29_smd.c:132:46: sparse:     got unsigned char [usertype] *
>> drivers/rpmsg/zx29_smd.c:133:37: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *dst @@     got unsigned char [usertype] *data_s @@
   drivers/rpmsg/zx29_smd.c:133:37: sparse:     expected void volatile [noderef] __iomem *dst
   drivers/rpmsg/zx29_smd.c:133:37: sparse:     got unsigned char [usertype] *data_s
>> drivers/rpmsg/zx29_smd.c:140:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/rpmsg/zx29_smd.c:140:9: sparse:     expected void volatile [noderef] __iomem *addr
   drivers/rpmsg/zx29_smd.c:140:9: sparse:     got unsigned int *

vim +119 drivers/rpmsg/zx29_smd.c

    94	
    95	static int zx29_smd_send(struct rpmsg_endpoint *ept, const void *data, int len)
    96	{
    97		struct zx29_smd *zx29_smd = to_zx29_rpmsg_device(ept->rpdev);
    98		struct zx29_channel_hdr *send = zx29_smd->send;
    99		struct msg_hdr hdr;
   100		u32 new_send_pos, part1, part2;
   101		dev_info(&zx29_smd->pdev->dev, "zx29_smd_send\n");
   102	
   103		if (len + sizeof(hdr) >= send->size) {
   104			dev_info(&zx29_smd->pdev->dev, "too big\n");
   105			return -EINVAL;
   106		}
   107		if (send->recv_pos >= send->size) {
   108			dev_err(&zx29_smd->pdev->dev, "recv pos out of range\n");
   109			return -ENODEV;
   110		}
   111		if (len != ZX29_MSG_ALIGN(len)) {
   112			/* The remote is going to reject it and stop. */
   113			dev_err(&zx29_smd->pdev->dev, "Len %x is not aligned\n", len);
   114			return -EINVAL;
   115		}
   116	
   117		hdr.magic = ZX29_MSG_MAGIC;
   118		hdr.len = len;
 > 119		memcpy_toio(zx29_smd->data_s + send->send_pos, &hdr, sizeof(hdr));
   120	
   121		new_send_pos = send->send_pos + sizeof(hdr);
   122		if (new_send_pos == send->size)
   123			new_send_pos = 0;
   124	
   125		if (new_send_pos + ZX29_MSG_ALIGN(len) <= send->size) {
 > 126			memcpy_toio(zx29_smd->data_s + new_send_pos, data, len);
   127			new_send_pos = new_send_pos + ZX29_MSG_ALIGN(len);
   128		} else {
   129			part1 = send->size - new_send_pos;
   130			part2 = len - part1;
   131		
   132			memcpy_toio(zx29_smd->data_s + new_send_pos, data, part1);
 > 133			memcpy_toio(zx29_smd->data_s, data + part1, part2);
   134			new_send_pos = ZX29_MSG_ALIGN(part2);
   135		}
   136	
   137		if (new_send_pos == send->size)
   138			new_send_pos = 0;
   139	
 > 140		writel_relaxed(new_send_pos, &send->send_pos);
   141		wmb();
   142	
   143		dev_info(&zx29_smd->pdev->dev, "mbox_send_message call new send pos %u\n", new_send_pos);
   144		mbox_send_message(zx29_smd->mbox_chan, NULL);
   145	
   146		return 0;
   147	}
   148	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
