Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267252;
	b=ClngrHlQXen+IaUnFJrm3kVwF4bASCtUs6lZkvU9BJaFLLpgttRZgg5r5hWKhe9AyjhJ
	 BthFtPRnly6Kd/vDS15ZW/7DQuQZpWw84bq+iqetNqwIaYA4wzYpvQP5Isw6bmSLcJTqK
	 8J8YJJIM4CQa6v2kLnL5ZriJWZB8MAlDLEJvSQc7PYROXRpiOhaKrJ7jGqvNZ0TKRx20X
	 /3pOJGN0zCF07qW+RxtRx/98qgIhyVx1JaAYfS3rzJfyDEa6+uy0JF9gvSZSlRevyiJr1
	 60yhTX7jf8upGB4tJH39PNZpKx8hudyqrGqd9EcyPTAGkZszLc6/oNob/PNk7+4Kz/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267252;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=aIZ1d4ir1l1eeuQZRWXB6L9vova7iNIts1RL8Im8PFc=;
	b=5CrEhiCzjcDudKY+e8asQzvgk+qNfQnJZURnTuAqF4UmI0JNjowyJAFRsIC3G54YR06I
	 puTOXz79AfTrhVuoWV/p/ea6bkoYRVphw6SFA/KRPE918f2kHqcDLKJb8qf8/Uueu9X9H
	 vvuVwDmAzR17SMTTgDQVdoVxwgfJxtS13x2akSfvdd1XzUzLhcsZZ76vY3hm7omByhdOr
	 cndf94TibO6GWKEKXSvxqTQCejTyHVmQdS/hWGPpJLgLgr6tIjdFwBFPb0l5tk06AfMS/
	 wmtHXKZXsKtR73WIs+dBDZujR6e++/XR9sbRDMQvGxPSZ4y9WX1uIrMiOsP3LjPRuIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gC7F3HUG;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC2D606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 16:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC2D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gC7F3HUG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797267251; x=1828803251;
  h=date:from:to:cc:subject:message-id;
  bh=aIZ1d4ir1l1eeuQZRWXB6L9vova7iNIts1RL8Im8PFc=;
  b=gC7F3HUGDKeu2w4mhKoB5g4E3XT1Ax429weYhAitlgxFOdrtbptX7lrX
   KG8+NENHgCsUi2uRtHbMfINNMmDahzBJxZFEPF5Bap1UziJWzuJbVMy/h
   xt49GWBZGY8Ljefx/cIMfxEtv3LzIS5nn7c8PygFJ19ok95OjGaa5rCHe
   Ry7DRFPlS90jSBD/6KNpesySHdEOmO/lAB9n4b3FZvKVCnZouW01HCD+f
   IvCWS1EYpKQ4TZ5qrjAB71bAKC7DcpLqTSAuE8IoUThm/5wzTRcNr7Wzx
   QZoi+eJD3dP/+d4+7ennBMLFuJArlOiXfxC/ef11jjatt5qhTUqEic2CW
   Q==;
X-CSE-ConnectionGUID: iLE2VBv+Rkebp62fXq044Q==
X-CSE-MsgGUID: xaJijRMZRJ+DxIHN98izuA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6179561"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6179561"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 08:54:10 -0800
X-CSE-ConnectionGUID: 2fC71UlBRACvHFRbg6Kbeg==
X-CSE-MsgGUID: J7Fr1VD4QyKFmriysDdAMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="18699272"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 14 Dec 2026 08:54:09 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd9JO-000000002w9-3M21;
	Mon, 14 Dec 2026 16:54:06 +0000
Date: Mon, 14 Dec 2026 17:53:15 +0100
From: kernel test robot <lkp@intel.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Andrew Lunn <andrew@lunn.ch>
Subject: [linux-next:master 15689/20321]
 arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dtb:
 /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible:
 ['aspeed,ast2600-lhc']
Message-ID: <20261214174346.pSYw2dsW-lkp@intel.com>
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
commit: ce5f31b375c1471070a046b8c90ed702da6aa2e0 [15689/20321] ARM: dts: aspeed: Add Intel JNCRP BMC
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261214/20261214174346.pSYw2dsW-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214174346.pSYw2dsW-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214174346.pSYw2dsW-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/aspeed/aspeed-g6.dtsi:640.36-644.7: Warning (unique_unit_address_if_enabled): /ahb/apb/lpc@1e789000/reset-controller@98: duplicate unit-address (also used in node /ahb/apb/lpc@1e789000/uart-routing@98)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dtb: /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2600-lhc']
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dtb: /ahb/apb/bus@1e7a0000/syscon@0: failed to match any schema with compatible: ['aspeed,ast2600-i3c-global', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
