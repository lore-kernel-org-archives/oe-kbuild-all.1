Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293921;
	b=JLWbV5++mZ+zj7If5mfpviv0JuJ2v9v6ZfaljLXxbQf+zY4qhrnWrEHkCDI56u2AQ5bd
	 u0AtIJJmOsLRepUehXam31h28tq6jj514BcRpaFMVXDtb5S+4YHgZuCyn4aOfao70oyBG
	 nIv+OeJ2ECpNoIWE4CdQPOe77FLHytEQ6hAABbtTbSKXu1z8/80u0HGw7tfumo08GVkD1
	 bioxSTLnlYNCyVrPD0qPpB92Ry9XWEDHxg5sFRrOXtZ/chtsMTjqjmwuFOyqoFvp9r1sh
	 df3Jjqg6P05jfB7tqVYSMtF1A8TNrFwAkKmfTAaHYW1/yRkMQ5rQPGe0973Td6jXkXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293921;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=aOZTvLc9/mRwLpgit8Yb0e0d3mgYpfWXzQjnkxB5M/c=;
	b=KYSAM7jzyQo8otFMwhCcCvU+PPco27LqujIhiMX5kAvpoqvG+69VckrWtheHEy8Vxzor
	 0/xBpgW47HxEwScJr2hoeEkQJPyA5DLn6MkgmtyQz0kWMmCEaQ1zlw/lFnA4b/pO/zt6b
	 TxzHu6SGEt8p1jAXV9QeJBO7LVKL5cPi6JQxzZcrRWKtwyIaIw20LwHswdAIUdhEqAKIt
	 pqCKQOweOG1jq4P9lcv8bEOS1E61TeLUaTA0h7dcnupSYXt6uMi+xSoFOkXGoU0m8fD6e
	 S6i9yxc6G8Iv74dQq2+DpwkwxTGxqWRfRjkAhBNij3Z/InskwuNfM2x4NI9oh++mhwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EJr7DJAW;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5B7606A322
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 10:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB5B7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EJr7DJAW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796293921; x=1827829921;
  h=date:from:to:cc:subject:message-id;
  bh=aOZTvLc9/mRwLpgit8Yb0e0d3mgYpfWXzQjnkxB5M/c=;
  b=EJr7DJAW2ysiNx/VMj4TsejRJHHKW0kkEDF/ow+uVHHeQfRHrjRwipBP
   tHfWmfGn8CQgwzIJdDpDe6tr7O58ZrAUwdfa4ePC2kH+LanjhczYI0Jd6
   Mj3dyt26hSzGd74roJVJHqMWucL67yUp6B/D1WCS/JJICwFT5B4y9oLJQ
   aQIB0O6IQWh1Z3b9+bXN7WoGC3+PNzyrD4FqEjWcaT0jR06tbhXUjfi3y
   VRvprG0I2g6rCEbgd4gjBq56cUClgsJt1orIhDj5AdQq5U+FFGEV9IKX4
   QH/UrcG8VVcJf0IMDWGRF9wYOfsGalE2P8O3CUOzhyJ6nCYz/VAfNUta9
   Q==;
X-CSE-ConnectionGUID: avHguP+vRpeEfmJs8RonVw==
X-CSE-MsgGUID: B55ge+0MSnORk08LNg9WRg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5220578"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5220578"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:32:00 -0800
X-CSE-ConnectionGUID: N/XY6T2VTVuJLO/UTiMpYg==
X-CSE-MsgGUID: oDLHIaiQSqaK1X5cc7zHKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14177758"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 03 Dec 2026 02:31:58 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ46W-000000003gU-0NkL;
	Thu, 03 Dec 2026 10:31:56 +0000
Date: Thu, 03 Dec 2026 11:31:55 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android-mainline-riscv64 1/1]
 kernel/sched/core.c:9042:32: sparse: sparse: incorrect type in assignment
 (different address spaces)
Message-ID: <20261203112543.Pb6aKOce-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android-mainline-riscv64
head:   09662e9dd1d7852e25c5504f6e55dfdb58852bc6
commit: a8a8087e465a4a6370c96cec61c4da0e868abb64 [1/1] Merge 2cbf335f8ccc ("Merge tag 'sched-core-2026-06-14' of gitolite.kernel.org:pub/scm/linux/kernel/git/tip/tip") into android-mainline
config: i386-randconfig-2301-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203112543.Pb6aKOce-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203112543.Pb6aKOce-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203112543.Pb6aKOce-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   kernel/sched/core.c:4605:25: sparse:     got struct rq *
   kernel/sched/core.c:4611:13: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:4611:13: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:4611:13: sparse:     got struct rq *
   kernel/sched/core.c:4611:13: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:4611:13: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:4611:13: sparse:     got struct rq *
   kernel/sched/core.c:4611:13: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:4611:13: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:4611:13: sparse:     got struct rq *
   kernel/sched/core.c:4611:13: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:4611:13: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:4611:13: sparse:     got struct rq *
   kernel/sched/core.c:4611:13: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:4611:13: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:4611:13: sparse:     got struct rq *
   kernel/sched/core.c:4611:13: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:4611:13: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:4611:13: sparse:     got struct rq *
   kernel/sched/core.c:4611:13: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:4611:13: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:4611:13: sparse:     got struct rq *
   kernel/sched/core.c:4611:13: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:4611:13: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:4611:13: sparse:     got struct rq *
   kernel/sched/core.c:4611:13: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:4611:13: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:4611:13: sparse:     got struct rq *
   kernel/sched/core.c:4611:13: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:4611:13: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:4611:13: sparse:     got struct rq *
   kernel/sched/core.c:4611:13: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:4611:13: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:4611:13: sparse:     got struct rq *
   kernel/sched/core.c:4611:13: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:4611:13: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:4611:13: sparse:     got struct rq *
   kernel/sched/core.c:4611:13: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:4611:13: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:4611:13: sparse:     got struct rq *
   kernel/sched/core.c:8546:43: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *push_task @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/core.c:8546:43: sparse:     expected struct task_struct *push_task
   kernel/sched/core.c:8546:43: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/core.c:5617:24: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:5617:24: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:5617:24: sparse:     got struct rq *
   kernel/sched/core.c:5637:16: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:5637:16: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:5637:16: sparse:     got struct rq *
   kernel/sched/core.c:5643:16: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:5643:16: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:5643:16: sparse:     got struct rq *
   kernel/sched/core.c:5652:24: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:5652:24: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:5652:24: sparse:     got struct rq *
   kernel/sched/core.c:5666:29: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:5666:29: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:5666:29: sparse:     got struct rq *
   kernel/sched/core.c:5860:25: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:5860:25: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:5860:25: sparse:     got struct rq *
   kernel/sched/core.c:5873:15: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct task_struct *donor @@     got struct task_struct [noderef] __rcu *donor @@
   kernel/sched/core.c:5873:15: sparse:     expected struct task_struct *donor
   kernel/sched/core.c:5873:15: sparse:     got struct task_struct [noderef] __rcu *donor
   kernel/sched/core.c:7180:14: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:7180:14: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:7180:14: sparse:     got struct rq *
   kernel/sched/core.c:7181:14: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct task_struct *prev @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/core.c:7181:14: sparse:     expected struct task_struct *prev
   kernel/sched/core.c:7181:14: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/core.c:7252:52: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *prev_donor @@     got struct task_struct [noderef] __rcu *donor @@
   kernel/sched/core.c:7252:52: sparse:     expected struct task_struct *prev_donor
   kernel/sched/core.c:7252:52: sparse:     got struct task_struct [noderef] __rcu *donor
   kernel/sched/core.c:7267:31: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/core.c:7267:31: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/core.c:7267:31: sparse:    struct task_struct *
   kernel/sched/core.c:7781:17: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/core.c:7781:17: sparse:    struct task_struct *
   kernel/sched/core.c:7781:17: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/core.c:8361:25: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:8361:25: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:8361:25: sparse:     got struct rq *
   kernel/sched/core.c:8525:21: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:8525:21: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:8525:21: sparse:     got struct rq *
   kernel/sched/core.c:8609:25: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:8609:25: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:8609:25: sparse:     got struct rq *
   kernel/sched/core.c:8767:25: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:8767:25: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:8767:25: sparse:     got struct rq *
   kernel/sched/core.c:8805:25: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:8805:25: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:8805:25: sparse:     got struct rq *
   kernel/sched/core.c:8866:25: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:8866:25: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:8866:25: sparse:     got struct rq *
   kernel/sched/core.c:8939:25: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:8939:25: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:8939:25: sparse:     got struct rq *
>> kernel/sched/core.c:9042:32: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct cfs_rq [noderef] __percpu *cfs_rq @@     got struct cfs_rq * @@
   kernel/sched/core.c:9042:32: sparse:     expected struct cfs_rq [noderef] __percpu *cfs_rq
   kernel/sched/core.c:9042:32: sparse:     got struct cfs_rq *
   kernel/sched/core.c:9080:22: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:9080:22: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:9080:22: sparse:     got struct rq *
   kernel/sched/core.c:10738:25: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:10738:25: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:10738:25: sparse:     got struct rq *
   kernel/sched/core.c:10738:25: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct *p @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/core.c:10738:25: sparse:     expected struct task_struct *p
   kernel/sched/core.c:10738:25: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/core.c:11045:33: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:11045:33: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:11045:33: sparse:     got struct rq *
   kernel/sched/core.c:11056:58: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct *t @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/core.c:11056:58: sparse:     expected struct task_struct *t
   kernel/sched/core.c:11056:58: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/core.c:11088:21: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:11088:21: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:11088:21: sparse:     got struct rq *
   kernel/sched/core.c:11088:38: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/core.c:11088:38: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/core.c:11088:38: sparse:    struct task_struct *
   kernel/sched/core.c:11331:25: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:11331:25: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:11331:25: sparse:     got struct rq *
   kernel/sched/core.c:11378:25: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected void const [noderef] __percpu *__vpp_verify @@     got struct rq * @@
   kernel/sched/core.c:11378:25: sparse:     expected void const [noderef] __percpu *__vpp_verify
   kernel/sched/core.c:11378:25: sparse:     got struct rq *
   kernel/sched/core.c: note: in included file:
   kernel/sched/pelt.h:109:13: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct const *p @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/pelt.h:109:13: sparse:     expected struct task_struct const *p
   kernel/sched/pelt.h:109:13: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/core.c:927:11: sparse: sparse: dereference of noderef expression
   kernel/sched/core.c: note: in included file:
   kernel/sched/sched.h:2479:26: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2479:26: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2479:26: sparse:    struct task_struct *
   kernel/sched/sched.h:2468:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2468:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2468:25: sparse:    struct task_struct *
   kernel/sched/core.c:2316:38: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/core.c:2316:38: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/core.c:2316:38: sparse:    struct task_struct const *
   kernel/sched/sched.h:1432:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:1432:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:1432:25: sparse:    struct task_struct *
   kernel/sched/sched.h:2479:26: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2479:26: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2479:26: sparse:    struct task_struct *
   kernel/sched/sched.h:2781:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2781:9: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2781:9: sparse:    struct task_struct *
   kernel/sched/sched.h:2781:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2781:9: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2781:9: sparse:    struct task_struct *
   kernel/sched/sched.h:1432:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:1432:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:1432:25: sparse:    struct task_struct *
   kernel/sched/sched.h:2479:26: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2479:26: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2479:26: sparse:    struct task_struct *
   kernel/sched/sched.h:2758:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2758:9: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2758:9: sparse:    struct task_struct *

vim +9042 kernel/sched/core.c

c3a340f7e7eada kernel/sched/core.c Steven Rostedt (VMware  2019-12-19  9038) 
5822a454d6d222 kernel/sched/core.c Ingo Molnar             2017-03-05  9039  	wait_bit_init();
9dcb8b685fc308 kernel/sched/core.c Linus Torvalds          2016-10-26  9040  
434d53b00d6bb7 kernel/sched.c      Mike Travis             2008-04-04  9041  #ifdef CONFIG_FAIR_GROUP_SCHED
b8fea7af0e40fe kernel/sched/core.c Zecheng Li              2026-05-22 @9042  	root_task_group.cfs_rq = &runqueues.cfs;
eff766a65c6023 kernel/sched.c      Peter Zijlstra          2008-04-19  9043  
b1d1779e5ef7a6 kernel/sched/core.c Wei Yang                2020-04-23  9044  	root_task_group.shares = ROOT_TASK_GROUP_LOAD;
c98c18270be115 kernel/sched/core.c Phil Auld               2023-07-14  9045  	init_cfs_bandwidth(&root_task_group.cfs_bandwidth, NULL);
6d6bc0ad867c46 kernel/sched.c      Dhaval Giani            2008-05-30  9046  #endif /* CONFIG_FAIR_GROUP_SCHED */
8195136669661f kernel/sched/core.c Tejun Heo               2024-09-04  9047  #ifdef CONFIG_EXT_GROUP_SCHED
33796b91871ad4 kernel/sched/core.c Tejun Heo               2025-06-16  9048  	scx_tg_init(&root_task_group);
8195136669661f kernel/sched/core.c Tejun Heo               2024-09-04  9049  #endif /* CONFIG_EXT_GROUP_SCHED */
434d53b00d6bb7 kernel/sched.c      Mike Travis             2008-04-04  9050  #ifdef CONFIG_RT_GROUP_SCHED
b8fea7af0e40fe kernel/sched/core.c Zecheng Li              2026-05-22  9051  	ptr += 2 * nr_cpu_ids * sizeof(void **);
b8fea7af0e40fe kernel/sched/core.c Zecheng Li              2026-05-22  9052  	ptr = (unsigned long)kzalloc(ptr, GFP_NOWAIT);
07e06b011db2b3 kernel/sched.c      Yong Zhang              2011-01-07  9053  	root_task_group.rt_se = (struct sched_rt_entity **)ptr;
434d53b00d6bb7 kernel/sched.c      Mike Travis             2008-04-04  9054  	ptr += nr_cpu_ids * sizeof(void **);
434d53b00d6bb7 kernel/sched.c      Mike Travis             2008-04-04  9055  
07e06b011db2b3 kernel/sched.c      Yong Zhang              2011-01-07  9056  	root_task_group.rt_rq = (struct rt_rq **)ptr;
eff766a65c6023 kernel/sched.c      Peter Zijlstra          2008-04-19  9057  	ptr += nr_cpu_ids * sizeof(void **);
eff766a65c6023 kernel/sched.c      Peter Zijlstra          2008-04-19  9058  

:::::: The code at line 9042 was first introduced by commit
:::::: b8fea7af0e40feb6d9cbbd60b66ff0ec265e868f sched/fair: Allocate cfs_tg_state with percpu allocator

:::::: TO: Zecheng Li <zecheng@google.com>
:::::: CC: Peter Zijlstra <peterz@infradead.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
