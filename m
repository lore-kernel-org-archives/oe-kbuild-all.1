Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141918;
	b=OYTWj8RjwI4QlxaBZ52HLP4k1Wx6VPeJNJ/88XYrgU/jL1xdkoNimwWr5tA1SQI7Y5+e
	 Ucjtm+8CosdgFKVcQJgQVSyh6AlhmmI81e+K5a3tQpBEMog8o6nMdjpJMFRxpfN0mHF1Z
	 mO9IkPSjK/uZ6Qwz4PhI+hygfXBPRalLQ1aljWadKN0Y7gjunCc89w24o15rhOF2FHNVP
	 fs/1EH3hZk9dMpySZkHb+PYyVqX4t9el8HK1jP3o+/WlQ7DrC4IZ7VBxej2vVBOFFlYvI
	 SSAmfhZN2oN19bzTTNIjOvrFBe3VQC0Iz0yFBTgCXF48aU922EkzwVOeQ5vkPu4vslw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141918;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=zP8tJ1PTa5MsqmxmNr3wdBVLQ0EwYdjbKofNnsRBAMM=;
	b=wSqejbktqofoYkr2yq/yCGQji3x93/95Qio3t/Ly4Re+1r5vAmY1LxFvRr2td+MAIQvh
	 6Raib4IDFktmUpYHAukRcwJ6Jii3yJ3ywh9RgMxYn+7AXs6gNmTy53BXt+O9bG8edJTZ7
	 QAn3QYAs3CoWsfOk/aNR8AuWixcGqdxmiw3MQwtmrc28p4PVOwdSrvNSlWzKnehhY3poc
	 zKf3Fa5xRpC3yVwK3SAsACKdt6cRZcTzsqDNVCmq0rpXCpm6NOCZScCZ32/lNCV+FIbdh
	 FUeZugWwkRR/OqtHjbql2e8yickQmqmUlLWvKAiMEby2/ZD4e0kgP/LG4mRYwAdTj7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="LM+S/cPR";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96901606A31A
	for <oe-kbuild-all@lists.linux.dev>; Tue,  1 Dec 2026 16:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96901606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LM+S/cPR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796141918; x=1827677918;
  h=date:from:to:cc:subject:message-id;
  bh=zP8tJ1PTa5MsqmxmNr3wdBVLQ0EwYdjbKofNnsRBAMM=;
  b=LM+S/cPR0ILDZTJnyG/9LrG+W1bO9SG6as145zbbxOob/2gD3pZCw46G
   J3ws/JkdkhrkNeEmEGUGMkEWRgkyxR2zF36rHZKFJIpxKJvnOWq/U0/ps
   RYAd9gU+iT+BWsY7e6Lq9WZvhixL6hnHs0L0vdAcG9XBFdFzJ8LAWwsAG
   IFL9Av/J+1xREoQOgna24YKb2RNz6WyfQCe8PuMpBCa6LQsufhWaFoBEQ
   8/XtxEQcV9lgrBsDpPHRHIBteZFmHZpsP4zBtK8LTcOaQOnRPsA9mLHUI
   z2IHizUteRTtB0TSrTLjC6W9t0GV9jN7ZCHu8c9p1ketK4tQuIwltUgPJ
   A==;
X-CSE-ConnectionGUID: lrw3i3xXTKeMVask7kUcYg==
X-CSE-MsgGUID: BnLZ1sUuQqejFuTwtomXSg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4933509"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4933509"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:18:37 -0800
X-CSE-ConnectionGUID: 60IWciS5Q8+z5/XcGA5vVg==
X-CSE-MsgGUID: ZhiBOnbkTOGP0+Io7eQpUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13258450"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 01 Dec 2026 08:18:35 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYQYr-00000000238-17vD;
	Tue, 01 Dec 2026 16:18:33 +0000
Date: Tue, 01 Dec 2026 17:18:16 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 2/2]
 security/apparmor/lsm.c:1915:15: sparse: warning: symbol 'nulldfa' was not
 declared. Should it be static?
Message-ID: <20261201171158.LY1iIabw-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   373fb9f1fde0edfbe47d53bd35c048c9721a1199
commit: 32928c1749e8a0162b168a5bb87c1b67e37281ff [2/2] apparmor: refcount the pdb
config: x86_64-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261201/20261201171158.LY1iIabw-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201171158.LY1iIabw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201171158.LY1iIabw-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> security/apparmor/lsm.c:1915:15: sparse: warning: symbol 'nulldfa' was not declared. Should it be static?

vim +/nulldfa +1915 security/apparmor/lsm.c

  1911	
  1912	static char nulldfa_src[] = {
  1913		#include "nulldfa.in"
  1914	};
> 1915	struct aa_dfa *nulldfa;
  1916	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
