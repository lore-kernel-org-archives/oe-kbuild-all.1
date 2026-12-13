Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797186404;
	b=vWyJK+ogqqNPNcp3PWFk6jxARIbZzfaE26JuLIzhDwbc1vgX2zUFtuzq88p0cCQnxrCQ
	 1iaHEzBmJ4DfWah1erZuOfKLHtRMadg8IsUjNSb0CdaTN5U7lPV09/Vx271ldrhKSluTq
	 CyxbJjHCQJ90EHF3rO2EHUncykE1uIUUsixWzqX/ymdQeyXub5/q6mYQg6iIs1QXsv85F
	 /VvBafB9+r5GZo0tfYCvWe9O45GgTEU6B1LPkZP8pn8YrvWvxRYjSMurgAR/ct5r8BXl+
	 LRVR3TNeInH9Cdp+zTau7xMpAK4Rj00EiX8E4uQt0ENbY5SC1JnNUk7XF7XydP57g5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797186404;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=N8UYzgyUTrNMXn6gxafuTeuW5n5vhVUPlhpEuGOg+ZE=;
	b=3aFw2kTH2DJ8msQrf3FLnCPfJVWRRT1s51cmIeJflYiGWIbe9CZllqY24NcIionaKyPA
	 N1pOYtj2DJFVvthxyxmQja8e82ZABNgGkhpzn3x8z2wFsFTlfxHkKhRqht6LTFS/Xdfa5
	 ELRnGdyY4V7To2NvQaQbWmU0Ph6Dj9WKBmPe2hkN4M3JOmXU/0FBl6AyK18Rw3IBsaBKv
	 uhbF0bZx3DusWMUnxus3VesYlbZJ5MV59o1x4nLUsLCdRpnfI1TX9f2Nw7JUAb0TFGj3g
	 RYhWwMIpgjBKbAijZrkdXPvgYe3Ii1ntURxmlT6AHOMuOv6swIOWmQiA6zS+MjWhk6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LKxI906U;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A19D6606A31D
	for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 18:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A19D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LKxI906U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797186402; x=1828722402;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=N8UYzgyUTrNMXn6gxafuTeuW5n5vhVUPlhpEuGOg+ZE=;
  b=LKxI906U4Jqn10NqG1GS7eENjiShCwdFI+cBvA3aRP6FRxr8GSrw6pJ/
   4eOBAIaYF5Djq5X5KqDgJsqtPUEYTDITuUREghJs64vEJNsluOJKPDY8R
   NZS5/ZvrlIXXZjvQ6bjjGsKSSfAadza0asJyQbsHI2eb8OkwsOUqFXfJ4
   kxqtBBX9JDhk1ODwjpXjvXwWMJOGk4mI0TrydUMSCFPzGt4ktqNSWiP+/
   ZPy/9A0SXZ3V4aP2VcXntsgYkkmSgoHHdMk/R15IujkgDAQVWQLsx5JBv
   TvrNZZl1kkAZf/dIgY4xDCYKe1U6T117vA7XjDMbjPCeMWytwUFU/rB/N
   w==;
X-CSE-ConnectionGUID: Jk09Dcm+SdmiTVNAKyYLRg==
X-CSE-MsgGUID: GmiwQ8VjQ26izKkjVL8JXw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6232643"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6232643"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 10:26:42 -0800
X-CSE-ConnectionGUID: Mr3Z6WTYTsWTg/Af1nYhaA==
X-CSE-MsgGUID: 9oZ26zlKTgmIPNM3zs5lOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16433541"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 13 Dec 2026 10:26:40 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcoHO-000000002af-1Out;
	Sun, 13 Dec 2026 18:26:38 +0000
Date: Sun, 13 Dec 2026 19:26:05 +0100
From: kernel test robot <lkp@intel.com>
To: Jim Cromie <jim.cromie@gmail.com>,
 =?utf-8?Q?"=C5=81ukasz?= Bartosik" <ukaszb@chromium.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [jimc:dyndbg-maple-clean 54/57]
 include/linux/compiler_types.h:702:38: error: call to
 '__compiletime_assert_718' declared with attribute error: BUILD_BUG_ON
 failed: sizeof(struct _ddebug) < 16
Message-ID: <20261213191836.98zKgrs7-lkp@intel.com>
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

tree:   https://github.com/jimc/linux.git dyndbg-maple-clean
head:   c294f8ff57a11396c71c89929cb3093420d938aa
commit: 0a0a623e99bb925d4a19c07025d93f0e7167882a [54/57] dyndbg: Save _ddebug_site fields into a maple-tree
config: m68k-randconfig-2200-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213191836.98zKgrs7-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213191836.98zKgrs7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213191836.98zKgrs7-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from <command-line>:
   In function 'ddebug_site_tag_key.isra.9',
       inlined from 'desc_modname.isra.13' at lib/dynamic_debug.c:302:1,
       inlined from '__dynamic_emit_prefix' at lib/dynamic_debug.c:1034:10:
>> include/linux/compiler_types.h:702:38: error: call to '__compiletime_assert_718' declared with attribute error: BUILD_BUG_ON failed: sizeof(struct _ddebug) < 16
     _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
                                         ^
   include/linux/compiler_types.h:683:4: note: in definition of macro '__compiletime_assert'
       prefix ## suffix();    \
       ^~~~~~
   include/linux/compiler_types.h:702:2: note: in expansion of macro '_compiletime_assert'
     _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
     ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
    #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
                                        ^~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:51:2: note: in expansion of macro 'BUILD_BUG_ON_MSG'
     BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #condition)
     ^~~~~~~~~~~~~~~~
   lib/dynamic_debug.c:120:2: note: in expansion of macro 'BUILD_BUG_ON'
     BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
     ^~~~~~~~~~~~
   In function 'ddebug_site_tag_key.isra.9',
       inlined from 'ddebug_store_tagged_range.isra.14' at lib/dynamic_debug.c:1730:24,
       inlined from 'ddebug_grow_tree.isra.15' at lib/dynamic_debug.c:1800:4:
>> include/linux/compiler_types.h:702:38: error: call to '__compiletime_assert_718' declared with attribute error: BUILD_BUG_ON failed: sizeof(struct _ddebug) < 16
     _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
                                         ^
   include/linux/compiler_types.h:683:4: note: in definition of macro '__compiletime_assert'
       prefix ## suffix();    \
       ^~~~~~
   include/linux/compiler_types.h:702:2: note: in expansion of macro '_compiletime_assert'
     _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
     ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
    #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
                                        ^~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:51:2: note: in expansion of macro 'BUILD_BUG_ON_MSG'
     BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #condition)
     ^~~~~~~~~~~~~~~~
   lib/dynamic_debug.c:120:2: note: in expansion of macro 'BUILD_BUG_ON'
     BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
     ^~~~~~~~~~~~
   In function 'ddebug_site_tag_key.isra.9',
       inlined from 'ddebug_store_tagged_range.isra.14' at lib/dynamic_debug.c:1730:24,
       inlined from 'ddebug_grow_tree.isra.15' at lib/dynamic_debug.c:1808:2:
>> include/linux/compiler_types.h:702:38: error: call to '__compiletime_assert_718' declared with attribute error: BUILD_BUG_ON failed: sizeof(struct _ddebug) < 16
     _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
                                         ^
   include/linux/compiler_types.h:683:4: note: in definition of macro '__compiletime_assert'
       prefix ## suffix();    \
       ^~~~~~
   include/linux/compiler_types.h:702:2: note: in expansion of macro '_compiletime_assert'
     _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
     ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
    #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
                                        ^~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:51:2: note: in expansion of macro 'BUILD_BUG_ON_MSG'
     BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #condition)
     ^~~~~~~~~~~~~~~~
   lib/dynamic_debug.c:120:2: note: in expansion of macro 'BUILD_BUG_ON'
     BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
     ^~~~~~~~~~~~
   In function 'ddebug_site_tag_key.isra.9',
       inlined from 'ddebug_resolve_site.isra.10' at lib/dynamic_debug.c:313:11,
       inlined from 'ddebug_proc_show' at lib/dynamic_debug.c:1391:2:
>> include/linux/compiler_types.h:702:38: error: call to '__compiletime_assert_718' declared with attribute error: BUILD_BUG_ON failed: sizeof(struct _ddebug) < 16
     _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
                                         ^
   include/linux/compiler_types.h:683:4: note: in definition of macro '__compiletime_assert'
       prefix ## suffix();    \
       ^~~~~~
   include/linux/compiler_types.h:702:2: note: in expansion of macro '_compiletime_assert'
     _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
     ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
    #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
                                        ^~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:51:2: note: in expansion of macro 'BUILD_BUG_ON_MSG'
     BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #condition)
     ^~~~~~~~~~~~~~~~
   lib/dynamic_debug.c:120:2: note: in expansion of macro 'BUILD_BUG_ON'
     BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
     ^~~~~~~~~~~~
   In function 'ddebug_site_tag_key.isra.9',
       inlined from 'ddebug_resolve_site.isra.10.constprop' at lib/dynamic_debug.c:313:11,
       inlined from 'ddebug_match_desc' at lib/dynamic_debug.c:327:2,
       inlined from 'ddebug_change' at lib/dynamic_debug.c:436:9,
       inlined from 'ddebug_exec_query' at lib/dynamic_debug.c:757:11,
       inlined from 'ddebug_exec_queries' at lib/dynamic_debug.c:817:8:
>> include/linux/compiler_types.h:702:38: error: call to '__compiletime_assert_718' declared with attribute error: BUILD_BUG_ON failed: sizeof(struct _ddebug) < 16
     _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
                                         ^
   include/linux/compiler_types.h:683:4: note: in definition of macro '__compiletime_assert'
       prefix ## suffix();    \
       ^~~~~~
   include/linux/compiler_types.h:702:2: note: in expansion of macro '_compiletime_assert'
     _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
     ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
    #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
                                        ^~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:51:2: note: in expansion of macro 'BUILD_BUG_ON_MSG'
     BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #condition)
     ^~~~~~~~~~~~~~~~
   lib/dynamic_debug.c:120:2: note: in expansion of macro 'BUILD_BUG_ON'
     BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
     ^~~~~~~~~~~~
   In function 'ddebug_site_tag_key.isra.9',
       inlined from 'ddebug_resolve_site.isra.10.constprop' at lib/dynamic_debug.c:315:11,
       inlined from 'ddebug_match_desc' at lib/dynamic_debug.c:327:2,
       inlined from 'ddebug_change' at lib/dynamic_debug.c:436:9,
       inlined from 'ddebug_exec_query' at lib/dynamic_debug.c:757:11,
       inlined from 'ddebug_exec_queries' at lib/dynamic_debug.c:817:8:
>> include/linux/compiler_types.h:702:38: error: call to '__compiletime_assert_718' declared with attribute error: BUILD_BUG_ON failed: sizeof(struct _ddebug) < 16
     _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
                                         ^
   include/linux/compiler_types.h:683:4: note: in definition of macro '__compiletime_assert'
       prefix ## suffix();    \
       ^~~~~~
   include/linux/compiler_types.h:702:2: note: in expansion of macro '_compiletime_assert'
     _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
     ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
    #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
                                        ^~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:51:2: note: in expansion of macro 'BUILD_BUG_ON_MSG'
     BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #condition)
     ^~~~~~~~~~~~~~~~
   lib/dynamic_debug.c:120:2: note: in expansion of macro 'BUILD_BUG_ON'
     BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
     ^~~~~~~~~~~~
   In function 'ddebug_site_tag_key.isra.9',
       inlined from 'desc_function.isra.11' at lib/dynamic_debug.c:300:1,
       inlined from 'ddebug_change' at lib/dynamic_debug.c:452:4,
       inlined from 'ddebug_exec_query' at lib/dynamic_debug.c:757:11,
       inlined from 'ddebug_exec_queries' at lib/dynamic_debug.c:817:8:
>> include/linux/compiler_types.h:702:38: error: call to '__compiletime_assert_718' declared with attribute error: BUILD_BUG_ON failed: sizeof(struct _ddebug) < 16
     _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
                                         ^
   include/linux/compiler_types.h:683:4: note: in definition of macro '__compiletime_assert'
       prefix ## suffix();    \
       ^~~~~~
   include/linux/compiler_types.h:702:2: note: in expansion of macro '_compiletime_assert'
     _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
     ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
    #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
                                        ^~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:51:2: note: in expansion of macro 'BUILD_BUG_ON_MSG'
     BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #condition)
     ^~~~~~~~~~~~~~~~
   lib/dynamic_debug.c:120:2: note: in expansion of macro 'BUILD_BUG_ON'
     BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
     ^~~~~~~~~~~~


vim +/__compiletime_assert_718 +702 include/linux/compiler_types.h

eb5c2d4b45e3d2 Will Deacon 2020-07-21  688  
eb5c2d4b45e3d2 Will Deacon 2020-07-21  689  #define _compiletime_assert(condition, msg, prefix, suffix) \
eb5c2d4b45e3d2 Will Deacon 2020-07-21  690  	__compiletime_assert(condition, msg, prefix, suffix)
eb5c2d4b45e3d2 Will Deacon 2020-07-21  691  
eb5c2d4b45e3d2 Will Deacon 2020-07-21  692  /**
eb5c2d4b45e3d2 Will Deacon 2020-07-21  693   * compiletime_assert - break build and emit msg if condition is false
eb5c2d4b45e3d2 Will Deacon 2020-07-21  694   * @condition: a compile-time constant condition to check
eb5c2d4b45e3d2 Will Deacon 2020-07-21  695   * @msg:       a message to emit if condition is false
eb5c2d4b45e3d2 Will Deacon 2020-07-21  696   *
eb5c2d4b45e3d2 Will Deacon 2020-07-21  697   * In tradition of POSIX assert, this macro will break the build if the
eb5c2d4b45e3d2 Will Deacon 2020-07-21  698   * supplied condition is *false*, emitting the supplied error message if the
eb5c2d4b45e3d2 Will Deacon 2020-07-21  699   * compiler has support to do so.
eb5c2d4b45e3d2 Will Deacon 2020-07-21  700   */
eb5c2d4b45e3d2 Will Deacon 2020-07-21  701  #define compiletime_assert(condition, msg) \
eb5c2d4b45e3d2 Will Deacon 2020-07-21 @702  	_compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
eb5c2d4b45e3d2 Will Deacon 2020-07-21  703  

:::::: The code at line 702 was first introduced by commit
:::::: eb5c2d4b45e3d2d5d052ea6b8f1463976b1020d5 compiler.h: Move compiletime_assert() macros into compiler_types.h

:::::: TO: Will Deacon <will@kernel.org>
:::::: CC: Will Deacon <will@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
