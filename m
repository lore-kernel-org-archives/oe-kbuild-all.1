Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284476;
	b=Ad1stlGfIFSGf+R+q4u7ePc3bxfkB8BcfffuKwZHVOJzxjfCRi2oVOrxulYxiQq6MQrT
	 gs3+M0DadgJcbmn31i6YD9HNNvcNSB00lHIXg7wAxAQemb8YL5e1s91ak4ANTy5MejVZt
	 EsPaJwLLBrFr1mhrQCbEoT6FeVBecgdqlZkJhssg3aYv1R2tHu2sSqA6H4merXFWGDQj1
	 /DgLyC9Q8bCYFJIFHaaCBj/eBhF9+bjpm5u+GAkBGApABQU7Yut26RbFzyubN6ihufO0B
	 lonZoKEh+r2mg61i6FfibhqK1Ze1DJN7Yo8IUNCDrHcO+dSP4BFMh4s8fHLDnYUnFBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284476;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3W5Iuz7+E+JpMcJEOYUu2jj1W1K8axDBWaYfmn6Jz08=;
	b=4aOD4ekz9Zs1JHK03wcWLvXSdzt7Gi3yp8gJmVgfA96UnhUop9mpFff46P5Da6jRaZP0
	 kCCGWt0d6Bv0k8yFGqGOhuyZR9BqoL0XiOow32bpi5lzGIsnExIcV7iac2zj5SUofNXmF
	 gkul+To1M7JLiK/BR0lS+Z/XkI7KgWbbwqh6TyYU54usvpycBbUh/6UluREGy5P45FwXi
	 jAHbQGVW7Mm8Lpw9r6NmbDmozVKqGGc9axTaHyNIjdtnTS3KzyTiwz2EuCjMY1i3ddm8q
	 03R3NWGPUb98Gr+pVzUsrbFKrSU2cMr3PpgLiQ1qPhF2HNA5ILo9Fp/LUxCN2UA/hgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Bj0dkxH7;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB16606A33E
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 21:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB16606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Bj0dkxH7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797284473; x=1828820473;
  h=date:from:to:cc:subject:message-id;
  bh=3W5Iuz7+E+JpMcJEOYUu2jj1W1K8axDBWaYfmn6Jz08=;
  b=Bj0dkxH72l6pDbJV25bWgNkVe9oYjlyYWmsvb8/JR60n0FBIC4WkdvJy
   AjN8hputkh8x2aNH9Uw1npKPB7H0eYdr896uYyVgHqWJn0f8T4/I5XV+q
   W5puNjvANSCHfeikWnUCQcEkmgt5Scmt31LtosBo40+oKqULWuvQbVGg1
   Yyb/5odBjXFXn2T7w1yBsV0qxa95mUI13I+bN8R5nU/yaeiDEuMixadVq
   0Bifpa3I8jnv031RtdvpevabjqpGD/hkINSds6z2/m73f8vSC8svWey4y
   faYNvBELysvgRKf5DbiMn9vauFXEkR/hUOo7AsTmHOKR6/6epqMSMu/4V
   w==;
X-CSE-ConnectionGUID: 7XxgWlqaQw2GPG6yF2iiEA==
X-CSE-MsgGUID: iNCQ08pUQiCsGK1kZCVsmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6199819"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6199819"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 13:41:13 -0800
X-CSE-ConnectionGUID: vxKpbvExTHefmO/V4jWCLg==
X-CSE-MsgGUID: ocdwEX1YRAugkEKY8kbZ3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="17227299"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 14 Dec 2026 13:41:12 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdDnC-000000002xv-0zBr;
	Mon, 14 Dec 2026 21:41:10 +0000
Date: Mon, 14 Dec 2026 22:40:35 +0100
From: kernel test robot <lkp@intel.com>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 11/39]
 vmlinux.o: error: objtool: x86_boot_capture_identity+0x53: call to
 native_cpuid() leaves .noinstr.text section
Message-ID: <20261214223607.cjz2AQlr-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/srivatsabhat/linux.git prototype/cascaded-cpu-bring-up
head:   58d6318dc97dabfb10e17eb77e04462e6dd2ff1e
commit: 49e43549d2e00638b663726211a3eea4e66f2bc2 [11/39] x86/smpboot: stage CPU identity reads and index topology peers
config: x86_64-randconfig-2105-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214223607.cjz2AQlr-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214223607.cjz2AQlr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214223607.cjz2AQlr-lkp@intel.com/

All errors (new ones prefixed by >>):

>> vmlinux.o: error: objtool: x86_boot_capture_identity+0x53: call to native_cpuid() leaves .noinstr.text section

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
