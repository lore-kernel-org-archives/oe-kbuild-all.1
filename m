Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209692;
	b=Lh7U+Z6H6r+Ds9ZW1PzTAdPQ6sI9ez65Gx7uSTG8vOUpRxDk31GHzPtGPbXah9Ht6n7y
	 Wh0Vjxgp8DzaV3G3nxNM5pSgsFcM5H2/fmaUaNWbZjrqx/IZoLhz7mcyTA6VDLRinVtwQ
	 thWxSqeOith72EoSNf4s64EWWF/QURb1uSsyqAMZDh/3FavC8xBvf71Nwxs62jUHu6FE0
	 PTJI3DKnFY+NIXz3+bU1usojuZMtoVsyBpnxtvysg4/0KICAGP/2tJOH5VOvDXZaMXgEj
	 oAU2NckYvXLyVWJaZbVhr9mZugoa48jHA159i1tHcUVaIpj1u1ZBl5gI957OH5w2vug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209692;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=75SWZgeF6rcOy+urHQ1jal979ap9bsKgwNoUsJ4jzkQ=;
	b=Hvlhx3mDpmPc6jppZCCykIknM81l1du8SJFQjcEcNl0vGS9/4FH14pM1+RYqoGwA3X3R
	 wN/SiWN9daB60tYiDOm0jrBbQW52PrUl3fcdUaRyppzfntF6qEqTMnRvkXp2WHjnH9DSx
	 RvUv98qi6JcfKrxazzLEXXsQAedCuRxN2uFVBKvJHsF/qVRfIGFyMLSWQgu23+dWUETSo
	 eC1IGJFQTy/oij7AFmT8QJp68ozo/6aA0H/Ni6fbsInxorTy6EDfY7V2MZkDxWFfQADtb
	 NvNfo1J+jrn4CDsLbZEqORgNbBmcmQmsPeJqLLUHH6Ct6VSwQf9ftELA67rsO+6985g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mdU9HU2G;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2196606A327
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 00:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2196606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mdU9HU2G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797209692; x=1828745692;
  h=date:from:to:cc:subject:message-id;
  bh=75SWZgeF6rcOy+urHQ1jal979ap9bsKgwNoUsJ4jzkQ=;
  b=mdU9HU2G26hKbW9dwD8/fy6shARP+zvHqkq6kTbovSNG+F1Lfb1zBUS/
   o21G0TiVjbu7IrYtRxbi8ovAYbia2BxuqrvcZgfKCheaU9XAxUeo4VSX2
   PNLT3WSi+GkKmKBv03jf1sYiihWbmPJfFB7QJ1V6/QPCIB0Jr8rIowaED
   AmZqbn+1bICB45ucP9BuaiBew/bY3j9pIXnVK6gMZL2dfROuZczzlb5jw
   5A1dk57vJYQ3Jjy36RZVVIGED0xs9iJOy91JgXvFlcx+EfXJz/nnHQ8US
   WJXCQ3F+jTfRWTz5aBd0w4gmmAXF1xdKgmOweNitaVQGwSuovDNmZR3qo
   w==;
X-CSE-ConnectionGUID: 9cDSldCRRAOSnwYbZYFC1A==
X-CSE-MsgGUID: YUvMotjeRYyinTVd1ldNSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6238161"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6238161"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 16:54:51 -0800
X-CSE-ConnectionGUID: Zyz0VKV/SCCrOKQ2aw5WMQ==
X-CSE-MsgGUID: AnWOR3mVSGKQ0uCl2QAj5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="7964501"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 13 Dec 2026 16:54:50 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcuL1-000000002iP-0sHL;
	Mon, 14 Dec 2026 00:54:47 +0000
Date: Mon, 14 Dec 2026 01:54:06 +0100
From: kernel test robot <lkp@intel.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Andrew Lunn <andrew@lunn.ch>
Subject: [linux-next:master 15688/20321]
 arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb:
 /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible:
 ['aspeed,ast2600-lhc']
Message-ID: <20261214015206.MLiPXqlA-lkp@intel.com>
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
head:   b9e6e52465c9671bf006314041a9f8fd5277f9b1
commit: db4239447ba3e9e6a9a3adbfe88fc8dd6821d149 [15688/20321] ARM: dts: aspeed: Add Intel AVCRP BMC
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261214/20261214015206.MLiPXqlA-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214015206.MLiPXqlA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214015206.MLiPXqlA-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/aspeed/aspeed-g6.dtsi:640.36-644.7: Warning (unique_unit_address_if_enabled): /ahb/apb/lpc@1e789000/reset-controller@98: duplicate unit-address (also used in node /ahb/apb/lpc@1e789000/uart-routing@98)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb: /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2600-lhc']
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb: /ahb/apb/bus@1e7a0000/syscon@0: failed to match any schema with compatible: ['aspeed,ast2600-i3c-global', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
