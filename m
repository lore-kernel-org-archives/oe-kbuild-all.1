Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917854;
	b=qVZH+9x5m2B/+15ox9wlXyoQzLfH4AngdA8Psxfsm+ZaZQTKUbBYpwyKY8Ql8hVn4BaL
	 85oF6iU4Cf9QJQkSpyQGcPkyWKN56fR+TR9AyIfCsX0RmnlbGLU0lyGrdJgdD2B62A9SX
	 ksooMiOeyIt35qdCv+aXrkbsclHaKImEUY7lQokASzSZGcnybhNMc4DY/V4PVpW+nf5nO
	 QEhgdC4tNrDIeOxX+KGvkt/8rHVaQ7j34sPeuEHXlOiUHbyZvc+MGM2rarSJy60fRhAnQ
	 Juk7OE1yMJ++6gdz4fhvrSEKfznp9EtLok+bmYRI2vie2Yd6JTLYMQia3n0h5WOpRvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917854;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=D+fiWYzBLUbVxLgelKT+LqGUFlWsPDjO2Gn4RHbKyos=;
	b=FJeTwhmrPqUC6PIxsFtEiXEcd7bVEGVR5LVHvv0HYAtEf0RZVGkGlbp6Dv7OE9imCi44
	 tCzy992/L92V3xr14gE7WYfk7o2jK8IKaHFYOgY0l/DYNMHWBds4qeKVDqd5cdE5IEQ+M
	 ycibjpY5TynfuirJgNKUK4Eq9ijcnIQPgNi5qRR0ML+0Ob/CwNe/FhWOCozTayM28mvhv
	 c1JS/3jGRek06j3qBPzLU7Z8YDjZOgnFjDogDQqTdcPZvnxBuye8QozLB4mckes1jTHcx
	 Xj8IElkzbqn9tGCLKeoAfCIC8bQBzv6rj2wEVkN8tMd4T14Rseios3n8/84mzmE6OUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Z/MKZlSD";
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72597606A31A
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 05:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72597606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z/MKZlSD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797917854; x=1829453854;
  h=date:from:to:cc:subject:message-id;
  bh=D+fiWYzBLUbVxLgelKT+LqGUFlWsPDjO2Gn4RHbKyos=;
  b=Z/MKZlSD2SDUY8KFWedQT4lK1P9T/1fT6Nclyfkxzy3URTllEIwmev4M
   ZowGoJmciKkAfynZbypq4AHczUQ3pz4O79fc44xvvjN2UNYBpyD/GfEgg
   vjQKOUB5qO9e2G495Q4PAFpWkDs2qjWeqEjWJjUq0U6y2evSoOcToW5MI
   c6FmAAmlEfVPiGOpJsnYwE/zIaWBs7DGL+Kft6+qzELyeKxKFkD0QhmxW
   LP8XI1Kk75e9qWKDtPaKYJK+3//3/pOQLmUSDi327ymiwksvqpL86z8iy
   NenHGldWvokBIC/PXXoXHA7imA0dH3WposeXHXhP96h0p2CzGVbQQGvNc
   A==;
X-CSE-ConnectionGUID: pqeNvI4WROmW1xKhvfqxzA==
X-CSE-MsgGUID: b91VjhdPTdmkbkp7CdwvMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6903604"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6903604"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:37:33 -0800
X-CSE-ConnectionGUID: M+KL9zyiQKOstxCLvyao8A==
X-CSE-MsgGUID: EjNTQnlgR7yuQRi1F/GinQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19260837"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 21 Dec 2026 21:37:32 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfsZ0-000000000fj-0Gdq;
	Tue, 22 Dec 2026 05:37:30 +0000
Date: Tue, 22 Dec 2026 06:37:25 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 1/1] kismet: WARNING: unmet
 direct dependencies detected for ASYNC_TX_ENABLE_CHANNEL_SWITCH when selected
 by GKI_HIDDEN_DMA_CONFIGS
Message-ID: <20261222063510.i381s63B-lkp@intel.com>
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
head:   83e61af78a91f6739c14cd2eb99dffe1daeead00
commit: 194fc9ea8a50fa11e9b03bf04449614fc79be59a [1/1] ANDROID: GKI: enable hidden configs for DMA
config: arm64-kismet-CONFIG_ASYNC_TX_ENABLE_CHANNEL_SWITCH-CONFIG_GKI_HIDDEN_DMA_CONFIGS-0-0 (https://download.01.org/0day-ci/archive/20261222/20261222063510.i381s63B-lkp@intel.com/config)
reproduce: (https://download.01.org/0day-ci/archive/20261222/20261222063510.i381s63B-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222063510.i381s63B-lkp@intel.com/

kismet warnings: (new ones prefixed by >>)
>> kismet: WARNING: unmet direct dependencies detected for ASYNC_TX_ENABLE_CHANNEL_SWITCH when selected by GKI_HIDDEN_DMA_CONFIGS
   WARNING: unmet direct dependencies detected for ASYNC_TX_ENABLE_CHANNEL_SWITCH
     Depends on [n]: DMADEVICES [=n]
     Selected by [y]:
     - GKI_HIDDEN_DMA_CONFIGS [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
