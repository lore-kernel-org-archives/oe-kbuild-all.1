Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112809;
	b=kEfYhN3J8h49d0/g092HxpQrvlAluBCccX2Je78t14TlDuEZx//MQdXM8lmg1LmClJXd
	 A3h+4v1WY6Je1uyYCYlx/hcbaxOxsKD/0WJoQnAyo3KUK7wJ1qkCN8Pq1NBGhgWXh3L7a
	 l257LONMN0S+ow2UOdlHU3u2s1EBlgkDAPDCToAHImznfnFKTeb2at6j1FoMIYkm6a9+6
	 BGJqt/vMK9eYP99ptaAjsbS78xJVpnIkNgqo2a8dJCss33i+bvD0DgaWSvYhkGXsQ/Ktb
	 rgOXBSE5ZdqiSxnMshy3YJ5D6Uk6jeHsVmhNNIFRo+lkogdcAwWLZtkc2lB91TEq7EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112809;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Oa0LOuXbginDqihz3gV4vTI1d03Oij9tU5n413D3JT8=;
	b=wSMwT+B6ZEUKyqQN+rYCfpbCHjf7xVzH2lwowdGES5z37zIMgq5Y+HdNczk3ZPH5Hq2/
	 iq/vO/D4IBrLYFF9MNVeqWAgU+tu+gUY553b6rejjA4D4K4GbHw7w07nSDNRPPdAzySKw
	 jsIAEUzG14tLUgu6Om9qYa87RbntWEUVwGX09Hqfa3vu6bFks4rJvEsa5RZ2pBIQa1Fzo
	 kpOH3usfWkpttJMk2RBEDDlm/oSucbuQsw+C3k4OnDXYHT/skX/fENETM7+OufdHzR5BW
	 us0f0UT7ylVUsFpuzOLXEDtuZS0iyhLgO2PHvDg3FSFz5FpMe6AdBGBMOmUldudUMVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DU1aR2Le;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763C8606A32C
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 22:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 763C8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DU1aR2Le
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797112809; x=1828648809;
  h=date:from:to:cc:subject:message-id;
  bh=p/O3QO9OmMdElX5MewjvQar+MJ6ABQXKC6KVXIFmkVY=;
  b=DU1aR2Le3bV0mpdKT0eYuVWQX/YUnWegY5/rpNbMIXa2LB8kB5pbOYkW
   vOrP+jYOp1GGoXDRZcFwQ4N+e/awN6X/n6FiEa9IsLXPq4cy6K3YmLDQ7
   EkmlLs8b3QB3Ljk/Cd6CoF0tUjWC32+ZcytdDWzJ29A8ZhhBsLCKdVhyw
   k0cgEbX4Hsu8hu6RxUdTpbwxOpzCcuxC5zcXdXzHA7Mu2a5UKWc+mEaBf
   j8qjparzyaqpFsPYa81mOxNZtTkN31CR8655k2yCV/U2pYcj/NxWaWQjh
   BRQe2jTxqKHoREeTbpmRf8JbEU29EasxfXN064ZS+VBw1UnuwNihBxf9f
   A==;
X-CSE-ConnectionGUID: QzFNOuV6RM+RpfCT00HQfg==
X-CSE-MsgGUID: I2GJwVszRhmWcGqKrJGVnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="920966"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="920966"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 14:00:06 -0800
X-CSE-ConnectionGUID: sa+38J/JQ8K10M9nbQOtUA==
X-CSE-MsgGUID: BtI5L4PPRr6jEn799CGmzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16235574"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 12 Dec 2026 14:00:04 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcV8M-000000002Ex-1InK;
	Sat, 12 Dec 2026 22:00:02 +0000
Date: Sat, 12 Dec 2026 22:59:49 +0100
From: kernel test robot <lkp@intel.com>
To: Ammar Faizi <ammarfaizi2@openresty.com>
Cc: oe-kbuild-all@lists.linux.dev, Ammar Faizi <ammarfaizi2@gnuweeb.org>,
 "GNU/Weeb Mailing List" <gwml@vger.gnuweeb.org>
Subject: [ammarfaizi2-block:testing/af/io_uring-7.4 50/60]
 io_uring/advise.c:75:39: sparse: sparse: incorrect type in argument 1
 (different address spaces)
Message-ID: <20261212225248.lzfvXwk8-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/ammarfaizi2/linux-block testing/af/io_uring-7.4
head:   3ade5acf1f435cdf6b0fcc41e2c92b10f70ff154
commit: 34e1836661da8548c198c04358a7dc7740bd699d [50/60] io_uring/advise: retry a madvise that asks for a syscall restart
config: arm-randconfig-r2306-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212225248.lzfvXwk8-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 058dc3571cffcca8bf8b60847ae74b09a2070f3d)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212225248.lzfvXwk8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212225248.lzfvXwk8-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> io_uring/advise.c:75:39: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *lock @@     got struct spinlock [noderef] __rcu * @@
   io_uring/advise.c:75:39: sparse:     expected struct spinlock [usertype] *lock
   io_uring/advise.c:75:39: sparse:     got struct spinlock [noderef] __rcu *
   io_uring/advise.c:77:41: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *lock @@     got struct spinlock [noderef] __rcu * @@
   io_uring/advise.c:77:41: sparse:     expected struct spinlock [usertype] *lock
   io_uring/advise.c:77:41: sparse:     got struct spinlock [noderef] __rcu *

vim +75 io_uring/advise.c

    51	
    52	int io_madvise(struct io_kiocb *req, unsigned int issue_flags)
    53	{
    54	#if defined(CONFIG_ADVISE_SYSCALLS) && defined(CONFIG_MMU)
    55		struct io_madvise *ma = io_kiocb_to_cmd(req, struct io_madvise);
    56		int ret;
    57	
    58		WARN_ON_ONCE(issue_flags & IO_URING_F_NONBLOCK);
    59	
    60		ret = do_madvise(current->mm, ma->addr, ma->len, ma->advice);
    61		/*
    62		 * MADV_GUARD_INSTALL may ask for a syscall restart through
    63		 * restart_syscall(), which nothing does for us here. Retry like
    64		 * process_madvise() does, and drop the TIF_SIGPENDING it set so the
    65		 * next work on this worker doesn't see a signal that isn't there.
    66		 */
    67		if (unlikely(ret == -ERESTARTNOINTR)) {
    68			do {
    69				cond_resched();
    70				ret = do_madvise(current->mm, ma->addr, ma->len,
    71						 ma->advice);
    72			} while (ret == -ERESTARTNOINTR &&
    73				 !fatal_signal_pending(current));
    74	
  > 75			spin_lock_irq(&current->sighand->siglock);
    76			recalc_sigpending();
    77			spin_unlock_irq(&current->sighand->siglock);
    78		}
    79		io_req_set_res(req, ret, 0);
    80		return IOU_COMPLETE;
    81	#else
    82		return -EOPNOTSUPP;
    83	#endif
    84	}
    85	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
