Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551122;
	b=a1dlZ6yoV1KrNBfyJnvONbd1YzHNguLQNl9jg0Q+kauSgJh3UCjM4ZGIEeZnqr4d5pL2
	 6LK/BJB3Njz0CA7tznSkTLBDN1/j6sA3WcHbjH7O5mXvAosbndFJbo8tm1nTIcuimPaKz
	 FHY8AjXuyGnPsa0vrPNJIJMHEM0ZlkryjIClGGj6K1bGlO1iVY9dQsCC1AYf6OFhkLNOt
	 RbA+fSf2Gi/4ee03fOXOYe4DxmgqdzWyZfcDKnvFJ+zG84arDBPO0bJbuAQnalc44TDTy
	 zLKn43xrGZxLxMC/cXM47nManRkr0hulhKS+ZzOnTTTbOY9FD21WXW7n4Yne08voYfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551122;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TdXj2JNB9BD3/qz7fKyQl/LkDwV+tTMDxEZWMBisXz4=;
	b=JKLYKOfBMHJlc/14CsH1RaUa7r6x1wFAdO2k8rhaungo4Y7McnO3WXpYMz78Ic5jfzUG
	 YoAvhc5IKJzBgLc39gB5sp91eR4uFnwG0oTLz/B9uhJeMwsq3YXDfMnDN6m4DyZ9IcCTu
	 FFcTuxI/sbnOI33pDmKFWqOlyCOeR+cl10EyO+gGSDflsNZil2Sgv6qkVrBZCQo7cU2Bt
	 itYS076zz9ev99V9/aDk/SF6vAGdUZvk736kMFg6SbrT0hnfBZEFslIt24KL139yYjs+z
	 j/1ylNtjGgn9hhwhCu7taZ64h05dB0Y6IO+sFCch/QBXRuUA6wPTNyyNmUMXe6cW/Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IAXxb+Xm;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D50606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 13:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D50606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IAXxb+Xm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798551122; x=1830087122;
  h=date:from:to:cc:subject:message-id;
  bh=L+AUHqnJgxhoBxo4VIq2WgJshL4PLnYTyBvtsDtTmTw=;
  b=IAXxb+Xmwno+TvZFYKgJX/s2n2V/ZQjurhyKUHHT2/htLU09xV2KfCiV
   lZjMmvb8Az6DpiVVAVSs7WCKQtOHkYjG2X0xSWQW+TId0qIDeM2qIEs94
   tdjWJAkD4FsXNobpH3Z3m+ZxXter516yTx5saqYcBIMuRUjwqv06SQ3Po
   RR9FTrrywsiXEP+w9q4bZ7WZZqvcfp0HIvg6DPZXZApnuj7Y62/Dgr8Zd
   pYQ13oB0KsbDLffSYDCPX5aXIVsDvh4L69WqzaG/uO2mOM7vGS5Fssa/Y
   eDZAh2RRadUw7OFvfQtcZ7bNMR1nluAxq7XcT2vqx9UNZmLsiDKuBWfbk
   Q==;
X-CSE-ConnectionGUID: fZGrzC29Tjucc6/1sp1dlg==
X-CSE-MsgGUID: +7bIr77eQSS5wuwwDOmWng==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="1155564"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="1155564"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 05:32:01 -0800
X-CSE-ConnectionGUID: P+vHvgWwRoSC/uexuP/ncg==
X-CSE-MsgGUID: pUqy5D3BQi6Dcs/CBoAagQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20615213"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 29 Dec 2026 05:31:59 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiXIz-000000004DX-1lNR;
	Tue, 29 Dec 2026 13:31:57 +0000
Date: Tue, 29 Dec 2026 14:31:13 +0100
From: kernel test robot <lkp@intel.com>
To: steven@liquorix.net
Cc: oe-kbuild-all@lists.linux.dev
Subject: [zen:7.4/prjc 681/745] Warning: kernel/sched/alt_core.c:107
 cannot understand function prototype: 'int sched_yield_type __read_mostly =
 1;'
Message-ID: <20261229142227.lmRDY5dq-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/zen-kernel/zen-kernel 7.4/prjc
head:   4ca340032d74bf11958c056b8f2785b8029acefb
commit: 43af57f0b72cbdb7c6b2f4bee4f2cb7b6b28b2d8 [681/745] sched/alt: [Sync] a5576ebce920 sched: Convert paravirt_steal to new static key APIs
config: i386-randconfig-2104-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229142227.lmRDY5dq-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229142227.lmRDY5dq-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229142227.lmRDY5dq-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: kernel/sched/alt_core.c:107 cannot understand function prototype: 'int sched_yield_type __read_mostly = 1;'
>> Warning: kernel/sched/alt_core.c:3572 function parameter 'prev' not described in 'prepare_task_switch'
>> Warning: kernel/sched/alt_core.c:3604 Excess function parameter 'rq' description in 'finish_task_switch'
>> Warning: kernel/sched/alt_core.c:3572 function parameter 'prev' not described in 'prepare_task_switch'
>> Warning: kernel/sched/alt_core.c:3604 Excess function parameter 'rq' description in 'finish_task_switch'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
