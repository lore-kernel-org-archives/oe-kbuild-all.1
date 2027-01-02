Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798870207;
	b=DlZ8J1FuJbTfz6ZXJD4Vm2rpPe2rVW4cYwn4m9TeNbRuwWIJG9/1jnrGHoj7+lJmf9po
	 6j/uAfyav+WDm4ahZU8Kcxg6CvW9+1bxqKxnd0XIPoYnVUB9rCsDORPRzK8zzbySrKaee
	 yxIseoJHO6pEBNzhGpfQFmobBA+erIR64xITGrxW47GOJ7J2j/q7oWK6b5bVDKjc8br9V
	 nfHZJGdpP5eypw5cDbBpRwDvvBaQizzaQL+N8sd7cM2YfuY4J1ev48bhMchzd+Tgl3Y2/
	 SG8Q97yybnXMeLiTuP+zm7H0QfQ+P7tnOwa7xLOTWTpfJmCub5vTvWYdXkCvt9MKizA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798870207;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=c9J7L0wYjMY/8aRWI5jjOspIaP43A3/ZpA0bo0jhw/8=;
	b=OBKzTNYUvQk9XWjEniNdWvlPSp0F+AzPthRsTX+0nXnfgBjHjlWr5ZsyO/E4FhQbCg2f
	 s3tHolSDls0AcAP6V5xrWP2HfphwiUqFnIdkH8hEyvO/CCAIJRngZuv/RM8QUj2EPR4yZ
	 Z5KgFbZLTjHI3AGkY/RwSIN6ytxwk+4qaZY0lRz6rU3vKoen/wHB0cirVKjdahgr83BqQ
	 HEZQ8mOd6E/5iOVNM4iVcysd1SV33s7rrV6egK72ANqamcN8nvmZ41b6kndCI3cmFFkir
	 R41/wiaS3Ei74gsC2hcshy52Ro/epI4pWdX3+LjNzpbfkNf0ko4ak9ZlZ8I6ErH7Krw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YhfmC8Nw;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FBC606A686
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 06:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40FBC606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YhfmC8Nw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798870208; x=1830406208;
  h=date:from:to:cc:subject:message-id;
  bh=c9J7L0wYjMY/8aRWI5jjOspIaP43A3/ZpA0bo0jhw/8=;
  b=YhfmC8Nw5TCzHzw3umEapZaWB/oE40Gc0fwXjgFwp7iDxQdWWMiOyOBT
   bATdWncbcCS41oJ+eZc/lwZRJ9udagCKlvqVv6zCEuawgD4FgGEEAovGI
   QQU2wfRMqo3s/IwhPXMTZG9q+FxDlV2CwEJVAmXXnLWaXgZS3aOhlKIx2
   gmHmWcFt5LfIEr3Om+xEU7BA0D4ZOXsIuoR0iLcGUFa3naAh5jNMAJXj6
   eafDhJGz2ax7c6382MihxRLQlkO6qMnZm1nLn6qCPhg2BbaqJ+b233yk4
   PZM+uRRUEWB89IsEiAX4w+AXI1EjlGEWuEmD0x+LSr0Uq3fDu1V2aVWDX
   Q==;
X-CSE-ConnectionGUID: dMS6nqZWQAKZxfP9cvbf+A==
X-CSE-MsgGUID: Ru1fs3GHQ4WgXpIl5niqyg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7701626"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7701626"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 22:10:06 -0800
X-CSE-ConnectionGUID: 2ZqUSs2qRkiyCs7xTEY5Hw==
X-CSE-MsgGUID: nUTZAztCTJKxqNEp6MbMqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21091913"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 01 Jan 2027 22:10:04 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjsJV-0000000019p-28pr;
	Sat, 02 Jan 2027 06:10:01 +0000
Date: Sat, 02 Jan 2027 07:09:08 +0100
From: kernel test robot <lkp@intel.com>
To: Jiasheng Jiang <jiashengjiangcool@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 David Sterba <dsterba@suse.com>, Boris Burkov <boris@bur.io>
Subject: fs/btrfs/block-group.c:3765:1-20:
 btrfs_maybe_reset_size_class() asserts &bg->lock is held but lacks
 __must_hold(&bg->lock) or __must_hold_shared(&bg->lock)
Message-ID: <20270102065831.mzXodPpr-lkp@intel.com>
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
config: riscv-randconfig-r2100-20261230 (https://download.01.org/0day-ci/archive/20270102/20270102065831.mzXodPpr-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5870ec7c8fe5 ("btrfs: reset block group size class when it becomes empty")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102065831.mzXodPpr-lkp@intel.com/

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
