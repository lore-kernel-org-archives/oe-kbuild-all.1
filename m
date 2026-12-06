Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556535;
	b=qlNlSw1LERslX6veE5Md0Ezla4pJ9BaaqGQqKABqisOy5XVXtU7fXCgRQG9oRuRmII2l
	 6uKjoP9lxhNWZOLm3BGjpsdlESJ0VElOdX/Cszxecbkx0eqA+C/f63JHnbqvHsivJq9MD
	 PwDHle6I5tz9NlLqxWAC1EYT7u7f/zt03W6A6QTWmnOEc6KdyP3AMLW3cCQ1S1zeI4YAa
	 Qx8O2ELmBjqr9obAG5V2aWQCCzfgneHfhpoMrVpa9v576NJ0RHCyelTL1WfBXKaCMyu3m
	 h5pIUA8zSB8DfgOvCvrKvb9/V+EDf7NP1kJvvEDL0UPNZFzmvkfCQBBcd7nd7e6vtAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556535;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=892gNh34BOSpJy38mNSu36YmRKf9jLODdFRRp0YQgoo=;
	b=NcN/ci9qsXKFWudJcKR4xAFi0y+iItSw/EGkruiJ8aIqUjjuVf+NwpGIX2+rImhnB/O4
	 +lnrVxVLM/QbiXBdGdr32WwnG3SixbxhPhxopP/7/YgIBLCa31vBfC073Hl8RWpovmWz4
	 FOCgKfayRhfj8yFCuv+f96fsCqa5IbTIvWoPue6Fpymclw7LdtnS08epA+hRuctJxQ+NX
	 OfQMgXk1CesNK2bHct6hgRVVKQf6vl+MOR7UL7GirHuNBFrOjlFsDyVGjghHOWtOQBNuy
	 OaQb7k36wq+6qDo/aZturtSJV+tv7R5rl8cOojkYyCw53UHQnq2KygAJzV2E7MEc+iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ht1uXl/Q";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E940606A32F
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E940606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ht1uXl/Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556535; x=1828092535;
  h=date:from:to:cc:subject:message-id;
  bh=892gNh34BOSpJy38mNSu36YmRKf9jLODdFRRp0YQgoo=;
  b=ht1uXl/QxYYQ9kJZfJ9GNM4JTfm7iir+alFTUpjqBVioYkCt/f2v52OU
   bl0Jkb4ZIT989d+fazXqpNpBeDtskx7o1UVPlj0s+E54fF9Qgje8YlUuX
   oSGFWU29SJPzNq2aBaAqWd0MNh6H5UW5zWmdIjYrMHcyPf6dIM4YorWB3
   qDOAQuFzNp1Sp3pQp6uRP1guQphYshaUf+2VYU99n202/fqc5YwfyLaq+
   h2upLkqmREUuCkwa+5TFyceHMObR7cdh8ftR6LdZbLbNPERPqHVKOwInD
   PcFzNWlqnCX+ay5kRuBJ968KH8MLsDPvPz7xPMQfmnwm9n/QsqTfMvTh0
   w==;
X-CSE-ConnectionGUID: Xp5xRSjhQ8Oao4I7U7nS0g==
X-CSE-MsgGUID: FuJDxzQ4TbeQBSiAzMECNA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393271"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393271"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:55 -0800
X-CSE-ConnectionGUID: EEu9rDWcTgeG5/180P9VFA==
X-CSE-MsgGUID: RtS4+EgHQLqEPqjMQxDmEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930760"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQF-000000004uw-2kTr;
	Sun, 06 Dec 2026 11:28:51 +0000
Date: Sun, 06 Dec 2026 12:28:39 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android-mainline-riscv64 0/2]
 fs/nfsd/nfs4xdr.c:4200:18: sparse: sparse: incorrect type in assignment
 (different base types)
Message-ID: <20261205085416.WP1KfOpR-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android-mainline-riscv64
head:   923ee89e901fac699edd7eaf9a9ac550bf9ce607
commit: cb7444b27c850bfcbda537ff0581ecca68c14b2a [0/2] nfsd: add notification handlers for dir events
config: x86_64-randconfig-2300-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205085416.WP1KfOpR-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205085416.WP1KfOpR-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: cb7444b27c85 ("nfsd: add notification handlers for dir events")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205085416.WP1KfOpR-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> fs/nfsd/nfs4xdr.c:4200:18: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] *attrmask @@     got restricted __be32 [usertype] * @@
   fs/nfsd/nfs4xdr.c:4200:18: sparse:     expected unsigned int [usertype] *attrmask
   fs/nfsd/nfs4xdr.c:4200:18: sparse:     got restricted __be32 [usertype] *
   fs/nfsd/nfs4xdr.c:4376:48: sparse: sparse: Initializer entry defined twice
   fs/nfsd/nfs4xdr.c:4376:48: sparse:   also defined here

vim +4200 fs/nfsd/nfs4xdr.c

  4191	
  4192	static bool
  4193	nfsd4_setup_notify_entry4(struct notify_entry4 *ne, struct xdr_stream *xdr,
  4194				  struct dentry *dentry, struct nfs4_delegation *dp,
  4195				  struct nfsd_file *nf, char *name, u32 namelen)
  4196	{
  4197		uint32_t *attrmask;
  4198	
  4199		/* Reserve space for attrmask */
> 4200		attrmask = xdr_reserve_space(xdr, 3 * sizeof(uint32_t));
  4201		if (!attrmask)
  4202			return false;
  4203	
  4204		ne->ne_file.data = name;
  4205		ne->ne_file.len = namelen;
  4206		ne->ne_attrs.attrmask.element = attrmask;
  4207	
  4208		attrmask[0] = 0;
  4209		attrmask[1] = 0;
  4210		attrmask[2] = 0;
  4211		ne->ne_attrs.attr_vals.data = NULL;
  4212		ne->ne_attrs.attr_vals.len = 0;
  4213		ne->ne_attrs.attrmask.count = 1;
  4214		return true;
  4215	}
  4216	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
