Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886051;
	b=3QqGNcCtF0NqoLuNyUsahOKpKuZfHIoU1dbe9RsKZoov3Ogdqcfkjqk4Z7a5KZPzNZ+O
	 9mlwM9+fEJTy1BcC+XLMYJR8ypMXQbfmHjIx1YYzCR/aL/9HUR6X5yxTKIdaamXFNx0MG
	 CR4OEvzg7wPmxJlsmsG5xz3C7gcONqCv26wQxSUyyXV9lf7qLRoGK+mckjxUHBksrrFVT
	 oojrSLoTdmtKRGnvkGfeySj0tZ6e1G5ZKDvKLa1OuK+dw/QmKw1bjmY0ZWqelgw5SGLOL
	 y7J9bVkuFSFOrM09olVqOcRMbLx6m5ORyQOhkMh4x94H/eYe77wiWcbbNhNRlbnxnvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886051;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Ws7NolMBatj+6Aj0eYWZGmI5pJmGy52uMKmqOmDngKA=;
	b=jeDDAr+/JZVe6snaQp2dGtM2K4HmrooeNbH+e56vFlVBoAA+gJblXlA+BmcHRXpcjtd1
	 gGG6gZU7Ys88tjIDV/y8hVlusjBeuPlUjsOdlbVWAtQ6Y7HG4k82+Eea6WWgCDsL9oznE
	 nx07i4KheuTDEQFYQE1kGzlDm2PYyrfAc/A3KTnpzyM06BZPojJNDYM9aPgyLQOwWiV/6
	 k8fCAjXNjPFAHD5JRR/47nUFjzYqa+5bDhyQN09T9f3UYlj2OdxPMX6aB3gvTleVk1jfF
	 AUWdSR9ffnSDeVrYhbkbdFb1srLqx/pkgsQUNyvgUJYnJ/VVJj1GFbxhQlcr4x0RwCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PFSFPiMY;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718A8606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 10:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 718A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PFSFPiMY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798886051; x=1830422051;
  h=date:from:to:cc:subject:message-id;
  bh=Ws7NolMBatj+6Aj0eYWZGmI5pJmGy52uMKmqOmDngKA=;
  b=PFSFPiMYgWnv2j1LwkZEUrAyRDMFinDh4tIEqXJUCFsd6h+03oDg0Wwl
   +vZ/B+kaE1tkYqDbqs/r4646UU/mgIyJtB/5GxJdjI7maSmmaBFOj8Qij
   J2v+u6Zn/lMZTVal7dwcbYa762S6cBAdkPuGnZ5Uz6mtnPJg93UbU5+vS
   Hjdkg+CQAsFhwcm0QaBpUVlBa/P2a7tBg3WG/7UtwoQrCV3U7Wc1yCmrw
   IvHCvmb1AlZ5PYLfBdTgGJu+k8yNUHp5bcjczcF9egvFBKz/S7CPKifxj
   E2m1HvnyWCbo/dVCQNkqUY5fVpRjmaWvFD/CzB8dxK3kQY/dUy4edlj8R
   w==;
X-CSE-ConnectionGUID: cMwze4itTo+9XJGfEDMwJw==
X-CSE-MsgGUID: UlajZ84yS3SFcvqtNROQEg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7617131"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7617131"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 02:34:10 -0800
X-CSE-ConnectionGUID: 5RNtXiv3RQmVr2e7kATZVg==
X-CSE-MsgGUID: kAe5PZ0MSqK2DFNJgZNsXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21250925"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 02 Jan 2027 02:34:08 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjwR4-000000001El-1Qam;
	Sat, 02 Jan 2027 10:34:06 +0000
Date: Sat, 02 Jan 2027 11:33:56 +0100
From: kernel test robot <lkp@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bvanassche:thread-safety 578/612] Warning:
 kernel/cgroup/cgroup.c:3459 function parameter 'mgctx' not described in
 'cgroup_update_dfl_csses_execute'
Message-ID: <20270102112955.KJG6c9a8-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: 1c20c48f447ec9b2185fb397fb2caf473a7f0a3d [578/612] cgroup: Replace __context_unsafe() with context annotations
config: m68k-randconfig-2200-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102112955.KJG6c9a8-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102112955.KJG6c9a8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102112955.KJG6c9a8-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: kernel/cgroup/cgroup.c:3459 function parameter 'mgctx' not described in 'cgroup_update_dfl_csses_execute'
>> Warning: kernel/cgroup/cgroup.c:3459 expecting prototype for cgroup_update_dfl_csses(). Prototype was for cgroup_update_dfl_csses_execute() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
