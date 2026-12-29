Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556104;
	b=D59NMa8BB9lt5dTXWaxF8vA473pBIxkPopg2nAfs8Ikyjd85p33m5YHdwHBjYUiPuRoO
	 vm+ddvltyZp1Y9zP5+tz/kVI2CmtRwMUzHPQ15R0XWSUr6BecVUAhUaCX0r2lymEXo4VZ
	 lMOuCLpR5NF5YAYS5pMLUwkqE6yuLzperHuNCRdvLHdu4vCNQJg6h+ggYYz1qX9CJKb7Z
	 A/bx4b2wmmsgerWIDC9B1Y8MGU3ujltZxu6qRCmapbWZarAUNxeyrjE8gY5yPqFECOGIx
	 /zcCSFYlndePNsWqMWKCopQ8KcC494HIX93/3dICLGNxl5rIbyT1h8VDHAOtB1HjlcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556104;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=V4FfKxWxXqDC/cseIctZr+sc4mucRB2WYwPnttC7bqk=;
	b=5aoFxp0+0/+xpoI7cIRWey92CVLZZ+ocKdTQcbpRLrLGvagTRZxrL//NE2cfCKMWKtJV
	 eRCIbw3uCfzSTxmuueMLfFKyqzVEYB6S+yWgzrb7joEyXSVXjt0mnUmiOcdC8UYcMq780
	 XzvgNgggMQMAgyc1pjcU3zUXAMfc3rBCMFztIiZvU0Xgw4tlkneFJD7JBk+pwT5G6KMfL
	 kUDzuTlehMJrbppCEtsYnn1HBqK24Cg8faoTqMefgTZRUX8a/TE5tO9JnAuo64QvsxiWn
	 7PdFrzPVFssrAORXVbfT7xkJvKm3pyGqk0SViMCZWMODJwkTRG5xD2FsgIvIHktjZkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="kLV/qQNy";
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DAF606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 14:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24DAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kLV/qQNy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798556103; x=1830092103;
  h=date:from:to:cc:subject:message-id;
  bh=V4FfKxWxXqDC/cseIctZr+sc4mucRB2WYwPnttC7bqk=;
  b=kLV/qQNy9615SwF/J5r47z2dft9OsDM+zeGkjkju9hzurPN06Yl69csp
   7uy1h8BWa+dUfaYqBapOsyQwfwfuraJ+zLvH2uWZjoeC+M0UeZnDPtro/
   kvUSYnIc74ti2DQrAKf6XFEH+nNQNJsjRcg17yLpkRnCElt48n9qCH2pC
   Krhg+zZFsGwBT5KbmPcWr1Kc2zp9v12UlwzdZUK4XV7zldSYAvJrwwvrn
   73u8xiAhfc5Nx1Pl3dFmzpD3XOeKWRPl7pkeMswor96AInK9Ctb4xXXnH
   DyEcr6MNW6ernLwJO5xoi5S+paVg7vzapUW/+cPBS1QY3R/DOOjJwOGxs
   Q==;
X-CSE-ConnectionGUID: 9fPe9KD3Tfa6+Wwav0x8vw==
X-CSE-MsgGUID: CF6hACp2SW2rRNzdE9rxBg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7526411"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7526411"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 06:55:02 -0800
X-CSE-ConnectionGUID: yRhF6ES3ROmsHrs9wZZ34g==
X-CSE-MsgGUID: oUeGGO6OShW4CKs/RcCb+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="21001139"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 29 Dec 2026 06:55:01 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiYbK-000000004FB-3ZwY;
	Tue, 29 Dec 2026 14:54:58 +0000
Date: Tue, 29 Dec 2026 15:54:14 +0100
From: kernel test robot <lkp@intel.com>
To: steven@liquorix.net
Cc: oe-kbuild-all@lists.linux.dev
Subject: [zen:7.4/prjc 686/745] kernel/sched/alt_sched.h:334:25:
 sparse: sparse: incompatible types in comparison expression (different
 address spaces):
Message-ID: <20261229155056.o0XoXAct-lkp@intel.com>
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
commit: ea59bff28507de62c0fd3696969609791a9e1baa [686/745] sched/alt: [Sync] be8be8acb268 sched_ext: Block proxy donors before taking control
config: i386-randconfig-2302-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229155056.o0XoXAct-lkp@intel.com/config)
compiler: gcc-12 (Debian 12.4.0-5) 12.4.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229155056.o0XoXAct-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229155056.o0XoXAct-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   kernel/sched/build_policy.c: note: in included file (through kernel/sched/sched.h):
>> kernel/sched/alt_sched.h:334:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_sched.h:334:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_sched.h:334:25: sparse:    struct task_struct *

vim +334 kernel/sched/alt_sched.h

0caf777acd1c117 Alfred Chen 2019-08-19  331  
12258b966632bb5 Alfred Chen 2026-01-19  332  static inline bool idle_rq(struct rq *rq)
12258b966632bb5 Alfred Chen 2026-01-19  333  {
12258b966632bb5 Alfred Chen 2026-01-19 @334  	return rq->curr == rq->idle && !rq->nr_running && !rq->ttwu_pending;
12258b966632bb5 Alfred Chen 2026-01-19  335  }
12258b966632bb5 Alfred Chen 2026-01-19  336  

:::::: The code at line 334 was first introduced by commit
:::::: 12258b966632bb53ce1c67737cfaa2e8d0cd86b1 sched/alt: [Sync] 1e0a2ba7afb1 sched: Provide idle_rq() helper

:::::: TO: Alfred Chen <cchalpha@gmail.com>
:::::: CC: Alfred Chen <cchalpha@gmail.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
