Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077763;
	b=VWa9miRbwhL1qHKuBtvUlA/YExo4XB0F9iQ6euLRc/eV5nyqTYRdJNANIAOGkf2RKFZm
	 qZVP1Imt1yDT0eY725XUBJFNk3jtDtfuVl2Q23k3VrjSfOa0zwCOWCNWEIRkOYS5mSf2X
	 eWXDRf8AooDEEl2mvJvNgYL09OhbKqA4518rAZyE4uqxmg5oy7yZtzSeOiHBgUjUJgc2d
	 UQyiUXB7Odt7qTu2PwEFqL3KP9IK+Lc8NuvqFv6Eewl1bh/wr9N0oanfeF2vjICh9mvvX
	 FAcxUd11xpcBogKf380nBtSfxesos44NscKgoIGY35ilwmEBod4BEt2AKSoGG39caKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077763;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=zI3eETrweCIxNOtyYf2yfIoNLOzcNd4gIbH1QU9EGu8=;
	b=Pf4qwhPHCBEYlD4E+TcFml2la+y47wr6WVXHm1jqkt+z3CaIYHy3NEIePOIhtyx/xg3K
	 ukTPv8TKeqUpwoITyl+tm/bWAABhS12uQTDWJPQ/f7u7jv2hnNwkDZLeUvmJT9NE+5gl3
	 Jf+7+pIUAM+q6J848H/MVWb7ZjaYuckXlioywhqq1aEr0UOFllUVyNWRhR4MDp2InFQsK
	 k7ozWqF2t3bS7wtS1WXl1CsTl6Lq27Jsc9t8Ks+ZJzJKXxUW0PCChLjix6W1KB0KBzYeh
	 JJthVUrlWARYzHHAAciJ3zrrxFAncw1MXGpO+DizEhKFTilfJ9s0U48jTZHe64Evisw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BHScZkYX;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F6B6606A31A
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 22:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F6B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BHScZkYX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796077763; x=1827613763;
  h=date:from:to:cc:subject:message-id;
  bh=zI3eETrweCIxNOtyYf2yfIoNLOzcNd4gIbH1QU9EGu8=;
  b=BHScZkYXQxlj6NYiVQkk3AlfZe480ia7OiwYs5Y8OuuwRgVFvUKAHfSw
   JUDsTDfE6z5He/ErLxrMulewkr93HwjbpKvORw2lgDL2+WC17s5Unk7l9
   FQRr5zv0spCe/VLD3QnuUTZI2ZTEuCqNjuy0B78EBbmKCyp3MFkcoHvCl
   4vosCVhs1l3O1xTEQUL0nljPsCNDptwliLmZcFP9jJmb+nAmyWc000V1U
   6e8/3nXyEqbE9FBr15UWhlQ9urhWWiWDj+5Qhak+6Zzg660CWGqFMw9oy
   2f6Msqr9GZZD+QeuuTumYxMleltWWYVuMziwNs4yS5NFOLsOYJory8UMB
   w==;
X-CSE-ConnectionGUID: EZ1fATNWSxm2NmHTO6OODQ==
X-CSE-MsgGUID: 5loRvFn5S2KI4SswIgdCGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4814799"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4814799"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:29:22 -0800
X-CSE-ConnectionGUID: lFJONM7IQk6LfzLJwDeZwA==
X-CSE-MsgGUID: amM2SRt6S+yjCidoIsMdLw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13464535"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 30 Nov 2026 14:29:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY9s6-000000001Sa-1V5U;
	Mon, 30 Nov 2026 22:29:18 +0000
Date: Mon, 30 Nov 2026 23:28:33 +0100
From: kernel test robot <lkp@intel.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [ardb:x86-pie-v4a 5/20] kernel/bpf/core.o: warning: objtool:
 ___bpf_prog_run+0x72: ignoring unreachables due to jump table quirk
Message-ID: <20261130232304.ENO7exHy-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git x86-pie-v4a
head:   325e9aac349dee0fffe33eabc96f8555d890b5f7
commit: cfdd48542788faf0feeb5b347dba34d900cd6fcf [5/20] x86: Use PIE codegen for the 64-bit KASLR kernel
config: x86_64-randconfig-2004-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130232304.ENO7exHy-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130232304.ENO7exHy-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130232304.ENO7exHy-lkp@intel.com/

All warnings (new ones prefixed by >>):

   kernel/bpf/core.c: In function 'bpf_prog_kallsyms_add':
   kernel/bpf/core.c:598:54: warning: '%s' directive argument is null [-Wformat-truncation=]
     598 |                 snprintf(sym, (size_t)(end - sym), "_%s", func_name);
         |                                                      ^~
>> kernel/bpf/core.o: warning: objtool: ___bpf_prog_run+0x72: ignoring unreachables due to jump table quirk

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
