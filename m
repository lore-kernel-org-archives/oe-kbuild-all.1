Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592373;
	b=s7dmR/HVk78ce7D6IM2hDGttD1ktMfbEQcNTJaoieOszbSJqudKYceXztKpSayVpsHKH
	 j2Qhn+eSHI8C2z2RwJuU6fM3vwHGYrZePoNJAuNSE/7UuCOIi0NZ/LrN2H1vWgJ5+o9z2
	 9qPlksrkp7/hN5Aqft2J7c3uHDUg+aSMF/9EIupq6CUkWymmbHo1ZHcbJuHtmt1QitIEm
	 z13TURPFdjfvhgBK+OY7KGfHUpGX9SlaDpcmkrp6Ezq8JPjaWIamK4L9NnytGwAN3TFJp
	 oWY1QHtOPjZQ621KftsTrHPBAjqz2ny/zSztO5ibQZX0hwU7UHrEX4bKsi1fnNm668A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592373;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=7SS41nN2i62PMgTy0M6gc4axp9i67QE7YnVxmA3djMU=;
	b=DziVj/9ptHRIdHRiO2x1bRtP0UMAnOSTwZAZcvz5e1+h00vvmBJFzszVRARCaKje05Ny
	 rpdqKQvg7jjn341wbtRaSu9Xrkfw9lIcx1yX3XyaTnurJCklInewbQi8Wfejo8Q3hIuDe
	 J/+lvApvz1/NAa/p76aveAWKpyZukQiYiBTNq04pYLiQxPNN1loBz/PHzhdxPf3BR4Xky
	 3My+VswTJXMQwUW1dviqCgt7QceeXRD4BIkQvzPfgdXHk6u9Zu1SsWIV+q2JYCDGsYxdm
	 8CzsOSSOLs81JG9UjEXMrU+hzq+iyuXbN4rd787Y1ALsyuiwZoKSe+dx78KifPLpdYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VejjSqB6;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728E8606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 21:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 728E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VejjSqB6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796592373; x=1828128373;
  h=date:from:to:cc:subject:message-id;
  bh=7SS41nN2i62PMgTy0M6gc4axp9i67QE7YnVxmA3djMU=;
  b=VejjSqB63dFwHzVWSmpRyPENVOHyYnge37xFJC0P62TqXzpcufeFydDR
   IfmOgE94yzuyvoGOhRT5+ZCM9LOpAjUCKsjNSkMtqYv2hsbzUQasLDXDT
   U+Z7mUW7c+Uhm+EAletDqoAKVUMhOKXs2p76qCut2CYyNY6RfKqwIpB6p
   G9R8LPmthogoTocxltCVuzhjlwEr+32F1ySUstHh7pfPLfOtuzyfENMyB
   1WOyT4MFQN/gk6kDz4Ne49DU/teDIXh+NACPgKHVFH1t7palrp2J41wEp
   CChPwFJqJWyk3c7FH3F3+l9Svs7FC5hUy2dHPxFsMULASAxBaGrYayVPb
   g==;
X-CSE-ConnectionGUID: oyEOBuuMR5C5g8VrBXEfng==
X-CSE-MsgGUID: 9EXn2rXLTSGWzTSJeXbqfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5362829"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5362829"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 13:26:12 -0800
X-CSE-ConnectionGUID: PJDJPlulRV2cxzK0YzcP6A==
X-CSE-MsgGUID: KzdseGpqQUe/eNKVaIWjNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14351281"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 06 Dec 2026 13:26:10 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaJkF-0000000058w-33yw;
	Sun, 06 Dec 2026 21:26:07 +0000
Date: Sun, 06 Dec 2026 22:25:33 +0100
From: kernel test robot <lkp@intel.com>
To: Haoyu Sun <shyliuli@aosc.io>
Cc: oe-kbuild-all@lists.linux.dev, Huacai Chen <chenhuacai@kernel.org>
Subject: [linux-next:master 15599/16297]
 arch/loongarch/kernel/signal.c:600:36: sparse: sparse: incorrect type in
 initializer (different address spaces)
Message-ID: <20261206221541.0VvyNXoo-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Haoyu,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   29beb21c21ada7207692b2d69fc58dcd15dab6e9
commit: 8d3f965c494a947b6157d612da7bfee178b40bf3 [15599/16297] LoongArch: Probe ftop instead of eflags for LBT sigcontext access
config: loongarch-randconfig-r2309-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206221541.0VvyNXoo-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 41615e87e7aabd6a85e3cb2f1bbfaced36e0f9fb)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206221541.0VvyNXoo-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206221541.0VvyNXoo-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   arch/loongarch/kernel/signal.c:325:36: sparse:     got unsigned int [usertype] *
   arch/loongarch/kernel/signal.c:370:52: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct sctx_info [noderef] __user *info @@     got struct sctx_info *addr @@
   arch/loongarch/kernel/signal.c:370:52: sparse:     expected struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:370:52: sparse:     got struct sctx_info *addr
   arch/loongarch/kernel/signal.c:371:92: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct sctx_info *info @@     got struct sctx_info [noderef] __user *info @@
   arch/loongarch/kernel/signal.c:371:92: sparse:     expected struct sctx_info *info
   arch/loongarch/kernel/signal.c:371:92: sparse:     got struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:371:47: sparse: sparse: cast removes address space '__user' of expression
   arch/loongarch/kernel/signal.c:371:47: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct fpu_context [noderef] __user *fpu_ctx @@     got struct fpu_context * @@
   arch/loongarch/kernel/signal.c:371:47: sparse:     expected struct fpu_context [noderef] __user *fpu_ctx
   arch/loongarch/kernel/signal.c:371:47: sparse:     got struct fpu_context *
   arch/loongarch/kernel/signal.c:372:36: sparse: sparse: cast removes address space '__user' of expression
   arch/loongarch/kernel/signal.c:372:36: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected unsigned long long [noderef] [usertype] __user *regs @@     got unsigned long long [usertype] * @@
   arch/loongarch/kernel/signal.c:372:36: sparse:     expected unsigned long long [noderef] [usertype] __user *regs
   arch/loongarch/kernel/signal.c:372:36: sparse:     got unsigned long long [usertype] *
   arch/loongarch/kernel/signal.c:404:52: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct sctx_info [noderef] __user *info @@     got struct sctx_info *addr @@
   arch/loongarch/kernel/signal.c:404:52: sparse:     expected struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:404:52: sparse:     got struct sctx_info *addr
   arch/loongarch/kernel/signal.c:405:92: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct sctx_info *info @@     got struct sctx_info [noderef] __user *info @@
   arch/loongarch/kernel/signal.c:405:92: sparse:     expected struct sctx_info *info
   arch/loongarch/kernel/signal.c:405:92: sparse:     got struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:405:47: sparse: sparse: cast removes address space '__user' of expression
   arch/loongarch/kernel/signal.c:405:47: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct fpu_context [noderef] __user *fpu_ctx @@     got struct fpu_context * @@
   arch/loongarch/kernel/signal.c:405:47: sparse:     expected struct fpu_context [noderef] __user *fpu_ctx
   arch/loongarch/kernel/signal.c:405:47: sparse:     got struct fpu_context *
   arch/loongarch/kernel/signal.c:406:36: sparse: sparse: cast removes address space '__user' of expression
   arch/loongarch/kernel/signal.c:406:36: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected unsigned long long [noderef] [usertype] __user *regs @@     got unsigned long long [usertype] * @@
   arch/loongarch/kernel/signal.c:406:36: sparse:     expected unsigned long long [noderef] [usertype] __user *regs
   arch/loongarch/kernel/signal.c:406:36: sparse:     got unsigned long long [usertype] *
   arch/loongarch/kernel/signal.c:439:52: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct sctx_info [noderef] __user *info @@     got struct sctx_info *addr @@
   arch/loongarch/kernel/signal.c:439:52: sparse:     expected struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:439:52: sparse:     got struct sctx_info *addr
   arch/loongarch/kernel/signal.c:440:92: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct sctx_info *info @@     got struct sctx_info [noderef] __user *info @@
   arch/loongarch/kernel/signal.c:440:92: sparse:     expected struct sctx_info *info
   arch/loongarch/kernel/signal.c:440:92: sparse:     got struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:440:47: sparse: sparse: cast removes address space '__user' of expression
   arch/loongarch/kernel/signal.c:440:47: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct lsx_context [noderef] __user *lsx_ctx @@     got struct lsx_context * @@
   arch/loongarch/kernel/signal.c:440:47: sparse:     expected struct lsx_context [noderef] __user *lsx_ctx
   arch/loongarch/kernel/signal.c:440:47: sparse:     got struct lsx_context *
   arch/loongarch/kernel/signal.c:441:36: sparse: sparse: cast removes address space '__user' of expression
   arch/loongarch/kernel/signal.c:441:36: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected unsigned long long [noderef] [usertype] __user *regs @@     got unsigned long long [usertype] * @@
   arch/loongarch/kernel/signal.c:441:36: sparse:     expected unsigned long long [noderef] [usertype] __user *regs
   arch/loongarch/kernel/signal.c:441:36: sparse:     got unsigned long long [usertype] *
   arch/loongarch/kernel/signal.c:476:52: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct sctx_info [noderef] __user *info @@     got struct sctx_info *addr @@
   arch/loongarch/kernel/signal.c:476:52: sparse:     expected struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:476:52: sparse:     got struct sctx_info *addr
   arch/loongarch/kernel/signal.c:477:92: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct sctx_info *info @@     got struct sctx_info [noderef] __user *info @@
   arch/loongarch/kernel/signal.c:477:92: sparse:     expected struct sctx_info *info
   arch/loongarch/kernel/signal.c:477:92: sparse:     got struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:477:47: sparse: sparse: cast removes address space '__user' of expression
   arch/loongarch/kernel/signal.c:477:47: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct lsx_context [noderef] __user *lsx_ctx @@     got struct lsx_context * @@
   arch/loongarch/kernel/signal.c:477:47: sparse:     expected struct lsx_context [noderef] __user *lsx_ctx
   arch/loongarch/kernel/signal.c:477:47: sparse:     got struct lsx_context *
   arch/loongarch/kernel/signal.c:478:36: sparse: sparse: cast removes address space '__user' of expression
   arch/loongarch/kernel/signal.c:478:36: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected unsigned long long [noderef] [usertype] __user *regs @@     got unsigned long long [usertype] * @@
   arch/loongarch/kernel/signal.c:478:36: sparse:     expected unsigned long long [noderef] [usertype] __user *regs
   arch/loongarch/kernel/signal.c:478:36: sparse:     got unsigned long long [usertype] *
   arch/loongarch/kernel/signal.c:514:53: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct sctx_info [noderef] __user *info @@     got struct sctx_info *addr @@
   arch/loongarch/kernel/signal.c:514:53: sparse:     expected struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:514:53: sparse:     got struct sctx_info *addr
   arch/loongarch/kernel/signal.c:516:64: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct sctx_info *info @@     got struct sctx_info [noderef] __user *info @@
   arch/loongarch/kernel/signal.c:516:64: sparse:     expected struct sctx_info *info
   arch/loongarch/kernel/signal.c:516:64: sparse:     got struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:516:18: sparse: sparse: cast removes address space '__user' of expression
   arch/loongarch/kernel/signal.c:516:18: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct lasx_context [noderef] __user *lasx_ctx @@     got struct lasx_context * @@
   arch/loongarch/kernel/signal.c:516:18: sparse:     expected struct lasx_context [noderef] __user *lasx_ctx
   arch/loongarch/kernel/signal.c:516:18: sparse:     got struct lasx_context *
   arch/loongarch/kernel/signal.c:517:36: sparse: sparse: cast removes address space '__user' of expression
   arch/loongarch/kernel/signal.c:517:36: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected unsigned long long [noderef] [usertype] __user *regs @@     got unsigned long long [usertype] * @@
   arch/loongarch/kernel/signal.c:517:36: sparse:     expected unsigned long long [noderef] [usertype] __user *regs
   arch/loongarch/kernel/signal.c:517:36: sparse:     got unsigned long long [usertype] *
   arch/loongarch/kernel/signal.c:554:53: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct sctx_info [noderef] __user *info @@     got struct sctx_info *addr @@
   arch/loongarch/kernel/signal.c:554:53: sparse:     expected struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:554:53: sparse:     got struct sctx_info *addr
   arch/loongarch/kernel/signal.c:556:64: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct sctx_info *info @@     got struct sctx_info [noderef] __user *info @@
   arch/loongarch/kernel/signal.c:556:64: sparse:     expected struct sctx_info *info
   arch/loongarch/kernel/signal.c:556:64: sparse:     got struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:556:18: sparse: sparse: cast removes address space '__user' of expression
   arch/loongarch/kernel/signal.c:556:18: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct lasx_context [noderef] __user *lasx_ctx @@     got struct lasx_context * @@
   arch/loongarch/kernel/signal.c:556:18: sparse:     expected struct lasx_context [noderef] __user *lasx_ctx
   arch/loongarch/kernel/signal.c:556:18: sparse:     got struct lasx_context *
   arch/loongarch/kernel/signal.c:557:36: sparse: sparse: cast removes address space '__user' of expression
   arch/loongarch/kernel/signal.c:557:36: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected unsigned long long [noderef] [usertype] __user *regs @@     got unsigned long long [usertype] * @@
   arch/loongarch/kernel/signal.c:557:36: sparse:     expected unsigned long long [noderef] [usertype] __user *regs
   arch/loongarch/kernel/signal.c:557:36: sparse:     got unsigned long long [usertype] *
   arch/loongarch/kernel/signal.c:596:52: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct sctx_info [noderef] __user *info @@     got struct sctx_info *addr @@
   arch/loongarch/kernel/signal.c:596:52: sparse:     expected struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:596:52: sparse:     got struct sctx_info *addr
   arch/loongarch/kernel/signal.c:598:63: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct sctx_info *info @@     got struct sctx_info [noderef] __user *info @@
   arch/loongarch/kernel/signal.c:598:63: sparse:     expected struct sctx_info *info
   arch/loongarch/kernel/signal.c:598:63: sparse:     got struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:598:18: sparse: sparse: cast removes address space '__user' of expression
   arch/loongarch/kernel/signal.c:598:18: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct lbt_context [noderef] __user *lbt_ctx @@     got struct lbt_context * @@
   arch/loongarch/kernel/signal.c:598:18: sparse:     expected struct lbt_context [noderef] __user *lbt_ctx
   arch/loongarch/kernel/signal.c:598:18: sparse:     got struct lbt_context *
   arch/loongarch/kernel/signal.c:599:36: sparse: sparse: cast removes address space '__user' of expression
   arch/loongarch/kernel/signal.c:599:36: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected unsigned long long [noderef] [usertype] __user *regs @@     got unsigned long long [usertype] * @@
   arch/loongarch/kernel/signal.c:599:36: sparse:     expected unsigned long long [noderef] [usertype] __user *regs
   arch/loongarch/kernel/signal.c:599:36: sparse:     got unsigned long long [usertype] *
   arch/loongarch/kernel/signal.c:600:36: sparse: sparse: cast removes address space '__user' of expression
>> arch/loongarch/kernel/signal.c:600:36: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected unsigned int [noderef] [usertype] __user *ftop @@     got unsigned int [usertype] * @@
   arch/loongarch/kernel/signal.c:600:36: sparse:     expected unsigned int [noderef] [usertype] __user *ftop
   arch/loongarch/kernel/signal.c:600:36: sparse:     got unsigned int [usertype] *
   arch/loongarch/kernel/signal.c:632:52: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct sctx_info [noderef] __user *info @@     got struct sctx_info *addr @@
   arch/loongarch/kernel/signal.c:632:52: sparse:     expected struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:632:52: sparse:     got struct sctx_info *addr
   arch/loongarch/kernel/signal.c:634:63: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct sctx_info *info @@     got struct sctx_info [noderef] __user *info @@
   arch/loongarch/kernel/signal.c:634:63: sparse:     expected struct sctx_info *info
   arch/loongarch/kernel/signal.c:634:63: sparse:     got struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:634:18: sparse: sparse: cast removes address space '__user' of expression
   arch/loongarch/kernel/signal.c:634:18: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct lbt_context [noderef] __user *lbt_ctx @@     got struct lbt_context * @@
   arch/loongarch/kernel/signal.c:634:18: sparse:     expected struct lbt_context [noderef] __user *lbt_ctx
   arch/loongarch/kernel/signal.c:634:18: sparse:     got struct lbt_context *
   arch/loongarch/kernel/signal.c:635:36: sparse: sparse: cast removes address space '__user' of expression
   arch/loongarch/kernel/signal.c:635:36: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected unsigned long long [noderef] [usertype] __user *regs @@     got unsigned long long [usertype] * @@
   arch/loongarch/kernel/signal.c:635:36: sparse:     expected unsigned long long [noderef] [usertype] __user *regs
   arch/loongarch/kernel/signal.c:635:36: sparse:     got unsigned long long [usertype] *
   arch/loongarch/kernel/signal.c:636:36: sparse: sparse: cast removes address space '__user' of expression
   arch/loongarch/kernel/signal.c:636:36: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected unsigned int [noderef] [usertype] __user *ftop @@     got unsigned int [usertype] * @@
   arch/loongarch/kernel/signal.c:636:36: sparse:     expected unsigned int [noderef] [usertype] __user *ftop
   arch/loongarch/kernel/signal.c:636:36: sparse:     got unsigned int [usertype] *
   arch/loongarch/kernel/signal.c:689:14: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sctx_info [noderef] __user *info @@     got struct sctx_info * @@
   arch/loongarch/kernel/signal.c:689:14: sparse:     expected struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:689:14: sparse:     got struct sctx_info *
   arch/loongarch/kernel/signal.c:719:42: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sctx_info *addr @@     got struct sctx_info [noderef] __user *info @@
   arch/loongarch/kernel/signal.c:719:42: sparse:     expected struct sctx_info *addr
   arch/loongarch/kernel/signal.c:719:42: sparse:     got struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:726:42: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sctx_info *addr @@     got struct sctx_info [noderef] __user *info @@
   arch/loongarch/kernel/signal.c:726:42: sparse:     expected struct sctx_info *addr
   arch/loongarch/kernel/signal.c:726:42: sparse:     got struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:733:43: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sctx_info *addr @@     got struct sctx_info [noderef] __user *info @@
   arch/loongarch/kernel/signal.c:733:43: sparse:     expected struct sctx_info *addr
   arch/loongarch/kernel/signal.c:733:43: sparse:     got struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:740:42: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sctx_info *addr @@     got struct sctx_info [noderef] __user *info @@
   arch/loongarch/kernel/signal.c:740:42: sparse:     expected struct sctx_info *addr
   arch/loongarch/kernel/signal.c:740:42: sparse:     got struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:747:46: sparse: sparse: cast removes address space '__user' of expression
   arch/loongarch/kernel/signal.c:747:22: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sctx_info [noderef] __user *info @@     got struct sctx_info * @@
   arch/loongarch/kernel/signal.c:747:22: sparse:     expected struct sctx_info [noderef] __user *info
   arch/loongarch/kernel/signal.c:747:22: sparse:     got struct sctx_info *
   arch/loongarch/kernel/signal.c: note: in included file:
   arch/loongarch/include/asm/fpu.h:80:17: sparse: sparse: undefined identifier '__builtin_loongarch_csrrd_w'
   arch/loongarch/include/asm/fpu.h:80:17: sparse: sparse: cast from unknown type
   arch/loongarch/include/asm/fpu.h:80:17: sparse: sparse: cast from unknown type
   arch/loongarch/include/asm/fpu.h:89:17: sparse: sparse: undefined identifier '__builtin_loongarch_csrrd_w'
   arch/loongarch/include/asm/fpu.h:89:17: sparse: sparse: cast from unknown type
   arch/loongarch/include/asm/fpu.h:80:17: sparse: sparse: cast from unknown type
   arch/loongarch/include/asm/fpu.h:89:17: sparse: sparse: cast from unknown type
   arch/loongarch/include/asm/fpu.h:80:17: sparse: sparse: cast from unknown type
   arch/loongarch/include/asm/fpu.h:80:17: sparse: sparse: cast from unknown type
   arch/loongarch/include/asm/fpu.h:89:17: sparse: sparse: cast from unknown type
   arch/loongarch/kernel/signal.c: note: in included file (through arch/loongarch/include/asm/percpu.h, arch/loongarch/include/asm/current.h, include/linux/sched.h, include/linux/audit.h):
   arch/loongarch/include/asm/loongarch.h:1443:1: sparse: sparse: undefined identifier '__builtin_loongarch_csrrd_w'
   arch/loongarch/include/asm/loongarch.h:1443:1: sparse: sparse: cast from unknown type
   arch/loongarch/include/asm/loongarch.h:1443:1: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
   arch/loongarch/include/asm/loongarch.h:1443:1: sparse: sparse: cast from unknown type
   arch/loongarch/kernel/signal.c: note: in included file:
   arch/loongarch/include/asm/fpu.h:89:17: sparse: sparse: cast from unknown type
   arch/loongarch/kernel/signal.c: note: in included file (through arch/loongarch/include/asm/percpu.h, arch/loongarch/include/asm/current.h, include/linux/sched.h, include/linux/audit.h):
   arch/loongarch/include/asm/loongarch.h:1443:1: sparse: sparse: cast from unknown type
   arch/loongarch/include/asm/loongarch.h:1443:1: sparse: sparse: cast from unknown type
   arch/loongarch/kernel/signal.c: note: in included file:
   arch/loongarch/include/asm/fpu.h:226:17: sparse: sparse: undefined identifier '__builtin_loongarch_csrxchg_w'
   arch/loongarch/include/asm/fpu.h:226:17: sparse: sparse: cast from unknown type
   arch/loongarch/include/asm/fpu.h:274:17: sparse: sparse: undefined identifier '__builtin_loongarch_csrxchg_w'
   arch/loongarch/include/asm/fpu.h:274:17: sparse: sparse: cast from unknown type

vim +600 arch/loongarch/kernel/signal.c

   591	
   592	#ifdef CONFIG_CPU_HAS_LBT
   593	static int protected_save_lbt_context(struct extctx_layout *extctx)
   594	{
   595		int err = 0;
   596		struct sctx_info __user *info = extctx->lbt.addr;
   597		struct lbt_context __user *lbt_ctx =
   598			(struct lbt_context *)get_ctx_through_ctxinfo(info);
   599		uint64_t __user *regs	= (uint64_t *)&lbt_ctx->regs;
 > 600		uint32_t __user *ftop	= (uint32_t *)&lbt_ctx->ftop;
   601	
   602		while (1) {
   603			lock_lbt_owner();
   604			if (is_lbt_owner())
   605				err |= save_hw_lbt_context(lbt_ctx);
   606			else
   607				err |= copy_lbt_to_sigcontext(lbt_ctx);
   608			if (is_fpu_owner())
   609				err |= save_hw_ftop_context(lbt_ctx);
   610			else
   611				err |= copy_ftop_to_sigcontext(lbt_ctx);
   612			unlock_lbt_owner();
   613	
   614			err |= __put_user(LBT_CTX_MAGIC, &info->magic);
   615			err |= __put_user(extctx->lbt.size, &info->size);
   616	
   617			if (likely(!err))
   618				break;
   619			/* Touch the LBT context and try again */
   620			err = __put_user(0, &regs[0]) | __put_user(0, ftop);
   621	
   622			if (err)
   623				return err;
   624		}
   625	
   626		return err;
   627	}
   628	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
