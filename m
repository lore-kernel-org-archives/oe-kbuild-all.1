Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540493;
	b=M4FFjZIR52ycYe3hkNkfbPFKa71sBhfstCHRhN0XXYHUPiAA9iRvuSfF3GXq7ELoYYSV
	 vdcX4GbTqL/a6z8GMXMGHclyhD5E//7QhV+6j6yu9tvzLkDMHtmws5RV+GQyau63I0Oki
	 WqfD2kQ95Fiwm2+eLDnuxs3zY9t+pW7Q+0Jh9LSNdsytQTJxeqs5euBlobHA1pUx7zYqk
	 sNLs9co4rENlaV6yyHXyNeiwSkeYqqN4JGMN6BI25YMqPLZgnH+nfK4Rv65c9oY8K1+of
	 Ph1wEFcxf2St2572kciKMjuERopxKoc9OqXQNCGAGZTtwwTBeiir5/NiiOaD1sD6QAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540493;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TTPASsDR/4qTLoYY7wTLEm21AVM1qr35/HOeZBOmzr4=;
	b=QHXAM7go2dE9yySlkdLjfJrLcMb2CbvaWjF8sqXV+F24H3S+yKjGRKa6qeP9MJ5R8SD1
	 wxxIn1EpHSxk6im0/DXOpD1iHgBDQhufChj5aTnERt4vmAOlx/yssgvy7tw/lCJRHk4uf
	 oaHWIZ1tynCVSXfqR4y79im4CmSyGLilVWk6Jjda1TXrkwbXBY1+ZmhSFmv3A84hSMut7
	 z8UYAgVgqglbYKLOMYS4c74k0MvructBcAY2uEbjbvM4kdxKtmdBTMfk7HXDBWk44U5Vm
	 f4E8T7ij36DFOoNSUomW67SHCoF0HKF9O3RvSheFTNsZb07bR0xiSKwkbgGePsF2UFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YWEym2GG;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74588606A32C
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 20:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74588606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YWEym2GG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797540493; x=1829076493;
  h=date:from:to:cc:subject:message-id;
  bh=TTPASsDR/4qTLoYY7wTLEm21AVM1qr35/HOeZBOmzr4=;
  b=YWEym2GGlmWlSD5CxHfWvBmewLez7F06TpZfeUFERj0inLvepwK6Sq1p
   bZi+bIGVnRpLON2SEav4cleXC2+/JQgUnUNyq/EV4aOLER3r+zKX6Z0fU
   h7fV7vnSUF4unzO4SYGD4mPwNpFk4a8NOtq9/+5DOv+5P8ZWRi8vWeY4k
   gCm6l2HoAkam7ZemZ3lo9X7LBz/A1oaEpDu8BBnoLu82A4AZ7Q4VsxXAF
   1pZEEGQdAoNlThHUUnMTzXJO1Ri6GjZb85KGjV2al1Q4JKHa7Z4H7Rwqs
   9vZ00HCiS3Knu3rdg2JHXMVjBwXL6vQlbWU80iJV0u49nuqJfDzh1jCvf
   w==;
X-CSE-ConnectionGUID: PVYODJPnQemJc1jGByA3Hw==
X-CSE-MsgGUID: YIO1FrN6RGyNqOiwUTa+0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6598456"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6598456"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:48:12 -0800
X-CSE-ConnectionGUID: bzn425VHRMyz/9bf9pAFQw==
X-CSE-MsgGUID: Nv0m2nylRoCMa4rGQCzAFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17904411"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 17 Dec 2026 12:48:11 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeIOW-000000004FV-3FVN;
	Thu, 17 Dec 2026 20:48:08 +0000
Date: Thu, 17 Dec 2026 21:47:37 +0100
From: kernel test robot <lkp@intel.com>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 47/65]
 WARNING: modpost: vmlinux: section mismatch in reference: list_add_tail+0x1d
 (section: .text) -> 0x5a460 (section: .init.data)
Message-ID: <20261217214408.1x8LeKdP-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/srivatsabhat/linux.git prototype/cascaded-cpu-bring-up
head:   b8786df5bb431e2f25debfae6c82e0864550202f
commit: 5a0fb3a77a361656780fdd57830d17b8f064f4ff [47/65] smpboot: distribute boot idle-task creation across online CPUs
config: x86_64-randconfig-2200-20261217 (https://download.01.org/0day-ci/archive/20261217/20261217214408.1x8LeKdP-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217214408.1x8LeKdP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217214408.1x8LeKdP-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

>> WARNING: modpost: vmlinux: section mismatch in reference: list_add_tail+0x1d (section: .text) -> 0x5a460 (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: list_add_tail+0x2f (section: .text) -> 0x5a460 (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: list_add_tail+0x3b (section: .text) -> 0x5a45c (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: list_add_tail+0x59 (section: .text) -> 0x5a458 (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: list_add_tail+0x6f (section: .text) -> 0x5a458 (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: list_add_tail+0x7f (section: .text) -> 0x5a460 (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: list_add_tail+0x8b (section: .text) -> 0x5a45c (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: list_add_tail+0xa8 (section: .text) -> 0x5a458 (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: list_add_tail+0xf8 (section: .text) -> 0x5a458 (section: .init.data)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
