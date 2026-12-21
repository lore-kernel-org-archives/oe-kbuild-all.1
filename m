Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863207;
	b=Sr1yGKPVjS3PjDPSg3LQZ1Jc5QTZ6DnSBDTELNWQ7f1Vdzky01pgz9F5lgfA0/BqC+B9
	 OMch0NMjCKdUcqqgJ3SNqOD7XI7Rj58Rktjwk0TsJC/W7DP++LmJiiFDVrdgXyO5qjVpq
	 9lKQLr56d8Gmyjs++G/Iy24tjsFSG1h3OiOfwdZ9m+jvWG1q0Xrv6ajHEP//G/lPf+9bU
	 ixaOiMjynAyS4chXJbAqkkzeR6SXQBuT+Evi/b1ZfX9NFd1oI5HxXzuHJbkUEYx0t8oTN
	 1wtUTMQJa9NuNO5kuR5/eGX4qg5xVGUUGqVwoByW+yKciBfs74FwMlI/Xl/awtiXhvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863207;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=vlYI9LVqzEknIdl/2vIKXdQFw2PmA3EpVHjSeAZOShs=;
	b=Y8lxayX9xAYTKaHLnuvuDRQl0wz0MeldyJPmOZqwDr8zovkiT/QddY4L64JpaCs/NGov
	 jnflCAPTilX7eqrE5sLyVdc/veSrmOQ44TDwiElghj4v/gs6cwP/16n4+hGyAUqLAIG4S
	 k/Qy5RojO8J1M+0HhgOIFYb4rt2mmOTFDgOSbqVxB0daJ1YqcWEB4QLNrhyYreEZ9wCNO
	 1hSTuQctnnVfqH1HtPKkG5jnxrM3AIqKMenarcCezUnD9j9+iKwHpO9/khUCOAUFEgf5A
	 8IDelPpx20Kv1HpMRhF6wnR1JKS7H22iCL6D8VKD9kTvtNiNC7iZPI9sh3btNm9rIng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K++h5xZb;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCF1606A334
	for <oe-kbuild-all@lists.linux.dev>; Mon, 21 Dec 2026 14:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BCF1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K++h5xZb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797863206; x=1829399206;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=vlYI9LVqzEknIdl/2vIKXdQFw2PmA3EpVHjSeAZOShs=;
  b=K++h5xZb5PWuxq9URUYKwCV9AuCIeuFJQP1i3I5+pRv6w1dgYuutIPny
   VW6gR9JMG5k4TELqU1SNIcHVRoyd6tU9c6Kphfz44A1vd+RO+59uCbDDD
   0vulWzxTPeetDcdp0UguzmO1ib91LQgodKAiReMgVb2OhSMaGvyPOk1LP
   fSOs8ubXrHYVbAUTZpLlpPedWkVoe9hS9idcE6JEh1llMGddsoGxdwz7B
   qCU3nLd53GM03qrXjA+7ozO0k9FiBkJjYaQdr4Q102YOfRps1Mf1WTjWv
   lu/OfxdJpHHa7MS4Xq6pXtze+v4XnpifbgmqtijYSE2QhVyjWtZpH2pqN
   g==;
X-CSE-ConnectionGUID: g2+sPvIGRGSPa13QN/RKXA==
X-CSE-MsgGUID: o435xRNnT1SRMgHceG5grg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7085711"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7085711"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 06:26:45 -0800
X-CSE-ConnectionGUID: KoNnyli3ROClj6kS3wvqLQ==
X-CSE-MsgGUID: RCCR0QNaRY+tJCnQ8dMWtQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19478582"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 21 Dec 2026 06:26:43 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfeLZ-000000000Q5-2z2E;
	Mon, 21 Dec 2026 14:26:41 +0000
Date: Mon, 21 Dec 2026 15:26:29 +0100
From: kernel test robot <lkp@intel.com>
To: "Stefan =?utf-8?Q?D=C3=B6singer"?= <stefandoesinger@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [stefandoesinger-zx297520:dlink 57/127]
 drivers/rpmsg/zx29_smd.c:140:39: sparse: sparse: incorrect type in argument 2
 (different address spaces)
Message-ID: <20261221151801.dI0cB7ee-lkp@intel.com>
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
config: mips-randconfig-r2311-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221151801.dI0cB7ee-lkp@intel.com/config)
compiler: mips-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221151801.dI0cB7ee-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221151801.dI0cB7ee-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/rpmsg/zx29_smd.c:119:38: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *dst @@     got unsigned char [usertype] * @@
   drivers/rpmsg/zx29_smd.c:119:38: sparse:     expected void volatile [noderef] __iomem *dst
   drivers/rpmsg/zx29_smd.c:119:38: sparse:     got unsigned char [usertype] *
   drivers/rpmsg/zx29_smd.c:126:46: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *dst @@     got unsigned char [usertype] * @@
   drivers/rpmsg/zx29_smd.c:126:46: sparse:     expected void volatile [noderef] __iomem *dst
   drivers/rpmsg/zx29_smd.c:126:46: sparse:     got unsigned char [usertype] *
   drivers/rpmsg/zx29_smd.c:132:46: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *dst @@     got unsigned char [usertype] * @@
   drivers/rpmsg/zx29_smd.c:132:46: sparse:     expected void volatile [noderef] __iomem *dst
   drivers/rpmsg/zx29_smd.c:132:46: sparse:     got unsigned char [usertype] *
   drivers/rpmsg/zx29_smd.c:133:37: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *dst @@     got unsigned char [usertype] *data_s @@
   drivers/rpmsg/zx29_smd.c:133:37: sparse:     expected void volatile [noderef] __iomem *dst
   drivers/rpmsg/zx29_smd.c:133:37: sparse:     got unsigned char [usertype] *data_s
>> drivers/rpmsg/zx29_smd.c:140:39: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int * @@
   drivers/rpmsg/zx29_smd.c:140:39: sparse:     expected void volatile [noderef] __iomem *mem
   drivers/rpmsg/zx29_smd.c:140:39: sparse:     got unsigned int *

vim +140 drivers/rpmsg/zx29_smd.c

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
   119		memcpy_toio(zx29_smd->data_s + send->send_pos, &hdr, sizeof(hdr));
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
   133			memcpy_toio(zx29_smd->data_s, data + part1, part2);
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
