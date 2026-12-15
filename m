Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314558;
	b=U0Bfv4drxs67cIeY3YG/IdiMK5elQQMObT+FJ7UQtHZSMsOK8JZFML5JwafXy/g63ckf
	 KvfbJ+tqhexKxOpgFS3n5IUv/9nl50uYhpL/BkTmcKgWvd4O7tHoKh7iguPKXy+Jb5HCS
	 9Ve/ogGwZ7GuqrUV61sLT1xIUS+fdjkplPFU5o8yCql69nHCD0tDaY0cKw/YLJManZJuA
	 8/fa19z8BbLIRzr5oLxic993BExoaaO58WQDDtgLPNRDw0xv0qOtejeNoDZbi3GYGAEUH
	 PoRUptstw/qOwiXPYYvhn6k1gHRUZDg8mppPzMnZnnasUH6WEe6liifIoIE+aEDeTAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314558;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=9VAzK20GJbP6QLm8hWVXrzrRxM6asgyfUoa7mPG0JiI=;
	b=c8890pRPBAYCbx8oKTBJpxpgHH5wXcP3NTK/pfssAFMBnLKZ6yQ1Wyhgc3xZaC26k7+c
	 w3PuaEyq9QPFKm7UEUW624GZSguXE66ZsAm9fWBQFsHojfKTvwjoW+uHvQZ72lM7++6YW
	 7MnJO0t8nOGYBEnusOTy4Z17j1oHNr2MC/94nTKBhIjF/ET7nMvSKJah7ccl4Sm41Dtss
	 wMxlX7lCLrBClJyD/EORH+aZ0qDvKG2EzYLpUOkVJPrwxHH4i1Xnx047I0++s9utGpXmk
	 TI3AkQHFMp+f4z8Tx+lB9ZBehb8Tt/oEnCY5KjkuTWnVRqf4tHqYS4/FiUwg1PQfWog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jvwBrlWx;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A6F606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 06:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A6F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jvwBrlWx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797314557; x=1828850557;
  h=date:from:to:cc:subject:message-id;
  bh=9VAzK20GJbP6QLm8hWVXrzrRxM6asgyfUoa7mPG0JiI=;
  b=jvwBrlWxJyLf/tUotsbitUxRLHB3W1bwVahqsg/WnGu0tnevG4OrN+yo
   dVpKpCq+ffDifM/Taee4YFJLJvCn6Xce0m1MaFYbpZCZ3eu/BjC6sVTeM
   rm23HWv2COQIMvqQD4ZUNZpK+FaqQsVZtgEIO5veDZ55yjDLRXqtq265O
   qshGVYJxI5Lk1/tWM4tuC4BpUZyetTpRvRdLQ0kgDDpbjZ01Uw/+I8G5o
   V/2bNoY7wm/IwYYZa6NUq4hiubA+CLaePwh8rUfYPETPO/8Glrozdr1K/
   uKBL7S4iRjQ9EPCIE2DTeC8BYYRAqVGGiffHdEDej9JTdEjVM03e29+wL
   A==;
X-CSE-ConnectionGUID: V40Sui2hScip1lb/rY1+Nw==
X-CSE-MsgGUID: sgxM2o27Q+i/EWqkus5Rqw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6282968"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6282968"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 22:02:37 -0800
X-CSE-ConnectionGUID: xovoIivRRH6EHiZ19RDd6Q==
X-CSE-MsgGUID: 18cA3crPS4ehmhxtVNz/Bw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="16789143"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 14 Dec 2026 22:02:35 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdLcP-00000000391-1hD1;
	Tue, 15 Dec 2026 06:02:33 +0000
Date: Tue, 15 Dec 2026 07:01:50 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 2/2] error: unknown unstable
 option: `omit-crate-disambiguators`
Message-ID: <20261215065658.pLanFtGg-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   0021d4ae8a30ec37cb8c6387556274a82767ee9f
commit: 0021d4ae8a30ec37cb8c6387556274a82767ee9f [2/2] ANDROID: rust: omit crate and impl disambiguators for KMI stability
config: x86_64-randconfig-2200-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215065658.pLanFtGg-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215065658.pLanFtGg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215065658.pLanFtGg-lkp@intel.com/

All errors (new ones prefixed by >>):

>> error: unknown unstable option: `omit-crate-disambiguators`

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
