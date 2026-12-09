Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789256;
	b=kTO4rB9XZPTysHFwCP1/H7xYQRxdF4ecNIfH1QKcdSgRVujseNg4cbQmw+/WEsH8FOpc
	 lENincflo390tLrIVromdX5dlRbp+Nm5R0xglNG8z3cjkH6dFmkmIVvv9p7Zl2JJfvdsR
	 nnrWOkvSpoLjU+R8LbJkYYsVNcZGFgY2MWlvd6j8hB2GRjzuvCUK4lcKkl5A5v/KDgW+0
	 kdamPZurEDj071hu9HCj84kq7NAEnFxp7+yagCJo7pUF45Pm4XShHEARIiS1tdU9D6a7e
	 3ERRi1OHHLmVEIfGUTQkMpzCCnbyfzH41roYcFNCC08ERw6ZC8ty/hSM6HqHWWjngWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789256;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=tD6t64IFm9fY5q0CbIPyhX9LHQZosgFfVHrIww9dG1k=;
	b=DrQFC4GhES5cSX4oCfhwJ7Cqd3mAkSMWxUwIgmwtHCi8kqQSd7Phs1rQQZhLlCM2PjCX
	 CTb5X81dBiEts2tQFo0VBD9srDQ05bInsS0e8noNQe8+KtpZU8wiSJW6NZKD3KuQq9opd
	 wwVZ/fMmgu3WvJqrOTxkuwL7ouyBmq+TmBSaH/6+VhkHLd+Rul3LifhNVTA58pi0kx7iH
	 hGMv/WjxfzX9rDxtN8jqM9Q6p523X2nY3TOTu7rvFVHEnh6pIONGAiw40lipN2pxrTxro
	 u+Xuof4KNPFSl5z0r960v4BoFsAUyIp1vIUHNFB/OHnXLA0ud0m2uga0Au9afuEvNMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fk3FBvKq;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D258606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed,  9 Dec 2026 04:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D258606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fk3FBvKq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796789257; x=1828325257;
  h=date:from:to:cc:subject:message-id;
  bh=tD6t64IFm9fY5q0CbIPyhX9LHQZosgFfVHrIww9dG1k=;
  b=fk3FBvKqGKz39+hKY/ObCjVHpJzStQNHKudUFpCMPSO4IfZnoYliVHqs
   NvwxyqTHI/eXDpCpCzpVXnnCDTM3/dbUd+mCZ3xJbusL7ztmH/PN49lWr
   oSV4ureELJ0kT5xGqOQZ/p0LUBA/oQR59Id2hlxdQ7TRwDg9FnM+5WGOn
   Xbup2OgQ2UlAUq84x4qdV5Kpsdx9/8ow34dkLdGkvmJpVKZycxH+kkgE9
   G+9O4l6/+1KHtGhLD3BbtPG2+TxlaQBJoUajX0DkUsBCVVSAqAeoLewub
   s/ocBi1KHBip0aRNFW+vJ3X7xn9kXfOmBna2hEBxyxlbynsaDj8SpmD7N
   w==;
X-CSE-ConnectionGUID: NLKFQgYfR6S5GQmEJA/sKw==
X-CSE-MsgGUID: +ypKRmMwTZSozOV8Dj5AjA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5755163"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5755163"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 20:07:36 -0800
X-CSE-ConnectionGUID: GQWzfBO8Q463cqs42hQtzw==
X-CSE-MsgGUID: F004oNLGRcuJkQRuBW8MMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15265062"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 08 Dec 2026 20:07:32 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb8xm-000000001AF-11mO;
	Wed, 09 Dec 2026 04:07:30 +0000
Date: Wed, 09 Dec 2026 05:06:34 +0100
From: kernel test robot <lkp@intel.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Andrew Lunn <andrew@lunn.ch>
Subject: [linux-next:master 16358/18515]
 arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb:
 /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible:
 ['aspeed,ast2600-lhc']
Message-ID: <20261209050027.jevV5HiA-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   9506959bd8b31926e29de94eb4edadf4ff2b1653
commit: db4239447ba3e9e6a9a3adbfe88fc8dd6821d149 [16358/18515] ARM: dts: aspeed: Add Intel AVCRP BMC
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261209/20261209050027.jevV5HiA-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209050027.jevV5HiA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261209050027.jevV5HiA-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/aspeed/aspeed-g6.dtsi:640.36-644.7: Warning (unique_unit_address_if_enabled): /ahb/apb/lpc@1e789000/reset-controller@98: duplicate unit-address (also used in node /ahb/apb/lpc@1e789000/uart-routing@98)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb: /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2600-lhc']
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb: /ahb/apb/bus@1e7a0000/syscon@0: failed to match any schema with compatible: ['aspeed,ast2600-i3c-global', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
