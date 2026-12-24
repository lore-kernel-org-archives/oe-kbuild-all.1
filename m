Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798071229;
	b=WxYnQPtnt+FNOT4utS68QKffZyTFywur0U2lqzQiZdeYRgaiKzU7bRdjwRX5jFk+lrvG
	 9FF2vZq+3xk+pnN2K1c6hkmGnsX2+u5nJp1GIUgSz+Qp8HDu1RtdtSIM6lfnokwD1uu9v
	 XCjj7PoqoSQKKHVVImJbbaXUznbsfaW0NUIPGHPYfw2KlJ+enuM78LjPrpV/jcHnTkFcv
	 yLO6/jP6r+IzGpbu+7gy3uFjn9pzKv4AwBj/9UoAOhjuMT252FDljS6lOvTVxdZb304hA
	 b3LNIwEW/BiMAWJyGt49XcdZHHJpHnypWscl6q/LwZqFqP0PTiscgdd7wxSuhzpDolA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798071229;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ChF9dE7ks6oyB5B5B8+WBsD5APyjr0cyXyRW4l1rP2E=;
	b=iKGFQVw2SNWdOKXPVFyvpFxzXSi84KCVkyb5u4lRw+8M2l4110Zi63BOM1TbDVSKKvX0
	 txfG3flmnAl6SSMBVGP/25bvpg/y0HYeNHECJnQUXP4anpFDjeUFqf0wZWarkzS+P6P6p
	 gpk6xekxIRG5K7jkQyXjaazCepsPnHmEhsltpPN3maHBD7I9EB3CnyzqDIheDIz0BLX+p
	 kDlNwyEm28rIh/huvhMwQEGcMLhHQbLbbxY23YQcOkJKxGWIVuHvZFBmlZ3o+RmutBQF3
	 wZlVphUCFkIx6sYphl0hsrxnzi/8MeEkQV6QDxoqDxqoiUvFEgPKZsfgZZRYe949RKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E0MgINqF;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13141606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 00:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13141606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E0MgINqF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798071228; x=1829607228;
  h=date:from:to:cc:subject:message-id;
  bh=ChF9dE7ks6oyB5B5B8+WBsD5APyjr0cyXyRW4l1rP2E=;
  b=E0MgINqFzpcfXMh9vsXSsPYcTrcMZEBJy1Mk22HmXD2l1Mm9ZHAXwii6
   hEZ8qQz6Pa7Vv3JU4yGe4Gi1V6gYT9n1rhW7fXs7kxnO6qdZ3H6FTXKrr
   Hx2NAQYE6MqNBKuBkU0QDfzrzMCwkbTg/d/5DIR1GQ2aro9krEcuxSoiB
   YQoxNZeE7uRvw/irKVpqMpE0p+t8r1V1j5lS4Tzhf0eaIuX+DdgPLeFIq
   bkuRqchjcHfpiG9Ce8miSQsQjGQVOxSffracxMh39xJB6UDoDiG5seIhg
   PCFOSnX1QRPuUpLPJ3+maXyB7D4vR/s+9KeVS7QjJ8fwkfoqCx2kcf1JQ
   w==;
X-CSE-ConnectionGUID: pEUxdhXwT1SvMZWrCIa3Eg==
X-CSE-MsgGUID: Sqd2ufhEThmhUGQUDn0qhQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7184851"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7184851"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 16:13:47 -0800
X-CSE-ConnectionGUID: TPa4STUsRt6vXE33z0C24Q==
X-CSE-MsgGUID: hXyZ1R9vTVanNtBFR4zM7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="16242136"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 23 Dec 2026 16:13:46 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgWSm-000000001bD-14Lp;
	Thu, 24 Dec 2026 00:13:44 +0000
Date: Thu, 24 Dec 2026 01:13:37 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18-p3s 0/4]
 mm/mempolicy.c:486:6-25: WARNING: atomic_dec_and_test variation before object
 free at line 494.
Message-ID: <20261224010750.4EQ10O4U-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android17-6.18-p3s
head:   edcb9fe3b2da6a2de04d21cbbddf1eaf8b35ce56
commit: 853f70c67d1b37e368fdcb3e328c4b8c04f53ac0 [0/4] futex: Fix UaF between futex_key_to_node_opt() and vma_replace_policy()
config: x86_64-randconfig-2104-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224010750.4EQ10O4U-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224010750.4EQ10O4U-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> mm/mempolicy.c:486:6-25: WARNING: atomic_dec_and_test variation before object free at line 494.

vim +486 mm/mempolicy.c

^1da177e4c3f415 Linus Torvalds   2005-04-16  482  
52cd3b074050dd6 Lee Schermerhorn 2008-04-28  483  /* Slow path of a mpol destructor. */
c36f6e6dff4d32e Hugh Dickins     2023-10-03  484  void __mpol_put(struct mempolicy *pol)
52cd3b074050dd6 Lee Schermerhorn 2008-04-28  485  {
c36f6e6dff4d32e Hugh Dickins     2023-10-03 @486  	if (!atomic_dec_and_test(&pol->refcnt))
52cd3b074050dd6 Lee Schermerhorn 2008-04-28  487  		return;
853f70c67d1b37e Hao-Yu Yang      2026-03-13  488  	/*
853f70c67d1b37e Hao-Yu Yang      2026-03-13  489  	 * Required to allow mmap_lock_speculative*() access, see for example
853f70c67d1b37e Hao-Yu Yang      2026-03-13  490  	 * futex_key_to_node_opt(). All accesses are serialized by mmap_lock,
853f70c67d1b37e Hao-Yu Yang      2026-03-13  491  	 * however the speculative lock section unbound by the normal lock
853f70c67d1b37e Hao-Yu Yang      2026-03-13  492  	 * boundaries, requiring RCU freeing.
853f70c67d1b37e Hao-Yu Yang      2026-03-13  493  	 */
853f70c67d1b37e Hao-Yu Yang      2026-03-13 @494  	kfree_rcu(pol, rcu);
52cd3b074050dd6 Lee Schermerhorn 2008-04-28  495  }
52cd3b074050dd6 Lee Schermerhorn 2008-04-28  496  

:::::: The code at line 486 was first introduced by commit
:::::: c36f6e6dff4d32ec8b6da8f553933727a57a7a4a mempolicy trivia: slightly more consistent naming

:::::: TO: Hugh Dickins <hughd@google.com>
:::::: CC: Andrew Morton <akpm@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
