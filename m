Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869936;
	b=TleUwjB2usws36PAIQ0IkIVT7IZcjFZk7IiVzEVLs3UINCffmhi2M+Kqf5a28YD3G7RP
	 qgT2xcEhTtqvFkywAgn6RbdkiplAS6VqtgAPK6PRHUCFjOcnpobvfgs1Lbhv1wG85i8Ny
	 yXguthlo+e1jlA7kpLNhgqgEsfZxjJTrMf+qjhePHbzQg2/7cHf50tYBHqvI8koTx9cLq
	 Nr6BZhafqdjmhUnE/ehoJ8xvNf/ygdnIXwhmfuA+7HZuNaLNePbIEFkDqwvBEk81jkDWB
	 /fx7NBhbtn1n54iNJWIXn6wo7Kb2O1I6zCfYk3PjrnraA1/1N3O17uAdfMeAKbRMgtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869936;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=mztLIk9lPNltjKf1xWW/SuwOahJOay+Afx6vOEXcwkQ=;
	b=fsrLdvQlrHrDbhPgkdltJ96quRjIW34cLTC1VujWb9+YSkhThtb0vRQYuWZDaakAQQTl
	 MXAHr6iqqd4Oltx2OgampyBqHkAxV+d7Caea/i0aM8D0mEeo1cMsBiSLFOsnONnjtz72z
	 FG/0BCV0e0aAM/HGw6a6M77E4Z0JqqKUMpUSNV205MEqJCForxMSh4uGKtFEFGyZlakg2
	 3znHnvdh3as4/TWyi8NNVTs39NJ1tqHzS6otkz+hr/K0l3WIwXKV00Wtie+iCznj7eVfY
	 QlI0FBOBztgOiltS/O+Peoa1HPIB64NFyb9JdHMn5tiT3/UjKj85f5elvZan6T5pBow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dugCkblC;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B6E606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 10 Dec 2026 02:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75B6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dugCkblC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796869936; x=1828405936;
  h=date:from:to:cc:subject:message-id;
  bh=mztLIk9lPNltjKf1xWW/SuwOahJOay+Afx6vOEXcwkQ=;
  b=dugCkblCJPMjCF0IFs+Feh+cs0TOdZFhNgZxCtvWurlifTnjrduXo2xv
   wMSzSeuK88D6yT3ErXeG+f7tniDJyRaVcq27Ymg1nlPm9QyPoydL/BFVt
   AnkEUsJefkpO85/vmLP5UoI+30+mdctpXGX90eXfa/4RZC8kWl5JhLp4N
   UwsrCnvk3IfaNWFlrJjzv5H7+LT5p8xUIMbyjmBnpaGGaTaE2AMV6LWyt
   qIj5jEQtMJVEC+g1CZxi32z1Mm1o2CqAy/cKymeQ1KeaAvw8g6kA6SFWZ
   wf0/TqLKXhAARRKg69cPxjvvJ9CDK3tBGJHlsJWmZ55t5PreUWem6HJGd
   g==;
X-CSE-ConnectionGUID: 9cGhsS4yRo2L1cq5/yN8tg==
X-CSE-MsgGUID: bYmn6Ly+SRK2c0PhsrfVEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5902989"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5902989"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 18:32:15 -0800
X-CSE-ConnectionGUID: jfpOq9QhSfy1BKDnO4za1A==
X-CSE-MsgGUID: +HjPf08xTp+yWRiJ1tcCDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15498781"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 09 Dec 2026 18:32:13 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbTx4-000000001Q3-32GY;
	Thu, 10 Dec 2026 02:32:10 +0000
Date: Thu, 10 Dec 2026 03:31:43 +0100
From: kernel test robot <lkp@intel.com>
To: Harith George <harith.g@alifsemi.com>
Cc: oe-kbuild-all@lists.linux.dev, "Rob Herring (Arm)" <robh@kernel.org>
Subject: [robh:alif-e8 3/13] lib/string_helpers.c:1025:9: error:
 implicit declaration of function 'EACH_FORTIFY_FUNC'; did you mean
 'MAKE_FORTIFY_FUNC_NAME'?
Message-ID: <20261210032731.jn2W4hVg-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/robh/linux.git alif-e8
head:   05a79e56fef4f8ee7473cb70e8205cd45d1e430a
commit: f477e4beea2d1ab27d6ed9ef3530eae00eaf618c [3/13] arch: arm: Add mach-ensemble
config: arm-randconfig-2004-20261210 (https://download.01.org/0day-ci/archive/20261210/20261210032731.jn2W4hVg-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210032731.jn2W4hVg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210032731.jn2W4hVg-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

   cc1: warning: arch/arm/mach-ensemble/include: No such file or directory [-Wmissing-include-dirs]
>> lib/string_helpers.c:1018:6: warning: no previous prototype for '__read_overflow2_field' [-Wmissing-prototypes]
    1018 | void __read_overflow2_field(size_t avail, size_t wanted) { }
         |      ^~~~~~~~~~~~~~~~~~~~~~
>> lib/string_helpers.c:1020:6: warning: no previous prototype for '__write_overflow_field' [-Wmissing-prototypes]
    1020 | void __write_overflow_field(size_t avail, size_t wanted) { }
         |      ^~~~~~~~~~~~~~~~~~~~~~
>> lib/string_helpers.c:1025:9: error: implicit declaration of function 'EACH_FORTIFY_FUNC'; did you mean 'MAKE_FORTIFY_FUNC_NAME'? [-Werror=implicit-function-declaration]
    1025 |         EACH_FORTIFY_FUNC(MAKE_FORTIFY_FUNC_NAME)
         |         ^~~~~~~~~~~~~~~~~
         |         MAKE_FORTIFY_FUNC_NAME
>> lib/string_helpers.c:1025:27: error: 'MAKE_FORTIFY_FUNC_NAME' undeclared here (not in a function)
    1025 |         EACH_FORTIFY_FUNC(MAKE_FORTIFY_FUNC_NAME)
         |                           ^~~~~~~~~~~~~~~~~~~~~~
>> lib/string_helpers.c:1029:6: warning: no previous prototype for '__fortify_report' [-Wmissing-prototypes]
    1029 | void __fortify_report(const u8 reason, const size_t avail, const size_t size)
         |      ^~~~~~~~~~~~~~~~
   lib/string_helpers.c: In function '__fortify_report':
>> lib/string_helpers.c:1031:25: error: implicit declaration of function 'FORTIFY_REASON_FUNC' [-Werror=implicit-function-declaration]
    1031 |         const u8 func = FORTIFY_REASON_FUNC(reason);
         |                         ^~~~~~~~~~~~~~~~~~~
>> lib/string_helpers.c:1032:28: error: implicit declaration of function 'FORTIFY_REASON_DIR' [-Werror=implicit-function-declaration]
    1032 |         const bool write = FORTIFY_REASON_DIR(reason);
         |                            ^~~~~~~~~~~~~~~~~~
   In file included from include/linux/kernel.h:27,
                    from lib/string_helpers.c:9:
>> lib/string_helpers.c:1035:45: error: 'FORTIFY_FUNC_UNKNOWN' undeclared (first use in this function)
    1035 |         name = fortify_func_name[umin(func, FORTIFY_FUNC_UNKNOWN)];
         |                                             ^~~~~~~~~~~~~~~~~~~~
   include/linux/minmax.h:92:35: note: in definition of macro '__careful_cmp_once'
      92 |         auto ux = (x); auto uy = (y);                   \
         |                                   ^
   include/linux/minmax.h:121:9: note: in expansion of macro '__careful_cmp'
     121 |         __careful_cmp(min, (x) + 0u + 0ul + 0ull, (y) + 0u + 0ul + 0ull)
         |         ^~~~~~~~~~~~~
   lib/string_helpers.c:1035:34: note: in expansion of macro 'umin'
    1035 |         name = fortify_func_name[umin(func, FORTIFY_FUNC_UNKNOWN)];
         |                                  ^~~~
   lib/string_helpers.c:1035:45: note: each undeclared identifier is reported only once for each function it appears in
    1035 |         name = fortify_func_name[umin(func, FORTIFY_FUNC_UNKNOWN)];
         |                                             ^~~~~~~~~~~~~~~~~~~~
   include/linux/minmax.h:92:35: note: in definition of macro '__careful_cmp_once'
      92 |         auto ux = (x); auto uy = (y);                   \
         |                                   ^
   include/linux/minmax.h:121:9: note: in expansion of macro '__careful_cmp'
     121 |         __careful_cmp(min, (x) + 0u + 0ul + 0ull, (y) + 0u + 0ul + 0ull)
         |         ^~~~~~~~~~~~~
   lib/string_helpers.c:1035:34: note: in expansion of macro 'umin'
    1035 |         name = fortify_func_name[umin(func, FORTIFY_FUNC_UNKNOWN)];
         |                                  ^~~~
   In file included from <command-line>:
   include/linux/compiler.h:165:17: error: '__UNIQUE_ID_y__347' undeclared (first use in this function); did you mean '__UNIQUE_ID_x__346'?
     165 |         __PASTE(__UNIQUE_ID_,                                   \
         |                 ^~~~~~~~~~~~
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
         |                                     ^~~~~~~~~~~~~~~~~~
   include/linux/minmax.h:93:9: note: in expansion of macro 'BUILD_BUG_ON_MSG'
      93 |         BUILD_BUG_ON_MSG(!__types_ok(ux, uy),           \
         |         ^~~~~~~~~~~~~~~~
   include/linux/minmax.h:49:25: note: in expansion of macro 'is_signed_type'
      49 | #define __sign_use(ux) (is_signed_type(typeof(ux)) ? \
         |                         ^~~~~~~~~~~~~~
   include/linux/minmax.h:75:27: note: in expansion of macro '__sign_use'
      75 |         (__sign_use(ux) & __sign_use(uy))
         |                           ^~~~~~~~~~
   include/linux/minmax.h:93:27: note: in expansion of macro '__types_ok'
      93 |         BUILD_BUG_ON_MSG(!__types_ok(ux, uy),           \
         |                           ^~~~~~~~~~
   include/linux/minmax.h:98:9: note: in expansion of macro '__careful_cmp_once'
      98 |         __careful_cmp_once(op, x, y, __UNIQUE_ID(x_), __UNIQUE_ID(y_))
         |         ^~~~~~~~~~~~~~~~~~
   include/linux/compiler_types.h:16:23: note: in expansion of macro '___PASTE'
      16 | #define __PASTE(a, b) ___PASTE(a, b)
         |                       ^~~~~~~~
   include/linux/compiler.h:165:9: note: in expansion of macro '__PASTE'
     165 |         __PASTE(__UNIQUE_ID_,                                   \
         |         ^~~~~~~
   include/linux/minmax.h:98:55: note: in expansion of macro '__UNIQUE_ID'
      98 |         __careful_cmp_once(op, x, y, __UNIQUE_ID(x_), __UNIQUE_ID(y_))
         |                                                       ^~~~~~~~~~~
   include/linux/minmax.h:121:9: note: in expansion of macro '__careful_cmp'
     121 |         __careful_cmp(min, (x) + 0u + 0ul + 0ull, (y) + 0u + 0ul + 0ull)
         |         ^~~~~~~~~~~~~
   lib/string_helpers.c:1035:34: note: in expansion of macro 'umin'
    1035 |         name = fortify_func_name[umin(func, FORTIFY_FUNC_UNKNOWN)];
         |                                  ^~~~
   include/linux/minmax.h:71:17: error: first argument to '__builtin_choose_expr' not a constant
      71 |         (typeof(__builtin_choose_expr(sizeof(ux) > 4, 1LL, 1L)))(ux) >= 0)
         |                 ^~~~~~~~~~~~~~~~~~~~~
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
         |                                     ^~~~~~~~~~~~~~~~~~
   include/linux/minmax.h:93:9: note: in expansion of macro 'BUILD_BUG_ON_MSG'
      93 |         BUILD_BUG_ON_MSG(!__types_ok(ux, uy),           \
         |         ^~~~~~~~~~~~~~~~
   include/linux/minmax.h:70:25: note: in expansion of macro 'statically_true'
      70 | #define __is_nonneg(ux) statically_true( \
         |                         ^~~~~~~~~~~~~~~
   include/linux/minmax.h:50:14: note: in expansion of macro '__is_nonneg'
      50 |         (2 + __is_nonneg(ux)) : (1 + 2 * (sizeof(ux) < 4)))
         |              ^~~~~~~~~~~
   include/linux/minmax.h:75:27: note: in expansion of macro '__sign_use'
      75 |         (__sign_use(ux) & __sign_use(uy))
         |                           ^~~~~~~~~~
   include/linux/minmax.h:93:27: note: in expansion of macro '__types_ok'
      93 |         BUILD_BUG_ON_MSG(!__types_ok(ux, uy),           \
         |                           ^~~~~~~~~~
   include/linux/minmax.h:98:9: note: in expansion of macro '__careful_cmp_once'
      98 |         __careful_cmp_once(op, x, y, __UNIQUE_ID(x_), __UNIQUE_ID(y_))
         |         ^~~~~~~~~~~~~~~~~~
   include/linux/minmax.h:121:9: note: in expansion of macro '__careful_cmp'
     121 |         __careful_cmp(min, (x) + 0u + 0ul + 0ull, (y) + 0u + 0ul + 0ull)
         |         ^~~~~~~~~~~~~
   lib/string_helpers.c:1035:34: note: in expansion of macro 'umin'
    1035 |         name = fortify_func_name[umin(func, FORTIFY_FUNC_UNKNOWN)];
         |                                  ^~~~
   include/linux/minmax.h:71:17: error: first argument to '__builtin_choose_expr' not a constant
      71 |         (typeof(__builtin_choose_expr(sizeof(ux) > 4, 1LL, 1L)))(ux) >= 0)
         |                 ^~~~~~~~~~~~~~~~~~~~~
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
         |                                     ^~~~~~~~~~~~~~~~~~
   include/linux/minmax.h:93:9: note: in expansion of macro 'BUILD_BUG_ON_MSG'
      93 |         BUILD_BUG_ON_MSG(!__types_ok(ux, uy),           \
         |         ^~~~~~~~~~~~~~~~
   include/linux/minmax.h:70:25: note: in expansion of macro 'statically_true'
      70 | #define __is_nonneg(ux) statically_true( \
         |                         ^~~~~~~~~~~~~~~
   include/linux/minmax.h:50:14: note: in expansion of macro '__is_nonneg'
      50 |         (2 + __is_nonneg(ux)) : (1 + 2 * (sizeof(ux) < 4)))
         |              ^~~~~~~~~~~
   include/linux/minmax.h:75:27: note: in expansion of macro '__sign_use'
      75 |         (__sign_use(ux) & __sign_use(uy))
         |                           ^~~~~~~~~~
   include/linux/minmax.h:93:27: note: in expansion of macro '__types_ok'
      93 |         BUILD_BUG_ON_MSG(!__types_ok(ux, uy),           \
         |                           ^~~~~~~~~~
   include/linux/minmax.h:98:9: note: in expansion of macro '__careful_cmp_once'
      98 |         __careful_cmp_once(op, x, y, __UNIQUE_ID(x_), __UNIQUE_ID(y_))
         |         ^~~~~~~~~~~~~~~~~~
   include/linux/minmax.h:121:9: note: in expansion of macro '__careful_cmp'
     121 |         __careful_cmp(min, (x) + 0u + 0ul + 0ull, (y) + 0u + 0ul + 0ull)
         |         ^~~~~~~~~~~~~
   lib/string_helpers.c:1035:34: note: in expansion of macro 'umin'
    1035 |         name = fortify_func_name[umin(func, FORTIFY_FUNC_UNKNOWN)];
         |                                  ^~~~
   lib/string_helpers.c: At top level:
>> lib/string_helpers.c:1041:6: warning: no previous prototype for '__fortify_panic' [-Wmissing-prototypes]
    1041 | void __fortify_panic(const u8 reason, const size_t avail, const size_t size)
         |      ^~~~~~~~~~~~~~~
   cc1: some warnings being treated as errors
--
   cc1: warning: arch/arm/mach-ensemble/include: No such file or directory [-Wmissing-include-dirs]
   mm/kasan/kasan_test_c.c: In function 'kasan_alloca_oob_right':
>> mm/kasan/kasan_test_c.c:1613:14: warning: unbounded use of variable-length array [-Wvla-larger-than=]
    1613 |         char alloca_array[i];
         |              ^~~~~~~~~~~~
   mm/kasan/kasan_test_c.c: In function 'kasan_alloca_oob_left':
   mm/kasan/kasan_test_c.c:1598:14: warning: unbounded use of variable-length array [-Wvla-larger-than=]
    1598 |         char alloca_array[i];
         |              ^~~~~~~~~~~~


vim +1025 lib/string_helpers.c

5c4e0a21fae877 Guenter Roeck 2021-11-02  1015  
c430f60036af44 Kees Cook     2021-04-14  1016  #ifdef CONFIG_FORTIFY_SOURCE
f68f2ff91512c1 Kees Cook     2021-04-20  1017  /* These are placeholders for fortify compile-time warnings. */
f68f2ff91512c1 Kees Cook     2021-04-20 @1018  void __read_overflow2_field(size_t avail, size_t wanted) { }
f68f2ff91512c1 Kees Cook     2021-04-20  1019  EXPORT_SYMBOL(__read_overflow2_field);
f68f2ff91512c1 Kees Cook     2021-04-20 @1020  void __write_overflow_field(size_t avail, size_t wanted) { }
f68f2ff91512c1 Kees Cook     2021-04-20  1021  EXPORT_SYMBOL(__write_overflow_field);
f68f2ff91512c1 Kees Cook     2021-04-20  1022  
475ddf1fce1ec4 Kees Cook     2023-04-07  1023  static const char * const fortify_func_name[] = {
475ddf1fce1ec4 Kees Cook     2023-04-07  1024  #define MAKE_FORTIFY_FUNC_NAME(func)	[MAKE_FORTIFY_FUNC(func)] = #func
475ddf1fce1ec4 Kees Cook     2023-04-07 @1025  	EACH_FORTIFY_FUNC(MAKE_FORTIFY_FUNC_NAME)
475ddf1fce1ec4 Kees Cook     2023-04-07  1026  #undef  MAKE_FORTIFY_FUNC_NAME
475ddf1fce1ec4 Kees Cook     2023-04-07  1027  };
475ddf1fce1ec4 Kees Cook     2023-04-07  1028  
3d965b33e40d97 Kees Cook     2023-04-07 @1029  void __fortify_report(const u8 reason, const size_t avail, const size_t size)
475ddf1fce1ec4 Kees Cook     2023-04-07  1030  {
475ddf1fce1ec4 Kees Cook     2023-04-07 @1031  	const u8 func = FORTIFY_REASON_FUNC(reason);
475ddf1fce1ec4 Kees Cook     2023-04-07 @1032  	const bool write = FORTIFY_REASON_DIR(reason);
475ddf1fce1ec4 Kees Cook     2023-04-07  1033  	const char *name;
475ddf1fce1ec4 Kees Cook     2023-04-07  1034  
475ddf1fce1ec4 Kees Cook     2023-04-07 @1035  	name = fortify_func_name[umin(func, FORTIFY_FUNC_UNKNOWN)];
3d965b33e40d97 Kees Cook     2023-04-07  1036  	WARN(1, "%s: detected buffer overflow: %zu byte %s of buffer size %zu\n",
3d965b33e40d97 Kees Cook     2023-04-07  1037  		 name, size, str_read_write(!write), avail);
475ddf1fce1ec4 Kees Cook     2023-04-07  1038  }
475ddf1fce1ec4 Kees Cook     2023-04-07  1039  EXPORT_SYMBOL(__fortify_report);
475ddf1fce1ec4 Kees Cook     2023-04-07  1040  
3d965b33e40d97 Kees Cook     2023-04-07 @1041  void __fortify_panic(const u8 reason, const size_t avail, const size_t size)

:::::: The code at line 1025 was first introduced by commit
:::::: 475ddf1fce1ec4826c8dda40ec59f7f83a7aadb8 fortify: Split reporting and avoid passing string pointer

:::::: TO: Kees Cook <keescook@chromium.org>
:::::: CC: Kees Cook <keescook@chromium.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
