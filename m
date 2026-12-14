Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289456;
	b=ZNnCje/Z9l57ssAL9kDJr2Db7/FtTqTgvh26rw4h2F0o1vFZcYW87C0mFPhRPO2no8TF
	 vyNjsP+XFW050fF6TeSaMPQ+kLNbU5JjW/eMUwdQbb3dt7dAP329hJ1cE4hyAGBqT2bLK
	 YZhGUdjidNe1KUZqRbiZTFUFNf+wB1QFl/iGTdDr+rR8lkXk8/tb/PAKQh0jVKP5HBxx8
	 ZjWxrPVI4EtRl7LymHEDugV/YwPPqhNN50AFDTCWijW87aMbyBT+WHqelciVDEYU6FDRw
	 XfURjfPQhCO/+cundrpj7ygfQC3pl+MZF8HWeIzYovCqJwATZ+UQRYxsQzm6whiTYdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289456;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=hQ5psIi/iSgT14QlDG/Frf2lPLzNctIzn0+8WcyNZDQ=;
	b=MuRyMV1DG4Nq3rk5arDCrZh7zJ+fgTNJQsqHRzoHoYxjzl1wg6/2OpbQfiunpg3VuA6f
	 36pilK121u6ngu+Z4XhpQ7FF0wLNKqfx248axFrccvt8a2m5sV2Plw+dAqNoOFofkVltI
	 NpzJerhTRlgt5RxQBTc43JQG9o/lAkRub2p+DAbdPS54bOnphD1g9F8BaSiG07kRGK5my
	 pDrcnRdWy/UKJK7aJt4lrOSRenz8w/2f8Uq9F9eZ9M/t5ur82kSeDeuEvnaWQR8xkIn96
	 l22tGBVY99sBY8G2rEymvgFCOUv/K2Bdy+NFWJG36lGm5UYHoBpOiR4DEM4oRfIl+pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mstkxl5E;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EBA3606A31F
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 23:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EBA3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mstkxl5E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797289456; x=1828825456;
  h=date:from:to:cc:subject:message-id;
  bh=hQ5psIi/iSgT14QlDG/Frf2lPLzNctIzn0+8WcyNZDQ=;
  b=mstkxl5E95qTel71nCM+SCMriEtnn84CtUiJOOaQ4QXUfefpr6AEUoeT
   ea5H49WDFwFI3JPIFrDD0me+DEMz5BTdy73TBrm0YjBLgC7UzHKQdopq/
   kr6exehXKuY/qoobxgi7KsRH6ej0nUKgpKzwspAyokcs6MafytRCWV0Vs
   RL9O6/X72gJrtu8d9g4fqveHlbhOvAo8RyRkOJyiXeSepikmqhFmJD/Dk
   ZGMMLLnZoBrlflqWjveIE9L55OWo47SbhMDEw7OU2AFcGKGgbzzmQ4Zyj
   HZvMWTJCMynu56dIi3Zpmx13UfdwVocEDOU/PPZnvSPVTKhT9PGhTH36q
   w==;
X-CSE-ConnectionGUID: YQ74tSp/SayQrHA2OwncJg==
X-CSE-MsgGUID: lF/o7mFuTtu5qAGXBhYFJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6245352"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6245352"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 15:04:15 -0800
X-CSE-ConnectionGUID: NVn6WLGaSVqpV50IA6j4uQ==
X-CSE-MsgGUID: H5bzjKgHTQO6u9Ltyo3C9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16802941"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 14 Dec 2026 15:04:13 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdF5X-000000002zG-38gQ;
	Mon, 14 Dec 2026 23:04:11 +0000
Date: Tue, 15 Dec 2026 00:03:24 +0100
From: kernel test robot <lkp@intel.com>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 11/39]
 vmlinux.o: warning: objtool: x86_boot_capture_identity+0x61: call to
 native_cpuid() leaves .noinstr.text section
Message-ID: <20261214235719.ZjjSgpMw-lkp@intel.com>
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
config: x86_64-randconfig-r2106-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214235719.ZjjSgpMw-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214235719.ZjjSgpMw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214235719.ZjjSgpMw-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> vmlinux.o: warning: objtool: x86_boot_capture_identity+0x61: call to native_cpuid() leaves .noinstr.text section

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
