Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959980;
	b=ZF4E17X6Zf1xmQ99XHXqZndyEmc3KvzlEmqsoRn/8gB32t12pgUTHCVJ9T2AUVW0Ullu
	 o+sUEbbsRWFWUObZjM6l7niYJ+gxFmVCO7PISdj2LbK9MllM5Dsrn76NEat/PoPn6M7vP
	 Ij9Zs6nlniZUoNt9VuGwA6OeOVvks1WarZfVA37gcKpCAT83x93Xuhl6cOG/7qnZ5Fhr4
	 VwznBtP4d3ru1D0aDv9WO9ucXolA+3KjCg37i3fKL9KzsCh1BtIL89mC8jzIbML4lH9ZB
	 a7FguCt9+PP8cxkeqt14BsL094pxjnvhR2a+YQdT9Y680dymJl2M8oCLlj5d77XoOCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959980;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=v1lyxdOmq/vdrYVt6Bi9u35hPCIAO7SSv54ppQqMHlo=;
	b=VE1kVcdJOoVe3MeNqEW1M7cPAU8mos3YT8kakR3536tI6fC2PTnl+EgQQpZgDx4nLF+M
	 WXfaA9ZJrWJYXiU8sT8H9iSZ7kZJ0zy/43eUCXkxBeS1noyO/ZTi4c3qcBB5ZTwY+URil
	 cHf0S/AEwCWgAURpORNKmBjlea6pqXtTMY170Yre0JKLw+m1+Lucbgi40ZcpSkDF+L44l
	 +q/7AKL4L6BRy+55rTGl/Y7LqkxVYSTBG1tCiMqc5PIgS0nm/UWvoMkfVBCQTstp3uzrg
	 fvFbxbU/9Jb5bIgxUBAIl6hM6BC8PsFsZKcJZDXrwftoM0dk4wWrsh9AxuvWMg7+Vog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kPfc1Eoo;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3A5606A31C
	for <oe-kbuild-all@lists.linux.dev>; Sun, 29 Nov 2026 13:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A3A5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kPfc1Eoo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795959980; x=1827495980;
  h=date:from:to:cc:subject:message-id;
  bh=z0hzN13vKDS8/n4O9FM+GX63+lFcVy26GJGXK9K2fKQ=;
  b=kPfc1Eoo1/+726JXnzygh7oPjaN4rChdwBBgl7HXh2txoitcsNjUCtdX
   ndbuo2UE8Dlnl3WX+AZX9zwdpVKZDvXyO+QDhIRA4+MZi87ZrNbBIdfRq
   1iQ46Sjefu88Ewh6JRyzACm4GuVJb+lZGnJsTDBhdnvWerEP8l3Zgtkcb
   NOqTlH9E0VtOJfm3V1Lpz4+0uBBh7lKV7pugBbUEWeEDPCDzqScOcOyFc
   Uow4DrR6mTQ+hqyQ5249ktOrzxLfLQvqfZFsZEXLwDYdw3xsaa+v5rgIA
   U+Uj3sdpVPZOR8leV1PF3yaNQYnX8ZkPmSwaOtjLAr6wAWyiBUEqoRxBm
   w==;
X-CSE-ConnectionGUID: vg4nT5M8T8y2yuXzzBW/fg==
X-CSE-MsgGUID: icVpWnvCQ6ijEyI1rbeC6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4648227"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4648227"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 05:46:19 -0800
X-CSE-ConnectionGUID: rnmgkivlSQ+3y8MS/isLjQ==
X-CSE-MsgGUID: 5i9/7m6MS0y45/YZRYBKpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="14744009"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 29 Nov 2026 05:46:18 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXfEN-0000000014M-1w7z;
	Sun, 29 Nov 2026 13:46:15 +0000
Date: Sun, 29 Nov 2026 14:46:09 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:reclaim-ext 238/249] zswap.c:undefined reference
 to `memcg_list_lru_alloc'
Message-ID: <20261129143917.SFvBRZsg-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/kkdwivedi/linux reclaim-ext
head:   6b721024b59ae84266e5c2b29fd390ba4fa9c362
commit: d364278c2636a6458ef09d065b1570f4c033e1fb [238/249] mm: Let zswap store a folio in pieces
config: sparc-randconfig-r2107-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129143917.SFvBRZsg-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129143917.SFvBRZsg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129143917.SFvBRZsg-lkp@intel.com/

All errors (new ones prefixed by >>):

   sparc64-linux-ld: mm/zswap.o: in function `zswap_store_begin':
>> zswap.c:(.text+0x2644): undefined reference to `memcg_list_lru_alloc'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
