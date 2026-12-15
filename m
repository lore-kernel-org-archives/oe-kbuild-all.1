Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300445;
	b=BgUgSDKm0mxDsLPWDvBQ66vDaobl9ITDY/QbaISjMvPouwPPTCVyX8itNJs240oUTsed
	 QPtJTFyrwnJY01O2JIkePjCqvME+arpMCAGq7WAKgwqpRGKSwnL1eq3E3ryyoR4J8k0B1
	 LnpoAB8T80ncx31kTAYVYiPqvOBAqnQiiXpgKA8OnZi+abwv0g+D88xCQpZ6+Lr5SkxOx
	 Kk3LlakH6OoyeFhn8hJQZKK0VjOg/wUKn911wE34CrkOC8erFadOt/jSXihuvQV2bwJgU
	 Nz1QNrXiRDfVvOamebZvIm1JfMDw8sNvqzWXAm/D9p4dqyuRJAZyeJIeCi6IPsxRS3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300445;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Dko540h6SfIfZvVimtTTEIVL0kOoYrShzMzS7DB/i8Y=;
	b=m4pDa/IlXjh/All74NkkLb+VUUipgSV68GzjakCMzq6ukwnWCawnbjGh8CT+mWbGw9b4
	 jbPWAijcMZp1wZUKkTDEp+iHxLLV6BqGwXIX5qndIByAf3GnC1VHFGo0x2mNMQ7olFQAn
	 CNwHqZFQtAUzStwkD1VlbmJ2HXep27NNwp0wMMaXToVhWvwiv0BdofZGQI4neXx3FKykg
	 tf4x+0PCtdLuBisY7ZDMFzTQclrfxFPXzr2qeQFI/zV8IKaLHZQv06wx1WOdZGc7vke6A
	 4IcimtMEzzgJws2CSvNcO9CwJwUNtFdNhdEHFNdKcNMWuVZ+U2q+MDVISWvTdDYxs5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f3EfflCm;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD24606A682
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 02:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD24606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f3EfflCm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797300446; x=1828836446;
  h=date:from:to:cc:subject:message-id;
  bh=Dko540h6SfIfZvVimtTTEIVL0kOoYrShzMzS7DB/i8Y=;
  b=f3EfflCmJ8gqgfB9/q/p3eMbV7FHBJCQ3k/DLqd8BdUu8QCQ3Av4qFMj
   KUZ/kWM0xlefVozxYhqBg9SSqN/DgXJg3Ezxm5JVGDgZTBi3wi3bJYjqL
   4ZJGgxTfEgMX0XN5rAc+ANnRui3xqVFxW5QQ37mY/v048tL42Aq1cxNcj
   iFZTMYC+Tg4lXYicJFVpx0YepyF+4MBbeTiIIjwrMBYO7fC7mOjjEXHqC
   qyWDcqnL5OAEhunrj59dTsF4SLZNZHu9wUBnlYWlntI/THdnlCZuY6Edj
   xycWOgEYqcz8OaWCK8l5qUv9n0WSIXPFSWI1jEY3TA1ogwKTFdjgE9y7e
   g==;
X-CSE-ConnectionGUID: EgXWv5t6QXq8/s3tXeKvEg==
X-CSE-MsgGUID: YREnfgMITbmYBcX590YQbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6280043"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6280043"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 18:07:25 -0800
X-CSE-ConnectionGUID: R3ltue3eSSCjs6HATliJBQ==
X-CSE-MsgGUID: 95xZN8SrT4CiXTVI4aV7bA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="16620749"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 14 Dec 2026 18:07:24 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdHwn-0000000032z-0fxN;
	Tue, 15 Dec 2026 02:07:21 +0000
Date: Tue, 15 Dec 2026 03:06:56 +0100
From: kernel test robot <lkp@intel.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Andrew Lunn <andrew@lunn.ch>
Subject: [linux-next:master 14989/20828]
 arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb:
 /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible:
 ['aspeed,ast2600-lhc']
Message-ID: <20261215030038.CxlIL1wm-lkp@intel.com>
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
head:   18bc3012f24ca15c0650f707cbaf55e49d3d64f8
commit: db4239447ba3e9e6a9a3adbfe88fc8dd6821d149 [14989/20828] ARM: dts: aspeed: Add Intel AVCRP BMC
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261215/20261215030038.CxlIL1wm-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215030038.CxlIL1wm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215030038.CxlIL1wm-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/aspeed/aspeed-g6.dtsi:640.36-644.7: Warning (unique_unit_address_if_enabled): /ahb/apb/lpc@1e789000/reset-controller@98: duplicate unit-address (also used in node /ahb/apb/lpc@1e789000/uart-routing@98)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb: /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2600-lhc']
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb: /ahb/apb/bus@1e7a0000/syscon@0: failed to match any schema with compatible: ['aspeed,ast2600-i3c-global', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
