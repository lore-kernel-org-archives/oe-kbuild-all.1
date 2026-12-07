Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659427;
	b=yKEdblqs8wbUE4tnJKsAJwcryh6+tmlK6HwM6VCV+r4woLutNu409osu/ZqPOEdhpW4A
	 iJS0s9sOZINFD8Iy805NycTKd7s4RHyG8Da0x+ttogQ3hF0WJ6x2Sy12eNbNpVtItoaml
	 m9OoUVot/4tH3vJKnhQ7R677as/1zQGGGe79AnL100bfSgUuDC2k8bCphuxhkHS7hlL6A
	 Pm1Ff7nvFg1f3Va71YfrVk2BMCCrZOWcLeYT4G37hvVSmifgJlEc7Vgsaf793Hr6sIaz5
	 qD6vLxQlqHFPjAApu+mBZk2Do/GXQpwadYJX4X5vr4kcnat47Mbc59cHmZelOaVLtYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659427;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ZhwMulWD72vlYDEmIwWDfcgCXuSBanAT9raofOUiV4A=;
	b=BTl5NTd6gOmc7Xg9fnDDjZi/SuVIKNTmv602pEBZGuysFGYOXSTXldv7q1XnnHEbb8Yq
	 B97pXnkJcMPZaF1qX18D7tn5Ss7EFgbxEI3PI0LWEDQSKMsG2RECKL2em2nOTSo5gPRqG
	 0tQbWk3H45Ewa4KsS7Dcru/QG8xFmTYKfvL3o8zgLnS1MoVe9gmHk7DVTWHadavU1iH5j
	 r8XUF0sWQtxxLOL6Rj/g36pwj6uLeBMnOZBamHgJr3qWvwEiDcUUh+Fp6Ihb9JaM10oRH
	 vKTNDwsx0UruKp/hvY77O4lUOXfL+Je39tISNF7JkzwQMaIvl3iMnD7ZFftXnmLdhlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WcIR5Ksb;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF448606A333
	for <oe-kbuild-all@lists.linux.dev>; Mon,  7 Dec 2026 16:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF448606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WcIR5Ksb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796659427; x=1828195427;
  h=date:from:to:cc:subject:message-id;
  bh=ZhwMulWD72vlYDEmIwWDfcgCXuSBanAT9raofOUiV4A=;
  b=WcIR5Ksbog4c6e+Turr/Fq+wB3p3NnTdvAlIKtPquIIz7AI0DOfaLsZ7
   ElyHihbkgVWxPfCsqDerMATsYEy9lc1l3U/dG+vjgI7ExLpJ7MOVoHruF
   o5szELYNVTJf//d0NcS9JmqJJzCq0mFBjZazP7CCyKSRNkey33YAsSqcf
   ZzCbd3K6iKZdW99TDVNs0rod6L91K3dkePgSLyHPQlh6uAK7YM9tQri3z
   ObX8q2JRaK4srmQhh8fhhn6W254CePYNNk0zUEXvr3dXChuK85KpLKzQ3
   paWljl8Tf77SPR9aStxCeqcFZDLoQFOmjkPcGbKNd4mXdDN9OpORfJL/X
   Q==;
X-CSE-ConnectionGUID: 0PjXLwsySHWzYVLPLuof5Q==
X-CSE-MsgGUID: iaZpbz1gQ3OdMQ0l9TwfRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5500582"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5500582"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:03:47 -0800
X-CSE-ConnectionGUID: yDvQNyMzQCWtOJmB2+pxaQ==
X-CSE-MsgGUID: WuQbvk+FSkSIBS9aNZ4YvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15010643"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 07 Dec 2026 08:03:45 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xabBm-000000005Yk-3FCF;
	Mon, 07 Dec 2026 16:03:42 +0000
Date: Mon, 07 Dec 2026 17:02:56 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:reclaim-ext 93/281] ld.lld: warning: parsing line
 table prologue at offset 0x00001386: unsupported version 13059
Message-ID: <20261207165549.h7Eykt1y-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/kkdwivedi/linux reclaim-ext
head:   9aec177650a4dc9fa1eb1893a96203d330b78821
commit: cdcca3abea98249a14bead884b845de47d8771aa [93/281] bpf: Bind the programs that call a program's parked coroutine frames to it
config: riscv-randconfig-r2304-20261207 (https://download.01.org/0day-ci/archive/20261207/20261207165549.h7Eykt1y-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207165549.h7Eykt1y-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261207165549.h7Eykt1y-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> ld.lld: warning: parsing line table prologue at offset 0x00001386: unsupported version 13059
   ld.lld: warning: parsing line table prologue at offset 0x000000d8: unsupported version 842
   ld.lld: warning: parsing line table prologue at offset 0x00103438: unsupported version 41731
   ld.lld: error: relocation R_RISCV_PCREL_HI20 cannot refer to absolute symbol: __efistub_$d
   >>> defined in vmlinux.o
   >>> referenced by head.S:78 (arch/riscv/kernel/head.S:78)
   >>>               vmlinux.o:(.head.text+0x1220)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
