Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256809;
	b=fOAncU4gETQfrySJoj3n5Uv5YiK6pQZf3EN6UjaVY8E6mzWKM+15jzuQg0LPQdOKWV2A
	 jxG3jEn3hsbljbQt91mPwGq6HBMvd2ODnSzaoVTCbX58Q9MqR3eQLMJ9AOnZrvfzRTa7F
	 k/x6TtaFrZPfnIUnU+okwu58jFVtKpeBWMlojhVXl2ZW0iwEgTa9oDeEDCcPTBcer2m4/
	 tPmsJG02k91Ku0IhyNy9oiYWHSxuFu4oozoXlYIGqrh4ABQcSzZ5i86puGqqVG5X4gXlq
	 lwPEdVhcoKd2SKm9P4QM5/FJp5LgixjEsQEzrlov1hpP12Lp6wUakkDFlgEepmwfGmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256809;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=WozfNRPduspdTwyau5OjVWr5dKkGOLjxOzbA3/OKBB8=;
	b=MPUzQ1FfDMX9xic/Twr6kPw73aYs00mWwdp45juJTSghc85qKLeuGIlrQpjkzqr1lyIH
	 P0z2BA++Oy6MAD4wtboPUhozY62flK1bn3avuiM5E94yx0+vDf9o+32Jk+tDiWqJnG0iR
	 03v3CrcaxqBTjSEXquc6dY6MHy14o2s4BoQQb0VTQYALvddoaqFS8vmSeQCXDsYtK80DO
	 Wlf5FFs95/SDeR0REA2OgeILtkKROjZLtL9BNUQZ2h2x8I7gMgFVFiKu1OT/1/eQw4UG+
	 L7i4AfgofxdFxD4LQYQrvAICitAm/7hxedLHAhwNLcK+gtieLOL0ub386iTYfIXTvLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QHnZkQHi;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24552606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 14:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24552606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QHnZkQHi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797256810; x=1828792810;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=WozfNRPduspdTwyau5OjVWr5dKkGOLjxOzbA3/OKBB8=;
  b=QHnZkQHip9o+Ki2QX3S1I3N413I6jXycX3j+aPvFzg7nlMbMhVWVOLyv
   TXbjJbWgr3efjGtdH/hiNRHeeOmCqCb25fYvSyY28/Ypq8TTi/y9mEt9I
   VPOssd1Z6J7V7Ju0m0UV7fRv1WkLqdN6CNdcT05k1JYeTSrwkw6uCl6QF
   X7PgKQdDhTleITz3LbsAJPjfUD55GeTGIqKHlSE7D74TKTl2gNVmC3NcK
   ntULV3YML0DVMeG50GPQB/gJIvdvwrq5gmUpBaDmYCp1sax/hEdyJXT83
   OhDeVd1rVxrHoe9l5nU8VqiGOyInXoT0QCP1lfsmhmTYDssv27H/CTIFU
   Q==;
X-CSE-ConnectionGUID: cmg6zlB4QHipsPztFG2QlA==
X-CSE-MsgGUID: tnVpaFa8Q32nVZ+dzUjeAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6253071"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6253071"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:00:08 -0800
X-CSE-ConnectionGUID: Nbr6079LR4mUvyL19k54Bg==
X-CSE-MsgGUID: vSB1HO5eRceS27ceG4VD+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16850074"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 14 Dec 2026 06:00:06 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd6ay-000000002ti-1AuH;
	Mon, 14 Dec 2026 14:00:04 +0000
Date: Mon, 14 Dec 2026 15:00:01 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh"?= <thomas.weissschuh@linutronix.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/time-compat-ifdef 3/3]
 include/linux/build_bug.h:80:41: error: static assertion failed:
 "IS_ENABLED(CONFIG_COMPAT)"
Message-ID: <20261214145715.RUr9LfPo-lkp@intel.com>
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
Content-Type: text/plain; charset=us-ascii

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/time-compat-ifdef
head:   eb29cac89214a87913907a1cb3524c3004e0cf17
commit: eb29cac89214a87913907a1cb3524c3004e0cf17 [3/3] validate
config: alpha-randconfig-2200-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214145715.RUr9LfPo-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 12.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214145715.RUr9LfPo-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214145715.RUr9LfPo-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/init.h:5,
                    from include/linux/printk.h:6,
                    from include/asm-generic/bug.h:31,
                    from arch/alpha/include/asm/bug.h:23,
                    from include/linux/bug.h:5,
                    from include/linux/mmdebug.h:5,
                    from include/linux/mm.h:7,
                    from kernel/time/itimer.c:8:
>> include/linux/build_bug.h:80:41: error: static assertion failed: "IS_ENABLED(CONFIG_COMPAT)"
      80 | #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
         |                                         ^~~~~~~~~~~~~~
   include/linux/build_bug.h:79:34: note: in expansion of macro '__static_assert'
      79 | #define static_assert(expr, ...) __static_assert(expr, ##__VA_ARGS__, #expr)
         |                                  ^~~~~~~~~~~~~~~
   include/linux/compat.h:107:9: note: in expansion of macro 'static_assert'
     107 |         static_assert(IS_ENABLED(CONFIG_COMPAT));                               \
         |         ^~~~~~~~~~~~~
   include/linux/compat.h:56:9: note: in expansion of macro 'COMPAT_SYSCALL_DEFINEx'
      56 |         COMPAT_SYSCALL_DEFINEx(2, _##name, __VA_ARGS__)
         |         ^~~~~~~~~~~~~~~~~~~~~~
   kernel/time/itimer.c:141:1: note: in expansion of macro 'COMPAT_SYSCALL_DEFINE2'
     141 | COMPAT_SYSCALL_DEFINE2(getitimer, int, which,
         | ^~~~~~~~~~~~~~~~~~~~~~
>> include/linux/build_bug.h:80:41: error: static assertion failed: "IS_ENABLED(CONFIG_COMPAT)"
      80 | #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
         |                                         ^~~~~~~~~~~~~~
   include/linux/build_bug.h:79:34: note: in expansion of macro '__static_assert'
      79 | #define static_assert(expr, ...) __static_assert(expr, ##__VA_ARGS__, #expr)
         |                                  ^~~~~~~~~~~~~~~
   include/linux/compat.h:107:9: note: in expansion of macro 'static_assert'
     107 |         static_assert(IS_ENABLED(CONFIG_COMPAT));                               \
         |         ^~~~~~~~~~~~~
   include/linux/compat.h:58:9: note: in expansion of macro 'COMPAT_SYSCALL_DEFINEx'
      58 |         COMPAT_SYSCALL_DEFINEx(3, _##name, __VA_ARGS__)
         |         ^~~~~~~~~~~~~~~~~~~~~~
   kernel/time/itimer.c:397:1: note: in expansion of macro 'COMPAT_SYSCALL_DEFINE3'
     397 | COMPAT_SYSCALL_DEFINE3(setitimer, int, which,
         | ^~~~~~~~~~~~~~~~~~~~~~


vim +80 include/linux/build_bug.h

bc6245e5efd70c Ian Abbott       2017-07-10  61  
6bab69c65013be Rasmus Villemoes 2019-03-07  62  /**
6bab69c65013be Rasmus Villemoes 2019-03-07  63   * static_assert - check integer constant expression at build time
6ffd853b0b10e1 Randy Dunlap     2026-03-01  64   * @expr: expression to be checked
6bab69c65013be Rasmus Villemoes 2019-03-07  65   *
6bab69c65013be Rasmus Villemoes 2019-03-07  66   * static_assert() is a wrapper for the C11 _Static_assert, with a
6bab69c65013be Rasmus Villemoes 2019-03-07  67   * little macro magic to make the message optional (defaulting to the
6bab69c65013be Rasmus Villemoes 2019-03-07  68   * stringification of the tested expression).
6bab69c65013be Rasmus Villemoes 2019-03-07  69   *
6bab69c65013be Rasmus Villemoes 2019-03-07  70   * Contrary to BUILD_BUG_ON(), static_assert() can be used at global
6bab69c65013be Rasmus Villemoes 2019-03-07  71   * scope, but requires the expression to be an integer constant
6bab69c65013be Rasmus Villemoes 2019-03-07  72   * expression (i.e., it is not enough that __builtin_constant_p() is
6bab69c65013be Rasmus Villemoes 2019-03-07  73   * true for expr).
6bab69c65013be Rasmus Villemoes 2019-03-07  74   *
6bab69c65013be Rasmus Villemoes 2019-03-07  75   * Also note that BUILD_BUG_ON() fails the build if the condition is
6bab69c65013be Rasmus Villemoes 2019-03-07  76   * true, while static_assert() fails the build if the expression is
6bab69c65013be Rasmus Villemoes 2019-03-07  77   * false.
6bab69c65013be Rasmus Villemoes 2019-03-07  78   */
6bab69c65013be Rasmus Villemoes 2019-03-07  79  #define static_assert(expr, ...) __static_assert(expr, ##__VA_ARGS__, #expr)
6bab69c65013be Rasmus Villemoes 2019-03-07 @80  #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
6bab69c65013be Rasmus Villemoes 2019-03-07  81  
07a368b3f55a79 Maxim Levitsky   2022-10-25  82  

:::::: The code at line 80 was first introduced by commit
:::::: 6bab69c65013bed5fce9f101a64a84d0385b3946 build_bug.h: add wrapper for _Static_assert

:::::: TO: Rasmus Villemoes <linux@rasmusvillemoes.dk>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
