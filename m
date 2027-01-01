Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798775316;
	b=RNyNW4m4yviyYQZ6TtlEf2dAvtsfNSp8bbn/kOOd7Q64uEtuGgjn24Oak3TRULUUV6vd
	 v5rHMLZZY4zmv9ccTq9qg+0AuNGNWw7T5VcODYuiLGs9a7h8YSCu+J0FhZOziQiBovzK6
	 gBqImZketa9ScTGLD3ZAoyeIaGqXw9rjx76V4pJcVlc4SbXozAGvyizZN9NE4tg/TJcwc
	 Y9nFedUlrlf2eyZDwVmCVb4A4R5pNsSOq62QB4vVFVnZxs5qqvQhF3vfYhrX4W/Or6vC0
	 MOqywXk0alXsdam5MEAHLUrRFgniLnYJ7yRwI9/1/pOlRIb9yiWPx2sJYyWeCrtFQ9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798775316;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=urnCeeMf51tsdOtmZ+uHxPu910XSp1kCCRsN17JbYJM=;
	b=PwEsLvmH9CooBGnoEsoenuWZU+5bjukJ7n83n4Bn0lPlrJKhmZgtMeJS9cx56VAhOLpO
	 D57YwDxSU4iqhTAmhnbIRchj7XUWLv/lSwikjfPIN6weGZdjyzfb4WHGL4Xep7Xi2VT52
	 +ghReq+U+gMqmo/TGuZewxEI4F37DrPnWAviJ0fvWkUFLo45GPU+5zq+yqUQl5pqbI+B1
	 hUoZI8LqS9jSKBr1BHAEmjE2QSAs2ZVipSG3KcTrFBeWPmeKDki+eCmXS7TzMMdUxxf3f
	 sl9Ck5OJokx1sUOn8x2ZHTR3ewl418sBk0qGnaAqwgYyRLDARMPAsUwZvudvU5WoqYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="lYw9Eda/";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F52606A683
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 03:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F52606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lYw9Eda/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798775317; x=1830311317;
  h=date:from:to:cc:subject:message-id;
  bh=urnCeeMf51tsdOtmZ+uHxPu910XSp1kCCRsN17JbYJM=;
  b=lYw9Eda/CqHBgA2J8FzN++SQl7NknB4uV4HNF64gmdvLXzgM/RWwxG6z
   F3mfAMxCI+10cCTZk/WPCyc8cILqo9in75JXCJjQkyvxNBF3IFF2greFB
   Aa+aT5rlyoLe3ixcTB2oZNDECDDhMLYmrdbxPFhEDag76kotE7TzRXAn/
   RZHPlwt1uwLwFG2Uc859pc9W5H9bOQM/IbvnG2EQr8izj34wq8EDIro6V
   hQ4dsYEh6U0YHfXtbNtccxf1c5d+w5sbX9I4xMd6JiSo+uJ1+ejdzqOD1
   loZpjcTXT5kvHu+Rbs4eGYEqrZytx8wRjZz0Mfy4xb6qY05ZCPs8y2Qki
   g==;
X-CSE-ConnectionGUID: 5BkZnFB0RGaLcSQsALVj8w==
X-CSE-MsgGUID: Cx1aEN4iTXSOpZKuM4W7NQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7552615"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7552615"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 19:48:36 -0800
X-CSE-ConnectionGUID: qDg9jtXMSaeQEITCPMSc0Q==
X-CSE-MsgGUID: 3V46l1WDT3Oy3QTYijWgvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21701089"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 31 Dec 2026 19:48:33 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjTd1-000000000n9-29uf;
	Fri, 01 Jan 2027 03:48:31 +0000
Date: Fri, 01 Jan 2027 04:47:48 +0100
From: kernel test robot <lkp@intel.com>
To: Jiasheng Jiang <jiashengjiangcool@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 David Sterba <dsterba@suse.com>, Boris Burkov <boris@bur.io>
Subject: fs/btrfs/block-group.c:3765:1-20:
 btrfs_maybe_reset_size_class() asserts &bg->lock is held but lacks
 __must_hold(&bg->lock) or __must_hold_shared(&bg->lock)
Message-ID: <20270101044440.5ZvH64lP-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 5870ec7c8fe57a8b2c65005e5da5efc054faa3e6 btrfs: reset block group size class when it becomes empty
date:   11 months ago
config: riscv-randconfig-r2100-20261230 (https://download.01.org/0day-ci/archive/20270101/20270101044440.5ZvH64lP-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5870ec7c8fe5 ("btrfs: reset block group size class when it becomes empty")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101044440.5ZvH64lP-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/btrfs/block-group.c:3765:1-20: btrfs_maybe_reset_size_class() asserts &bg->lock is held but lacks __must_hold(&bg->lock) or __must_hold_shared(&bg->lock)
   fs/btrfs/block-group.c:4785:1-20: btrfs_use_block_group_size_class() asserts &bg->lock is held but lacks __must_hold(&bg->lock) or __must_hold_shared(&bg->lock); check prototype
   fs/btrfs/block-group.c:700:1-20: load_block_group_size_class() asserts &caching_ctl->mutex is held but lacks __must_hold(&caching_ctl->mutex) or __must_hold_shared(&caching_ctl->mutex)

vim +3765 fs/btrfs/block-group.c

  3762	
  3763	static void btrfs_maybe_reset_size_class(struct btrfs_block_group *bg)
  3764	{
> 3765		lockdep_assert_held(&bg->lock);
  3766		if (btrfs_block_group_should_use_size_class(bg) &&
  3767		    bg->used == 0 && bg->reserved == 0)
  3768			bg->size_class = BTRFS_BG_SZ_NONE;
  3769	}
  3770	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
