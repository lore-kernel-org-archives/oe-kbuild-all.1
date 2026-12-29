Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575549;
	b=bpWb+Mpc9uz1I/rP4SEKFwZhFX5y7J5ktE5O0pM/JQzqgQNWLETZsJ+DiPpe2dF+B6az
	 A52LVW04NL1p+6MYTRL1om5wX/n34q+n26wyGGKThRN9DfGeR8NCY1hVm8qf8DFIeahKo
	 rhOKrQVnk1rg82mHIUv89Zt1doe2K5SmabuPxNIACSLqodFnJ4W1EZnbomrkGTwyKL80d
	 S1kpsE0658UljUxYpZDa0U+luPJryLFmJKM6n5bnbNyN9NYnnZWirBmZjNF3zJjU6Iha9
	 Kql4E21VPVAdkzOdkkaMRnm5YZ3r0x4Ccjn0q7CIOODHKpSvLCQR09D3PYpyOK9BN4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575549;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=/Q8ut4fPF/OzSDTcpeurtmzJRreanzo8zMK/TrKChiM=;
	b=ZClKivF/SguHpvtChSXNVcsz7y+u8X2Z8vxjjUrZy7VM2xPXs5YTjBBHeQYr02yNWTGG
	 tS9wJHDazO4ibqPUtQrWJyDrewRmQtAi+m6Z5lxTMKJu3SKTYnKcHzpalILbu2r9kYPZh
	 ZjmbnVJXvfLdt+zBmKiz0sH3gDQn07uXbMw6fKRkm+ZLQ7/Wg72K9s28/TOJkIb99xQT4
	 SX+nyPLTrBsw145xhuY9xWIMEtrnShOf5j5YFxZi6Lx79JCuf6WQyYi+afBhK9useva7d
	 Ui7UmJBSYD66leWDPURqAo33QL/32CzHK8Z9EQ2WHjimv6fJb2hzQzj89zTJByV9ixg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wynxrw6H;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D7D2606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 20:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D7D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wynxrw6H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798575549; x=1830111549;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=/Q8ut4fPF/OzSDTcpeurtmzJRreanzo8zMK/TrKChiM=;
  b=Wynxrw6HSyxgmosHnIl+WW42b4KBNND4MWnmcHQbdfvitaZxLxHpT/dM
   u82RuyP2ug4CtBttDZhxEFVLJlSa3UUdOHo6hh/aqa2TH2RlGR6m2QXa/
   IqgsICzVlE3TIQtgp8qpAIhrJVMaTYxm0zPXrLbek3xFDPeN05qn5OvOR
   aMbaC1er5x1EpzyXukb6enw2PVDDEzn1B/1WNA3ZUeOohtVpR/wUDyrpj
   j6cn7S4nmJL1QWuGIKeti9BM7DGifMfdWfiEiaqJf/ZmSL2ZnR3oUkJwL
   x8m4xZjWLbMpD+gVSaEeFsZtVbAKxEGAPdJQUt25a5dr6N0CqQ14ab6xQ
   g==;
X-CSE-ConnectionGUID: iqVQV4FGQsmKlLKl7eUHUw==
X-CSE-MsgGUID: xAC7yNydQtaRHripBA9oBQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7522615"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7522615"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 12:19:08 -0800
X-CSE-ConnectionGUID: ZC/3n8tSQz2Iwdm8MHZilQ==
X-CSE-MsgGUID: utTrCkIER8ecFWP81XGePA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20807776"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 29 Dec 2026 12:19:06 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xidey-000000004Kt-0TLL;
	Tue, 29 Dec 2026 20:19:04 +0000
Date: Tue, 29 Dec 2026 21:19:01 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh?= (Schneider Electric)" <thomas.weissschuh@linutronix.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 64/64]
 kernel/time/aux_clocks_kunit_test.c:226:16: warning: overflow in expression;
 result is -1'857'093'632 with type 'long'
Message-ID: <20261229211303.zgUI1GOS-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/auxclock-nanosleep
head:   e8acf6dc4eb09f34d55db1fa93a8945f75107db1
commit: e8acf6dc4eb09f34d55db1fa93a8945f75107db1 [64/64] test
config: arm-randconfig-r2109-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229211303.zgUI1GOS-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229211303.zgUI1GOS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229211303.zgUI1GOS-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> kernel/time/aux_clocks_kunit_test.c:226:16: warning: overflow in expression; result is -1'857'093'632 with type 'long' [-Winteger-overflow]
     226 |                 24 * 60 * 60 * NSEC_PER_SEC,
         |                 ~~~~~~~~~~~~~^~~~~~~~~~~~~~
   kernel/time/aux_clocks_kunit_test.c:225:7: warning: overflow in expression; result is 611'373'568 with type 'long' [-Winteger-overflow]
     225 |                 181 * NSEC_PER_SEC,
         |                 ~~~~^~~~~~~~~~~~~~
   kernel/time/aux_clocks_kunit_test.c:224:7: warning: overflow in expression; result is -388'626'432 with type 'long' [-Winteger-overflow]
     224 |                 180 * NSEC_PER_SEC,
         |                 ~~~~^~~~~~~~~~~~~~
   kernel/time/aux_clocks_kunit_test.c:223:7: warning: overflow in expression; result is -1'388'626'432 with type 'long' [-Winteger-overflow]
     223 |                 179 * NSEC_PER_SEC,
         |                 ~~~~^~~~~~~~~~~~~~
   kernel/time/aux_clocks_kunit_test.c:222:7: warning: overflow in expression; result is -259'084'288 with type 'long' [-Winteger-overflow]
     222 |                 120 * NSEC_PER_SEC,
         |                 ~~~~^~~~~~~~~~~~~~
   kernel/time/aux_clocks_kunit_test.c:221:6: warning: overflow in expression; result is -129'542'144 with type 'long' [-Winteger-overflow]
     221 |                 60 * NSEC_PER_SEC,
         |                 ~~~^~~~~~~~~~~~~~
   kernel/time/aux_clocks_kunit_test.c:246:20: warning: overflow in expression; result is -1'474'836'480 with type 'long' [-Winteger-overflow]
     246 |                         if (delta <= 20 * NSEC_PER_SEC) {
         |                                      ~~~^~~~~~~~~~~~~~
   kernel/time/aux_clocks_kunit_test.c:255:54: warning: overflow in expression; result is 1'474'836'480 with type 'long' [-Winteger-overflow]
     255 |                 KUNIT_EXPECT_LE(test, ktime_mono_to_aux(&conv, -20 * NSEC_PER_SEC), conv.aux_base);
         |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1187:28: note: expanded from macro 'KUNIT_EXPECT_LE'
    1187 |         KUNIT_EXPECT_LE_MSG(test, left, right, NULL)
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~
   include/kunit/test.h:1192:8: note: expanded from macro 'KUNIT_EXPECT_LE_MSG'
    1190 |         KUNIT_BINARY_INT_ASSERTION(test,                                       \
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    1191 |                                    KUNIT_EXPECTATION,                          \
         |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    1192 |                                    left, <=, right,                            \
         |                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    1193 |                                    fmt,                                        \
         |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    1194 |                                     ##__VA_ARGS__)
         |                                     ~~~~~~~~~~~~~~
   include/kunit/test.h:922:9: note: expanded from macro 'KUNIT_BINARY_INT_ASSERTION'
     918 |         KUNIT_BASE_BINARY_ASSERTION(test,                                      \
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     919 |                                     kunit_binary_assert,                       \
         |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     920 |                                     kunit_binary_assert_format,                \
         |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     921 |                                     assert_type,                               \
         |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     922 |                                     left, op, right,                           \
         |                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     923 |                                     fmt,                                       \
         |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     924 |                                     ##__VA_ARGS__)
         |                                     ~~~~~~~~~~~~~~
   include/kunit/test.h:888:31: note: expanded from macro 'KUNIT_BASE_BINARY_ASSERTION'
     888 |         const typeof(left) __left = (left);                                    \
         |                                      ^~~~
   8 warnings generated.


vim +226 kernel/time/aux_clocks_kunit_test.c

   208	
   209	/*
   210	 * Conversions with large rations must never overflow and wrap around.
   211	 */
   212	static void mono_conv_large_ratio(struct kunit *test)
   213	{
   214		static const s8 percentages[] = {
   215			-60,
   216			60,
   217		};
   218	
   219		static const ktime_t deltas[] = {
   220			0,
   221			60 * NSEC_PER_SEC,
   222			120 * NSEC_PER_SEC,
   223			179 * NSEC_PER_SEC,
   224			180 * NSEC_PER_SEC,
   225			181 * NSEC_PER_SEC,
 > 226			24 * 60 * 60 * NSEC_PER_SEC,
   227			KTIME_MAX / 2,
   228			KTIME_MAX,
   229		};
   230	
   231		for (size_t i = 0; i < ARRAY_SIZE(percentages); i++) {
   232			ktime_t last_mono = KTIME_MIN, last_aux = KTIME_MIN;
   233			struct tk_aux_mono_conv conv;
   234	
   235			setup_aux_mono_conv(&conv, percentages[i], 0, 0);
   236	
   237			for (size_t j = 0; j < ARRAY_SIZE(deltas); j++) {
   238				ktime_t delta = deltas[j];
   239				ktime_t mono, aux;
   240	
   241				mono = ktime_aux_to_mono(&conv, delta);
   242				KUNIT_EXPECT_GE_MSG(test, mono, conv.mono_base, "delta=%lld", delta);
   243				KUNIT_EXPECT_GE_MSG(test, mono, last_mono, "delta=%lld", delta);
   244				last_mono = mono;
   245	
   246				if (delta <= 20 * NSEC_PER_SEC) {
   247					aux = ktime_mono_to_aux(&conv, delta);
   248					KUNIT_EXPECT_GE_MSG(test, aux, conv.aux_base, "delta=%lld", delta);
   249					KUNIT_EXPECT_GE_MSG(test, aux, last_aux, "delta=%lld", delta);
   250					last_aux = aux;
   251				}
   252			}
   253	
   254			KUNIT_EXPECT_LE(test, ktime_aux_to_mono(&conv, KTIME_MIN), conv.mono_base);
   255			KUNIT_EXPECT_LE(test, ktime_mono_to_aux(&conv, -20 * NSEC_PER_SEC), conv.aux_base);
   256		}
   257	}
   258	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
