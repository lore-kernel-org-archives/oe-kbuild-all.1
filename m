Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317024;
	b=yp6Fy+lq3haeM+dv3WXVRxcqTfGQZ8ubQFQbdIkG8Hu1ExGKs5PDmxKJFKdwnWnTvMEs
	 epCKwmzhCKruNRkRVRUE2QuCc6ZjmABSBWr1uK7EGnIdDNA7MQI7OzsV3lEGUx8aKHVn9
	 CgZLW1b7rpUY3E8QuA5oB3D3vCd0Z0ZbgzaVU8+hhZH3ZG5Y72rQHklQLxpRVqSZH51h9
	 c/GXrUqM/0ixQVkkRoTu6JM6FzoZve5UoROw5Ap8F4zifFdEdKkxcIsNWDBrtM7D6VYbL
	 /bdOoXSX67C6nZ8gKytGaf1/gVyn6PEEv7hjkuFPksjvOZoiLoUU+/S1hZ1JBWYs4PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317024;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=M/lSImR67bbFtqlYN+xSfvBjtzpjNWosbKI3wO8tNKI=;
	b=1fw9GgWKsg7S9OfPqQ9Yx2OfAru6PKd0k54J+q4l1QNr2/zKOHgYDhRAzqDeMSlReGdX
	 uxHBDu5pmWkcgHkTzByzgaWNn0SZA3MMpBM5Tr2CV9ABFUKm0gUv2YqCAqNqyW/+biSvD
	 D6kIV2tFUY7qzhFWAoTD5L8vUKAONr0lpYxT7boq6cupI9sHTJzKEiF7VEqRdRtQK5U7E
	 4BkfOZbT+qPccIe84y3IjFr+l4frf61bEN9+aAo1Z9NHMMCdLXdGhelKf/bEoSraAtAAo
	 3+T9kaLaoNBwwyuk/Gyw7j+GT1sMtkryW9G1iNks+vGurKG1OUT/HZedGFE5rSHk2Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JS2KDsKs;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2D0606A33D
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 06:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A2D0606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JS2KDsKs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797317023; x=1828853023;
  h=date:from:to:cc:subject:message-id;
  bh=M/lSImR67bbFtqlYN+xSfvBjtzpjNWosbKI3wO8tNKI=;
  b=JS2KDsKszpslDzfcghFDCuNqoyI/TDVE9C6FGBmrNgx3pgjzYDf92QC2
   yui/mpcepByTMIzaM74Mh9nEgEA0JTdpW6KEHh2WJnM2SK23lTITusdBZ
   Z9Ph4KmcLZYSV+U1Xz/AuMuSMLDY8YjyZJhpeOsw+WLLlVzfMWAvvLTe3
   8jjamLDK5NMV3TNyhwqu5hgGF4K5c9aQXXsfxPFdw9RZBfDirNZCoicH/
   VL5aTyf8Fg6B/t0xC/S6o4IQu7eLIWQG2af3Nx4Xpp5vlIZBuBURj2jK0
   MSrZBiHMZ2d3PTVQiZp19inX5DaEVsoD69++0C/20sJr2ZujOOHXmx6VX
   A==;
X-CSE-ConnectionGUID: wUfDDA11RXCn6v5CYrJJ+A==
X-CSE-MsgGUID: V/GT4MaTSeSn7imSXA8RTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6480392"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6480392"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 22:43:37 -0800
X-CSE-ConnectionGUID: p6oSpL8bQjyQxdroibQnHw==
X-CSE-MsgGUID: H4XAFqxyRtaMoTEw7spCBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="18616905"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 14 Dec 2026 22:43:36 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdMG5-0000000039R-3Nta;
	Tue, 15 Dec 2026 06:43:33 +0000
Date: Tue, 15 Dec 2026 07:43:25 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android18-7.3 134/134]
 Documentation/devicetree/bindings/firmware/gunyah-cma-mem.yaml: ignoring,
 error parsing file
Message-ID: <20261215073453.2M25gDFF-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android18-7.3
head:   3859d07ba248c7b8bb6f26391665fed28b5983d6
commit: 96037f2ecf866db1f12c311dcf673ad3d9671736 [134/134] ANDROID: dt-bindings: CMA support for Virtual Machines on Gunyah
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261215/20261215073453.2M25gDFF-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215073453.2M25gDFF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215073453.2M25gDFF-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> Documentation/devicetree/bindings/firmware/gunyah-cma-mem.yaml: ignoring, error parsing file
--
>> Documentation/devicetree/bindings/firmware/gunyah-cma-mem.yaml:45:1: found character '\t' that cannot start any token
--
>> Documentation/devicetree/bindings/firmware/gunyah-cma-mem.yaml:21:7: [warning] wrong indentation: expected 4 but found 6 (indentation)
>> Documentation/devicetree/bindings/firmware/gunyah-cma-mem.yaml:24:11: [error] string value is redundantly quoted with any quotes (quoted-strings)
>> Documentation/devicetree/bindings/firmware/gunyah-cma-mem.yaml:45:1: [error] syntax error: found character '\t' that cannot start any token (syntax)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
