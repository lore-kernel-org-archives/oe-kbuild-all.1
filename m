Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981054;
	b=BhWGBJLn4VJIArRBNTShjIum5hcc4qQ+FePr1EQ37NJaiHZoBi7exQ4dcsYMt2aOB86I
	 q5SKse5EVezmPDOj1Q+ctVU/d1qLMxI0VKbeFmNz01BmVaLC7Tr8fgsrVnjnVlqjowujI
	 MyrXklXxVqLzm3VMVBDRP5lQLr7kvvoLuZwxp3hu8XWkllqvHIqsV52d2wb9UnTFMLpLx
	 TxTRp1FRh7mixYSTQTvJmK7A/XL8DxZZg/K2W7+sGYoT/oHTyBX+0YATbUMlNufv2TogX
	 P6UJjRqKPI5VkIHnL0SO3rKlwNDvij6CYXS689vUXfDQeoQvdKVmpCoZrRTDXQLDx0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981054;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=x5v80GwhXd9sR8oInG1QsI6MYPTWDPLSwrF/sHlTvnQ=;
	b=UEfHQngRo74/NFF63LVxBRh2q0s+mSzDAxC87uZAO1kkdS+gORU4l3C4JmLtw2sqIJXY
	 ZJtc74UCD0PSEe7AdkCpMwTezStFUQsvR1Vjde7XMpEYtim6bP4RGKnHKImsAMj/FEZWR
	 2C5HmuVDV2b+G6L5IRyTSoNBqwHrYzJTzHdUiY65uIotvVpgUiSMUkJm5GwffK6y3eiCU
	 EdgBz3RUDhYqx8rS8CSzJWvkxbzGM7XoraM6mSQCcLU+In5JiH87JpAWz0hO3huAIt+0/
	 j7wAeSR8AlZLK9kR4W3B5tQ6PzK0t4ov0xeSI3+3UCwjv6AynRXMCcUpWtfA7PjyrEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HNR+RhfD;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 476F6606A31A
	for <oe-kbuild-all@lists.linux.dev>; Fri, 11 Dec 2026 09:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 476F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HNR+RhfD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796981053; x=1828517053;
  h=date:from:to:cc:subject:message-id;
  bh=x5v80GwhXd9sR8oInG1QsI6MYPTWDPLSwrF/sHlTvnQ=;
  b=HNR+RhfDNSU53tNAtqO7lIaOYCKgESEzfCfnL0TrhKXuHKybmP/4TtNy
   aaLVc+eIvILViGdQmUFEjCtHgQc73XGu6RW4Txj2SAtIXclm81mJw7fHo
   g6CKcx3cnZ6Dq/hS8YXuJpbad0Vrd/7aXByNZYysoQNSoZ8mtyKas+ecQ
   V94JeFr7hdqtzHXZj2dk+Or7QQ6XhgTUrOGHU5oyILys1uusV5wGVK98/
   X3EmsQ9Xs/hQ5SBnLfvNJFiI8GFLmD9rseAMjJV0Xzozvot2lQTy2fkQm
   t8k11rA5f1IB1Ld2GV32SYvNBwgjrOGmCnxUA9wZMWJ6wrYbHnt3NW2Cu
   w==;
X-CSE-ConnectionGUID: S6WtFg0YTiG0VBeqqxw1pA==
X-CSE-MsgGUID: lSNkiw4nTQeimUF1lnZDOw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5947428"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5947428"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 01:24:13 -0800
X-CSE-ConnectionGUID: EZreIj8rTMK7ehxocgtWkQ==
X-CSE-MsgGUID: aIQE6nnHQG68mgo93Q0syw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16369050"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 11 Dec 2026 01:24:11 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbwrJ-000000001pf-0zVt;
	Fri, 11 Dec 2026 09:24:09 +0000
Date: Fri, 11 Dec 2026 10:23:59 +0100
From: kernel test robot <lkp@intel.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Andrew Lunn <andrew@lunn.ch>
Subject: [linux-next:master 15672/19707]
 arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb:
 /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible:
 ['aspeed,ast2600-lhc']
Message-ID: <20261211102103.rnD48ajR-lkp@intel.com>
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
head:   0caf783ff13f7742f816097f9beab830026a5983
commit: db4239447ba3e9e6a9a3adbfe88fc8dd6821d149 [15672/19707] ARM: dts: aspeed: Add Intel AVCRP BMC
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261211/20261211102103.rnD48ajR-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211102103.rnD48ajR-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211102103.rnD48ajR-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/aspeed/aspeed-g6.dtsi:640.36-644.7: Warning (unique_unit_address_if_enabled): /ahb/apb/lpc@1e789000/reset-controller@98: duplicate unit-address (also used in node /ahb/apb/lpc@1e789000/uart-routing@98)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb: /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2600-lhc']
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb: /ahb/apb/bus@1e7a0000/syscon@0: failed to match any schema with compatible: ['aspeed,ast2600-i3c-global', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
