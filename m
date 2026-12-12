Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057043;
	b=QQbkrsUjCZ8W/VcswhXaTxu2FMmDnMMEBkyM1BCyMNfwOY4iTTcpPeyxAOgPnvwajq3Z
	 tX4TSBGq5IS8fgnXKdHdpviZ5Q7fI6NTeNUHxsupRKdgOody5p5VRQDY/25HkPfKGDuZi
	 UpeuM2JQQcGb6vSXS/z/HwxbRofl2seXEG8fjpoVb0PXWWcBxV7fPEkyREhVSI3WMLE/J
	 USZcLdtoSBDWDqiFVmFoLlZJmqtTC2YIYtLPqI2rWkRxti+WhkHimbRSxVAYxWMmA1Qmq
	 1jUxha4TGWR5I8Hnx/eAzbA6QWE1Rt8G5/hWNC5xx6q59wTUUfPAjBSFvlW9h2oZ1Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057043;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=oAIasljNcQQ4cTJPf1BADMC1cKCRmHp1gaiKfnoFwFI=;
	b=ccgaMVwVAFhaha7KTWE2yx24e1JA0St5NzH6A17e2H/FzK1kOxM/2XT9WIUIV+9YxS4Q
	 Ck9lUupbFXESKEA18mgQMYoajHsqwLGcx7/oQPqB1tmP+741jfMirsrU85gGufTNN1N7L
	 TB88lpvcV8gAjHLZDc9NiXsV5+tFx52aCZZbvM97s0x/5tbrHX7gTr4Q/nEGA9dSwdi8f
	 srG8QLs4nM/q8rQsnTZ8paZR3qORgRDNZiwmpfSW8tJSohtM17p/8+laJpKrq8qMasaNL
	 YOjKypV3l0cmRKaP6eGxRxW7yu1ii9W34devlD8AuhR58/9YJKN5tHV3sI3zbmbXdsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jHLsJOL2;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F2A7606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 06:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F2A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jHLsJOL2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797057043; x=1828593043;
  h=date:from:to:cc:subject:message-id;
  bh=oAIasljNcQQ4cTJPf1BADMC1cKCRmHp1gaiKfnoFwFI=;
  b=jHLsJOL2K/Al9JEW4ANWCRcts4oCvcHP1TyFPINd0+fwRLSgOp580yST
   SHTSi6KzwnpIUDI3sVLKtyhpC/bP8QaJOnC12G8VKMc+0wrj0EWUZvLLx
   kOnXJwLZrntF4TfmUkZ66KAUdHUZC4iKRE1z+ualpteOoliUu5PFsnskD
   nhfo7cdqpr079k7328OiOHw0AevCu8Iki8EK4cg48iwJ9bb0MEErbDZ5Q
   oxMEPMNf7/wHCm82NoLJihN67hYxXm/adkR0jKQ7AgdRArZM64oqKN+Tj
   +uNc2mLWZXpGMwreHhhCkvBN3gjLBPRlTTF1twKOuQ3F4f1oo/Z5Kx16r
   g==;
X-CSE-ConnectionGUID: /4awIp0aSdGWdygL8Ja8nw==
X-CSE-MsgGUID: F2uA3AlEQDu4V009IGTwQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6002836"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="6002836"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 22:30:42 -0800
X-CSE-ConnectionGUID: UfvDa5DxRBOWBbJmXx1/ag==
X-CSE-MsgGUID: M2e25KhyQCOnHMwCOVdawQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="16063548"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 11 Dec 2026 22:30:42 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcGcx-00000000275-0FEn;
	Sat, 12 Dec 2026 06:30:39 +0000
Date: Sat, 12 Dec 2026 07:30:09 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12-2026-12 1/1]
 fs/smb/server/connection.c:73: warning: Function parameter or struct member
 'conn' not described in 'ksmbd_conn_get'
Message-ID: <20261212072613.4pzQfSiS-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi DaeMyung,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android16-6.12-2026-12
head:   68cbc68b62af9c860af77ffcf78dc08a3853e706
commit: 2248b30546bd8b671f73c6060a71b2d6ff0e3354 [1/1] ksmbd: centralize ksmbd_conn final release to plug transport leak
config: arm64-randconfig-r2111-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212072613.4pzQfSiS-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 10.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212072613.4pzQfSiS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212072613.4pzQfSiS-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> fs/smb/server/connection.c:73: warning: Function parameter or struct member 'conn' not described in 'ksmbd_conn_get'
>> fs/smb/server/connection.c:92: warning: Function parameter or struct member 'conn' not described in 'ksmbd_conn_put'


vim +73 fs/smb/server/connection.c

    64	
    65	/**
    66	 * ksmbd_conn_get() - take a reference on @conn and return it.
    67	 *
    68	 * Returns @conn unchanged so callers can write
    69	 * "fp->conn = ksmbd_conn_get(work->conn);" in one expression.  Returns NULL
    70	 * if @conn is NULL.
    71	 */
    72	struct ksmbd_conn *ksmbd_conn_get(struct ksmbd_conn *conn)
  > 73	{
    74		if (!conn)
    75			return NULL;
    76	
    77		atomic_inc(&conn->refcnt);
    78		return conn;
    79	}
    80	
    81	/**
    82	 * ksmbd_conn_put() - drop a reference and, if it was the last, queue the
    83	 * release onto ksmbd_conn_wq so it runs from process context.
    84	 *
    85	 * Callable from any context including RCU softirq callbacks and non-sleeping
    86	 * locks; the actual release is deferred to the workqueue.  ksmbd_conn_wq is
    87	 * created in ksmbd_server_init() before any conn can be allocated and is
    88	 * destroyed in ksmbd_server_exit() after rcu_barrier(), so it is always
    89	 * non-NULL while a conn reference is held.
    90	 */
    91	void ksmbd_conn_put(struct ksmbd_conn *conn)
  > 92	{
    93		if (!conn)
    94			return;
    95	
    96		if (atomic_dec_and_test(&conn->refcnt))
    97			queue_work(ksmbd_conn_wq, &conn->release_work);
    98	}
    99	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
