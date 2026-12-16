Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415665;
	b=N1Szk4mUWahT2El5UoCXiIUIT8Y7Sv0ReHL0Hmh5lcnU48EPe9NmrA08m7MHQe4kqJH0
	 R/GVQj1J3Q24Y8pO4kWVr/hZ1zmnCqTLhi/O2Z0xwV+9TAbAY5qJOE+PIPAVVQMAfECay
	 PXKGs1nbA4wmlrf331aKFmA0PD4O2ZCwFC94XrkB7ae4+O80+BePL5UfJjOyH6bLKfAxz
	 ien9A+cjn1ge7qlDWX4dy5I0r1UWht6E/DT54VaCGCqG9ruOEPECYtaRyeHyxfNlxmcFV
	 5xsQ1bc95IwyH99HpM0Sf+2H3QXWTGfg6mz8UZhqnXplTvA7wwjSIkUMVRh8qcXU7hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415665;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=gLAKxhyUqWakSUhh6yGJ0HXJTC8Z/eEfw/e994DNmp8=;
	b=2I7kAGcIpL1mCuK3wm3xPuUjjlQJYYGcMYPAZITqKjOxb5S4+mmzUMLkZMFox1OWRtEX
	 sihoGyUw1ZcUCHAU70z3DwMyFs4T9yjDTme0lhyZRnKKIYimgbhEERiMubOk2vJXHHaBd
	 kdQeVigzVA1zQn0NHbMdiy9Jf60tBYEibyEGSKJQrk+MlESWJNdLkj0Bzf1n1zJM6hy6o
	 BdThGbOLCKek8+sZ+cZFgbgTNKOP7Bi72AkX5lakMX70olT7/1VnvbE0Qln9pqsYcoo5X
	 Ar4JBrXD8IN8GgmorD5CI0wnW34XKWDttW97hT6622gFp3Dy0lXSARJexaaqBcHJRvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RssWLQUq;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7131F606A31F
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 10:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7131F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RssWLQUq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797415664; x=1828951664;
  h=date:from:to:cc:subject:message-id;
  bh=gLAKxhyUqWakSUhh6yGJ0HXJTC8Z/eEfw/e994DNmp8=;
  b=RssWLQUqAYptbrVt1RG0jicCkU54nyPaTDjlVKHiG+jIBxXsYJl6Y/Pw
   6AZBqNji9kB80A3mJ6yMSks+pE3z8jazUuinajRfLEtyq2jf7+mdBirJ5
   R7i7uzKapgNPjpDUVOEvzRgt5SALOHhXX9NnkPmQXvm2wQ1OASc/8kUFL
   SnQI/JHxX7AabJPn9Jar2RyFaMyGJe1y4FQSCGbugkPsSkDojAjuKN+84
   zvaIlE0NVR8NCcBt/qLIYOeuTPGVEX86ilNy0hxkRVNPbm24ypaArTeK+
   xGLeUS/NgkGRZxPi8tzvMYrlqD/EEi62ApoVXl6urnUA9tUstJYqw9vMQ
   A==;
X-CSE-ConnectionGUID: AJgns8BWRhKNbKXqHvHowg==
X-CSE-MsgGUID: N1tZS4VrQ2WRYFN6ejq1gA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6626968"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6626968"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:07:43 -0800
X-CSE-ConnectionGUID: Iap2zzKCRGWx6V5FyeTXAw==
X-CSE-MsgGUID: 7TaTEfv2Scuwr+qXl1hO7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17972079"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 16 Dec 2026 02:07:42 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdlv9-000000003eN-0vku;
	Wed, 16 Dec 2026 10:07:39 +0000
Date: Wed, 16 Dec 2026 11:06:52 +0100
From: kernel test robot <lkp@intel.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Andrew Lunn <andrew@lunn.ch>
Subject: [linux-next:master 14860/21353]
 arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb:
 /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible:
 ['aspeed,ast2600-lhc']
Message-ID: <20261216110322.Bb1Cv51e-lkp@intel.com>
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
head:   25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
commit: db4239447ba3e9e6a9a3adbfe88fc8dd6821d149 [14860/21353] ARM: dts: aspeed: Add Intel AVCRP BMC
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261216/20261216110322.Bb1Cv51e-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216110322.Bb1Cv51e-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216110322.Bb1Cv51e-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/aspeed/aspeed-g6.dtsi:640.36-644.7: Warning (unique_unit_address_if_enabled): /ahb/apb/lpc@1e789000/reset-controller@98: duplicate unit-address (also used in node /ahb/apb/lpc@1e789000/uart-routing@98)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb: /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2600-lhc']
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb: /ahb/apb/bus@1e7a0000/syscon@0: failed to match any schema with compatible: ['aspeed,ast2600-i3c-global', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
