Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074211;
	b=daojXmw6PIBLYu71KbiiVtIGaZBycUeFvQdWCuxgE9e+lJvz2uYH64XMNVIehXZSt1XG
	 mOyO8iTXZczHMvJY3fx9KPgZFNdbUqRU8pXIkbbLGNrixTRguR12hMEzPPp2HdTvXYRpd
	 0Kn+WXrfGQwlUG6JK3BEttfeZYu2cSLPErmTLKqfaSbKTjIfLWIE5kplARzpFx913pB/a
	 MgSPAiI8tl0jqxwmkeUrsveJIuS28s4elzdOPabxHcl0HCA9GVw6vQolsAsM+wJTGAM7t
	 jgLM8AfcQ8/ks1gxBRo0boy1YWU64wGMPHD5O7FIjcq6lIAkW/V8iuYUCM34ZbGNX+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074211;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=nmosTRnq3JIkz7exzV4jOI/JhHmgwN4gdFhTjF/ywek=;
	b=3S1a63a6Q5WkDhqbMDs8JaW6gNN88O7k6vRKy6/RgSHBIWbixb0IZiGBIrMMOpgjnClq
	 1s34hKFmvTuzoyfQCPNCLBKtBefKDhVTW+bAlr3NUUkz+CwRFdUeI5s+4YrEMu4GPGqc6
	 vbIG6kmBUDlZru6Gt5VGkP2bqhWBDgk5hgCpY83b6sywg/uflsUCWL1HB4BLce5TuamNO
	 nxEsgSKGCZZVJHWNqoVi5z75AWOZ6pKB3WmFl8Q75wJfrUInaIboFLgEznCuDbqR9+410
	 95Hfs3r447RsTNfTyKxxzaH+xtvDs2qF3rM8kZd3d5HFz9fTVEMq7iBhxsrSNGQe2IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lO+iDae7;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0786B606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 11:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0786B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lO+iDae7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797074210; x=1828610210;
  h=date:from:to:cc:subject:message-id;
  bh=nmosTRnq3JIkz7exzV4jOI/JhHmgwN4gdFhTjF/ywek=;
  b=lO+iDae7h2NELYQP9Yi17Z9hd5aJ4mjcf97/ULLujNCAv67eTCScT0Vh
   kgAmD+lgynS/JH7N2ByKI/dLtNFnRWjoUKAdT0Cc8yAeuxTyesubSNggY
   gX7uLkNkAjeoRYe20hfwbSr6vGmN7th6L3sDkl31+S+Fru1X/urGmZVUU
   /WRtTuGn6AgfeX5cqWpGiNy1d6TwfBElAcJku+mNc6noH05UGurdNld6+
   Dj8Rgo6iyl/mwMeBBWqaKJF3cUihc0J+TGCRRJ2ske2ijG2hr1mqtbRvS
   YHYDRYMRuTGHHPfWNrz4Zbrr5LEYnZV186V2OZY8tG+I2+oBOHdNKZe6O
   A==;
X-CSE-ConnectionGUID: GSyFN8GkS2WmqCFFTg4LYQ==
X-CSE-MsgGUID: 1ifea2orT6CspGUkwXF+gw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6063325"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6063325"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 03:16:49 -0800
X-CSE-ConnectionGUID: Ms1o2ZVNTmerxbY0Pg1kNg==
X-CSE-MsgGUID: KsYQLDTBT5mnEIkgLUAK9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16223423"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 12 Dec 2026 03:16:48 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcL5p-0000000029n-3Y9I;
	Sat, 12 Dec 2026 11:16:45 +0000
Date: Sat, 12 Dec 2026 12:16:09 +0100
From: kernel test robot <lkp@intel.com>
To: Caleb Sander Mateos <csander@purestorage.com>
Cc: oe-kbuild-all@lists.linux.dev, Jens Axboe <axboe@kernel.dk>
Subject: [axboe:for-7.5/io_uring 8/31] io_uring/filetable.h:43:45:
 sparse: sparse: incorrect type in return expression (different base types)
Message-ID: <20261212120748.uASaI7sF-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git for-7.5/io_uring
head:   209bfc2f7f3122592e27604d205901eac9803bce
commit: 4d81c9390d0a326f2beadea2503d3e3929c739e1 [8/31] io_uring: return io_req_flags_t from io_slot_flags()
config: arc-randconfig-r2310-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212120748.uASaI7sF-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212120748.uASaI7sF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212120748.uASaI7sF-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   io_uring/io_uring.c:512:28: sparse: sparse: invalid assignment: |=
   io_uring/io_uring.c:512:28: sparse:    left side has type bool
   io_uring/io_uring.c:512:28: sparse:    right side has type restricted io_req_flags_t
   io_uring/io_uring.c: note: in included file (through include/linux/io_uring.h):
   include/linux/io_uring_types.h:262:37: sparse: sparse: array of flexible structures
   io_uring/io_uring.c:833:58: sparse: sparse: array of flexible structures
   io_uring/io_uring.c:963:69: sparse: sparse: array of flexible structures
   io_uring/io_uring.c: note: in included file:
   io_uring/io_uring.h:183:73: sparse: sparse: array of flexible structures
   io_uring/io_uring.c:1474:25: sparse: sparse: restricted io_req_flags_t degrades to integer
   io_uring/io_uring.c: note: in included file:
>> io_uring/filetable.h:43:45: sparse: sparse: incorrect type in return expression (different base types) @@     expected restricted io_req_flags_t @@     got unsigned long @@
   io_uring/filetable.h:43:45: sparse:     expected restricted io_req_flags_t
   io_uring/filetable.h:43:45: sparse:     got unsigned long

vim +43 io_uring/filetable.h

7029acd8a95039 Jens Axboe        2024-10-25  42  
7029acd8a95039 Jens Axboe        2024-10-25 @43  	return (node->file_ptr & ~FFS_MASK) << REQ_F_SUPPORT_NOWAIT_BIT;
4bfb0c9af832a1 Christoph Hellwig 2023-06-20  44  }
a4ad4f748ea962 Jens Axboe        2022-05-25  45  

:::::: The code at line 43 was first introduced by commit
:::::: 7029acd8a950393ee3a3d8e1a7ee1a9b77808a3b io_uring/rsrc: get rid of per-ring io_rsrc_node list

:::::: TO: Jens Axboe <axboe@kernel.dk>
:::::: CC: Jens Axboe <axboe@kernel.dk>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
