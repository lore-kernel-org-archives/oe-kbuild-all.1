Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476982;
	b=zOvffp2CQmrDAqIFT5cweSVuar+MUNY4TGEPf8QlWApMo4cSGaq92l+wYXM/4vddOeIP
	 A2HNaFXjLIi3YkUvUlN2Ij/Ro0gR8+uoEdDCn2ACAj7hbM4iRykZF+kgE5N2Sk0o0sw1y
	 G/MfVcWHnyUQQy/DMLIIkTNl0Bh8smEs3LKxbDwAtNs1KWvBFcfuw2iJkL5uUOU7kSUtO
	 rJpJXu6+7ZKFXR78M4eT/TkPC12lrk0yLsdY5aDY2VdPiiMMVjYnr7k5TxHmzOrp6iWxC
	 Tenu8gyG1E4AgfUVG+sQKLcTEeqx4Z1fZ6QCC7NwdKe9v1kh4/42Tguxq/Ri9zjnxGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476982;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=yZNJvZ52LPOEooqkhwqUUUQeXcmqnQQqFT0U3j+Rx4A=;
	b=Xbtgxo8oVL4MeL8G1kGDEgcymWDi0fo8uo0mrW2aiIBExqsIiS89kOXWhms2Q8h1jEps
	 hsL0J26Gc9/Nn4oFmR56gNQlc8Km10HHb9KEen7rBvYXEpuvU5aZ4DBQL0DNJu/vccRxu
	 XuQAinKCJsSL7WUmI61aJl46kMRyFMYcDB2Gsz/PhtjASOf0jRxnXtGnULtbkU7t6H/Pg
	 hEAhkiB6TsrifaHdraTDez3XaBKS/QGrq7jEr6Hy+pwlrW6GUINhwisJbPC9pvkMpNcVx
	 4Kn7NwITraoagvFPwrTzI7CNs4EPJMkIHHJiKacg2blyVz9IOtz0pzqYVSk5wWXLBaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=brcv5Lf9;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD503606A329
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 03:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD503606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=brcv5Lf9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797476981; x=1829012981;
  h=date:from:to:cc:subject:message-id;
  bh=yZNJvZ52LPOEooqkhwqUUUQeXcmqnQQqFT0U3j+Rx4A=;
  b=brcv5Lf9yAHWnnX0gDZjb8ZJSSKvOo34a+hxY8zXHHBjSqNRm3cYWW4e
   wZzsGAl70+3ler3y3UOIZqFuZSj7vgzp37poCh3OTYEXE2MDOy/90ihG6
   3aJ2GVgzE16YKaXHroGyimlgT+7wz73QQbrrjQ2TY+qwJEo6xMqNqD+EM
   2lw1eaaA9pII1WNCUmx3Ayyomm53KpO5zjHNquNEnQBiaeuKtLQxYfAZk
   4IAge5PNUwyHjGXFMaBVVC/SAqtBoW1tEwduwryWB90Kd/F9a34JWS4EP
   C+NifPkoL5BJink7OrtdS9Nof9DafxmNsg2hQacDzOTGAEoMx3P43Nf+2
   A==;
X-CSE-ConnectionGUID: JfjRVr8CRYyk0W1r03yJfQ==
X-CSE-MsgGUID: oaj0NqnwRCGMz98BR4If7w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6483942"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6483942"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 19:09:40 -0800
X-CSE-ConnectionGUID: Fd2LWwe7TIefPT1KnKFBBA==
X-CSE-MsgGUID: I9qPlUQ0SDmZYzbVsCRvuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19180738"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 16 Dec 2026 19:09:39 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe1s8-0000000040j-2zZ9;
	Thu, 17 Dec 2026 03:09:36 +0000
Date: Thu, 17 Dec 2026 04:09:20 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android12-kiwi-5.10 369/369]
 arch/x86/kernel/kvm.c:237:2-7: WARNING: NULL check before some freeing
 functions is not needed.
Message-ID: <20261217040237.jCfOgF9i-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android12-kiwi-5.10
head:   fb04b6f9fc0938dcda887fe905e2b0137bcaa144
commit: 4a9f3a9c28a6966c699b4264b6a3c5aaed21ea3e [369/369] x86/kvm: Alloc dummy async #PF token outside of raw spinlock
config: i386-randconfig-2100-20261216 (https://download.01.org/0day-ci/archive/20261217/20261217040237.jCfOgF9i-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 5ec41f9f06dad3bd5aeb40ea6e27f572c89f4afb)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217040237.jCfOgF9i-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> arch/x86/kernel/kvm.c:237:2-7: WARNING: NULL check before some freeing functions is not needed.

vim +237 arch/x86/kernel/kvm.c

   186	
   187	void kvm_async_pf_task_wake(u32 token)
   188	{
   189		u32 key = hash_32(token, KVM_TASK_SLEEP_HASHBITS);
   190		struct kvm_task_sleep_head *b = &async_pf_sleepers[key];
   191		struct kvm_task_sleep_node *n, *dummy = NULL;
   192	
   193		if (token == ~0) {
   194			apf_task_wake_all();
   195			return;
   196		}
   197	
   198	again:
   199		raw_spin_lock(&b->lock);
   200		n = _find_apf_task(b, token);
   201		if (!n) {
   202			/*
   203			 * Async #PF not yet handled, add a dummy entry for the token.
   204			 * Allocating the token must be down outside of the raw lock
   205			 * as the allocator is preemptible on PREEMPT_RT kernels.
   206			 */
   207			if (!dummy) {
   208				raw_spin_unlock(&b->lock);
   209				dummy = kzalloc(sizeof(*dummy), GFP_KERNEL);
   210	
   211				/*
   212				 * Continue looping on allocation failure, eventually
   213				 * the async #PF will be handled and allocating a new
   214				 * node will be unnecessary.
   215				 */
   216				if (!dummy)
   217					cpu_relax();
   218	
   219				/*
   220				 * Recheck for async #PF completion before enqueueing
   221				 * the dummy token to avoid duplicate list entries.
   222				 */
   223				goto again;
   224			}
   225			dummy->token = token;
   226			dummy->cpu = smp_processor_id();
   227			init_swait_queue_head(&dummy->wq);
   228			hlist_add_head(&dummy->link, &b->list);
   229			dummy = NULL;
   230		} else {
   231			apf_task_wake_one(n);
   232		}
   233		raw_spin_unlock(&b->lock);
   234	
   235		/* A dummy token might be allocated and ultimately not used.  */
   236		if (dummy)
 > 237			kfree(dummy);
   238	}
   239	EXPORT_SYMBOL_GPL(kvm_async_pf_task_wake);
   240	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
