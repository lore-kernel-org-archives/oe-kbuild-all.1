Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798211810;
	b=zQvAQifJluLA/Sg844A1WT+hM442MXt+McZJip1mCLjaj/X0nb2OYyu/K+itFrWl3e9E
	 hnXIEhcHJM8PMIGQJo14V4EZT68sRSz+KetXNgMXjqr+AttCeO76eTbUQ2QjuVIMdovPa
	 D+PnGUxIXdyo0Zl+KebhyrnCz6d/q4oWJw4uT/igQuixKFMCeDHaPLF5dg5uKvSifJjRI
	 og8JkAaLx1MSe8eU7E/l6iTQkW/yqWGIJSBsUoa6sthoaodWtSwDcZCuKPZZUyVsyNekM
	 Jq4+bkRZ1/TdpYSVtNsKi8UuavDZbKfTNJ/+98kER6L2y4K6CUM7+svJMA7JHyweV4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211810;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=SwfhrPSt3jFsI8120KeGynGPN2n9DmZ2K9q1HFEKvnw=;
	b=a9GQbR3N3Aqz9GlGWd9QlSg1DyP3Nk8vE6eait6yjDBqvJ5drujmQbuhAidoX9V36idJ
	 3JF3uTvLiF85+MgETY8Fki6DAuOPWXJmX1RgX+euRZ70XmW1n3vmg6HTNHZ9gg6QBEOAk
	 xGXB8pWlr1DySX6J/xuQbeXroX86m7ECX5+fiVVBFwFd2lAvLkTD183GnQ/o0nG5m8tiK
	 i9QcsrfKdI3R0mtQOA9TsHR3BB4XRXSgsR1x9UIIGetyGexUggn5uh+iW4aDE2ZApnyMi
	 i50ZyywX+FT1bjrbNGBK5eDifAI8HTko6sFut0EjuV1Yx0i3lc3ZFoTqOwA8/jRWmkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OuKrGFR3;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A77606A31A
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 15:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OuKrGFR3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798211810; x=1829747810;
  h=date:from:to:cc:subject:message-id;
  bh=SwfhrPSt3jFsI8120KeGynGPN2n9DmZ2K9q1HFEKvnw=;
  b=OuKrGFR3CC0Ew6G16iZhkcWDrHhLWFJYnCg+tQuhrh5IM95kl+Wlr+Zc
   MpUxsW3oQUC5KXIn5ExYyfnGr1WDUanNoRN+FyhkT+Y88iM41l6hCf9/a
   Amngx8ZjiB3BSgzIA0u8tEXmrJOnDNmaKZbD6px3MRU9CZ+ePeIu0W6d5
   aMUEbY4UsM6383FNRkWW40ErqJK/frlZcoxLJjDLPTVDQiaxwsbTich7y
   ugDq8zoMU0i+0tMzgPwD5CLWMF+WdNMLar0kCNjBmvIC3olStx5fVQFCz
   0KKg+SrhFRC6RHd8CJifUW3Rk3Kwdz8aoYKjG7LgXwB8VlGp/qc2TGgd7
   A==;
X-CSE-ConnectionGUID: jAUZNp5gTqWlMKqD+60zNw==
X-CSE-MsgGUID: FOcQdesJTZ20+7j+rD1/Rw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7320664"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7320664"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 07:16:50 -0800
X-CSE-ConnectionGUID: 1X7kh3WzTAysenXLCBdSsQ==
X-CSE-MsgGUID: /cp40zFVSE+9NZ5v1ptlhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="19503380"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 25 Dec 2026 07:16:49 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh72D-000000002Rp-3JKQ;
	Fri, 25 Dec 2026 15:16:45 +0000
Date: Fri, 25 Dec 2026 16:15:58 +0100
From: kernel test robot <lkp@intel.com>
To: steven@liquorix.net
Cc: oe-kbuild-all@lists.linux.dev
Subject: [zen:7.4/zen-sauce 4/30] include/linux/bitmap.h:892:12:
 warning: 'state' is used uninitialized
Message-ID: <20261225161306.N9NCzx8Q-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/zen-kernel/zen-kernel 7.4/zen-sauce
head:   753a56fe8d8b703c2ab62468d1553dd569d18249
commit: c00c08ba8f76e747948b631846dfd7ce989cf6bd [4/30] ZEN: Restore CONFIG_OPTIMIZE_FOR_PERFORMANCE_O3
config: sparc-randconfig-r2311-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225161306.N9NCzx8Q-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225161306.N9NCzx8Q-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225161306.N9NCzx8Q-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from drivers/gpio/gpio-xilinx.c:8:
   In function 'bitmap_write',
       inlined from 'xgpio_read_ch' at drivers/gpio/gpio-xilinx.c:91:2,
       inlined from 'xgpio_get' at drivers/gpio/gpio-xilinx.c:137:2:
>> include/linux/bitmap.h:892:12: warning: 'state' is used uninitialized [-Wuninitialized]
     892 |         map[index] &= (fit ? (~(mask << offset)) : ~BITMAP_FIRST_WORD_MASK(start));
         |         ~~~^~~~~~~
   In file included from include/linux/kasan-checks.h:5,
                    from include/asm-generic/rwonce.h:26,
                    from ./arch/sparc/include/generated/asm/rwonce.h:1,
                    from include/linux/compiler.h:394,
                    from include/linux/build_bug.h:5,
                    from include/linux/bits.h:30,
                    from include/linux/bitops.h:6,
                    from include/linux/bitmap.h:8:
   drivers/gpio/gpio-xilinx.c: In function 'xgpio_get':
   drivers/gpio/gpio-xilinx.c:135:24: note: 'state' declared here
     135 |         DECLARE_BITMAP(state, 64);
         |                        ^~~~~
   include/linux/types.h:10:23: note: in definition of macro 'DECLARE_BITMAP'
      10 |         unsigned long name[BITS_TO_LONGS(bits)]
         |                       ^~~~


vim +/state +892 include/linux/bitmap.h

63c15822b8dd02 Syed Nayyar Waris 2024-03-27  856  
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  857  /**
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  858   * bitmap_write - write n-bit value within a memory region
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  859   * @map: address to the bitmap memory region
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  860   * @value: value to write, clamped to nbits
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  861   * @start: bit offset of the n-bit value
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  862   * @nbits: size of value in bits, nonzero, up to BITS_PER_LONG.
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  863   *
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  864   * bitmap_write() behaves as-if implemented as @nbits calls of __assign_bit(),
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  865   * i.e. bits beyond @nbits are ignored:
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  866   *
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  867   *   for (bit = 0; bit < nbits; bit++)
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  868   *           __assign_bit(start + bit, bitmap, val & BIT(bit));
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  869   *
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  870   * For @nbits == 0 and @nbits > BITS_PER_LONG no writes are performed.
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  871   */
ed8cd2b3bd9f07 Yury Norov        2024-07-18  872  static __always_inline
ed8cd2b3bd9f07 Yury Norov        2024-07-18  873  void bitmap_write(unsigned long *map, unsigned long value,
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  874  		  unsigned long start, unsigned long nbits)
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  875  {
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  876  	size_t index;
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  877  	unsigned long offset;
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  878  	unsigned long space;
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  879  	unsigned long mask;
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  880  	bool fit;
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  881  
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  882  	if (unlikely(!nbits || nbits > BITS_PER_LONG))
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  883  		return;
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  884  
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  885  	mask = BITMAP_LAST_WORD_MASK(nbits);
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  886  	value &= mask;
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  887  	offset = start % BITS_PER_LONG;
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  888  	space = BITS_PER_LONG - offset;
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  889  	fit = space >= nbits;
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  890  	index = BIT_WORD(start);
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  891  
63c15822b8dd02 Syed Nayyar Waris 2024-03-27 @892  	map[index] &= (fit ? (~(mask << offset)) : ~BITMAP_FIRST_WORD_MASK(start));
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  893  	map[index] |= value << offset;
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  894  	if (fit)
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  895  		return;
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  896  
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  897  	map[index + 1] &= BITMAP_FIRST_WORD_MASK(start + nbits);
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  898  	map[index + 1] |= (value >> space);
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  899  }
63c15822b8dd02 Syed Nayyar Waris 2024-03-27  900  

:::::: The code at line 892 was first introduced by commit
:::::: 63c15822b8dd02a2423cfd92232245ace3f7a11b lib/bitmap: add bitmap_{read,write}()

:::::: TO: Syed Nayyar Waris <syednwaris@gmail.com>
:::::: CC: David S. Miller <davem@davemloft.net>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
