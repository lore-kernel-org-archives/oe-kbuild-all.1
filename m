Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193188;
	b=WkJ3JMESawWu4H20TGkVNFtgl7ulXvXHIweV/WIY64M4ORfzGv1ouUPk9wY2TJvZOCV2
	 sUHCsUdCDc7IBSnlxx0QQkZYnryF/X4l8hidpKTS79eZ7KBf8rD/sJzDLi0Keoi2+BJh8
	 0tBeZzidlwvgL5to6n8lKCeRVxFoO1YgSMP4J2tqbQ4MO5zCQlecAhc8FsnhlY0VSA2MK
	 cO09eSR0/4cUpwvtSPnAjVc0BVwhuDHl8KDHRjDys66CRQ8ECIEiqHqHsbRgDNZKOLBZb
	 gcksY/bYnjUkU0mpMh2SRdilSeI2fvpYbHpEi9jBt3oM3DtQlxtcJ5yn7n/mF3biyFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193188;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=xi91hKKb0dSz3ZHeT8ueRRahTPRDfEkWjxkkqnjI/v0=;
	b=WyDOAfXZRkySgBPU/NHvJF9yoijOYkBvoFsfz8bd/LTlPnki93jKrNxk8k4YK3Xg3tHt
	 Nd6A55NZrfJxNvmFGI0nDIHR7g51L0+mHrP8/MrQGuozyci3l6AP/GK4FrErIE25hYdcQ
	 HJs/Rw8nYlZf5KQxrHnEU+UTs2RR1r2YUPuSo2oz+rmA+5p3HVV63pwkUFhySM75HZZxv
	 xQeP2gTfxX1PPS+Hbc2j44lA7hKnOp84ItpPoszs+JJx5ZuUNWNPMJm8YlDK0atz6RXvY
	 52acLPlKO32PabmInAZWpm8ECVXia+ItzJvA2GLtj6oAgCap+eqvSC8xSwaMwbkaCNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V5sY6WVX;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26064606A31D
	for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 20:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26064606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V5sY6WVX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797193187; x=1828729187;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=xi91hKKb0dSz3ZHeT8ueRRahTPRDfEkWjxkkqnjI/v0=;
  b=V5sY6WVXhenAVSqIEhJHi9kgPEFNMd8hyJn2bfkuKWJ8lyuXB8hZrVux
   u2v6I+xvWK+YmSb3tpKss5kzcgwt2D5SuTDOs75WwqBp7pjSQTVVDnXWr
   MD4lL94MbhmF7gojoo9rEa+efkqvApDc3XplDWmH3nQ2bvwHTAY+i2W17
   71Xj8jfnf/c0uM3q2nS6Qi0aNS7UU4mAmmkrMaywhftKxpUmvtd6JQIHN
   mMbk7V0Hs8GV8iihhVDtbVR/XzQw03sjwhDcz6LxKPqFw9D9bpR8KLQD8
   /RqkLGZs3mjy9DdS4NmINhQGH1gpRuCen4UZa67hVuD8toq0wAvajsPu2
   A==;
X-CSE-ConnectionGUID: HMBhj0LdSDamFmyatkVUlQ==
X-CSE-MsgGUID: 0NxsqBXQQ46blk5F8qNUxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6133264"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6133264"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 12:19:46 -0800
X-CSE-ConnectionGUID: q51t2K7oT3SmAA0CtQWr/w==
X-CSE-MsgGUID: pf8OeJVuQieLL7eAAmM6lA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16191760"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 13 Dec 2026 12:19:45 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcq2o-000000002e1-414e;
	Sun, 13 Dec 2026 20:19:42 +0000
Date: Sun, 13 Dec 2026 21:18:56 +0100
From: kernel test robot <lkp@intel.com>
To: Jim Cromie <jim.cromie@gmail.com>,
 =?utf-8?Q?"=C5=81ukasz?= Bartosik" <ukaszb@chromium.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [jimc:dyndbg-maple-clean 54/57] lib/dynamic_debug.c:1393:34:
 warning: '%s' directive argument is null
Message-ID: <20261213210804.xJuXn1cN-lkp@intel.com>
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
config: xtensa-cadence_csp_defconfig (https://download.01.org/0day-ci/archive/20261213/20261213210804.xJuXn1cN-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213210804.xJuXn1cN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213210804.xJuXn1cN-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from <command-line>:
   In function 'ddebug_site_tag_key',
       inlined from 'ddebug_resolve_site.constprop' at lib/dynamic_debug.c:313:11:
   include/linux/compiler_types.h:702:45: error: call to '__compiletime_assert_753' declared with attribute error: BUILD_BUG_ON failed: sizeof(struct _ddebug) < 16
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
>> lib/dynamic_debug.c:1393:34: warning: '%s' directive argument is null [-Wformat-overflow=]
    1393 |         seq_printf(m, "%s:%u [%s]%s =%s \"",
         |                                  ^~
   In function 'ddebug_site_tag_key',
       inlined from 'ddebug_store_tagged_range' at lib/dynamic_debug.c:1730:24,
       inlined from 'ddebug_grow_tree.constprop.isra' at lib/dynamic_debug.c:1800:4:
   include/linux/compiler_types.h:702:45: error: call to '__compiletime_assert_753' declared with attribute error: BUILD_BUG_ON failed: sizeof(struct _ddebug) < 16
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
       inlined from 'ddebug_match_desc' at lib/dynamic_debug.c:332:3:
   include/linux/compiler_types.h:702:45: error: call to '__compiletime_assert_753' declared with attribute error: BUILD_BUG_ON failed: sizeof(struct _ddebug) < 16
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
       inlined from 'ddebug_change' at lib/dynamic_debug.c:452:4,
       inlined from 'ddebug_exec_query' at lib/dynamic_debug.c:757:11:
   include/linux/compiler_types.h:702:45: error: call to '__compiletime_assert_753' declared with attribute error: BUILD_BUG_ON failed: sizeof(struct _ddebug) < 16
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
       inlined from 'ddebug_module_sites_clear' at lib/dynamic_debug.c:1978:3,
       inlined from 'ddebug_remove_module' at lib/dynamic_debug.c:2001:4,
       inlined from 'ddebug_module_notify' at lib/dynamic_debug.c:2027:3:
   include/linux/compiler_types.h:702:45: error: call to '__compiletime_assert_753' declared with attribute error: BUILD_BUG_ON failed: sizeof(struct _ddebug) < 16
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
       inlined from 'desc_modname' at lib/dynamic_debug.c:302:1,
       inlined from '__dynamic_emit_prefix' at lib/dynamic_debug.c:1034:10,
       inlined from 'dynamic_emit_prefix' at lib/dynamic_debug.c:1056:10:
   include/linux/compiler_types.h:702:45: error: call to '__compiletime_assert_753' declared with attribute error: BUILD_BUG_ON failed: sizeof(struct _ddebug) < 16
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                                             ^
   include/linux/compiler_types.h:683:25: note: in definition of macro '__compiletime_assert'
     683 |                         prefix ## suffix();                             \
         |                         ^~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)


vim +1393 lib/dynamic_debug.c

be9199825942ba Jim Cromie     2026-04-15  1362  
e9d376f0fa66bd Jason Baron    2009-02-05  1363  /*
e9d376f0fa66bd Jason Baron    2009-02-05  1364   * Seq_ops show method.  Called several times within a read()
e9d376f0fa66bd Jason Baron    2009-02-05  1365   * call from userspace, with ddebug_lock held.  Formats the
e9d376f0fa66bd Jason Baron    2009-02-05  1366   * current _ddebug as a single human-readable line, with a
e9d376f0fa66bd Jason Baron    2009-02-05  1367   * special case for the header line.
e9d376f0fa66bd Jason Baron    2009-02-05  1368   */
e9d376f0fa66bd Jason Baron    2009-02-05  1369  static int ddebug_proc_show(struct seq_file *m, void *p)
e9d376f0fa66bd Jason Baron    2009-02-05  1370  {
e9d376f0fa66bd Jason Baron    2009-02-05  1371  	struct ddebug_iter *iter = m->private;
e9d376f0fa66bd Jason Baron    2009-02-05  1372  	struct _ddebug *dp = p;
f678ce8cc3cb2a Jim Cromie     2020-07-19  1373  	struct flagsbuf flags;
a4a2a427413e35 Jim Cromie     2022-09-04  1374  	char const *class;
e9d376f0fa66bd Jason Baron    2009-02-05  1375  
0a0a623e99bb92 Jim Cromie     2026-09-06  1376  	const char *filename = NULL, *function = NULL;
0a0a623e99bb92 Jim Cromie     2026-09-06  1377  
e9d376f0fa66bd Jason Baron    2009-02-05  1378  	if (p == SEQ_START_TOKEN) {
e9d376f0fa66bd Jason Baron    2009-02-05  1379  		seq_puts(m,
e9d376f0fa66bd Jason Baron    2009-02-05  1380  			 "# filename:lineno [module]function flags format\n");
e9d376f0fa66bd Jason Baron    2009-02-05  1381  		return 0;
e9d376f0fa66bd Jason Baron    2009-02-05  1382  	}
bf7f81ed6152e0 Jim Cromie     2026-01-16  1383  	if (p == EPILOGUE_TOKEN) {
be9199825942ba Jim Cromie     2026-04-15  1384  		unsigned long count = get_ddebug_call_count();
be9199825942ba Jim Cromie     2026-04-15  1385  
be9199825942ba Jim Cromie     2026-04-15  1386  		if (count)
be9199825942ba Jim Cromie     2026-04-15  1387  			seq_printf(m, "#: counted_calls: %lu\n", count);
bf7f81ed6152e0 Jim Cromie     2026-01-16  1388  		return 0;
bf7f81ed6152e0 Jim Cromie     2026-01-16  1389  	}
e9d376f0fa66bd Jason Baron    2009-02-05  1390  
0a0a623e99bb92 Jim Cromie     2026-09-06  1391  	ddebug_resolve_site(&dd_site_map, dp, NULL, &filename, &function);
0a0a623e99bb92 Jim Cromie     2026-09-06  1392  
5ca7d2a6c5e4f2 Jim Cromie     2011-12-19 @1393  	seq_printf(m, "%s:%u [%s]%s =%s \"",
0a0a623e99bb92 Jim Cromie     2026-09-06  1394  		   trim_prefix(filename), dp->lineno,
0a0a623e99bb92 Jim Cromie     2026-09-06  1395  		   iter->table->info.mod_name, function,
f678ce8cc3cb2a Jim Cromie     2020-07-19  1396  		   ddebug_describe_flags(dp->flags, &flags));
47ea6f99d06e5a Jim Cromie     2022-09-04  1397  	seq_escape_str(m, dp->format, ESCAPE_SPACE, "\t\r\n\"");
7b76689a021d19 Markus Elfring 2024-07-14  1398  	seq_putc(m, '"');
a4a2a427413e35 Jim Cromie     2022-09-04  1399  
a4a2a427413e35 Jim Cromie     2022-09-04  1400  	if (dp->class_id != _DPRINTK_CLASS_DFLT) {
8ab838c2583c75 Jim Cromie     2025-11-18  1401  		class = ddebug_class_name(&iter->table->info, dp);
a4a2a427413e35 Jim Cromie     2022-09-04  1402  		if (class)
a4a2a427413e35 Jim Cromie     2022-09-04  1403  			seq_printf(m, " class:%s", class);
a4a2a427413e35 Jim Cromie     2022-09-04  1404  		else
b0cfff4bb44933 Jim Cromie     2025-11-18  1405  			seq_printf(m, " class:_UNKNOWN_ _id:%d", dp->class_id);
a4a2a427413e35 Jim Cromie     2022-09-04  1406  	}
7b76689a021d19 Markus Elfring 2024-07-14  1407  	seq_putc(m, '\n');
e9d376f0fa66bd Jason Baron    2009-02-05  1408  
e9d376f0fa66bd Jason Baron    2009-02-05  1409  	return 0;
e9d376f0fa66bd Jason Baron    2009-02-05  1410  }
e9d376f0fa66bd Jason Baron    2009-02-05  1411  

:::::: The code at line 1393 was first introduced by commit
:::::: 5ca7d2a6c5e4f24dfe39e8383c6d32e61d95d16a dynamic_debug: describe_flags with '=[pmflt_]*'

:::::: TO: Jim Cromie <jim.cromie@gmail.com>
:::::: CC: Greg Kroah-Hartman <gregkh@suse.de>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
