Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274528;
	b=OAiMvZxPLhSrpa2ZWBhjS01gzI2Qvmm/pWGTjUSHrQLAKg611tX+41cRDLLI6Oqfhip/
	 Xfz5SqBrVDUsarKnKmq4Lhkwrf6kgav9kHTMjsHtbJp+e9RVJuall3uSMB5/EkyoEJImE
	 xUH4Ms92RogJLpElVJtBRf2sJuR5Y5kMilAmIGpYwE8NGRwFtRqbU08619qxsknf17V69
	 UEIJakz0T8D/Y1+dUtdsEh6kBVuo/K7p5vc8Fmao7rzY+XE5UVkCPyinwfyTsbGpbTFTf
	 rGfY4jaN41CQ5+MJRvp3sJsOlUEjeiryN9ZOcHd3SxXGlewf0/o1PZ6tlBEdMPILnpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274528;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3Ay7NT/RcW+z76EdeekSdW00zq6I+uVCSTBjnl9hs80=;
	b=cgUujvbuPwuLUnrkR4U251jWLgdHqiESwKjZ+vtpVjDAxDbheDF7yYNMe68ZTUOuPkgg
	 Lg3K/uoPlcvliQlrIp8Df2jB6+OvtDhf/kmRzrBmziS+oU4ZkkLd/RTwcvcbTARgZZUu6
	 cS69ZC4wOuRI84LInpJDWeUiLYQsJ5r0R2rGha6h1qEVm9j1sHJrye49NWwUTFC03jmM1
	 /C8rJ/ci7M3EcFei9vHj1EzWDJHdRwaT/DX1zKZL8//TprGqDdQx3f/PeXJlfdSg/Z0Hq
	 CANOgSEZzgYTl8NgISrA8X4wTKCHYHwmwFYr8vVw7VOE86V+NNFi4+tR14tLeIcaoiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bjfHIGbj;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6106C606A322
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 05:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6106C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bjfHIGbj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796274528; x=1827810528;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=3Ay7NT/RcW+z76EdeekSdW00zq6I+uVCSTBjnl9hs80=;
  b=bjfHIGbjQo8AiWupEyuuZ9pIJLrEUUMT8H2+e3eVk+t0tlaCoaTAe1ld
   RPhyxq6TePuswvEXaoYNE69OEnxLBhBAWRKe761LCSBJIHp0AmcvEKyxI
   ssGJ24TERhPa0IsJfkuVeeC0f5SWqLajNXyXwmODbBN+AsR14hQ88ehl5
   8QmONQmKkD4Rw3+TmYTLibPyo6no5zfh2XHtOVfY48zScZfvLl5KU4R6S
   mRZwe0mgCQo9RIG+zIl/ewcI4Ss8iTzNr3wuFy551hCWWAn6QMfKWovZc
   /QRxDIOBzoYeQqFX3noJX2AY5hAfzQJ1M2TRDP9N1Hi1q94luA0CGl28O
   g==;
X-CSE-ConnectionGUID: 5lL0QK9NTJKU6GSHanGhdQ==
X-CSE-MsgGUID: aTrq2aZsRfaPhCtIh5XG+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5234551"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5234551"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 21:08:47 -0800
X-CSE-ConnectionGUID: 3hQVPaA2SZ+WxGacNY0pYg==
X-CSE-MsgGUID: Nn9+zkMMR+yS4fYBdQRGsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13535199"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 02 Dec 2026 21:08:45 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYz3i-000000003W6-2dAn;
	Thu, 03 Dec 2026 05:08:42 +0000
Date: Thu, 03 Dec 2026 06:07:47 +0100
From: kernel test robot <lkp@intel.com>
To: Yury Norov <ynorov@nvidia.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: drivers/platform/cznic/turris-omnia-mcu-base.c:230:14:
 sparse: sparse: incompatible types for 'case' statement
Message-ID: <20261203060723.CD2wiA1r-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 09472f591aa0b72c2dd6c693f48b2d6fea66c7ba bitfield: wire __bf_shf to=
 __builtin_ctzll
date:   7 months ago
config: xtensa-randconfig-r2303-20261203 (https://download.01.org/0day-ci/a=
rchive/20261203/20261203060723.CD2wiA1r-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261203/20261203060723.CD2wiA1r-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 09472f591aa0 ("bitfield: wire __bf_shf to __builtin_ctzll")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203060723.CD2wiA1r-lkp=
@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/platform/cznic/turris-omnia-mcu-base.c: note: in included file (=
through arch/xtensa/include/asm/thread_info.h, arch/xtensa/include/asm/curr=
ent.h, include/linux/sched.h, include/linux/ratelimit.h, ...):
   arch/xtensa/include/asm/processor.h:105:2: sparse: sparse: Unsupported x=
tensa ABI
   arch/xtensa/include/asm/processor.h:135:2: sparse: sparse: Unsupported X=
tensa ABI
   drivers/platform/cznic/turris-omnia-mcu-base.c: note: in included file:
   include/linux/turris-omnia-mcu-interface.h:102:51: sparse: sparse: bad c=
onstant expression
   include/linux/turris-omnia-mcu-interface.h:103:51: sparse: sparse: bad c=
onstant expression
   include/linux/turris-omnia-mcu-interface.h:104:51: sparse: sparse: bad c=
onstant expression
   include/linux/turris-omnia-mcu-interface.h:135:43: sparse: sparse: bad c=
onstant expression
   include/linux/turris-omnia-mcu-interface.h:136:43: sparse: sparse: bad c=
onstant expression
   include/linux/turris-omnia-mcu-interface.h:158:51: sparse: sparse: bad c=
onstant expression
   include/linux/turris-omnia-mcu-interface.h:159:51: sparse: sparse: bad c=
onstant expression
   include/linux/turris-omnia-mcu-interface.h:160:51: sparse: sparse: bad c=
onstant expression
>> drivers/platform/cznic/turris-omnia-mcu-base.c:230:14: sparse: sparse: i=
ncompatible types for 'case' statement
   drivers/platform/cznic/turris-omnia-mcu-base.c:232:14: sparse: sparse: i=
ncompatible types for 'case' statement
   drivers/platform/cznic/turris-omnia-mcu-base.c:234:14: sparse: sparse: i=
ncompatible types for 'case' statement
   drivers/platform/cznic/turris-omnia-mcu-base.c:230:14: sparse: sparse: E=
xpected constant expression in case statement
   drivers/platform/cznic/turris-omnia-mcu-base.c:232:14: sparse: sparse: E=
xpected constant expression in case statement
   drivers/platform/cznic/turris-omnia-mcu-base.c:234:14: sparse: sparse: E=
xpected constant expression in case statement

vim +/case +230 drivers/platform/cznic/turris-omnia-mcu-base.c

992f1a3d4e88498 Marek Beh=C3=BAn 2024-07-01  226 =20
992f1a3d4e88498 Marek Beh=C3=BAn 2024-07-01  227  static const char *omnia_=
status_to_mcu_type(u16 status)
992f1a3d4e88498 Marek Beh=C3=BAn 2024-07-01  228  {
992f1a3d4e88498 Marek Beh=C3=BAn 2024-07-01  229  	switch (status & OMNIA_S=
TS_MCU_TYPE_MASK) {
992f1a3d4e88498 Marek Beh=C3=BAn 2024-07-01 @230  	case OMNIA_STS_MCU_TYPE_=
STM32:
992f1a3d4e88498 Marek Beh=C3=BAn 2024-07-01  231  		return "STM32";
992f1a3d4e88498 Marek Beh=C3=BAn 2024-07-01  232  	case OMNIA_STS_MCU_TYPE_=
GD32:
992f1a3d4e88498 Marek Beh=C3=BAn 2024-07-01  233  		return "GD32";
992f1a3d4e88498 Marek Beh=C3=BAn 2024-07-01  234  	case OMNIA_STS_MCU_TYPE_=
MKL:
992f1a3d4e88498 Marek Beh=C3=BAn 2024-07-01  235  		return "MKL";
992f1a3d4e88498 Marek Beh=C3=BAn 2024-07-01  236  	default:
992f1a3d4e88498 Marek Beh=C3=BAn 2024-07-01  237  		return "unknown";
992f1a3d4e88498 Marek Beh=C3=BAn 2024-07-01  238  	}
992f1a3d4e88498 Marek Beh=C3=BAn 2024-07-01  239  }
992f1a3d4e88498 Marek Beh=C3=BAn 2024-07-01  240 =20

:::::: The code at line 230 was first introduced by commit
:::::: 992f1a3d4e88498de04b0b13b94705d8540f3d81 platform: cznic: Add prelim=
inary support for Turris Omnia MCU

:::::: TO: Marek Beh=C3=BAn <kabel@kernel.org>
:::::: CC: Arnd Bergmann <arnd@arndb.de>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
