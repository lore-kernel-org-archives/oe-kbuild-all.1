Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229202;
	b=DKyUK3lNhZ2c17cwSsgJVeyGSBkjbwNk2iTrQYiuevx2eezyulGCCw5R5b6amR51Tja/
	 CQyKwZ/eew9N/rKe0F1+nI/lWpZXpQBlOdTlwtywMA/zJ0ZF68K2clwEeRrBjghfB8N7r
	 eu/cR24k7CXoLeDNVY35VuthZdJ7+hi6ufOjWHaSGd3T1HXNxQxrTB3UDFc33hAdG5ady
	 Eo2qxxnAfA2DUU3YCAnG+/A3vbZ4Bpk5J+P2soJsbEMjKVRXk3RCktTeqqw4MoCEyIgrI
	 vMBRoChVxWnNKqf4iqAQ6f3/0Rj4Y0hiniXjUbGPf7meLEVT+oKcp3pceiPJLxLfgAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229202;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TD6mw59+dElL+653JeJ+Q6U/b8ynRsb+Zkyqk9PPLPI=;
	b=NEUwoGQsMZulFbizdulM68i0RlaVPbxSx3/HaKT92hiNfQHgFYASBQgX4jt4xZSQO1sg
	 lQZflQiCwxhdv/XlH1O8c+CjO+IQ7CCchZsILlJQxpqJgw0AQwIFFbKVXh/4utpw/fniy
	 TKU2fgEdoa2PGHMM5RNPpc/jKxJcmeeu9BO3FNYsHm6FVcoyAZoDbEazj+swSelZA61Sr
	 1BQD+BeKO8MsQjKAKoIkKyYVXTxVs+SnqYltYoCGtYDkqII0b2k8TUt1D0xvmZyaGMRdL
	 q77RtbksXT3Y2kAL+Olv2UAd7kcdLJonT/1t7bkTlP/Z45Ka71WZk2LLzXO3/c/Ud6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g9MAWh6R;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D14606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 06:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72D14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g9MAWh6R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797229202; x=1828765202;
  h=date:from:to:cc:subject:message-id;
  bh=TD6mw59+dElL+653JeJ+Q6U/b8ynRsb+Zkyqk9PPLPI=;
  b=g9MAWh6RYsMt///bPJimdTPcAG79JoQPjeqHtCw3pilWorDNkeSJoI6x
   tniW7Vj5o+J0NP5rjDufovp6m4r4zej1CcN5Bg6b8x8ZqphHSmhLPnCh9
   WVlSyJz5v4kOtIB9yBwU0bxV/DJImy/xMGUaUEyz3E9A3+qxUmWyc6WvB
   xLBs/VMYLdPFrjA5EoM2A5JtXOGjXUVO9Obhl65mALx19bf/koViP77fq
   9mK+a/25kpvOlr09Dupb9ti2IWQ3r49PkLcC9KGlByPmXk/FVNoc8sKAJ
   a4eLa+kzUHR9KQCLREcb0KpfMkuDzZAl0180TpnI8qxuTJ3euvFg1DC1L
   Q==;
X-CSE-ConnectionGUID: bvI7eyYyQfyY4BWJqrzJ7g==
X-CSE-MsgGUID: 0isc1elmRke+SIexssmmXg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6257760"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6257760"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 22:20:02 -0800
X-CSE-ConnectionGUID: dAXCRMTSR6OWdcVgfaep0Q==
X-CSE-MsgGUID: bTwhFojqR0Co3BL9HTiLkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16487104"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 13 Dec 2026 22:19:59 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xczPh-000000002nx-0Poa;
	Mon, 14 Dec 2026 06:19:57 +0000
Date: Mon, 14 Dec 2026 07:19:28 +0100
From: kernel test robot <lkp@intel.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [ebiggers:block-pending 5/5]
 block/blk-crypto-profile_kunit.c:125:9: sparse: sparse: restricted
 blk_status_t degrades to integer
Message-ID: <20261214071011.fCKSbjCO-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git block-pending
head:   cc529a631210987b58893b4e2654537d4aa78365
commit: cc529a631210987b58893b4e2654537d4aa78365 [5/5] blk-crypto: Add KUnit tests for keyslot management
config: hexagon-randconfig-r2309-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214071011.fCKSbjCO-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 2026b46b7de9262c76a75cc97c8daf3af7bc261e)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214071011.fCKSbjCO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214071011.fCKSbjCO-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> block/blk-crypto-profile_kunit.c:125:9: sparse: sparse: restricted blk_status_t degrades to integer
>> block/blk-crypto-profile_kunit.c:125:9: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long left_value @@     got restricted blk_status_t const __left @@
   block/blk-crypto-profile_kunit.c:125:9: sparse:     expected long long left_value
   block/blk-crypto-profile_kunit.c:125:9: sparse:     got restricted blk_status_t const __left
   block/blk-crypto-profile_kunit.c:135:9: sparse: sparse: restricted blk_status_t degrades to integer
   block/blk-crypto-profile_kunit.c:135:9: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long left_value @@     got restricted blk_status_t const __left @@
   block/blk-crypto-profile_kunit.c:135:9: sparse:     expected long long left_value
   block/blk-crypto-profile_kunit.c:135:9: sparse:     got restricted blk_status_t const __left
   block/blk-crypto-profile_kunit.c:169:17: sparse: sparse: restricted blk_status_t degrades to integer
   block/blk-crypto-profile_kunit.c:169:17: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long left_value @@     got restricted blk_status_t const __left @@
   block/blk-crypto-profile_kunit.c:169:17: sparse:     expected long long left_value
   block/blk-crypto-profile_kunit.c:169:17: sparse:     got restricted blk_status_t const __left
   block/blk-crypto-profile_kunit.c:183:9: sparse: sparse: restricted blk_status_t degrades to integer
   block/blk-crypto-profile_kunit.c:183:9: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long left_value @@     got restricted blk_status_t const __left @@
   block/blk-crypto-profile_kunit.c:183:9: sparse:     expected long long left_value
   block/blk-crypto-profile_kunit.c:183:9: sparse:     got restricted blk_status_t const __left
   block/blk-crypto-profile_kunit.c:203:9: sparse: sparse: restricted blk_status_t degrades to integer
   block/blk-crypto-profile_kunit.c:203:9: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long left_value @@     got restricted blk_status_t const __left @@
   block/blk-crypto-profile_kunit.c:203:9: sparse:     expected long long left_value
   block/blk-crypto-profile_kunit.c:203:9: sparse:     got restricted blk_status_t const __left
   block/blk-crypto-profile_kunit.c:209:9: sparse: sparse: restricted blk_status_t degrades to integer
   block/blk-crypto-profile_kunit.c:209:9: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long left_value @@     got restricted blk_status_t const __left @@
   block/blk-crypto-profile_kunit.c:209:9: sparse:     expected long long left_value
   block/blk-crypto-profile_kunit.c:209:9: sparse:     got restricted blk_status_t const __left
   block/blk-crypto-profile_kunit.c:225:9: sparse: sparse: restricted blk_status_t degrades to integer
   block/blk-crypto-profile_kunit.c:225:9: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long left_value @@     got restricted blk_status_t const __left @@
   block/blk-crypto-profile_kunit.c:225:9: sparse:     expected long long left_value
   block/blk-crypto-profile_kunit.c:225:9: sparse:     got restricted blk_status_t const __left
   block/blk-crypto-profile_kunit.c:250:9: sparse: sparse: restricted blk_status_t degrades to integer
   block/blk-crypto-profile_kunit.c:250:9: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long left_value @@     got restricted blk_status_t const __left @@
   block/blk-crypto-profile_kunit.c:250:9: sparse:     expected long long left_value
   block/blk-crypto-profile_kunit.c:250:9: sparse:     got restricted blk_status_t const __left
   block/blk-crypto-profile_kunit.c:253:9: sparse: sparse: restricted blk_status_t degrades to integer
   block/blk-crypto-profile_kunit.c:253:9: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long left_value @@     got restricted blk_status_t const __left @@
   block/blk-crypto-profile_kunit.c:253:9: sparse:     expected long long left_value
   block/blk-crypto-profile_kunit.c:253:9: sparse:     got restricted blk_status_t const __left
   block/blk-crypto-profile_kunit.c:261:9: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long left_value @@     got restricted blk_status_t const __left @@
   block/blk-crypto-profile_kunit.c:261:9: sparse:     expected long long left_value
   block/blk-crypto-profile_kunit.c:261:9: sparse:     got restricted blk_status_t const __left
>> block/blk-crypto-profile_kunit.c:261:9: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long right_value @@     got restricted blk_status_t const __right @@
   block/blk-crypto-profile_kunit.c:261:9: sparse:     expected long long right_value
   block/blk-crypto-profile_kunit.c:261:9: sparse:     got restricted blk_status_t const __right
   block/blk-crypto-profile_kunit.c:274:9: sparse: sparse: restricted blk_status_t degrades to integer
   block/blk-crypto-profile_kunit.c:274:9: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long left_value @@     got restricted blk_status_t const __left @@
   block/blk-crypto-profile_kunit.c:274:9: sparse:     expected long long left_value
   block/blk-crypto-profile_kunit.c:274:9: sparse:     got restricted blk_status_t const __left
   block/blk-crypto-profile_kunit.c:301:9: sparse: sparse: restricted blk_status_t degrades to integer
   block/blk-crypto-profile_kunit.c:301:9: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long left_value @@     got restricted blk_status_t const __left @@
   block/blk-crypto-profile_kunit.c:301:9: sparse:     expected long long left_value
   block/blk-crypto-profile_kunit.c:301:9: sparse:     got restricted blk_status_t const __left
   block/blk-crypto-profile_kunit.c:314:9: sparse: sparse: restricted blk_status_t degrades to integer
   block/blk-crypto-profile_kunit.c:314:9: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long left_value @@     got restricted blk_status_t const __left @@
   block/blk-crypto-profile_kunit.c:314:9: sparse:     expected long long left_value
   block/blk-crypto-profile_kunit.c:314:9: sparse:     got restricted blk_status_t const __left
   block/blk-crypto-profile_kunit.c:329:9: sparse: sparse: restricted blk_status_t degrades to integer
   block/blk-crypto-profile_kunit.c:329:9: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long left_value @@     got restricted blk_status_t const __left @@
   block/blk-crypto-profile_kunit.c:329:9: sparse:     expected long long left_value
   block/blk-crypto-profile_kunit.c:329:9: sparse:     got restricted blk_status_t const __left
   block/blk-crypto-profile_kunit.c:343:9: sparse: sparse: restricted blk_status_t degrades to integer
   block/blk-crypto-profile_kunit.c:343:9: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long left_value @@     got restricted blk_status_t const __left @@
   block/blk-crypto-profile_kunit.c:343:9: sparse:     expected long long left_value
   block/blk-crypto-profile_kunit.c:343:9: sparse:     got restricted blk_status_t const __left
   block/blk-crypto-profile_kunit.c:346:9: sparse: sparse: restricted blk_status_t degrades to integer
   block/blk-crypto-profile_kunit.c:346:9: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long left_value @@     got restricted blk_status_t const __left @@
   block/blk-crypto-profile_kunit.c:346:9: sparse:     expected long long left_value
   block/blk-crypto-profile_kunit.c:346:9: sparse:     got restricted blk_status_t const __left
   block/blk-crypto-profile_kunit.c:401:9: sparse: sparse: restricted blk_status_t degrades to integer
   block/blk-crypto-profile_kunit.c:401:9: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long left_value @@     got restricted blk_status_t const __left @@
   block/blk-crypto-profile_kunit.c:401:9: sparse:     expected long long left_value
   block/blk-crypto-profile_kunit.c:401:9: sparse:     got restricted blk_status_t const __left
   block/blk-crypto-profile_kunit.c:404:9: sparse: sparse: restricted blk_status_t degrades to integer
   block/blk-crypto-profile_kunit.c:404:9: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long left_value @@     got restricted blk_status_t const __left @@
   block/blk-crypto-profile_kunit.c:404:9: sparse:     expected long long left_value
   block/blk-crypto-profile_kunit.c:404:9: sparse:     got restricted blk_status_t const __left
   block/blk-crypto-profile_kunit.c:423:9: sparse: sparse: restricted blk_status_t degrades to integer
   block/blk-crypto-profile_kunit.c:423:9: sparse: sparse: incorrect type in initializer (different base types) @@     expected long long left_value @@     got restricted blk_status_t const __left @@
   block/blk-crypto-profile_kunit.c:423:9: sparse:     expected long long left_value
   block/blk-crypto-profile_kunit.c:423:9: sparse:     got restricted blk_status_t const __left

vim +125 block/blk-crypto-profile_kunit.c

   111	
   112	/* Test initial programming, active fast-path, and idle slow-path reuse. */
   113	static void test_basic_get_put_and_reuse(struct kunit *test)
   114	{
   115		struct test_crypto_profile *tp = test_profile_create(test, 4);
   116		struct blk_crypto_key *keys = test_alloc_keys(test, 2);
   117		struct blk_crypto_keyslot *slot1, *slot2;
   118		unsigned int idx;
   119	
   120		/* Key is not programmed yet. */
   121		KUNIT_EXPECT_NULL(test,
   122				  blk_crypto_try_get_keyslot(&tp->profile, &keys[0]));
   123	
   124		/* First get programs a slot. */
 > 125		KUNIT_ASSERT_EQ(test,
   126				blk_crypto_get_keyslot(&tp->profile, &keys[0], &slot1),
   127				BLK_STS_OK);
   128		KUNIT_ASSERT_NOT_NULL(test, slot1);
   129		idx = blk_crypto_keyslot_index(slot1);
   130		KUNIT_EXPECT_LT(test, idx, 4U);
   131		KUNIT_EXPECT_PTR_EQ(test, tp->hw_slots[idx], &keys[0]);
   132		KUNIT_EXPECT_EQ(test, tp->program_calls, 1U);
   133	
   134		/* Second get and try_get hit the active fast path without reprogram. */
   135		KUNIT_ASSERT_EQ(test,
   136				blk_crypto_get_keyslot(&tp->profile, &keys[0], &slot2),
   137				BLK_STS_OK);
   138		KUNIT_ASSERT_PTR_EQ(test, slot2, slot1);
   139		blk_crypto_put_keyslot(slot2);
   140	
   141		slot2 = blk_crypto_try_get_keyslot(&tp->profile, &keys[0]);
   142		KUNIT_ASSERT_PTR_EQ(test, slot2, slot1);
   143		blk_crypto_put_keyslot(slot2);
   144		KUNIT_EXPECT_EQ(test, tp->program_calls, 1U);
   145	
   146		/* Drop last ref so slot becomes idle, then reacquire via slow path. */
   147		blk_crypto_put_keyslot(slot1);
   148		slot2 = blk_crypto_try_get_keyslot(&tp->profile, &keys[0]);
   149		KUNIT_ASSERT_PTR_EQ(test, slot2, slot1);
   150		KUNIT_EXPECT_EQ(test, tp->program_calls, 1U);
   151	
   152		/* Unprogrammed second key still misses try_get. */
   153		KUNIT_EXPECT_NULL(test,
   154				  blk_crypto_try_get_keyslot(&tp->profile, &keys[1]));
   155	
   156		blk_crypto_put_keyslot(slot2);
   157	}
   158	
   159	/* Test that recycling an idle slot picks the least recently used one. */
   160	static void test_lru_reprogramming(struct kunit *test)
   161	{
   162		struct test_crypto_profile *tp = test_profile_create(test, 4);
   163		struct blk_crypto_key *keys = test_alloc_keys(test, 5);
   164		struct blk_crypto_keyslot *slots[4], *slot;
   165		unsigned int i;
   166	
   167		/* Fill all 4 slots and release them in order 0, 1, 2, 3. */
   168		for (i = 0; i < 4; i++) {
   169			KUNIT_ASSERT_EQ(test,
   170					blk_crypto_get_keyslot(&tp->profile, &keys[i],
   171							       &slots[i]),
   172					BLK_STS_OK);
   173			blk_crypto_put_keyslot(slots[i]);
   174		}
   175		KUNIT_EXPECT_EQ(test, tp->program_calls, 4U);
   176	
   177		/* Touch key 0 so key 1 becomes the least recently used. */
   178		slot = blk_crypto_try_get_keyslot(&tp->profile, &keys[0]);
   179		KUNIT_ASSERT_PTR_EQ(test, slot, slots[0]);
   180		blk_crypto_put_keyslot(slot);
   181	
   182		/* Programming key 4 must recycle key 1's slot. */
   183		KUNIT_ASSERT_EQ(test,
   184				blk_crypto_get_keyslot(&tp->profile, &keys[4], &slot),
   185				BLK_STS_OK);
   186		KUNIT_EXPECT_PTR_EQ(test, slot, slots[1]);
   187		KUNIT_EXPECT_PTR_EQ(test, tp->hw_slots[blk_crypto_keyslot_index(slot)],
   188				    &keys[4]);
   189		KUNIT_EXPECT_NULL(test,
   190				  blk_crypto_try_get_keyslot(&tp->profile, &keys[1]));
   191		KUNIT_EXPECT_EQ(test, tp->program_calls, 5U);
   192	
   193		blk_crypto_put_keyslot(slot);
   194	}
   195	
   196	/* Test a profile with a single keyslot. */
   197	static void test_single_slot_profile(struct kunit *test)
   198	{
   199		struct test_crypto_profile *tp = test_profile_create(test, 1);
   200		struct blk_crypto_key *keys = test_alloc_keys(test, 2);
   201		struct blk_crypto_keyslot *slot1, *slot2;
   202	
   203		KUNIT_ASSERT_EQ(test,
   204				blk_crypto_get_keyslot(&tp->profile, &keys[0], &slot1),
   205				BLK_STS_OK);
   206		KUNIT_EXPECT_EQ(test, blk_crypto_keyslot_index(slot1), 0U);
   207		blk_crypto_put_keyslot(slot1);
   208	
   209		KUNIT_ASSERT_EQ(test,
   210				blk_crypto_get_keyslot(&tp->profile, &keys[1], &slot2),
   211				BLK_STS_OK);
   212		KUNIT_EXPECT_PTR_EQ(test, slot2, slot1);
   213		KUNIT_EXPECT_NULL(test,
   214				  blk_crypto_try_get_keyslot(&tp->profile, &keys[0]));
   215		blk_crypto_put_keyslot(slot2);
   216	}
   217	
   218	/* Test a profile with zero keyslots (passthrough to underlying devices). */
   219	static void test_zero_slot_profile(struct kunit *test)
   220	{
   221		struct test_crypto_profile *tp = test_profile_create(test, 0);
   222		struct blk_crypto_key *key = test_alloc_keys(test, 1);
   223		struct blk_crypto_keyslot *slot = (void *)0x1;
   224	
   225		KUNIT_EXPECT_EQ(test, blk_crypto_get_keyslot(&tp->profile, key, &slot),
   226				BLK_STS_OK);
   227		KUNIT_EXPECT_NULL(test, slot);
   228		KUNIT_EXPECT_NULL(test, blk_crypto_try_get_keyslot(&tp->profile, key));
   229	
   230		KUNIT_EXPECT_EQ(test, __blk_crypto_evict_key(&tp->profile, key), 0);
   231		KUNIT_EXPECT_EQ(test, tp->evict_calls, 1U);
   232		KUNIT_EXPECT_EQ(test, tp->last_evict_slot, -1U);
   233	
   234		blk_crypto_reprogram_all_keys(&tp->profile);
   235		KUNIT_EXPECT_EQ(test, tp->program_calls, 0U);
   236	
   237		tp->profile.ll_ops.keyslot_evict = NULL;
   238		KUNIT_EXPECT_EQ(test, __blk_crypto_evict_key(&tp->profile, key), 0);
   239		KUNIT_EXPECT_EQ(test, tp->evict_calls, 1U);
   240	}
   241	
   242	/* Test that a keyslot_program() failure returns the slot to idle_slots. */
   243	static void test_program_error_recovery(struct kunit *test)
   244	{
   245		struct test_crypto_profile *tp = test_profile_create(test, 2);
   246		struct blk_crypto_key *keys = test_alloc_keys(test, 3);
   247		struct blk_crypto_keyslot *slot0, *slot1, *slot;
   248	
   249		/* Program keys 0 and 1, then release them so slot0 is LRU. */
   250		KUNIT_ASSERT_EQ(test,
   251				blk_crypto_get_keyslot(&tp->profile, &keys[0], &slot0),
   252				BLK_STS_OK);
   253		KUNIT_ASSERT_EQ(test,
   254				blk_crypto_get_keyslot(&tp->profile, &keys[1], &slot1),
   255				BLK_STS_OK);
   256		blk_crypto_put_keyslot(slot0);
   257		blk_crypto_put_keyslot(slot1);
   258	
   259		/* Inject an error when reprogramming slot0 for key 2. */
   260		tp->program_err = -EIO;
 > 261		KUNIT_EXPECT_EQ(test,
   262				blk_crypto_get_keyslot(&tp->profile, &keys[2], &slot),
   263				BLK_STS_IOERR);
   264		KUNIT_EXPECT_NULL(test, slot);
   265	
   266		/* Key 0 was unlinked before programming, and key 2 wasn't published. */
   267		KUNIT_EXPECT_NULL(test,
   268				  blk_crypto_try_get_keyslot(&tp->profile, &keys[0]));
   269		KUNIT_EXPECT_NULL(test,
   270				  blk_crypto_try_get_keyslot(&tp->profile, &keys[2]));
   271	
   272		/* The empty slot0 must be returned to the front of idle_slots. */
   273		tp->program_err = 0;
   274		KUNIT_ASSERT_EQ(test,
   275				blk_crypto_get_keyslot(&tp->profile, &keys[2], &slot),
   276				BLK_STS_OK);
   277		KUNIT_EXPECT_PTR_EQ(test, slot, slot0);
   278		KUNIT_EXPECT_PTR_EQ(test, tp->hw_slots[blk_crypto_keyslot_index(slot0)],
   279				    &keys[2]);
   280		blk_crypto_put_keyslot(slot);
   281	
   282		/* Key 1 must still be intact in slot1. */
   283		slot = blk_crypto_try_get_keyslot(&tp->profile, &keys[1]);
   284		KUNIT_ASSERT_PTR_EQ(test, slot, slot1);
   285		blk_crypto_put_keyslot(slot);
   286	}
   287	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
