Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158019;
	b=Zgd1Oke3a2wVFdvNJcXLoCYKgLuK6XM6Ts7Xg+VV6nKg3bWMu0qq7Ua+YU6Rbz6Ii0EW
	 u27lImgQqm3OM5raqo0Ht6U6CfDAdxBi3Yz1j1p/vCN7G0ChiUXhAJWGhiVtl3usH2xjc
	 sSras7Ttll0F1QX6mmVvmzH9tnoByTYhqA65RxoDi3uUxgtR4Z9b/4BnJKAzjUP+Knrvs
	 3SAjLNB22AyAWWXetTsRpH0jdKPiYt9iNIyqlNlrUw8OcfgcBJsiHrDx1cOoxbSFCadYK
	 trqSKJlV0LrDSwEaausZXTG15nipZSbllsA3VcsJ1FsT8E2Tjov3LBxTcPdmDdh/pEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158019;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=41AvOSX2AU4KLFLhlgMNkPyfqv8c+s6yDA0wlJilMHg=;
	b=dH9Zb/cNpKQE0Mfwz/5VpG+wjj73cyHTrsMg/zp1NjjhxYQOwwvVHJbdq0ho1cGrWg/O
	 C4DY4keUq+gjxl1JKl4o8ElqqnMPFJHYm2iUcYGX9PYQvOwc38Nm6+eerJ9FCQKH+U0qj
	 hJFkPgxt1Llc11Tq0CUemq0jePltIIj+a0qIBIJQhWj3s4M03I5diKinwuAQ0a6ucgBqI
	 bbTbgFg870PYtXYRj59hJ/S42Mb5/tj6o3uv0vunGJS8wPugAWjRF2iTvW2cxPv5yzMlq
	 5hWI1uko2cJ4xNX1iJbBakNp9keT/8auhEBeZwfwScXsHcaL5jq8MUjpKEW5fOAVufg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ABt21eOz;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A29606A31A
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 00:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99A29606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ABt21eOz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798158019; x=1829694019;
  h=date:from:to:cc:subject:message-id;
  bh=41AvOSX2AU4KLFLhlgMNkPyfqv8c+s6yDA0wlJilMHg=;
  b=ABt21eOz1Adtw/qNXjsRhFTNuvl5Ee0bZ4JTqWngGxgrwUHg7or/K4s7
   tXNXklnXe3v4x9K8Re8ElBq3tfmhJicxJGxoS9jVNB0xLqbQXCxO7sh/U
   7Unw1X1tqx/5pH/dmjzfvL4DEoI3BxUf8xS5mwnYB/1ShMtVAqpdgs0uK
   DjtBIX6loTRq5xk8wFAixuhalS1/9xXyVB2NDWtx9ReRS0/B53Isfv7ig
   zGDObknX0ajXy5zoyhLNJ7E22Xbc6Wr5Cjop9TmZG27VNKfg/WW90WdFr
   e+wvfaj2T06c3Mb+ZxXdI3ZY8eyxd4rY5QAmj2thrusXd96sx0wyakzBY
   g==;
X-CSE-ConnectionGUID: h6voiJZwSgWnUdkuqxvZ9w==
X-CSE-MsgGUID: Q7BF/IEIRsuo95or9s+rLA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7197693"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7197693"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 16:20:18 -0800
X-CSE-ConnectionGUID: YwJwQyT2Sou3Jo/codyxEg==
X-CSE-MsgGUID: gB2q2o76TVOxllOYOMhC1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19722461"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 24 Dec 2026 16:20:17 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgt2d-00000000251-0018;
	Fri, 25 Dec 2026 00:20:15 +0000
Date: Fri, 25 Dec 2026 01:19:34 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12 1/1] fs/btrfs/bio.c:518:42:
 sparse: sparse: incorrect type in return expression (different base types)
Message-ID: <20261225011600.TLXwXV5I-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android16-6.12
head:   e7bfa0cef142bfc8d0d7da32134301e3d6f80098
commit: 856d280d48e6ee805961fc451bf761f85b8d8157 [1/1] btrfs: change return type of btrfs_bio_csum() to int
config: arm64-randconfig-r2309-20261223 (https://download.01.org/0day-ci/archive/20261225/20261225011600.TLXwXV5I-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225011600.TLXwXV5I-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225011600.TLXwXV5I-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   fs/btrfs/bio.c:135:17: sparse: sparse: cast from restricted blk_status_t
   fs/btrfs/bio.c:135:17: sparse: sparse: cast to restricted blk_status_t
>> fs/btrfs/bio.c:518:42: sparse: sparse: incorrect type in return expression (different base types) @@     expected int @@     got restricted blk_status_t @@
   fs/btrfs/bio.c:518:42: sparse:     expected int
   fs/btrfs/bio.c:518:42: sparse:     got restricted blk_status_t
   fs/btrfs/bio.c:519:34: sparse: sparse: incorrect type in return expression (different base types) @@     expected int @@     got restricted blk_status_t @@
   fs/btrfs/bio.c:519:34: sparse:     expected int
   fs/btrfs/bio.c:519:34: sparse:     got restricted blk_status_t

vim +518 fs/btrfs/bio.c

f8a53bb58ec7e21 Christoph Hellwig 2023-01-21  514  
856d280d48e6ee8 David Sterba      2025-04-23  515  static int btrfs_bio_csum(struct btrfs_bio *bbio)
f8a53bb58ec7e21 Christoph Hellwig 2023-01-21  516  {
f8a53bb58ec7e21 Christoph Hellwig 2023-01-21  517  	if (bbio->bio.bi_opf & REQ_META)
542e300e8398ea5 Christoph Hellwig 2023-01-21 @518  		return btree_csum_one_bio(bbio);
f8a53bb58ec7e21 Christoph Hellwig 2023-01-21  519  	return btrfs_csum_one_bio(bbio);
f8a53bb58ec7e21 Christoph Hellwig 2023-01-21  520  }
f8a53bb58ec7e21 Christoph Hellwig 2023-01-21  521  

:::::: The code at line 518 was first introduced by commit
:::::: 542e300e8398ea529a4a20a125c77d234d5ca37e btrfs: support cloned bios in btree_csum_one_bio

:::::: TO: Christoph Hellwig <hch@lst.de>
:::::: CC: David Sterba <dsterba@suse.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
