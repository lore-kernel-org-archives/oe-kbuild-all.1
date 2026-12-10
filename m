Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924522;
	b=0tmMRAXZf/DRl+JvoBz5W1cZfYCwa+/jCjIRCFBGcsqT7qxpxz2d7FcQqABBxHH4DgTt
	 qkbkiD3knwLB+hEbjErnh6laUwZWl+qAqub/qLVCVCc2CZ0+xJjD+AAiFV21oFg4IJa8m
	 n3lKa33yIY8BDRflkheu92o5RHXUpEjEgxr3LNW3Pvr49aEbvTrKhu0GcWw1/QGoA5A1b
	 XJisKiTRTcjFtBCOK8PwIPzPkRe1KedPN0CaOZjUnL6m9UQgBIdP6I80V46sIxHIW2Vik
	 Bua582cTrobnRv04Bren5OrlHNt3R9g/1w5aXulc2auwu5g5oXJtuiAB7QeBt2WaDjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924522;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ckebn0GauQniBgGCa3a/o/9Cd+FM+YmF7pHqOf3PAOI=;
	b=GvRffsfwJmU83sjsoSVs7kDFHUL8zeOb6Z7sJol3ehWNoU7Jcx9MNn51dssw8mIjCR6G
	 o0edBqgmrDX3XUt53i8PRW1BKmXwyFZfaCeYtHT9keqIlyDrdRljLjajcPfnUa6FDfcXk
	 GtXcXnQjTXYkzo2B4NyMSgGx0ZybDwZNanJivNbXdtUgUYVlmwjgjsbZZtXlNS5RdEjOl
	 qeg7r+rzEo32cEX3PhOQkke77+U+enhecVXZjE0wPujc2Bb0XbkvxfMm+etPG1MgrjcXE
	 FHGdq7oJItjVl2kA13fF6AddCzyBnEgrzUiH+7coQbwpDp3D62cIPL3UrCRaPVdUuOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TRB7NbdR;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C66606A680
	for <oe-kbuild-all@lists.linux.dev>; Thu, 10 Dec 2026 17:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C66606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TRB7NbdR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796924522; x=1828460522;
  h=date:from:to:cc:subject:message-id;
  bh=ckebn0GauQniBgGCa3a/o/9Cd+FM+YmF7pHqOf3PAOI=;
  b=TRB7NbdREqsMTfbSdEDnQ7Y6xE6tO6itdKjywfFWmCJy3UUlal2GwCQs
   Wlgr/UD6dsITgf4YV7J85AKsZedaw7R2VMdSsDZrOrURmTdj7cb/ArS3y
   du8C3Ofc6ZobUNhkUD8M84bOnFMhYaM4EEj2hC3p00+2fdYQsi92Avf3G
   6ecmn3eDT8CcjzEwA0sv1YM1jpEYxUm4HF3uv9trq1ik3QMTZ+U4Ro2LQ
   J1Ob2Sau8tGuXRGnnNGvd/xNPWeRNoJfhT8MKaj0YkSQboxwXTSltnK5/
   8OY8fepsTzuM2XuNmtJbBcc/M9BgwWOMFb7nShRHnX//FHzEEmS5SG8GW
   w==;
X-CSE-ConnectionGUID: vfOhz5S3QDqDEKkgp8CwiQ==
X-CSE-MsgGUID: lIfYN79DTbCseM8CU4Flyg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6042047"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="6042047"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 09:41:59 -0800
X-CSE-ConnectionGUID: VrjGhgoKRruWj70ahYQ0UA==
X-CSE-MsgGUID: /Ucd4iqvTsKI+Cd7JxD6Sw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15591836"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 10 Dec 2026 09:41:57 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbi9S-000000006pn-2zLD;
	Thu, 10 Dec 2026 17:41:54 +0000
Date: Fri, 11 Dec 2026 01:41:10 +0800
From: kernel test robot <lkp@intel.com>
To: Harith George <harith.g@alifsemi.com>
Cc: oe-kbuild-all@lists.linux.dev, "Rob Herring (Arm)" <robh@kernel.org>
Subject: [robh:alif-e8 3/13] lib/tests/fortify_kunit.c:668:33:
 warning: 'strncat' output may be truncated copying 15 bytes from a string of
 length 31
Message-ID: <20261211013018.aL4gtJL7-lkp@intel.com>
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
config: arm-allyesconfig (https://download.01.org/0day-ci/archive/20261211/20261211013018.aL4gtJL7-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211013018.aL4gtJL7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211013018.aL4gtJL7-lkp@intel.com/

All warnings (new ones prefixed by >>):

   cc1: warning: arch/arm/mach-ensemble/include: No such file or directory [-Wmissing-include-dirs]
   In file included from include/linux/err.h:5,
                    from include/kunit/assert.h:12,
                    from include/kunit/test.h:12,
                    from include/kunit/device.h:16,
                    from lib/tests/fortify_kunit.c:43:
   lib/tests/fortify_kunit.c: In function 'fortify_test_strncat':
>> lib/tests/fortify_kunit.c:668:33: warning: 'strncat' output may be truncated copying 15 bytes from a string of length 31 [-Wstringop-truncation]
     668 |         KUNIT_ASSERT_TRUE(test, strncat(pad.buf, src, partial) == pad.buf);
         |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/compiler.h:76:45: note: in definition of macro 'likely'
      76 | # define likely(x)      __builtin_expect(!!(x), 1)
         |                                             ^
   include/kunit/test.h:801:9: note: in expansion of macro 'KUNIT_UNARY_ASSERTION'
     801 |         KUNIT_UNARY_ASSERTION(test,                                            \
         |         ^~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1377:9: note: in expansion of macro 'KUNIT_TRUE_MSG_ASSERTION'
    1377 |         KUNIT_TRUE_MSG_ASSERTION(test,                                         \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1374:9: note: in expansion of macro 'KUNIT_ASSERT_TRUE_MSG'
    1374 |         KUNIT_ASSERT_TRUE_MSG(test, condition, NULL)
         |         ^~~~~~~~~~~~~~~~~~~~~
   lib/tests/fortify_kunit.c:668:9: note: in expansion of macro 'KUNIT_ASSERT_TRUE'
     668 |         KUNIT_ASSERT_TRUE(test, strncat(pad.buf, src, partial) == pad.buf);
         |         ^~~~~~~~~~~~~~~~~
   lib/tests/fortify_kunit.c:672:33: warning: 'strncat' output may be truncated copying 15 bytes from a string of length 31 [-Wstringop-truncation]
     672 |         KUNIT_ASSERT_TRUE(test, strncat(pad.buf, src, partial) == pad.buf);
         |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/compiler.h:76:45: note: in definition of macro 'likely'
      76 | # define likely(x)      __builtin_expect(!!(x), 1)
         |                                             ^
   include/kunit/test.h:801:9: note: in expansion of macro 'KUNIT_UNARY_ASSERTION'
     801 |         KUNIT_UNARY_ASSERTION(test,                                            \
         |         ^~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1377:9: note: in expansion of macro 'KUNIT_TRUE_MSG_ASSERTION'
    1377 |         KUNIT_TRUE_MSG_ASSERTION(test,                                         \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1374:9: note: in expansion of macro 'KUNIT_ASSERT_TRUE_MSG'
    1374 |         KUNIT_ASSERT_TRUE_MSG(test, condition, NULL)
         |         ^~~~~~~~~~~~~~~~~~~~~
   lib/tests/fortify_kunit.c:672:9: note: in expansion of macro 'KUNIT_ASSERT_TRUE'
     672 |         KUNIT_ASSERT_TRUE(test, strncat(pad.buf, src, partial) == pad.buf);
         |         ^~~~~~~~~~~~~~~~~
>> lib/tests/fortify_kunit.c:681:33: warning: 'strncat' output may be truncated copying 1 byte from a string of length 31 [-Wstringop-truncation]
     681 |         KUNIT_ASSERT_TRUE(test, strncat(pad.buf, src, 1) == pad.buf);
         |                                 ^~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/compiler.h:76:45: note: in definition of macro 'likely'
      76 | # define likely(x)      __builtin_expect(!!(x), 1)
         |                                             ^
   include/kunit/test.h:801:9: note: in expansion of macro 'KUNIT_UNARY_ASSERTION'
     801 |         KUNIT_UNARY_ASSERTION(test,                                            \
         |         ^~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1377:9: note: in expansion of macro 'KUNIT_TRUE_MSG_ASSERTION'
    1377 |         KUNIT_TRUE_MSG_ASSERTION(test,                                         \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1374:9: note: in expansion of macro 'KUNIT_ASSERT_TRUE_MSG'
    1374 |         KUNIT_ASSERT_TRUE_MSG(test, condition, NULL)
         |         ^~~~~~~~~~~~~~~~~~~~~
   lib/tests/fortify_kunit.c:681:9: note: in expansion of macro 'KUNIT_ASSERT_TRUE'
     681 |         KUNIT_ASSERT_TRUE(test, strncat(pad.buf, src, 1) == pad.buf);
         |         ^~~~~~~~~~~~~~~~~
   lib/tests/fortify_kunit.c:690:33: warning: 'strncat' output may be truncated copying 1 byte from a string of length 31 [-Wstringop-truncation]
     690 |         KUNIT_ASSERT_TRUE(test, strncat(pad.buf, src, 1) == pad.buf);
         |                                 ^~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/compiler.h:76:45: note: in definition of macro 'likely'
      76 | # define likely(x)      __builtin_expect(!!(x), 1)
         |                                             ^
   include/kunit/test.h:801:9: note: in expansion of macro 'KUNIT_UNARY_ASSERTION'
     801 |         KUNIT_UNARY_ASSERTION(test,                                            \
         |         ^~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1377:9: note: in expansion of macro 'KUNIT_TRUE_MSG_ASSERTION'
    1377 |         KUNIT_TRUE_MSG_ASSERTION(test,                                         \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1374:9: note: in expansion of macro 'KUNIT_ASSERT_TRUE_MSG'
    1374 |         KUNIT_ASSERT_TRUE_MSG(test, condition, NULL)
         |         ^~~~~~~~~~~~~~~~~~~~~
   lib/tests/fortify_kunit.c:690:9: note: in expansion of macro 'KUNIT_ASSERT_TRUE'
     690 |         KUNIT_ASSERT_TRUE(test, strncat(pad.buf, src, 1) == pad.buf);
         |         ^~~~~~~~~~~~~~~~~
   lib/tests/fortify_kunit.c:700:33: warning: 'strncat' output may be truncated copying 2 bytes from a string of length 31 [-Wstringop-truncation]
     700 |         KUNIT_ASSERT_TRUE(test, strncat(pad.buf, src, 2) == pad.buf);
         |                                 ^~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/compiler.h:76:45: note: in definition of macro 'likely'
      76 | # define likely(x)      __builtin_expect(!!(x), 1)
         |                                             ^
   include/kunit/test.h:801:9: note: in expansion of macro 'KUNIT_UNARY_ASSERTION'
     801 |         KUNIT_UNARY_ASSERTION(test,                                            \
         |         ^~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1377:9: note: in expansion of macro 'KUNIT_TRUE_MSG_ASSERTION'
    1377 |         KUNIT_TRUE_MSG_ASSERTION(test,                                         \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1374:9: note: in expansion of macro 'KUNIT_ASSERT_TRUE_MSG'
    1374 |         KUNIT_ASSERT_TRUE_MSG(test, condition, NULL)
         |         ^~~~~~~~~~~~~~~~~~~~~
   lib/tests/fortify_kunit.c:700:9: note: in expansion of macro 'KUNIT_ASSERT_TRUE'
     700 |         KUNIT_ASSERT_TRUE(test, strncat(pad.buf, src, 2) == pad.buf);
         |         ^~~~~~~~~~~~~~~~~
   lib/tests/fortify_kunit.c:711:33: warning: 'strncat' output may be truncated copying 1 byte from a string of length 31 [-Wstringop-truncation]
     711 |         KUNIT_ASSERT_TRUE(test, strncat(pad.buf, src, 1) == pad.buf);
         |                                 ^~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/compiler.h:76:45: note: in definition of macro 'likely'
      76 | # define likely(x)      __builtin_expect(!!(x), 1)
         |                                             ^
   include/kunit/test.h:801:9: note: in expansion of macro 'KUNIT_UNARY_ASSERTION'
     801 |         KUNIT_UNARY_ASSERTION(test,                                            \
         |         ^~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1377:9: note: in expansion of macro 'KUNIT_TRUE_MSG_ASSERTION'
    1377 |         KUNIT_TRUE_MSG_ASSERTION(test,                                         \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1374:9: note: in expansion of macro 'KUNIT_ASSERT_TRUE_MSG'
    1374 |         KUNIT_ASSERT_TRUE_MSG(test, condition, NULL)
         |         ^~~~~~~~~~~~~~~~~~~~~
   lib/tests/fortify_kunit.c:711:9: note: in expansion of macro 'KUNIT_ASSERT_TRUE'
     711 |         KUNIT_ASSERT_TRUE(test, strncat(pad.buf, src, 1) == pad.buf);
         |         ^~~~~~~~~~~~~~~~~
   lib/tests/fortify_kunit.c: In function 'fortify_test_strnlen':
>> lib/tests/fortify_kunit.c:462:31: warning: 'strnlen' specified bound 33 exceeds source size 32 [-Wstringop-overread]
     462 |         KUNIT_EXPECT_EQ(test, strnlen(pad.buf, end + 1), end);
   include/kunit/test.h:840:38: note: in definition of macro 'KUNIT_BASE_BINARY_ASSERTION'
     840 |         const typeof(left) __left = (left);                                    \
         |                                      ^~~~
   include/kunit/test.h:1037:9: note: in expansion of macro 'KUNIT_BINARY_INT_ASSERTION'
    1037 |         KUNIT_BINARY_INT_ASSERTION(test,                                       \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1034:9: note: in expansion of macro 'KUNIT_EXPECT_EQ_MSG'
    1034 |         KUNIT_EXPECT_EQ_MSG(test, left, right, NULL)
         |         ^~~~~~~~~~~~~~~~~~~
   lib/tests/fortify_kunit.c:462:9: note: in expansion of macro 'KUNIT_EXPECT_EQ'
     462 |         KUNIT_EXPECT_EQ(test, strnlen(pad.buf, end + 1), end);
         |         ^~~~~~~~~~~~~~~
     'fortify_test_strnlen': event 1
     444 |         for (i = 0; i < sizeof(pad.buf) - 1; i++)
         |                     ~~^~~~~~~~~~~~~~~~~~~~~
         |                       |
         |                       (1) when the condition is evaluated to false
     'fortify_test_strnlen': event 2
     462 |         KUNIT_EXPECT_EQ(test, strnlen(pad.buf, end + 1), end);
   include/kunit/test.h:840:38: note: in definition of macro 'KUNIT_BASE_BINARY_ASSERTION'
     840 |         const typeof(left) __left = (left);                                    \
         |                                      ^~~~
   include/kunit/test.h:1037:9: note: in expansion of macro 'KUNIT_BINARY_INT_ASSERTION'
    1037 |         KUNIT_BINARY_INT_ASSERTION(test,                                       \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1034:9: note: in expansion of macro 'KUNIT_EXPECT_EQ_MSG'
    1034 |         KUNIT_EXPECT_EQ_MSG(test, left, right, NULL)
         |         ^~~~~~~~~~~~~~~~~~~
   lib/tests/fortify_kunit.c:462:9: note: in expansion of macro 'KUNIT_EXPECT_EQ'
     462 |         KUNIT_EXPECT_EQ(test, strnlen(pad.buf, end + 1), end);
         |         ^~~~~~~~~~~~~~~
   lib/tests/fortify_kunit.c:411:14: note: source object allocated here
     411 |         char buf[32];
         |              ^~~
   lib/tests/fortify_kunit.c:464:31: warning: 'strnlen' specified bound 34 exceeds source size 32 [-Wstringop-overread]
     464 |         KUNIT_EXPECT_EQ(test, strnlen(pad.buf, end + 2), end);
   include/kunit/test.h:840:38: note: in definition of macro 'KUNIT_BASE_BINARY_ASSERTION'
     840 |         const typeof(left) __left = (left);                                    \
         |                                      ^~~~
   include/kunit/test.h:1037:9: note: in expansion of macro 'KUNIT_BINARY_INT_ASSERTION'
    1037 |         KUNIT_BINARY_INT_ASSERTION(test,                                       \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1034:9: note: in expansion of macro 'KUNIT_EXPECT_EQ_MSG'
    1034 |         KUNIT_EXPECT_EQ_MSG(test, left, right, NULL)
         |         ^~~~~~~~~~~~~~~~~~~
   lib/tests/fortify_kunit.c:464:9: note: in expansion of macro 'KUNIT_EXPECT_EQ'
     464 |         KUNIT_EXPECT_EQ(test, strnlen(pad.buf, end + 2), end);
         |         ^~~~~~~~~~~~~~~
     'fortify_test_strnlen': event 1
     444 |         for (i = 0; i < sizeof(pad.buf) - 1; i++)
         |                     ~~^~~~~~~~~~~~~~~~~~~~~
         |                       |
         |                       (1) when the condition is evaluated to false
     'fortify_test_strnlen': event 2
     464 |         KUNIT_EXPECT_EQ(test, strnlen(pad.buf, end + 2), end);
   include/kunit/test.h:840:38: note: in definition of macro 'KUNIT_BASE_BINARY_ASSERTION'
     840 |         const typeof(left) __left = (left);                                    \
         |                                      ^~~~
   include/kunit/test.h:1037:9: note: in expansion of macro 'KUNIT_BINARY_INT_ASSERTION'
    1037 |         KUNIT_BINARY_INT_ASSERTION(test,                                       \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1034:9: note: in expansion of macro 'KUNIT_EXPECT_EQ_MSG'
    1034 |         KUNIT_EXPECT_EQ_MSG(test, left, right, NULL)
         |         ^~~~~~~~~~~~~~~~~~~
   lib/tests/fortify_kunit.c:464:9: note: in expansion of macro 'KUNIT_EXPECT_EQ'
     464 |         KUNIT_EXPECT_EQ(test, strnlen(pad.buf, end + 2), end);
         |         ^~~~~~~~~~~~~~~
   lib/tests/fortify_kunit.c:411:14: note: source object allocated here
     411 |         char buf[32];
         |              ^~~


vim +/strncat +668 lib/tests/fortify_kunit.c

fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  648  
a0d6677ec3f1da8 lib/fortify_kunit.c Kees Cook 2024-04-29  649  static void fortify_test_strncat(struct kunit *test)
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  650  {
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  651  	struct fortify_padding pad = { };
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  652  	char src[sizeof(pad.buf)] = { };
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  653  	int i, partial;
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  654  
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  655  	/* Fill 31 bytes with valid characters. */
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  656  	partial = sizeof(src) / 2 - 1;
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  657  	for (i = 0; i < partial; i++)
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  658  		src[i] = i + 'A';
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  659  
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  660  	/* Destination is %NUL-filled to start with. */
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  661  	KUNIT_EXPECT_EQ(test, pad.bytes_before, 0);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  662  	KUNIT_EXPECT_EQ(test, pad.buf[sizeof(pad.buf) - 1], '\0');
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  663  	KUNIT_EXPECT_EQ(test, pad.buf[sizeof(pad.buf) - 2], '\0');
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  664  	KUNIT_EXPECT_EQ(test, pad.buf[sizeof(pad.buf) - 3], '\0');
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  665  	KUNIT_EXPECT_EQ(test, pad.bytes_after, 0);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  666  
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  667  	/* Legitimate strncat() using less than half max size. */
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07 @668  	KUNIT_ASSERT_TRUE(test, strncat(pad.buf, src, partial) == pad.buf);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  669  	KUNIT_EXPECT_EQ(test, fortify_read_overflows, 0);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  670  	KUNIT_EXPECT_EQ(test, fortify_write_overflows, 0);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  671  	/* Legitimate strncat() now 2 bytes shy of end. */
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07 @672  	KUNIT_ASSERT_TRUE(test, strncat(pad.buf, src, partial) == pad.buf);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  673  	KUNIT_EXPECT_EQ(test, fortify_read_overflows, 0);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  674  	KUNIT_EXPECT_EQ(test, fortify_write_overflows, 0);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  675  	/* Last two bytes should be %NUL */
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  676  	KUNIT_EXPECT_EQ(test, pad.buf[sizeof(pad.buf) - 1], '\0');
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  677  	KUNIT_EXPECT_EQ(test, pad.buf[sizeof(pad.buf) - 2], '\0');
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  678  	KUNIT_EXPECT_NE(test, pad.buf[sizeof(pad.buf) - 3], '\0');
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  679  
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  680  	/* Add one more character to the end. */
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07 @681  	KUNIT_ASSERT_TRUE(test, strncat(pad.buf, src, 1) == pad.buf);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  682  	KUNIT_EXPECT_EQ(test, fortify_read_overflows, 0);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  683  	KUNIT_EXPECT_EQ(test, fortify_write_overflows, 0);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  684  	/* Last byte should be %NUL */
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  685  	KUNIT_EXPECT_EQ(test, pad.buf[sizeof(pad.buf) - 1], '\0');
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  686  	KUNIT_EXPECT_NE(test, pad.buf[sizeof(pad.buf) - 2], '\0');
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  687  	KUNIT_EXPECT_NE(test, pad.buf[sizeof(pad.buf) - 3], '\0');
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  688  
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  689  	/* And this one char will overflow. */
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  690  	KUNIT_ASSERT_TRUE(test, strncat(pad.buf, src, 1) == pad.buf);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  691  	KUNIT_EXPECT_EQ(test, fortify_read_overflows, 0);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  692  	KUNIT_EXPECT_EQ(test, fortify_write_overflows, 1);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  693  	/* Last byte should be %NUL thanks to FORTIFY. */
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  694  	KUNIT_EXPECT_EQ(test, pad.buf[sizeof(pad.buf) - 1], '\0');
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  695  	KUNIT_EXPECT_NE(test, pad.buf[sizeof(pad.buf) - 2], '\0');
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  696  	KUNIT_EXPECT_NE(test, pad.buf[sizeof(pad.buf) - 3], '\0');
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  697  	KUNIT_EXPECT_EQ(test, pad.bytes_after, 0);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  698  
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  699  	/* And adding two will overflow more. */
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  700  	KUNIT_ASSERT_TRUE(test, strncat(pad.buf, src, 2) == pad.buf);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  701  	KUNIT_EXPECT_EQ(test, fortify_read_overflows, 0);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  702  	KUNIT_EXPECT_EQ(test, fortify_write_overflows, 2);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  703  	/* Last byte should be %NUL thanks to FORTIFY. */
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  704  	KUNIT_EXPECT_EQ(test, pad.buf[sizeof(pad.buf) - 1], '\0');
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  705  	KUNIT_EXPECT_NE(test, pad.buf[sizeof(pad.buf) - 2], '\0');
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  706  	KUNIT_EXPECT_NE(test, pad.buf[sizeof(pad.buf) - 3], '\0');
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  707  	KUNIT_EXPECT_EQ(test, pad.bytes_after, 0);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  708  
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  709  	/* Force an unterminated destination, and overflow. */
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  710  	pad.buf[sizeof(pad.buf) - 1] = 'A';
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07 @711  	KUNIT_ASSERT_TRUE(test, strncat(pad.buf, src, 1) == pad.buf);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  712  	/* This will have tripped both strlen() and strcat(). */
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  713  	KUNIT_EXPECT_EQ(test, fortify_read_overflows, 1);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  714  	KUNIT_EXPECT_EQ(test, fortify_write_overflows, 3);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  715  	KUNIT_EXPECT_NE(test, pad.buf[sizeof(pad.buf) - 1], '\0');
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  716  	KUNIT_EXPECT_NE(test, pad.buf[sizeof(pad.buf) - 2], '\0');
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  717  	KUNIT_EXPECT_NE(test, pad.buf[sizeof(pad.buf) - 3], '\0');
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  718  	/* But we should not go beyond the end. */
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  719  	KUNIT_EXPECT_EQ(test, pad.bytes_after, 0);
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  720  }
fa4a3f86d4982b6 lib/fortify_kunit.c Kees Cook 2023-04-07  721  

:::::: The code at line 668 was first introduced by commit
:::::: fa4a3f86d4982b603865ccb97dde82f0ae1e3302 fortify: Add KUnit tests for runtime overflows

:::::: TO: Kees Cook <keescook@chromium.org>
:::::: CC: Kees Cook <keescook@chromium.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
