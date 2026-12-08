Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696350;
	b=wAElW0VW5896kP62mTuBJJF+1p8gqeOlVnolSCrfQnJ1IrqFbea3slg6u7YPa/uEuLu9
	 +bigS+qURf0smfV42KN+txSES42LylQ3uLqZioaRz6WawqfqspsK6R9x3vUMso5sCS9o8
	 G1FlzEJ+gAcdL9/hc32V7u9DAxayrnpg3IaUTwVpRdIKkDWGPLW4vSQO48R3SZZw5YvG9
	 cEmqb0NLfBUXnybjnS9XE+pwp9lJTy4+m0VUMpTyR548PMwvuPc2/r9UXL6rPrzPs+eIe
	 jN86m11TtlNHTOJe4g42nubgGfQYHhTC98b5m+VqJfpqddOngTay6ENxbPR247SyUKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696350;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=kfUhMgZ/KJzTnmKS9joEHuY/M0ChoA/wFW/+VaK7eDc=;
	b=KsUI1Ir2bsmXWIFPTTI8IzdrFBvz6VI42y+zqjxc/uvAehhhW8iRWs++HTxbSml2diVY
	 FyOynFFZ32HCER3eB1P4h3FBdTD8bf3W1K0TXdR8U3Pb2bYSZazTYVmdKvcMqJBZcdfZj
	 zfIfTw6AsUI9S+a9YKJ+kNJTvYi03e7m81c9yoMEUgBNPNz/mn83SFOg2oR2MT5TZTqc9
	 0kTeCTDP+0iVvub2adds2OgloAbcsBXUjAsS60bggC0O+bRoOErbrtt9SAbtC7JjbpwR8
	 3HWVKTNZE8eNa0eoeVhiiO1AGWwnPC682xk8l/QyqMHVUxjwU8xdZFZAFyEImEgG2tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JpOz9P3c;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28851606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 02:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28851606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JpOz9P3c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796696349; x=1828232349;
  h=date:from:to:cc:subject:message-id;
  bh=kfUhMgZ/KJzTnmKS9joEHuY/M0ChoA/wFW/+VaK7eDc=;
  b=JpOz9P3cjfAjZ+JaIFmxvEvLfB0ztjFxIt5Z3wszUBWziNS0aX1sFFK4
   QJgWzQ07PoHCj0PncBMEN/zDjQ7r7lu76NIYuhL7BtvXLPzHC/P9OzUVy
   ywzDnMA6TUz9ZlYwZm6gY/T1S/wHhl2ZVRFxHWVmOrLB0BsTaadJQ+8DK
   VAztLZNp5Oc9F/TvtquhoxCENZ2VO4S8ZgyNX8yH2hH+malvhvq7n/LHw
   MieLx24/Y8OfOKKuY1M4bqGT79YxttANAfEBjysn9Dgpeob1wtjkl9bKX
   pTfwrYDjDh4iEr4yTIzV80WrmoxE8TNmsebNFTdAdjCeK0pTWn5ogmxJO
   g==;
X-CSE-ConnectionGUID: P9g06sy3QiSWgJ+CLXT5nA==
X-CSE-MsgGUID: PPuSneqkSCiKFMVARH6ehw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5542260"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5542260"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 18:19:08 -0800
X-CSE-ConnectionGUID: fudlSpvoTharhR6Rfu/uxA==
X-CSE-MsgGUID: Ybi4g0SlTNqMV2adBVv5tg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15069369"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 07 Dec 2026 18:19:05 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaknG-000000005jq-32oF;
	Tue, 08 Dec 2026 02:19:02 +0000
Date: Tue, 08 Dec 2026 03:18:29 +0100
From: kernel test robot <lkp@intel.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Andrew Lunn <andrew@lunn.ch>
Subject: [linux-next:master 16972/17698]
 arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb:
 /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible:
 ['aspeed,ast2600-lhc']
Message-ID: <20261208031657.qllGl86K-lkp@intel.com>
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
head:   065bc586f60ad077f3887e9d1ebf3b8b9600aecf
commit: db4239447ba3e9e6a9a3adbfe88fc8dd6821d149 [16972/17698] ARM: dts: aspeed: Add Intel AVCRP BMC
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261208/20261208031657.qllGl86K-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208031657.qllGl86K-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208031657.qllGl86K-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/aspeed/aspeed-g6.dtsi:640.36-644.7: Warning (unique_unit_address_if_enabled): /ahb/apb/lpc@1e789000/reset-controller@98: duplicate unit-address (also used in node /ahb/apb/lpc@1e789000/uart-routing@98)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb: /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2600-lhc']
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb: /ahb/apb/bus@1e7a0000/syscon@0: failed to match any schema with compatible: ['aspeed,ast2600-i3c-global', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
