Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597003;
	b=LHnOliZW3P5l8TE5twxIBqBqi1qdKDA+VwYoOk9NkrB+uPuB5+16cm8RbhTaadtyjoPu
	 SLrGsc1LT+sZpdtaLhl5LLc2MTYPNmCebUd+Rkeh9EIw/i7s3KwRHU9ViVuA81swXlH9s
	 L/0jPmEfglsuWTCRjXqLxFIXMFu+JoRtpUf2fvMdvdQiz2Vg0SFdq/Vhc2QmPbDv6weFt
	 r8phO04SDmVCOUK9Jfr6K2Caf1aDnjEvyTXOxl3ayEVgLH/xR/aGUlk51gtjsRwLVrpx5
	 T59qkgosR3y1q4yMffkhcHG+OJkVhIFiH987t3/e/OX2puir6ED2dOGwWiYNf5I2jRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597003;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=y3XlCQATfIFIMrrK6k8DBVB3P5CnalmhTHbESIMnhSE=;
	b=j/uP4Inusr6e9aGDtNIMQOz4rUNAtWP8ElzN1valRy0c++ieF00BrhytCM0gUCZBH3Jm
	 CLsjajwRja61CB5KBg7iLcyFu8MEAQANLlzIncMpDw+sZjpIPjFNrT5yYGnQfcUDmEd5r
	 HxKzW4dxU0U14ElGIc1D4UOGxrHiF1R0gFROwARtG3ipPO/H/9E89sHs2bg4ksb6ntBMp
	 ewJBrczaqAZ9ozZ8T5195waGGumv6bq4yP9NBdQAafMaq++LXC0g/54ANLnoIzSGbKjTj
	 ctKRPFfAM5fHXX0ra/dsgy+iOTp39WIWgf8ZPyavoLDgkwEeGzWLPl2DFJKGDG9uniw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LkHB3F8g;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14AB606A336
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 12:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E14AB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LkHB3F8g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797597003; x=1829133003;
  h=date:from:to:cc:subject:message-id;
  bh=y3XlCQATfIFIMrrK6k8DBVB3P5CnalmhTHbESIMnhSE=;
  b=LkHB3F8gA5pT/0ylFXhDrqr63waIlln29Mj8U/A475zmk5qVVI164zll
   b+fHa9w/gAozpjtML/7HAeCBraJVcmh4wS6LninPLbAUc1p7j6YOUQloW
   mk5Brj/U7Ob41ocDQWxe7C/wg5jUzuc/Yt4awifCB2aP5/BrAhg/Y7mgp
   h/l6dCzicCqouCymxbBCqCBV2brgK11XrQAXCx6VvXlInzWgPjFN0RITg
   JA9V69NpYvisscZ9AeBbNgPdDzbHpnKe0uPy1u+eYLrBkBQc8egXgUoF5
   gnPfbGxbvaf00XfloQW54QfZwhSHBBy0WkpDd2qAcX1QIjdNz4QoufGvX
   Q==;
X-CSE-ConnectionGUID: s7o+T+qFTlqok0yE/MR1jA==
X-CSE-MsgGUID: mIurI7ixQIKzd5zT4M//3g==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6659908"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6659908"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:30:02 -0800
X-CSE-ConnectionGUID: fmUeUKLRRPyIrnpAQyP4/A==
X-CSE-MsgGUID: ztTe6TQoSbeVZ7xeEqM5fg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17755232"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 18 Dec 2026 04:30:00 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeX5x-000000004bx-3EzO;
	Fri, 18 Dec 2026 12:29:57 +0000
Date: Fri, 18 Dec 2026 13:29:21 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18-2026-12 1/1]
 fs/fuse/fuse_bpf_backing.c:156:16: sparse: sparse: Using plain integer as
 NULL pointer
Message-ID: <20261218132720.RZJECMPe-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android17-6.18-2026-12
head:   fa8a230745def528950673917733e7c01bce8a03
commit: be926e6761d28d105ba672242e81e911e0d7e5e0 [1/1] ANDROID: fuse-bpf: fuse-bpf v1.3
config: arm-randconfig-r2311-20261217 (https://download.01.org/0day-ci/archive/20261218/20261218132720.RZJECMPe-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218132720.RZJECMPe-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218132720.RZJECMPe-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> fs/fuse/fuse_bpf_backing.c:156:16: sparse: sparse: Using plain integer as NULL pointer
   fs/fuse/fuse_bpf_backing.c:315:16: sparse: sparse: Using plain integer as NULL pointer
>> fs/fuse/fuse_bpf_backing.c:862:48: sparse: sparse: incorrect type in argument 4 (different base types) @@     expected restricted __kernel_rwf_t [usertype] flags @@     got int @@
   fs/fuse/fuse_bpf_backing.c:862:48: sparse:     expected restricted __kernel_rwf_t [usertype] flags
   fs/fuse/fuse_bpf_backing.c:862:48: sparse:     got int
   fs/fuse/fuse_bpf_backing.c:949:59: sparse: sparse: incorrect type in argument 4 (different base types) @@     expected restricted __kernel_rwf_t [usertype] flags @@     got int @@
   fs/fuse/fuse_bpf_backing.c:949:59: sparse:     expected restricted __kernel_rwf_t [usertype] flags
   fs/fuse/fuse_bpf_backing.c:949:59: sparse:     got int
   fs/fuse/fuse_bpf_backing.c:2142:18: sparse: sparse: Initializer entry defined twice
   fs/fuse/fuse_bpf_backing.c:2143:18: sparse:   also defined here

vim +156 fs/fuse/fuse_bpf_backing.c

   145	
   146	void *fuse_open_finalize(struct fuse_bpf_args *fa,
   147			       struct inode *inode, struct file *file, bool isdir)
   148	{
   149		struct fuse_file *ff = file->private_data;
   150		struct fuse_open_out *foo = fa->out_args[0].value;
   151	
   152		if (ff) {
   153			ff->fh = foo->fh;
   154			ff->nodeid = get_fuse_inode(inode)->nodeid;
   155		}
 > 156		return 0;
   157	}
   158	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
