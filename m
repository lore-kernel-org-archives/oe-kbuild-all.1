Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556477;
	b=d0rcYgkWwZm6Jp+Ds1KFYVSqCC6JkV12ixvltACRXmDhvoZBcsPg7HxGEXZd7atSgoly
	 vqoo3O/iUf7s1pZ+V4RY7roJElFNbVzklGzXC2oXZsWWnJFd7r6CMFNQKWVakQUXkxaXm
	 hQU/87wiL4F2LV+RVkFrmX1ChecfIi6Wvf3ac75aGqbq7WCUIMALKSPDoZnIP2Tf2UH36
	 EOLFXj9IIM9k6hHBk1U53Nv9aDfXFsZZdtU9pqf1iybbuIrFoiYvsDOmotuSsSMKofAjw
	 ZFSyJASN6zvhRBLV2O5loLpP5XtzDg1LJeAwvVPR2LR9hxMl1ys0/QbTS34WiFLCryA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556477;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=hHfC8Zk4n1SfZhxnAOBFY6ZlCqPqHo4paDPuWZO4uqA=;
	b=lYTK/RjIIATGd4VZs3WS7CsEPeQslUipLiiJR6/uVAeMp93mZOe7nrrYwKyxdnVOuFK4
	 0BKq0lhipmsBkpzjfJu1OEVjj2/dNf/GmwoOUWf3ROLIhR10iOhNVwZsHRIxj+bVYbJbv
	 +/aBoMWhdaWItdtHKCqkNTdtw0/TPT4VTAl8WqQrJ9nE9M2EgQM9KPaO3Wp60UCr/LBra
	 lUhYusIYMSiu00Kg+4/T8Fnzm7pU7sA3+8qTRCqY2Eg/p1AueV4ysisQSA54DVtC2s3gA
	 6/zcxt3+6UFJXVZ8yR8BwpZgw6UgDgnhRuQEBx1AcwMJ3i2kD9Rdg8k5i+J399bS4LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bNXMQ6vA;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73282606A33E
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73282606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bNXMQ6vA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556477; x=1828092477;
  h=date:from:to:cc:subject:message-id;
  bh=hHfC8Zk4n1SfZhxnAOBFY6ZlCqPqHo4paDPuWZO4uqA=;
  b=bNXMQ6vAe5bWH53DSKQrlbNrJ/NJYvKMZq4byCs4sy2yxqHN6UdKJaqo
   sxayJz0faxyos25D0fAMLChbe6WgNmSmiN46n9q8+5BFyRnSyPgEeuYPU
   cdtATVnOic5D0fJzS7PG45pBYiJPTBGoIYqDm5YgqIJtRKO6OtWl9EPVs
   L6qxVfJZwNlLWqfi20K+0N2ItBINRWoemTIFY8nfGxt9/qIoRxOvqGG3R
   c7eKpxCNoPUpv+3ZRdTz96hvPloLUkbjjuUUgdtLmxNT5LvgMj3OTpSoR
   NDJHNHW3b9g5RF3GqgNT93idWC9es8cAWOa0K+S5GtYBrgJv0s1cW57hE
   A==;
X-CSE-ConnectionGUID: 7ILdn0LKR1WuDXo74tCg7w==
X-CSE-MsgGUID: EmcCynyxS1KpmWZfAPWQdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5384249"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5384249"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:54 -0800
X-CSE-ConnectionGUID: Ok95m68NTRi28FQ5u1fNJA==
X-CSE-MsgGUID: ke3+sLlvR+StwxRGXw+FRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14498756"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 03:27:52 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004tO-2xY2;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:25 +0100
From: kernel test robot <lkp@intel.com>
To: Shi Lecun <shilc2025@mail.sustech.edu.cn>
Cc: oe-kbuild-all@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>
Subject: [linux-next:master 13044/15362]
 security/apparmor/lsm.c:1052:67: error: no member named 'cred' in 'struct
 fown_struct'
Message-ID: <20261204103439.SfpzywsI-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 3b7dbbe4a56462fc9363fc6c8bbded94938d424d [13044/15362] apparmor: mediate file-generated signals
config: x86_64-allmodconfig (https://download.01.org/0day-ci/archive/20261204/20261204103439.SfpzywsI-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204103439.SfpzywsI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204103439.SfpzywsI-lkp@intel.com/

Note: the linux-next/master HEAD 0b5bb03d26a268f2606e3f574b277a1105136328 builds fine.
      It may have been fixed somewhere.

All errors (new ones prefixed by >>):

>> security/apparmor/lsm.c:1052:67: error: no member named 'cred' in 'struct fown_struct'
    1052 |         return apparmor_task_kill(target, NULL, sig ? sig : SIGIO, fown->cred);
         |                                                                    ~~~~  ^
   1 error generated.


vim +1052 security/apparmor/lsm.c

  1047	
  1048	static int apparmor_file_send_sigiotask(struct task_struct *target,
  1049						struct fown_struct *fown, int sig)
  1050	{
  1051		lockdep_assert_held(&fown->lock);
> 1052		return apparmor_task_kill(target, NULL, sig ? sig : SIGIO, fown->cred);
  1053	}
  1054	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
