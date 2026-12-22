Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958602;
	b=l9r1pAUGA25nzuiT1ZwPBeAMLXyZ3dyPUrFoYklaS70WBQphWWSHu3BZAoqoytmWCdgt
	 Oc2UNB3GXYAomLkbAdahnsE2L4m4zsqou4+1XAf35Xm6cXbPQDOm5+IGPr7tgMVXDyxGq
	 5GPxXOBlkb9L2pIMALbK9q9eBK0U09NOi2li+e6VLkJkJ8X3h5j74xUeYD2XzfQk387i0
	 jtxs8GHr14tZ3bW9inxQDZXRK7RVg2wvoaLvo/YFFgvSL/FC88ybAjSGAlQtTKnEapYJN
	 reF5167Jk+gOwySOaxUDpDSf1D2bfGR/bSUrewilyft9dDalZFlm0KfjuhsxWz94jbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958602;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=06p6dDvCEVo/SfbPDjUN/mzfQvZP7dauqLeC3UTpxLE=;
	b=QeFRxEB1m7Prp++/G4J3AZFcu6gqqSN9CA8+EqXwRR+tJh8obFhMu4idAzD2oVr2OZ9W
	 yFB6fnM0cFWjfY5WBj7qFvswZL38b37f+0UfNBnjz101o8QrLM7LHBxcjvEisHfV6c2W0
	 oH4lk57XJWUbLDAztUoJJN2h0un5k/Kf7YzTELbhaSnWxGT7zJ77mpJ1qlLBm+EHmlHBz
	 +bq+saw/VxFAM0t8hFHfaEU9QIrPBXu4BgroACtGKCOpLKE7bdT8Wd6TCAs6ysdCodxRz
	 wDOIcVInNHu6IGAL9DUB+EYDrJB22K6A9/MhqBkwDqO/Sjq9PXX5i+VEVL3ZF6qfGPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G87HKSZk;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4157A606A31A
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 16:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4157A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G87HKSZk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797958602; x=1829494602;
  h=date:from:to:cc:subject:message-id;
  bh=06p6dDvCEVo/SfbPDjUN/mzfQvZP7dauqLeC3UTpxLE=;
  b=G87HKSZkcB5LN9YY8dZly+xGtpfUOTO1ntWGcAf+P5otTbqhS1YwNYPr
   hoZz3XI9GGtjXHhMqvfeL4FAclrax7+taGcLe6NDIjQfZPNg/ubefWxd+
   0JFx4DHwfXCN9PGujWLQ09w65WWod19jXdQJ8rmZbzFavMb2R0piWG5aj
   OZxLpbBLUkI0KDSUhqUNaj6ZNBLVunhhOlUsbaTP1v11LnqclKVSct3ub
   HyqGV0KAoxGipGMhHl4YWDrtxmCT58o/ZaR7XYh7gW6Nec81XfQ7nsuoh
   PLNbMOPrZYBtS9xe5iWKDGM7Ny4A6Ekk6+TlEuOp7TdaUY4JugtMtMjtr
   Q==;
X-CSE-ConnectionGUID: Dh712EyQTdeIeC7r0UPrtQ==
X-CSE-MsgGUID: EW/tTEvfT+yJ2vpnlNcZJA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6953877"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6953877"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 08:56:39 -0800
X-CSE-ConnectionGUID: 2w3Qt95GQVaUaKyVAr4UnA==
X-CSE-MsgGUID: sDPqJTE/Rzy83xgZQGHkYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19184388"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 22 Dec 2026 08:56:38 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xg3AB-000000000xj-0dUb;
	Tue, 22 Dec 2026 16:56:35 +0000
Date: Tue, 22 Dec 2026 17:56:21 +0100
From: kernel test robot <lkp@intel.com>
To: Ingo Molnar <mingo@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Mark Brown <broonie@kernel.org>
Subject: [himanshujha199640-next:pr/1 6445/6703]
 arch/s390/include/asm/spinlock.h:38:39: error: implicit declaration of
 function 'arch_spin_relax'; did you mean 'arch_spin_unlock'?
Message-ID: <20261222175040.rANlpwvi-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/himanshujha199640/linux-next pr/1
head:   84e5773cd09bf48a2960f0e8372e9eb8e18a307a
commit: 4ce477e33891481581b6c934c7304ae3fbddbe54 [6445/6703] Merge remote-tracking branch 'tip/auto-latest'
config: s390-randconfig-2005-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222175040.rANlpwvi-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 7.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222175040.rANlpwvi-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222175040.rANlpwvi-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/spinlock.h:87:0,
                    from kernel/locking/spinlock.c:19:
   kernel/locking/spinlock.c: In function '__raw_spin_lock':
>> arch/s390/include/asm/spinlock.h:38:39: error: implicit declaration of function 'arch_spin_relax'; did you mean 'arch_spin_unlock'? [-Werror=implicit-function-declaration]
    #define arch_spin_relax               arch_spin_relax
                                          ^
   kernel/locking/spinlock.c:70:4: note: in expansion of macro 'arch_spin_relax'
       arch_##op##_relax(&lock->raw_lock);  \
       ^~~~~
   kernel/locking/spinlock.c:124:1: note: in expansion of macro 'BUILD_LOCK_OPS'
    BUILD_LOCK_OPS(spin, raw_spinlock);
    ^~~~~~~~~~~~~~
   cc1: some warnings being treated as errors


vim +38 arch/s390/include/asm/spinlock.h

    28	
    29	/*
    30	 * Simple spin lock operations.  There are two variants, one clears IRQ's
    31	 * on the local processor, one does not.
    32	 *
    33	 * We make no fairness assumptions. They have a cost.
    34	 *
    35	 * (the type definitions are in asm/spinlock_types.h)
    36	 */
    37	
  > 38	#define arch_spin_relax               arch_spin_relax
    39	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
