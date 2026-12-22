Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916592;
	b=yCndxWoeg+ny8zJqULk6EpBiwKB08Sd8hJ8IrPQnsxKjUzq69dw7w4ehDODmrUmbrxQ8
	 KVQWiZpMWQANW3XMZt/4rQXn38tTsBfZ/5JNWoXV5AJODuyDhjW+KohpnJSACeF1YcbZZ
	 hnXzwQr8Re3A3HPovxc2h4L9UsCDUxvuYnrIUnr35wVMuNbCDjHKASS+f8RHh31x+zkFA
	 TzJTbiWDdOSndxodttnq4zGESWghC4Ppocg3GifbJitNTnDi9tkZKk7Mdsb1KI33Bx8ji
	 zGThqdgLTBDwvTD1u+T8SsN/37FPwujR1+GCefNklc+7KXZjb7EoQZk5ICsL6GogszA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916592;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=nO8HXq8X2XSz/3LOv6KR9h47uK39AghnBPCJwoBSLYY=;
	b=axRWv2sfliIbODyc2GwMX3yrzxmCadyfxyTxGTQuhJK17OTFMZKXEOWaa+VsKW5TgRKm
	 O2EK6Y32E/gGytsHpTF37bcSTr/P7poJK+T3MZo3UmdIJJ6p9Y+5aYJS+WdbmV87zIvAL
	 +KH7eQZF/3qbDW4WmvJbVoIpT17jobEMy6deFmriyATErJjqCKC/o51rH3AtVRg/9/GsP
	 iD9UojiUiIrScGtm898RA+JHJjgdJtAhBh0BL9oQsbZfz0jURbpSFB3GogviAziK5eBiR
	 FeIP4WVGCQwyu/p04jGUMQfROPdEowEcv69Ff6ZzRQceINEIkm9E6sVUXnQAl1D1Z9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MxnX9NLT;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FA5606A33A
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 05:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54FA5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MxnX9NLT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797916592; x=1829452592;
  h=date:from:to:cc:subject:message-id;
  bh=AkVK4Vw2W0sp+E978lHG4PTwfphgswcVQQcdoWT17Yo=;
  b=MxnX9NLTz+YwIg+iG7o7ckRbQXKipBYGXZRrIHIFc4oj79Mm5+fS17pF
   kmopp0jPECvfNrVeuc6vaDymNqPKIAvOJ5ahZ92rFKw3VRZgdRuJgtoS7
   bOq0xqTNhCp3cMDjnsBJ7xwdub8mclpY3EqxkH9jtoCl9SjF1ZNdb5CGQ
   gv3EVKurNF7KdHyc0L26onzs7/eZ4LvSKUYm7ul0FTxABppOJF/aPhW64
   dL3RBIbUSmlcoC0dr5QF/T/KbESHMCNRLiXPg3PTc6zBiK+stMKoo7Q9F
   nfEEeSrKC3VOsnpTB/MgcATWTLpjvHPMymVB7b1gYHCyc7SC8j3ICt0v8
   w==;
X-CSE-ConnectionGUID: a6Pu31CcS7OKDdDZ5FV5vg==
X-CSE-MsgGUID: 4W7QoV9xT9uc30vFK0+Jlw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="224944"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="224944"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:16:31 -0800
X-CSE-ConnectionGUID: Zn2ETCxOR36EfbzNWe1VKw==
X-CSE-MsgGUID: ogr+pegxQSKF3UcxZWG99Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18994239"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 21 Dec 2026 21:16:30 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfsEe-000000000fP-3Jp7;
	Tue, 22 Dec 2026 05:16:28 +0000
Date: Tue, 22 Dec 2026 06:16:08 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 1/1]
 include/trace/hooks/blk.h:51:1: sparse: sparse: incorrect type in assignment
 (different address spaces)
Message-ID: <20261222060811.WnG711Vs-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   2f3e382098ef130bec6414b2defdd53252d32848
commit: 18fc3793db1db68c1a9db2c0300326ac1df1c47e [1/1] ANDROID: block: add vendor hooks to implement IO aggregation in DDK modules.
config: x86_64-randconfig-r2307-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222060811.WnG711Vs-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222060811.WnG711Vs-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222060811.WnG711Vs-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   block/blk-mq.c: note: in included file:
>> include/trace/hooks/blk.h:51:1: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct tracepoint_func *it_func_ptr @@     got struct tracepoint_func [noderef] __rcu *funcs @@
   include/trace/hooks/blk.h:51:1: sparse:     expected struct tracepoint_func *it_func_ptr
   include/trace/hooks/blk.h:51:1: sparse:     got struct tracepoint_func [noderef] __rcu *funcs
   include/trace/hooks/blk.h:55:1: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct tracepoint_func *it_func_ptr @@     got struct tracepoint_func [noderef] __rcu *funcs @@
   include/trace/hooks/blk.h:55:1: sparse:     expected struct tracepoint_func *it_func_ptr
   include/trace/hooks/blk.h:55:1: sparse:     got struct tracepoint_func [noderef] __rcu *funcs
   include/trace/hooks/blk.h:55:1: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct tracepoint_func *it_func_ptr @@     got struct tracepoint_func [noderef] __rcu *funcs @@
   include/trace/hooks/blk.h:55:1: sparse:     expected struct tracepoint_func *it_func_ptr
   include/trace/hooks/blk.h:55:1: sparse:     got struct tracepoint_func [noderef] __rcu *funcs
   include/trace/hooks/blk.h:55:1: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct tracepoint_func *it_func_ptr @@     got struct tracepoint_func [noderef] __rcu *funcs @@
   include/trace/hooks/blk.h:55:1: sparse:     expected struct tracepoint_func *it_func_ptr
   include/trace/hooks/blk.h:55:1: sparse:     got struct tracepoint_func [noderef] __rcu *funcs

vim +51 include/trace/hooks/blk.h

    46	
    47	DECLARE_HOOK(android_vh_f2fs_ra_op_flags,
    48		TP_PROTO(blk_opf_t *op_flag, struct readahead_control *rac),
    49		TP_ARGS(op_flag, rac));
    50	
  > 51	DECLARE_RESTRICTED_HOOK(android_rvh_submit_bio_pre,
    52		TP_PROTO(struct bio *bio, struct request *rq),
    53		TP_ARGS(bio, rq), 1);
    54	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
