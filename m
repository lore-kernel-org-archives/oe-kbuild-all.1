Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574949;
	b=t2RwHclXmfR4KuJCt+qdWnnSxK54xxRckgLZM20pjfYHxkWP7KgikIdMBQOxJmjf7Zdi
	 oV7w/SAKlaNepNJ62n2z7rVql97n9vzpATSndSCVnHrSoODqQY2SqifBPvJseAd+t/GSR
	 bXP2GMzyXMX3R2Bj5reOYX31YMr4C70KFCdVzLHB3OKui9gjJNhJdON6t6XGv/QtTWYOB
	 +bbqU58Vs8SPA4O2QGUisehV9Cmqo33ITk6+XsSv6fXkcLKvnfqU3BhQR4OigGkrVhtmg
	 O1AvvRp4py5f0A0x2VP6ExC+UxmxcpcIE2GccNG4z2LTzGhmOMt0oZieGzpiKMe/qjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574949;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=02ZoE74v3vmbtqNTvN9lUeQHSh5Hh8UiCMBlfQNgLns=;
	b=sc2IufT830wlVyHeSDY8ULxPandp7wx/I9lAgzpOM+XbD5xWEyCEADuOulK90pt8JTN1
	 RRpw+4WIR6z4p9roVGY9OxF57jJMjrBfwHoU+2Vw3NEpWnyicvRBMzR6as6NKLLLjGR3H
	 kcp8v+AVlUCNb6iFAZXu5CVJJQX+jdHEqRJ1sap7VREBU7BJCWWzY8xzo+vp8AccqkjZf
	 3djzqa26Y9T82dGNCOrRUcaUaGiXBrWoiz0aZURjRic2ewRA5Y4bbWUkkq4wtHhBy9ZkC
	 crD0DfnTSxtxsxShb4hWcIfoprwGixZqL3wwQlr2TS05iQobKGOO4/wzL8Q2b++GiLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YpWbYLuP;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0ACE606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 20:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0ACE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YpWbYLuP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798574948; x=1830110948;
  h=date:from:to:cc:subject:message-id;
  bh=02ZoE74v3vmbtqNTvN9lUeQHSh5Hh8UiCMBlfQNgLns=;
  b=YpWbYLuPSpmZCpuQqVI2quISHBmC4RwE9KZP9f9/sqfDEBQ+WlZOchQn
   KNsbzGHu1gmyVZYIapJUWZyaJ/UXHD3SxRHH2gPI5i6cqMAR0fpsa6UAb
   gsbHOjqnZjV8B2YVDt8XOGHanGGL4//UgIqoiAgWzjpv3hyH7q8ArJYx0
   G23rP7XS/J1SnE8TrJADM5/blQcPrd17C82IzpUQie9UVuo86sikG/FhF
   OrbnBq4eLHytkIW6em04dtJvRfj+Egt7m5of/uffUIj9yk/uK5VWSlIQ+
   CZeAOXmjpE/qNawXmITq2e6PY9/EtTVXuhQNQX3gJEQpxCILCviEGKp9u
   g==;
X-CSE-ConnectionGUID: cgryZflaS9Cj9S7tl0Z3lQ==
X-CSE-MsgGUID: 9+/U3gLPRiucnBtwfAiJ3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7645861"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7645861"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 12:09:07 -0800
X-CSE-ConnectionGUID: BLvzpW6KReuwrUIK0sK+sg==
X-CSE-MsgGUID: C79vyX15TQ6EyEaXAZ1yOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20383585"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 29 Dec 2026 12:09:06 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xidVH-000000004Kd-3qCA;
	Tue, 29 Dec 2026 20:09:03 +0000
Date: Tue, 29 Dec 2026 21:08:34 +0100
From: kernel test robot <lkp@intel.com>
To: steven@liquorix.net
Cc: oe-kbuild-all@lists.linux.dev
Subject: [zen:7.4/bbr3 1/2] ERROR: modpost: net/ipv4/tcp_bbr3.ko:
 symbol '__udivdi3' undefined!
Message-ID: <20261229210657.NLtHg2kA-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Oleksandr,

First bad commit (maybe != root cause):

tree:   https://github.com/zen-kernel/zen-kernel 7.4/bbr3
head:   0451bf49c4988fadfcb90b16b71e1fa5c6bb9a48
commit: 10fbba8dbfc5d8663fcac470093c7062b55ffcc5 [1/2] tcp/bbr3: add BBRv3 congestion control
config: sh-allmodconfig (https://download.01.org/0day-ci/archive/20261229/20261229210657.NLtHg2kA-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229210657.NLtHg2kA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229210657.NLtHg2kA-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: drivers/net/mdio/mdio-cavium.ko: symbol '__delay' undefined!
ERROR: modpost: drivers/media/i2c/tc358746.ko: symbol 'devm_of_clk_add_hw_provider' undefined!
ERROR: modpost: drivers/media/i2c/tc358746.ko: symbol 'devm_clk_hw_register' undefined!
ERROR: modpost: drivers/media/i2c/tc358746.ko: symbol 'of_clk_hw_simple_get' undefined!
>> ERROR: modpost: net/ipv4/tcp_bbr3.ko: symbol '__udivdi3' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
