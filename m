Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431099;
	b=ec0Dh6NgUxssNSxWc0s1lH7jTlFKhUtkCeQaI6wK60zW1rVMv3uDB+J58lh5Eu1awNXL
	 TuNaPgGp/zb9dA+UkxXRmVwZVa5ka1t6jHGtH4lfWL9edvyo9PN7Dg09XjbZdHB1bI07d
	 qqqOCaqiBB2fJwdCI5PtrNalQxygYntG7cUsuf522rPeiyVp+ZaujDhJj4i5+K7IQeIDX
	 +DMpJwkZCRhAzgQAFbH8+8iUBSX12OcJoU6iaIYbOKtweqyWvM59mYJ70vfbMENVyPLdr
	 +wXz358hrM2N3O17fYlGlwDILxPvD64Lor99NbGH0qfE2HEu4Ss/bhPt1vEasKVDr/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431099;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=E2P2a2UrdSGjyvCRyCEbd3J3jpaewfedX8sdEy7j0R4=;
	b=p/KqJgmGiX4emV+UHOfxtKIn9w3TQQeBUg0nhm6fazk8p09SHF7GYhThP7NN2HzZ0kS0
	 qNsoZshAx9kuTwFFigK6zjqIkfjwYT2z3OouMoofYUgNyz8NZs2k1RYNZ/GcLkyPLDJqJ
	 /qdLMwLH9xatSP0LISdYu4Lu3RGI03CHpa28xq1fW2Ghz7y3ICUA4mWaoPKOcD/Zw/d+x
	 Dq+4O3YVzkoUAExGPVQIXIMoLId0hGO8JNOEdSoxB/GY95+ejfJ4PUEX2QAKszmhLg8p0
	 uEi906S8NdjtjoCaoj87VOVuZQ1sUZLxyum0Af7wkS018jH4bw0icsdAAUsTLKoMeYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JuBkRaK2;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059D9606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 14:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 059D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JuBkRaK2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797431099; x=1828967099;
  h=date:from:to:cc:subject:message-id;
  bh=Xx+KeawCI2iXV7z0PZJhx1u2Dy5+6QZEY/lx9KDKxfc=;
  b=JuBkRaK2Yfs2YGQ0KKsn+W9Vo8PWG2TSbTVpNujHcJyvBTawJYCxrKEA
   t0jKsNv8eOYanW58EbnnkPRV9DBf2IT57JcBShuOd9EiFO++0PbL7fQxU
   Wg8Iyr5rnGr/vUQNuKJLenwgIV72nv9eAnF0XZiFTjr53GBO0VnSpE6pF
   xUmLUnHnCk3JuX4JESfwds0ftw9pMH9wi5nZ2GjkVJrnwPdaarIHkjWdM
   Pl8nqwlev9nwPfIS/cODM8FQWuxhmNnepCG349lSSsfRkFyiavZl8AADP
   Wcub8t26Y+tD2yPYZPdQFjFBhlyWsGs94f5JbG/GtaRO2L4s+Fe0PJ3US
   Q==;
X-CSE-ConnectionGUID: gMnhq8B7QSC/fSp7oKqgDQ==
X-CSE-MsgGUID: cCySeMFnR8K9JzLbY8yNxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="154499"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="154499"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:24:58 -0800
X-CSE-ConnectionGUID: Vtf+vPyvRXGfG+FB4NI4Ug==
X-CSE-MsgGUID: 919qfydHRqO+pwWk3CHung==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17306401"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 16 Dec 2026 06:24:57 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdpw7-000000003m3-2Ng5;
	Wed, 16 Dec 2026 14:24:55 +0000
Date: Wed, 16 Dec 2026 15:24:20 +0100
From: kernel test robot <lkp@intel.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [morimoto:sound-cleanup-2026-12-16-3 28/288] ERROR: modpost:
 sound/soc/soc-ops-test.ko: symbol 'test_hack_card_new' undefined!
Message-ID: <20261216152401.UvIYz7Sh-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/morimoto/linux sound-cleanup-2026-12-16-3
head:   9b12f064aa106fc4c7d3b40db92c5221f42f4217
commit: 52025b58265770647d44d8dfbac27df7a65f92d6 [28/288] ASoC: add test-hack method
config: nios2-randconfig-2003-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216152401.UvIYz7Sh-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216152401.UvIYz7Sh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216152401.UvIYz7Sh-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: lib/lz4/lz4_compress.ko: symbol '__divsi3_table' undefined!
>> ERROR: modpost: sound/soc/soc-ops-test.ko: symbol 'test_hack_card_new' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
