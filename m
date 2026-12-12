Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090655;
	b=Yl6pFW8Y/ipI7OCKXBteR9tV8nyktw8ot6kychknYyVG+HkCAlIPSoAF8M75UmYxGrVS
	 Niiw4lkUIlZJUj2E5+dCsTRHzn/S6WKILLn7J+WIX6g8YDB3T4/FAPYMzq5DyeOv41woE
	 QjmHdwNJoLTa3F8Xj7uZ7e0c0v1sAhaULfKLoCsmveNFiRq0kxfmEcsFOq5IX4TIdC5Jc
	 TNxlWr07T9DSFl3fD7y9u+Q0R/obBlUG1IGCD1bR7aneTsyCAlhPi/OQCo+1ssAkw4wcF
	 m5HTJ6waCmpVJ6Tp7TMyA0C613kqLq4YIJ8zhk2OQtm2Lq3IBmVtWlD5m9qhZN5FMAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090655;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vW4kTk70rXZDwV4jLBZyrgycJUI1olT3M5CCOWxa8+k=;
	b=hsX+AwHQKpu8pZN2nJBFVs+mlSDLne3sHBmnaR3p6x2IdKuQVzcjr1Iqq4MKiTY93ZcU
	 d6YkBsE/LJzDjifP4IUWZFFAt/7uxDidEsM8Vs2Vj3JSh0TRXzmFFIgo/mBChij7p66OP
	 itK5F7VYcZjQ0ghnrRvqxolRTaM+h8z0v++A7nfHT5lQLIFty+UvqNL/EoGEzf8ufl9MA
	 xfJWAPojrVj4/vyUUKX/Mc+/d/t3H4y7Ls5fiJBdWbTX4+1U5X6zJT/BUHDQCFV7zfjGI
	 KbegrpsC/dJvp5sNUp3v/ojkMdYu6TQFYb+7X++pVRSZplM+2yHtDsHx2VH2mXyHR4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JThLIaWR;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EDC606A31D
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 15:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72EDC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JThLIaWR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797090654; x=1828626654;
  h=date:from:to:cc:subject:message-id;
  bh=vW4kTk70rXZDwV4jLBZyrgycJUI1olT3M5CCOWxa8+k=;
  b=JThLIaWR4FgeIzm7wObGhWYasLnMv0ys8L76Ya8sKYGKpsmMmEshDyoT
   8bsPOKacTY7NzgNOl0/j4AQTYwvxoPqgkyauynoJvTpVBohQQJB674NjW
   f4+NokOGQJ9IV4nvZFbithRvmQKq2FvemZHoaSzK0zdiFIYAevGlxqWaX
   wFh/wCfBqjMgpGIStKn3HM6Cks49rGFq3udRBnS+Tr5/nTxYH/O/antHY
   Z6AEF920Ga8Q+eKRGR6aH/AzsZBgJX6UU0KK8vfuPiAZr/f4V954BPDgE
   hq80M7bkfyQjFJXCXhqgMUTxboJ+XC7bEit6r1/q5wfsH2tZf271sYyJy
   g==;
X-CSE-ConnectionGUID: +Up3NedhT5atIvviuoHPMg==
X-CSE-MsgGUID: mbz10kFUQRes4TPOGnOwSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6007099"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6007099"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 07:50:53 -0800
X-CSE-ConnectionGUID: 4vjgBN+cQrC4N3P60WEkbA==
X-CSE-MsgGUID: PXniKM1qQ9+5lUnfm6k+8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="17772312"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 12 Dec 2026 07:50:51 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcPN2-000000002CB-38W8;
	Sat, 12 Dec 2026 15:50:48 +0000
Date: Sat, 12 Dec 2026 16:50:37 +0100
From: kernel test robot <lkp@intel.com>
To: Huacai Chen <chenhuacai@loongson.cn>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Arnd Bergmann <arnd@arndb.de>, Jiaxun Yang <jiaxun.yang@flygoat.com>
Subject: arch/loongarch/kernel/time.c:72:33: sparse: sparse: cast
 truncates bits from constant value (3fffffffffff becomes ffffffff)
Message-ID: <20261212164655.hx1jgMZU-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   c7e6e95444f8ce006354c276220cbcf1948d086a
commit: 3d9aba6618d115750729bba2d1f8af180bd7d3bd LoongArch: Adjust build infrastructure for 32BIT/64BIT
date:   8 months ago
config: loongarch-randconfig-r2308-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212164655.hx1jgMZU-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212164655.hx1jgMZU-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3d9aba6618d1 ("LoongArch: Adjust build infrastructure for 32BIT/64BIT")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212164655.hx1jgMZU-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   arch/loongarch/kernel/time.c:41:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
   arch/loongarch/kernel/time.c:54:24: sparse: sparse: undefined identifier '__builtin_loongarch_csrrd_w'
   arch/loongarch/kernel/time.c:57:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
   arch/loongarch/kernel/time.c:74:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
   arch/loongarch/kernel/time.c:87:24: sparse: sparse: undefined identifier '__builtin_loongarch_csrrd_w'
   arch/loongarch/kernel/time.c:89:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
   arch/loongarch/kernel/time.c:102:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
   arch/loongarch/kernel/time.c:117:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
   arch/loongarch/kernel/time.c:141:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
   arch/loongarch/kernel/time.c:241:40: sparse: sparse: undefined identifier '__builtin_loongarch_csrrd_w'
>> arch/loongarch/kernel/time.c:72:33: sparse: sparse: cast truncates bits from constant value (3fffffffffff becomes ffffffff)
   arch/loongarch/kernel/time.c:100:18: sparse: sparse: cast truncates bits from constant value (3fffffffffff becomes ffffffff)
   arch/loongarch/kernel/time.c: note: in included file (through arch/loongarch/include/asm/cpu-info.h, arch/loongarch/include/asm/cpu-features.h, arch/loongarch/include/asm/cmpxchg.h, ...):
   arch/loongarch/include/asm/loongarch.h:1435:1: sparse: sparse: undefined identifier '__builtin_loongarch_csrrd_w'
   arch/loongarch/include/asm/loongarch.h:1435:1: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
   arch/loongarch/kernel/time.c: note: in included file (through arch/loongarch/include/asm/loongarch.h, arch/loongarch/include/asm/cpu-info.h, arch/loongarch/include/asm/cpu-features.h, ...):
   ../lib/gcc/loongarch64-linux/16.2.0/include/larchintrin.h:110:10: sparse: sparse: undefined identifier '__builtin_loongarch_cpucfg'

vim +72 arch/loongarch/kernel/time.c

628c3bb40e9a8c Huacai Chen 2022-05-31  63  
d43f37b73468c1 Bibo Mao    2023-11-21  64  static int constant_set_state_periodic(struct clock_event_device *evt)
628c3bb40e9a8c Huacai Chen 2022-05-31  65  {
628c3bb40e9a8c Huacai Chen 2022-05-31  66  	unsigned long timer_config;
ced7814d3a5c22 Huacai Chen 2025-12-08  67  	u64 period = const_clock_freq;
628c3bb40e9a8c Huacai Chen 2022-05-31  68  
628c3bb40e9a8c Huacai Chen 2022-05-31  69  	raw_spin_lock(&state_lock);
628c3bb40e9a8c Huacai Chen 2022-05-31  70  
ced7814d3a5c22 Huacai Chen 2025-12-08  71  	do_div(period, HZ);
d43f37b73468c1 Bibo Mao    2023-11-21 @72  	timer_config = period & CSR_TCFG_VAL;
d43f37b73468c1 Bibo Mao    2023-11-21  73  	timer_config |= (CSR_TCFG_PERIOD | CSR_TCFG_EN);
81f5d15c48c441 Huacai Chen 2025-12-06  74  	csr_write(timer_config, LOONGARCH_CSR_TCFG);
628c3bb40e9a8c Huacai Chen 2022-05-31  75  
628c3bb40e9a8c Huacai Chen 2022-05-31  76  	raw_spin_unlock(&state_lock);
628c3bb40e9a8c Huacai Chen 2022-05-31  77  
628c3bb40e9a8c Huacai Chen 2022-05-31  78  	return 0;
628c3bb40e9a8c Huacai Chen 2022-05-31  79  }
628c3bb40e9a8c Huacai Chen 2022-05-31  80  

:::::: The code at line 72 was first introduced by commit
:::::: d43f37b73468c172bc89ac4824a1511b411f0778 LoongArch: Implement constant timer shutdown interface

:::::: TO: Bibo Mao <maobibo@loongson.cn>
:::::: CC: Huacai Chen <chenhuacai@loongson.cn>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
