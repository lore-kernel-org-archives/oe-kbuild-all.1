Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556539;
	b=EiFyGfV1q4TYlvy4c8JS46lf8tjtP3GEEcMwJGzsL9w42++XdGNHle6Csr/OdwVfeCw3
	 B7xErkyWtdTR3KXmzux6AHMqCiLkVV6W1gfMLaq0Vja+s5Q+kXFiu0/akfPf9NCFR2Hop
	 8kwmkvIcoSmnRhvfE4zSne3sO6CKrre+XrOvHLDypr32X9H62/rE/9Wf5aeQdYXPfEak2
	 mbCvfjkcu4kX6mjXTIGhEsda8U622YFZUXs+rYABKHwQnJmPaSSlwomwS5WiI2wqjUidX
	 309KDJLmo3ywGbzS6XNdkeS4HSQygbqzUwKvp6fAYEa7G5Sqiz0GrjQmbA//EB5VwAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556539;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=/u2pseQZuzrwMFoMnQRwOOiao/+hlP9IwfpCLDUEAPk=;
	b=S3YpiVuQRn71qGGVKZ8W9amganQjPpky4441xJyrOmrgq/88zyAhrxfvB+tz+yuC+Iko
	 QLtLUDe67ZgqtwLcj1lbfyKUaYpg94cVx8RGrcDJXtDsS9+/X4RhgrJsfVtA8o+hQuBGL
	 GR+h/XC6TThV0q/QN3FSwlsgRtejNMMGIzc3dq6WEzyToc3ewI4/kaQdHvELaQYtEuJ4M
	 gyyALLdBZbbTcdXBnZroxzQmtdMNprW0vqL+V6zWOJDs4lXaLeIJzDJzgREEMNuolZNTr
	 nc9hh3H1pZF3/RzUd2dmvX9tg5ICz96zY41ErXh6BydotCvN5o1/6PeM8PK6Dlo4FaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Q/OJduIK";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E8D606A68B
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E8D606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q/OJduIK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556538; x=1828092538;
  h=date:from:to:cc:subject:message-id;
  bh=/u2pseQZuzrwMFoMnQRwOOiao/+hlP9IwfpCLDUEAPk=;
  b=Q/OJduIKHYQHZ9hR8R5eErdcWXuFpnHMC9aweqSb3sNDGbo2BIcPFdkz
   GnghGsABAjiOKahm+Hykp4xiy3OGh5k6wcVXcSGXKijujWl2ICSR723o/
   M4O+waauvedCLevD04BtUEwik3qc+OfjBlKbt6UrCPzZHs+AGQPgeW3DN
   4FLLzCsXNtsGbscnsCaUF530q+Nu84hnjfB/GpdQHurqjQUkn5MG5sG0E
   HqWiVYAGAKqkcH3V0b8v6x47YSh6bF0rbQcBhqp1OcvNcktMRDpJITzFN
   o250cXxxSYxaZqWo2bAm2b8kFXWQBb7/ILJJHoFgOAT9sWY3Dyvv/MyDq
   A==;
X-CSE-ConnectionGUID: OheKiKo4SS2VG5ed+qpOAw==
X-CSE-MsgGUID: xrH0bz7HScmoQ23ApbWS4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498706"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498706"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:56 -0800
X-CSE-ConnectionGUID: oIgxEAB2QkmimoBMauvqNA==
X-CSE-MsgGUID: jcVw876kTiaE0dmhW+6YOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804113"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:28:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQH-000000004x4-28Z0;
	Sun, 06 Dec 2026 11:28:53 +0000
Date: Sun, 06 Dec 2026 12:28:11 +0100
From: kernel test robot <lkp@intel.com>
To: Yury Norov <ynorov@nvidia.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Subject: include/linux/bitfield-fix-width.h:74:20: sparse: sparse:
 cast truncates bits from constant value (ffff0000 becomes 0)
Message-ID: <20261205002336.tWBfTHXk-lkp@intel.com>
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
head:   c3500c5ef648855b0063e763d3847688fe68711d
commit: 1c88ceb09d5e5506456a625043bc9b35ce86fc41 bitfield: get rid of __MAKE_OP machinery
date:   2 months ago
config: mips-randconfig-r2306-20261203 (https://download.01.org/0day-ci/archive/20261205/20261205002336.tWBfTHXk-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205002336.tWBfTHXk-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 1c88ceb09d5e ("bitfield: get rid of __MAKE_OP machinery")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205002336.tWBfTHXk-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/net/wireless/realtek/rtlwifi/rtl8192se/fw.c: note: in included file (through include/linux/bitfield.h, include/linux/ieee80211.h, include/net/mac80211.h, ...):
>> include/linux/bitfield-fix-width.h:74:20: sparse: sparse: cast truncates bits from constant value (ffff0000 becomes 0)
>> include/linux/bitfield-fix-width.h:74:20: sparse: sparse: cast truncates bits from constant value (ffff0000 becomes 0)
>> include/linux/bitfield-fix-width.h:74:20: sparse: sparse: cast truncates bits from constant value (ffff0000 becomes 0)

vim +74 include/linux/bitfield-fix-width.h

    70	
    71	static __always_inline
    72	void le16p_replace_bits(__le16 *p, u16 val, u16 field)
    73	{
  > 74		*p = (*p & ~cpu_to_le16(field)) | le16_encode_bits(val, field);
    75	}
    76	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
