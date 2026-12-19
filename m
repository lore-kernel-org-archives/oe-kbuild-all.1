Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675446;
	b=RoC1/6dBKN+QDPPrFsN4j9mkeaOUxgFHyCt62HN63AL2170BpamEk5+pWPjcO0tv+dZx
	 oMOuGMYooL12BFOarFE4tLctvOV9WkRwp3mnYO8iMyCusYnRDmPR+UMXlEJZbxB+celn0
	 9A/+4KavD63lBnhtfSi9ea1x8a4zzjZdaMFIEdebhFJOCV0cDeYlLfqAgk0kaitVCzZsC
	 /WmD9S51qK15C+UQ7kJeAwXi4J2T4RyXSp+/jxqx+9NrFQyBk2WRzmgIaDiDwuLbCs71a
	 FaPYbEDyLS4O1uWyXz2VAHH3CL+elnpKIlRQ7od8HVxTMG0NFkbMPZC5G0lY3AMdSDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675446;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=lbFRqZQP5A68i0MyvxnY5Hr0a6seeN31jVhSuRNefHs=;
	b=Qog3gHSy0/Jb+owPE0xgHgACNeoXysOgZTCiiJZTyfyC3DfveBf57j/mCV3pkt8BHfJl
	 xFRYNudLpFLxYo4u7wEmASg9n+9Hd+AkyyNZTczfjNhPwlynbsBZAhcu1lZZScmbuGDP3
	 y4/imuIino62pMLI9ULFtu8aoZVU1UfjMmgSlLq+rtnp7ZZw0ZU1UmteFqqv6oLUHlfDY
	 S87u42JE4yAi6nUAfR9U/u2AmVrCufVjYJBDPf/+09o6XypERNHZd0eQZmBYZpzXB3ALB
	 /yIUVCUCzBzEjF8cIVeg2HAR1y7exzEHjaMqrB4EtwghBdRnhHWGydHPHNc7DS5ANdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a6uNDrs8;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60306606A32F
	for <oe-kbuild-all@lists.linux.dev>; Sat, 19 Dec 2026 10:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60306606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a6uNDrs8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797675444; x=1829211444;
  h=date:from:to:cc:subject:message-id;
  bh=lbFRqZQP5A68i0MyvxnY5Hr0a6seeN31jVhSuRNefHs=;
  b=a6uNDrs8ot5yix2yA/+VBYG4FyElSc1LEEEpUuO6nlM2Aq2wp87Y1rh3
   Q2/1X1bAz4C/tR7uXl7WVvFV9PARvJhhlkvPCO9GcG37/U9HS7yLmLRXZ
   vO8QhUYFczuWHCCuI2+b2jL+hp+LMjM4FtpC40TuUN2sTSec5gqbFluaC
   zU0F4fZiBSNZxBHVYt11VJVNWH3EZboWQRDKuSX/cyFmrVwHqekVQRWBI
   LnogvUBZXA1RbZV4xvpiCAJ2izimQUz8EVr9kZE0aScuafeDR73vFABP7
   Wa8ETgukIf5pRH3b7xZ2PROLVz6EkfMhrwXgibqR6wDJG2ckAG4C0CZTg
   A==;
X-CSE-ConnectionGUID: XSyHTr9GTqSyZhI+S+nh1w==
X-CSE-MsgGUID: 4+aq0bvhRESadc6SNciquQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6770045"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6770045"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 02:17:24 -0800
X-CSE-ConnectionGUID: UeqnLy1VS5GqicjGx+9dyA==
X-CSE-MsgGUID: lduA+ANVSNqr0c9Tz0kE5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="20209938"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 19 Dec 2026 02:17:23 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xerVA-000000004vd-3jES;
	Sat, 19 Dec 2026 10:17:20 +0000
Date: Sat, 19 Dec 2026 11:16:22 +0100
From: kernel test robot <lkp@intel.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [paulmckrcu:dev.2026.12.11a 66/68] WARNING: modpost:
 vmlinux: section mismatch in reference: __rcu_read_lock+0x60 (section:
 .text.unlikely) -> initcall_level_names (section: .init.data)
Message-ID: <20261219110756.CaVpf9q1-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/paulmckrcu/linux dev.2026.12.11a
head:   041b5f1806a331da9d8df8deeeac612c38ebcfd7
commit: c834e2ed6918efd5fca0f780aa8b255e3f20f65e [66/68] rcu: Inline PREEMPT_RCU __rcu_read_lock() and __rcu_read_unlock()
config: xtensa-randconfig-r2309-20261218 (https://download.01.org/0day-ci/archive/20261219/20261219110756.CaVpf9q1-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219110756.CaVpf9q1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261219110756.CaVpf9q1-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

>> WARNING: modpost: vmlinux: section mismatch in reference: __rcu_read_lock+0x60 (section: .text.unlikely) -> initcall_level_names (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: __arch_xprod_64+0xc4 (section: .text.unlikely) -> initcall_level_names (section: .init.data)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
