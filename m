Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874861;
	b=RkCLop/uycJGD6Z1VI2imyxYIuCrDe2gQx9jRgNALRalON+MW+FBkU2dPY99VbRixyPG
	 WoOKaxQ8DF4vm+qazgE6R7s5sLidh60/kfTWE4zET6ib5/TmgTZyfe/yF2rLzNKG4IsV5
	 bzHU14I4yJGDUbwP4RgRHzSSOO4L0xE0JwKQFU4UrOCwaRXgVC3ZSiFNKOUW9vQlmPqQb
	 aP6VTnfqb5P8MPfDYwme360U6ypqvZa0TwD2IpaGxbfrHa1GP7kV84B+wK6n72JKLCYf+
	 1uaio4j0441jFbP8TCoKxe8NKfJk+vYmaLV4Q19XniuPJjLOFqsnBSrqgZxo3ftGd0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874861;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=VYCKeYSpsg4fTzgPggkLhzPjqfAb/5FZlgGlTUSDgqc=;
	b=whTQf5TrPaK0q9vKuRs8OTXWaV1NoD4U0FE0UlZpauXHD4hzmTDhwtNKxTn0cnwvA4l3
	 7JXdizn6DXalpxeQcA6ZHLQw97cGlMPnXM+MLjE4gTI4RgM5kw8ON7TvQGbnrygrRICe2
	 ydrpU/MwPYv0Qoe7fJF/DAJvYD3/HtFnf+sf/kp9GjIcIC4GhiWHZlWhvKFPMaSsnpv7V
	 WDlQ2DAiLUflqnIJdsZEJHKG8Q7jLDziDAGoh2uzvMoP/RoFMA9CqJXgrfuXE5SJJFZ3K
	 7mc+8mqwgVE9jcseEiXesvv2N0hjybexKjARNt0rxKQIa/pOuWULsQQJHQiofUzqBtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UseY9bIP;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4947606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 10 Dec 2026 03:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4947606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UseY9bIP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796874860; x=1828410860;
  h=date:from:to:cc:subject:message-id;
  bh=VYCKeYSpsg4fTzgPggkLhzPjqfAb/5FZlgGlTUSDgqc=;
  b=UseY9bIPec377zLitz2KxWatgR/WUq6WBe8RLS4OsyZelVue42KWwunn
   l7NSDjdoKo5JUTMy/LOlQ+hIA7d3Q4e/YV5NKWL/CLnUUvtTaTkmv62ih
   iGVRozu7TziI1Tpgvz9I8Vz4XTM2YW4dUqjZ4nOhyDdsAsM9EKd7gUHq7
   UNrd2Ti2TrzicH9uwvDp7kqDyvw0l2hXBnWubt8H9mB3pr0XsQ0FVlZN8
   a+l6vDzfdeoP3Fykgy+6JBOEwuWCraxHTHYWfqWFWCl7/xdvPx79NC/ZJ
   7so68ltvPGASMeUMRHe4Sg5YHb+nxQ8g98H0xVn6zkMPSBdAl+EDJgLUg
   Q==;
X-CSE-ConnectionGUID: PS2bR1NTSVubxt46LaNXfw==
X-CSE-MsgGUID: jhMystY6SeauTOm7hqn9OA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5805031"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5805031"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 19:54:20 -0800
X-CSE-ConnectionGUID: uC5HmeaTQYS2BUcLk335Gw==
X-CSE-MsgGUID: iYV0sTEPSQGgxUpLhEzFLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15483734"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 09 Dec 2026 19:54:18 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbVEV-000000001RT-27c4;
	Thu, 10 Dec 2026 03:54:15 +0000
Date: Thu, 10 Dec 2026 04:53:55 +0100
From: kernel test robot <lkp@intel.com>
To: Harith George <harith.g@alifsemi.com>
Cc: oe-kbuild-all@lists.linux.dev, "Rob Herring (Arm)" <robh@kernel.org>
Subject: [robh:alif-e8 3/13] cc1: error:
 arch/arm/mach-ensemble/include: No such file or directory
Message-ID: <20261210044309.uY4nw6ai-lkp@intel.com>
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
config: arm-randconfig-2003-20261210 (https://download.01.org/0day-ci/archive/20261210/20261210044309.uY4nw6ai-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 10.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210044309.uY4nw6ai-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210044309.uY4nw6ai-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

>> cc1: warning: arch/arm/mach-ensemble/include: No such file or directory [-Wmissing-include-dirs]
--
>> cc1: error: arch/arm/mach-ensemble/include: No such file or directory [-Werror=missing-include-dirs]
   cc1: all warnings being treated as errors
--
>> cc1: warning: arch/arm/mach-ensemble/include: No such file or directory [-Wmissing-include-dirs]
   In file included from mm/early_ioremap.c:18:
   arch/arm/include/asm/fixmap.h:39:35: warning: '__end_of_fixed_addresses' defined but not used [-Wunused-const-variable=]
      39 | static const enum fixed_addresses __end_of_fixed_addresses =
         |                                   ^~~~~~~~~~~~~~~~~~~~~~~~
--
>> cc1: warning: arch/arm/mach-ensemble/include: No such file or directory [-Wmissing-include-dirs]
   arch/arm/kernel/process.c: In function '__show_regs':
   arch/arm/kernel/process.c:115:7: warning: variable 'buf' set but not used [-Wunused-but-set-variable]
     115 |  char buf[64];
         |       ^~~
--
>> cc1: warning: arch/arm/mach-ensemble/include: No such file or directory [-Wmissing-include-dirs]
   arch/arm/kernel/signal.c: In function 'restore_sigframe':
   arch/arm/kernel/signal.c:143:15: warning: variable 'aux' set but not used [-Wunused-but-set-variable]
     143 |  char __user *aux;
         |               ^~~
--
>> cc1: warning: arch/arm/mach-ensemble/include: No such file or directory [-Wmissing-include-dirs]
   drivers/misc/xilinx_sdfec.c: In function 'xsdfec_probe':
   drivers/misc/xilinx_sdfec.c:1404:50: warning: '%d' directive output may be truncated writing between 1 and 10 bytes into a region of size 6 [-Wformat-truncation=]
    1404 |  snprintf(xsdfec->dev_name, DEV_NAME_LEN, "xsdfec%d", xsdfec->dev_id);
         |                                                  ^~
   drivers/misc/xilinx_sdfec.c:1404:43: note: directive argument in the range [0, 2147483647]
    1404 |  snprintf(xsdfec->dev_name, DEV_NAME_LEN, "xsdfec%d", xsdfec->dev_id);
         |                                           ^~~~~~~~~~
   drivers/misc/xilinx_sdfec.c:1404:2: note: 'snprintf' output between 8 and 17 bytes into a destination of size 12
    1404 |  snprintf(xsdfec->dev_name, DEV_NAME_LEN, "xsdfec%d", xsdfec->dev_id);
         |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
--
>> cc1: warning: arch/arm/mach-ensemble/include: No such file or directory [-Wmissing-include-dirs]
   In file included from kernel/sched/build_utility.c:86:
   kernel/sched/topology.c: In function 'sd_init':
   kernel/sched/topology.c:1939:6: warning: variable 'sd_id' set but not used [-Wunused-but-set-variable]
    1939 |  int sd_id, sd_weight, sd_flags = 0;
         |      ^~~~~
--
>> cc1: warning: arch/arm/mach-ensemble/include: No such file or directory [-Wmissing-include-dirs]
   In file included from kernel/sched/build_policy.c:75:
   kernel/sched/syscalls.c: In function 'set_user_nice':
   kernel/sched/syscalls.c:67:6: warning: variable 'old_prio' set but not used [-Wunused-but-set-variable]
      67 |  int old_prio;
         |      ^~~~~~~~
--
>> cc1: warning: arch/arm/mach-ensemble/include: No such file or directory [-Wmissing-include-dirs]
   drivers/scsi/ch.c: In function 'ch_probe':
   drivers/scsi/ch.c:923:22: warning: '%d' directive writing between 1 and 10 bytes into a region of size 6 [-Wformat-overflow=]
     923 |  sprintf(ch->name,"ch%d",ch->minor);
         |                      ^~
   drivers/scsi/ch.c:923:19: note: directive argument in the range [0, 2147483647]
     923 |  sprintf(ch->name,"ch%d",ch->minor);
         |                   ^~~~~~
   drivers/scsi/ch.c:923:2: note: 'sprintf' output between 4 and 13 bytes into a destination of size 8
     923 |  sprintf(ch->name,"ch%d",ch->minor);
         |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
--
>> cc1: warning: arch/arm/mach-ensemble/include: No such file or directory [-Wmissing-include-dirs]
   drivers/scsi/st.c: In function 'create_one_cdev':
   drivers/scsi/st.c:4292:24: warning: '%s' directive output may be truncated writing up to 31 bytes into a region of size between 9 and 10 [-Wformat-truncation=]
    4292 |  snprintf(name, 10, "%s%s%s", rew ? "n" : "",
         |                        ^~
   drivers/scsi/st.c:4292:2: note: 'snprintf' output 1 or more bytes (assuming 33) into a destination of size 10
    4292 |  snprintf(name, 10, "%s%s%s", rew ? "n" : "",
         |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    4293 |    tape->name, st_formats[i]);
         |    ~~~~~~~~~~~~~~~~~~~~~~~~~~
--
>> cc1: warning: arch/arm/mach-ensemble/include: No such file or directory [-Wmissing-include-dirs]
   lib/tests/stackinit_kunit.c: In function 'leaf_same_sizes_static_all':
   lib/tests/stackinit_kunit.c:118:15: warning: initialized field overwritten [-Woverride-init]
     118 |        .two = 0,   \
         |               ^
   lib/tests/stackinit_kunit.c:137:8: note: in expansion of macro '__static_all'
     137 |      = __static_all
         |        ^~~~~~~~~~~~
   lib/tests/stackinit_kunit.c:275:3: note: in expansion of macro 'INIT_STRUCT_static_all'
     275 |   INIT_ ## which ## _ ## init_level(var_type); \
         |   ^~~~~
   lib/tests/stackinit_kunit.c:403:3: note: in expansion of macro 'DEFINE_TEST'
     403 |   DEFINE_TEST(name ## _ ## init,   \
         |   ^~~~~~~~~~~
   lib/tests/stackinit_kunit.c:424:3: note: in expansion of macro 'DEFINE_UNION_TEST'
     424 |   DEFINE_UNION_TEST(same_sizes, init, xfail); \
         |   ^~~~~~~~~~~~~~~~~
   lib/tests/stackinit_kunit.c:421:3: note: in expansion of macro 'DEFINE_UNION_TESTS'
     421 |   DEFINE_UNION_TESTS(base ## _ ## all, xfail)
         |   ^~~~~~~~~~~~~~~~~~
   lib/tests/stackinit_kunit.c:441:1: note: in expansion of macro 'DEFINE_UNION_INITIALIZER_TESTS'
     441 | DEFINE_UNION_INITIALIZER_TESTS(static, STRONG_PASS);
         | ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   lib/tests/stackinit_kunit.c:118:15: note: (near initialization for 'var.two')
     118 |        .two = 0,   \
         |               ^
   lib/tests/stackinit_kunit.c:137:8: note: in expansion of macro '__static_all'
     137 |      = __static_all
         |        ^~~~~~~~~~~~
   lib/tests/stackinit_kunit.c:275:3: note: in expansion of macro 'INIT_STRUCT_static_all'
     275 |   INIT_ ## which ## _ ## init_level(var_type); \
         |   ^~~~~
   lib/tests/stackinit_kunit.c:403:3: note: in expansion of macro 'DEFINE_TEST'
     403 |   DEFINE_TEST(name ## _ ## init,   \
         |   ^~~~~~~~~~~
   lib/tests/stackinit_kunit.c:424:3: note: in expansion of macro 'DEFINE_UNION_TEST'
     424 |   DEFINE_UNION_TEST(same_sizes, init, xfail); \
         |   ^~~~~~~~~~~~~~~~~
   lib/tests/stackinit_kunit.c:421:3: note: in expansion of macro 'DEFINE_UNION_TESTS'
     421 |   DEFINE_UNION_TESTS(base ## _ ## all, xfail)
         |   ^~~~~~~~~~~~~~~~~~
   lib/tests/stackinit_kunit.c:441:1: note: in expansion of macro 'DEFINE_UNION_INITIALIZER_TESTS'
     441 | DEFINE_UNION_INITIALIZER_TESTS(static, STRONG_PASS);
         | ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   lib/tests/stackinit_kunit.c:119:17: warning: initialized field overwritten [-Woverride-init]
     119 |        .three = 0,   \
         |                 ^
   lib/tests/stackinit_kunit.c:137:8: note: in expansion of macro '__static_all'
     137 |      = __static_all
         |        ^~~~~~~~~~~~
   lib/tests/stackinit_kunit.c:275:3: note: in expansion of macro 'INIT_STRUCT_static_all'
     275 |   INIT_ ## which ## _ ## init_level(var_type); \
         |   ^~~~~
   lib/tests/stackinit_kunit.c:403:3: note: in expansion of macro 'DEFINE_TEST'
     403 |   DEFINE_TEST(name ## _ ## init,   \
         |   ^~~~~~~~~~~
   lib/tests/stackinit_kunit.c:424:3: note: in expansion of macro 'DEFINE_UNION_TEST'
     424 |   DEFINE_UNION_TEST(same_sizes, init, xfail); \
         |   ^~~~~~~~~~~~~~~~~
   lib/tests/stackinit_kunit.c:421:3: note: in expansion of macro 'DEFINE_UNION_TESTS'
     421 |   DEFINE_UNION_TESTS(base ## _ ## all, xfail)
         |   ^~~~~~~~~~~~~~~~~~
   lib/tests/stackinit_kunit.c:441:1: note: in expansion of macro 'DEFINE_UNION_INITIALIZER_TESTS'
     441 | DEFINE_UNION_INITIALIZER_TESTS(static, STRONG_PASS);
         | ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   lib/tests/stackinit_kunit.c:119:17: note: (near initialization for 'var.three')
     119 |        .three = 0,   \
         |                 ^
   lib/tests/stackinit_kunit.c:137:8: note: in expansion of macro '__static_all'
     137 |      = __static_all
         |        ^~~~~~~~~~~~
   lib/tests/stackinit_kunit.c:275:3: note: in expansion of macro 'INIT_STRUCT_static_all'
     275 |   INIT_ ## which ## _ ## init_level(var_type); \
         |   ^~~~~
   lib/tests/stackinit_kunit.c:403:3: note: in expansion of macro 'DEFINE_TEST'
     403 |   DEFINE_TEST(name ## _ ## init,   \
         |   ^~~~~~~~~~~
   lib/tests/stackinit_kunit.c:424:3: note: in expansion of macro 'DEFINE_UNION_TEST'
     424 |   DEFINE_UNION_TEST(same_sizes, init, xfail); \
         |   ^~~~~~~~~~~~~~~~~
   lib/tests/stackinit_kunit.c:421:3: note: in expansion of macro 'DEFINE_UNION_TESTS'
     421 |   DEFINE_UNION_TESTS(base ## _ ## all, xfail)
         |   ^~~~~~~~~~~~~~~~~~
   lib/tests/stackinit_kunit.c:441:1: note: in expansion of macro 'DEFINE_UNION_INITIALIZER_TESTS'
     441 | DEFINE_UNION_INITIALIZER_TESTS(static, STRONG_PASS);
         | ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   lib/tests/stackinit_kunit.c:120:16: warning: initialized field overwritten [-Woverride-init]
     120 |        .four = 0,   \
         |                ^
   lib/tests/stackinit_kunit.c:137:8: note: in expansion of macro '__static_all'
     137 |      = __static_all
         |        ^~~~~~~~~~~~
   lib/tests/stackinit_kunit.c:275:3: note: in expansion of macro 'INIT_STRUCT_static_all'
     275 |   INIT_ ## which ## _ ## init_level(var_type); \
         |   ^~~~~
   lib/tests/stackinit_kunit.c:403:3: note: in expansion of macro 'DEFINE_TEST'
     403 |   DEFINE_TEST(name ## _ ## init,   \
         |   ^~~~~~~~~~~
   lib/tests/stackinit_kunit.c:424:3: note: in expansion of macro 'DEFINE_UNION_TEST'
     424 |   DEFINE_UNION_TEST(same_sizes, init, xfail); \
         |   ^~~~~~~~~~~~~~~~~
..

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
