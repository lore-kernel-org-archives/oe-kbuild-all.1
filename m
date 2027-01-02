Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798868286;
	b=K2mTvkiQJB5KfWblJ1ZLtWdMukTzQmH3dv8ZWHejvanT8rpfptEA/OiqFsiGIUUWussi
	 GjbZbs1QZY1sJDlQxcAySJmlU4XaRimb+exRtFXcUIQPnFO9gXTOurZN9oZcjBm5qWFDb
	 M0oF4B8NdSgBSzSSeN5YReYSCUAdRdBC2JjEFSRzqe+JNTZRF77lxFXAdvIWZdzseHA3l
	 6xJsfY+Nx4RxGFJ6EsCPSGi0l3V0oCWj1zDfD3Ik6OQIKpBLe8+hozDUtfmbZXONEuSWB
	 CaWDFIJUGLb/w5Vk4POhQap8NMTP5gnHWV4QxjIIjR2/8EzE2Z4nIlxpgYnAl3KrHfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798868286;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ShMUjSFEst+7zUoAt2HxM7Y2KbE81fsbGyq0VNCJMnw=;
	b=Zy3kW44rVSWwdq8zQfPWtRSrzwU9L2/BcRDyUVxe8IUvztJK256Aj4fhqBnwMwjS3f0J
	 G4e4E+VZSv6IoV7YpaLBAuAQ3K77fBCBG4KI/0KUds2AeNWqGbI/qr+0NMzOxdxq3EuQI
	 4oCI9HaeT8ehX2NLjzK/u2zwv+BTfEWdiOFYIB1pVg+LLn7zVKftxmU2RQx4am/xAUvrF
	 KS4olCtFZIwP+W5cat1IPtKis857NwVtz7CwDkCeBjkJD96RmG5R4PARyVPd13Lz3KJOC
	 YhiXA77ihv95Pqic86ZDq2RoPZrPUWUhxZ0U8EJ+htq2FOiTOmw1x9INiPpqCZzxKjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="PWC/So8T";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B13D606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 05:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B13D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PWC/So8T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798868286; x=1830404286;
  h=date:from:to:cc:subject:message-id;
  bh=ShMUjSFEst+7zUoAt2HxM7Y2KbE81fsbGyq0VNCJMnw=;
  b=PWC/So8Tt7k4vwjtYQ50/jHML4CgQZnyujyd1aDuF8Zk/3GUTs9cyyfV
   CLSMgHtXgn66Ql94k+ea/3xBCrH7ve1P/VdXqwypLnH53dSwUpYdIEtQj
   Psd078ovr/RuO/w6l8FilElbskQBTO1SxgI9Ko43wGD86R12yb8Qcjo+9
   cu32XGTOOurIs+TcvtJ/9UmDz9eV0K08I6frcgnx2Wj0v1N6oUjMXVTw8
   RY3l2lpB7asgyRQGg67Cu/d13BC+KQ7rrmz9E1a0MnvvPl7oE8T2Otzfp
   acOay21zpACo7VbhIuSbwBUpwYAVWX5Bbnr8MMaxWeDcPuQhvgA/Yxtof
   A==;
X-CSE-ConnectionGUID: HrFiTgcCRbKcZaZjB3CIkQ==
X-CSE-MsgGUID: hRAnHi/cTImVAWrlVJgHqA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7636240"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7636240"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 21:38:05 -0800
X-CSE-ConnectionGUID: CdRqU3QISsuCJeiLIE32pA==
X-CSE-MsgGUID: vHljbxixTrexcOZaJ3kd9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="18364419"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 01 Jan 2027 21:38:04 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjroX-0000000019T-0nyW;
	Sat, 02 Jan 2027 05:38:01 +0000
Date: Sat, 02 Jan 2027 06:37:49 +0100
From: kernel test robot <lkp@intel.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [ebiggers:block-pending 5/5]
 block/blk-crypto-profile_kunit.c:46:1-20: test_keyslot_program() asserts
 &profile->lock is held but lacks __must_hold(&profile->lock) or
 __must_hold_shared(&profile->lock)
Message-ID: <20270102063323.yHDYs2FS-lkp@intel.com>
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
head:   ad013c5a8d97e324b01d877ecdd1ba8e3b909a0f
commit: ad013c5a8d97e324b01d877ecdd1ba8e3b909a0f [5/5] blk-crypto: Add KUnit tests for keyslot management
config: sparc64-randconfig-r2102-20261231 (https://download.01.org/0day-ci/archive/20270102/20270102063323.yHDYs2FS-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102063323.yHDYs2FS-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> block/blk-crypto-profile_kunit.c:46:1-20: test_keyslot_program() asserts &profile->lock is held but lacks __must_hold(&profile->lock) or __must_hold_shared(&profile->lock)
>> block/blk-crypto-profile_kunit.c:62:1-20: test_keyslot_evict() asserts &profile->lock is held but lacks __must_hold(&profile->lock) or __must_hold_shared(&profile->lock)

vim +46 block/blk-crypto-profile_kunit.c

    39	
    40	static int test_keyslot_program(struct blk_crypto_profile *profile,
    41					const struct blk_crypto_key *key,
    42					unsigned int slot)
    43	{
    44		struct test_crypto_profile *tp = to_test_profile(profile);
    45	
  > 46		lockdep_assert_held(&profile->lock);
    47		tp->program_calls++;
    48		if (tp->program_err)
    49			return tp->program_err;
    50		if (WARN_ON_ONCE(slot >= profile->num_slots || slot >= TEST_MAX_SLOTS))
    51			return -EINVAL;
    52		WRITE_ONCE(tp->hw_slots[slot], key);
    53		return 0;
    54	}
    55	
    56	static int test_keyslot_evict(struct blk_crypto_profile *profile,
    57				      const struct blk_crypto_key *key,
    58				      unsigned int slot)
    59	{
    60		struct test_crypto_profile *tp = to_test_profile(profile);
    61	
  > 62		lockdep_assert_held(&profile->lock);
    63		tp->evict_calls++;
    64		tp->last_evict_slot = slot;
    65		if (tp->evict_err)
    66			return tp->evict_err;
    67		if (profile->num_slots == 0)
    68			return 0;
    69		if (WARN_ON_ONCE(slot >= profile->num_slots || slot >= TEST_MAX_SLOTS))
    70			return -EINVAL;
    71		if (WARN_ON_ONCE(READ_ONCE(tp->hw_slots[slot]) != key))
    72			return -EINVAL;
    73		WRITE_ONCE(tp->hw_slots[slot], NULL);
    74		return 0;
    75	}
    76	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
