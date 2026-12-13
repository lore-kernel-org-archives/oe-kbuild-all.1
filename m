Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193788;
	b=r/zoJzmYcGVbPuax4Q4O91SoyTJ8ubz/3xpgCWy/jACWcIEEPFR1oJkevQTVpkqZUjJk
	 1w0Os95DcjwtPJv8xhRXQBZRfXeUf+8ybnGhHFggOzW9H6Grip/Slp2jqfZy2YIWDDgXC
	 Td4BoeY4xomn86ntv11G5Jg3KUDJ6RyCEbZair9V7LbR2/Ug0bbafKne+bGlLUT1CDmFC
	 IPgYhQ7zb53puNWwK5YwAft1t6sK+8dm4K6sFVRhdduk6w7VnoYwhZHfCRVw4ow1ykHxC
	 Hijku2ublcsrZi0edEdWMgDjOvVgu0MLct69t+DWyN5q1iLgsofEjkUYHJXGkkru+qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193788;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=YYyU1AokJzPEtKANdQVrFpkClxJ/b1+4bQx6bDgHJVU=;
	b=Hqs5B1TtYQbuTYH3ye6ViLZOcmqU+xcY4Y8QGP2lXEMx8kdFTImUZkU1XFZXFlTzXZgz
	 oKC+JJxacoEYrzcYU5Gd2D04AI3rHlV959XBusyZXBUCBaJeT7z10DqmGAnDjY5ourfYu
	 6rjzPmq5xiOc0G6MlL1oykZEW+09hi4RocQa1lp4HnPybv4xrTixBZYQsDcGejg5oLRci
	 KiOuIrGNGu3NwAzeOtUtn5eTwPV4N+fUCvPqh5IxY9V2eYCZUe05dofA6cEvqMUS4XvFa
	 PFlvaXtV30Y0FF9jpPMpdYIH2waCLAst5k7Tyt1nYcMlyaTjpAXdE/bzek03/4R5U2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BzcHTkNb;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CBE606A33A
	for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 20:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19CBE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BzcHTkNb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797193788; x=1828729788;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=YYyU1AokJzPEtKANdQVrFpkClxJ/b1+4bQx6bDgHJVU=;
  b=BzcHTkNb6cuj9qA+7WcigHZ/2HSGrZL6NlxPxlSNjmCIXABPyZUERQIA
   qzjBzb+UPGAiBA2b2vJ8yNRXARP78AIUUQM5EstUkSPLtM9S6xgvvESJr
   HwN1oCOIh0KMlFa5ivfg2I46Wo2Cu9K+9dAZFnsGNJSIm45Z/wRZOLoTn
   GYhMMIW1TXq1jYjoH/ZO2yH8qU8tzQ53pFBbnL0mBveNJ3B6YptATEYuM
   aM7gTRt9NpFSixqVqh+K5TgN+Fez0vaWGC2Qr5aZj6gf2WxzittkH82aN
   Sr9a6fehyPv6SEuENCGAtIGMfNB08kLPGh2tPwyt+ICJWMBmtkgQ7u33g
   A==;
X-CSE-ConnectionGUID: 7RYhC8bnTlydn5YkYgeaQA==
X-CSE-MsgGUID: xtKg928/T1y6rRgM01lg7g==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6238379"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6238379"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 12:29:46 -0800
X-CSE-ConnectionGUID: rT/hHEf7T5WVRx1fRhXOrQ==
X-CSE-MsgGUID: QliWZKvnS3aK38kuzIyNbA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16354016"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 13 Dec 2026 12:29:45 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcqCV-000000002e5-06Iv;
	Sun, 13 Dec 2026 20:29:43 +0000
Date: Sun, 13 Dec 2026 21:29:40 +0100
From: kernel test robot <lkp@intel.com>
To: Jim Cromie <jim.cromie@gmail.com>,
 =?utf-8?Q?"=C5=81ukasz?= Bartosik" <ukaszb@chromium.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [jimc:dyndbg-maple-clean 54/57]
 include/linux/string.h:391:28: warning: argument 1 null where non-null
 expected
Message-ID: <20261213212650.0FACXJmW-lkp@intel.com>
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
config: parisc-randconfig-2000-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213212650.0FACXJmW-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213212650.0FACXJmW-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213212650.0FACXJmW-lkp@intel.com/

All warnings (new ones prefixed by >>):

         |                                             ^
   include/linux/compiler_types.h:683:25: note: in definition of macro '__compiletime_assert'
     683 |                         prefix ## suffix();                             \
         |                         ^~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
         |                                     ^~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:51:9: note: in expansion of macro 'BUILD_BUG_ON_MSG'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #condition)
         |         ^~~~~~~~~~~~~~~~
   lib/dynamic_debug.c:120:9: note: in expansion of macro 'BUILD_BUG_ON'
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^~~~~~~~~~~~
   In function 'ddebug_site_tag_key',
       inlined from 'ddebug_store_tagged_range' at lib/dynamic_debug.c:1730:24,
       inlined from 'ddebug_grow_tree.constprop' at lib/dynamic_debug.c:1800:4:
   include/linux/compiler_types.h:702:45: error: call to '__compiletime_assert_767' declared with attribute error: BUILD_BUG_ON failed: sizeof(struct _ddebug) < 16
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                                             ^
   include/linux/compiler_types.h:683:25: note: in definition of macro '__compiletime_assert'
     683 |                         prefix ## suffix();                             \
         |                         ^~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
         |                                     ^~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:51:9: note: in expansion of macro 'BUILD_BUG_ON_MSG'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #condition)
         |         ^~~~~~~~~~~~~~~~
   lib/dynamic_debug.c:120:9: note: in expansion of macro 'BUILD_BUG_ON'
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^~~~~~~~~~~~
   In function 'ddebug_site_tag_key',
       inlined from 'ddebug_store_tagged_range' at lib/dynamic_debug.c:1730:24,
       inlined from 'ddebug_grow_tree.constprop' at lib/dynamic_debug.c:1808:2:
   include/linux/compiler_types.h:702:45: error: call to '__compiletime_assert_767' declared with attribute error: BUILD_BUG_ON failed: sizeof(struct _ddebug) < 16
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                                             ^
   include/linux/compiler_types.h:683:25: note: in definition of macro '__compiletime_assert'
     683 |                         prefix ## suffix();                             \
         |                         ^~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
         |                                     ^~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:51:9: note: in expansion of macro 'BUILD_BUG_ON_MSG'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #condition)
         |         ^~~~~~~~~~~~~~~~
   lib/dynamic_debug.c:120:9: note: in expansion of macro 'BUILD_BUG_ON'
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^~~~~~~~~~~~
   In function 'ddebug_site_tag_key',
       inlined from 'ddebug_resolve_site.constprop' at lib/dynamic_debug.c:313:11:
   include/linux/compiler_types.h:702:45: error: call to '__compiletime_assert_767' declared with attribute error: BUILD_BUG_ON failed: sizeof(struct _ddebug) < 16
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                                             ^
   include/linux/compiler_types.h:683:25: note: in definition of macro '__compiletime_assert'
     683 |                         prefix ## suffix();                             \
         |                         ^~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
         |                                     ^~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:51:9: note: in expansion of macro 'BUILD_BUG_ON_MSG'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #condition)
         |         ^~~~~~~~~~~~~~~~
   lib/dynamic_debug.c:120:9: note: in expansion of macro 'BUILD_BUG_ON'
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^~~~~~~~~~~~
   lib/dynamic_debug.c: In function 'ddebug_proc_show':
   lib/dynamic_debug.c:1393:9: warning: '%s' directive argument is null [-Wformat-overflow=]
    1393 |         seq_printf(m, "%s:%u [%s]%s =%s \"",
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    1394 |                    trim_prefix(filename), dp->lineno,
         |                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    1395 |                    iter->table->info.mod_name, function,
         |                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    1396 |                    ddebug_describe_flags(dp->flags, &flags));
         |                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   In file included from include/linux/bitmap.h:13,
                    from include/linux/cpumask.h:11,
                    from include/linux/smp.h:13,
                    from include/linux/lockdep.h:14,
                    from include/linux/mutex.h:17,
                    from include/linux/kernfs.h:11,
                    from include/linux/sysfs.h:16,
                    from include/linux/kobject.h:20,
                    from include/linux/module.h:22,
                    from lib/dynamic_debug.c:17:
   In function 'kbasename',
       inlined from 'ddebug_match_desc' at lib/dynamic_debug.c:342:7:
>> include/linux/string.h:391:28: warning: argument 1 null where non-null expected [-Wnonnull]
     391 |         const char *tail = strrchr(path, '/');
         |                            ^~~~~~~~~~~~~~~~~~
   lib/dynamic_debug.c: In function 'ddebug_match_desc':
   include/linux/string.h:180:15: note: in a call to function 'strrchr' declared 'nonnull'
     180 | extern char * strrchr(const char *,int);
         |               ^~~~~~~
   In file included from <command-line>:
   In function 'ddebug_site_tag_key',
       inlined from 'desc_filename' at lib/dynamic_debug.c:301:1,
       inlined from 'ddebug_match_desc' at lib/dynamic_debug.c:332:3:
   include/linux/compiler_types.h:702:45: error: call to '__compiletime_assert_767' declared with attribute error: BUILD_BUG_ON failed: sizeof(struct _ddebug) < 16
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                                             ^
   include/linux/compiler_types.h:683:25: note: in definition of macro '__compiletime_assert'
     683 |                         prefix ## suffix();                             \
         |                         ^~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
         |                                     ^~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:51:9: note: in expansion of macro 'BUILD_BUG_ON_MSG'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #condition)
         |         ^~~~~~~~~~~~~~~~
   lib/dynamic_debug.c:120:9: note: in expansion of macro 'BUILD_BUG_ON'
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^~~~~~~~~~~~
   In function 'ddebug_site_tag_key',
       inlined from 'desc_filename' at lib/dynamic_debug.c:301:1,
       inlined from 'ddebug_change' at lib/dynamic_debug.c:452:4:
   include/linux/compiler_types.h:702:45: error: call to '__compiletime_assert_767' declared with attribute error: BUILD_BUG_ON failed: sizeof(struct _ddebug) < 16
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                                             ^
   include/linux/compiler_types.h:683:25: note: in definition of macro '__compiletime_assert'
     683 |                         prefix ## suffix();                             \
         |                         ^~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
         |                                     ^~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:51:9: note: in expansion of macro 'BUILD_BUG_ON_MSG'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #condition)
         |         ^~~~~~~~~~~~~~~~
   lib/dynamic_debug.c:120:9: note: in expansion of macro 'BUILD_BUG_ON'
     120 |         BUILD_BUG_ON(sizeof(struct _ddebug) < 16);
         |         ^~~~~~~~~~~~


vim +391 include/linux/string.h

639b9e34f15e4b Akinobu Mita    2012-07-30  379  
b18888ab256f05 Andy Shevchenko 2012-12-17  380  /**
b18888ab256f05 Andy Shevchenko 2012-12-17  381   * kbasename - return the last part of a pathname.
b18888ab256f05 Andy Shevchenko 2012-12-17  382   *
b18888ab256f05 Andy Shevchenko 2012-12-17  383   * @path: path to extract the filename from.
645b9ad2dc6b2d Kriish Sharma   2025-11-18  384   *
645b9ad2dc6b2d Kriish Sharma   2025-11-18  385   * Returns:
645b9ad2dc6b2d Kriish Sharma   2025-11-18  386   * Pointer to the filename portion inside @path. If no '/' exists,
645b9ad2dc6b2d Kriish Sharma   2025-11-18  387   * returns @path unchanged.
b18888ab256f05 Andy Shevchenko 2012-12-17  388   */
b18888ab256f05 Andy Shevchenko 2012-12-17  389  static inline const char *kbasename(const char *path)
b18888ab256f05 Andy Shevchenko 2012-12-17  390  {
b18888ab256f05 Andy Shevchenko 2012-12-17 @391  	const char *tail = strrchr(path, '/');
b18888ab256f05 Andy Shevchenko 2012-12-17  392  	return tail ? tail + 1 : path;
b18888ab256f05 Andy Shevchenko 2012-12-17  393  }
b18888ab256f05 Andy Shevchenko 2012-12-17  394  

:::::: The code at line 391 was first introduced by commit
:::::: b18888ab256f05626193be955a7a03f01d676f8c string: introduce helper to get base file name from given path

:::::: TO: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
