Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100496;
	b=T64q+B22pkpKIkvkPGI0B9gx4NTJ1GlOqvZt2Oxblk4ep1Cl+LdQMDlxNMu9YlO7grmp
	 YCiPXHYrA8Y0WC3nrxu6SEJctDuPk5bGAQzVfTASfjQ154DVnoaFx2bR/qpeIyX2eIErE
	 3Umi0qn380h1W6rGIFSkbkOwyDVG3LkVLiqoi0jzsfus62qEqFPip4B7O8Qdb3r5Lb0Ou
	 LukHpFMwWGEtK8QJq7VjcDqAnkHVl3jDSdqlCzO0k8J78WppDRmySvtI/J6KsV29N8pq2
	 K34eik5FDCoga/PH5Qn7h+MKE1QC182j+879HXtkeSaD2Q438sJEqME5WrDY3xsOFAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100496;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=yvR6lO8KFTrlJMqO9DbaFKh5KFHdum2iJsveURys+C4=;
	b=sgP7xYBwYDK6JOyIPFcHnjqsrh146UtHkhTuYovYky3Ev6uaSCzWMhDOpNWsyu04RnQS
	 f2LQpsDJUPs7UVeaHvXnBImuCo/fp+BSS+nrEcSJ/7ULNneKNQrf41tBDJr44nE/hUGXl
	 QYkrYTZV+W0d/fE1JE0H4KsVZh3RCpntI4F5C3CBg8MA2Br/iFYB3tInLJwSig508ycPq
	 gjs6c09xi00DqqN/rkE8/0NBENeQDIurZUPEFp0Ghw94VCLQrrC1nVafte2aBSCePHkja
	 Lj5pNYND68211uHtbLP7ZiZLTJ1GhJGbH7C+V/T5xBI/yd+sWz1PWJCofxPP8qSHY+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QRgHdiBg;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804D0606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 18:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 804D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QRgHdiBg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797100495; x=1828636495;
  h=date:from:to:cc:subject:message-id;
  bh=yvR6lO8KFTrlJMqO9DbaFKh5KFHdum2iJsveURys+C4=;
  b=QRgHdiBgMhiZXaq8HdiahmWeM8NwkWA675aqjJGsx13q945DbOg9zM9E
   EX0hwMxRqRejnVFVOv/+56Xyx7O3+ZW4WAFPHQso83UZQ+5oMxPQKYVOP
   /Vj/AHyWXTtq0FsvSeASuIthEexHX43TJg752BKKP2gQesYMfvh14A1Ev
   17PtgNuorDGwjdL+U6PxwyC9uQ4xjrnmNf8p2YzxdeZ4mRSTqZFZb0L8r
   T7L+InEA/kkGHh487eMI/Nj5xCNsRSjTUng1dkRYM6C7CPHpJIi8Zn50T
   JBYmXASNsz1PRbRJWPUFHVVL4X4AncS2DTyD+PUMINVlCgBavp5R6PG6c
   w==;
X-CSE-ConnectionGUID: kcR6cgJlRwGt0JXpLHNSGg==
X-CSE-MsgGUID: pS2Z+vEwTCyWxepIW+TkqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6165598"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6165598"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 10:34:55 -0800
X-CSE-ConnectionGUID: VKs2ae17RN6Z10thCpxEnw==
X-CSE-MsgGUID: 1AVViIFVTA2G1XLjq6g+wA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="18137090"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 12 Dec 2026 10:34:54 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcRvn-000000002DD-2fTJ;
	Sat, 12 Dec 2026 18:34:51 +0000
Date: Sat, 12 Dec 2026 19:34:19 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-rc 184/184] Warning:
 drivers/net/dsa/mxl862xx/mxl862xx.c:2801 function parameter 'ds' not
 described in 'mxl862xx_fdb_add_per_fid'
Message-ID: <20261212192601.VmV7U5sJ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/frank-w/BPI-R2-4.14 7.4-rc
head:   d1d831fda4234a5b69e0dddb7d91bf5371c5ee8b
commit: 7a72b58c2a672c0d1a1990ba735db9211695ea1b [184/184] net: dsa: add 802.1Q VLAN-based tag driver for MxL862xx
config: m68k-randconfig-2000-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212192601.VmV7U5sJ-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212192601.VmV7U5sJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212192601.VmV7U5sJ-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.c:2801 function parameter 'ds' not described in 'mxl862xx_fdb_add_per_fid'
>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.c:2801 function parameter 'addr' not described in 'mxl862xx_fdb_add_per_fid'
>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.c:2801 function parameter 'vid' not described in 'mxl862xx_fdb_add_per_fid'
>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.c:2801 function parameter 'fid' not described in 'mxl862xx_fdb_add_per_fid'
>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.c:2801 function parameter 'port_id' not described in 'mxl862xx_fdb_add_per_fid'
>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.c:2820 function parameter 'ds' not described in 'mxl862xx_fdb_del_per_fid'
>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.c:2820 function parameter 'addr' not described in 'mxl862xx_fdb_del_per_fid'
>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.c:2820 function parameter 'vid' not described in 'mxl862xx_fdb_del_per_fid'
>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.c:2820 function parameter 'fid' not described in 'mxl862xx_fdb_del_per_fid'
>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.c:2801 function parameter 'ds' not described in 'mxl862xx_fdb_add_per_fid'
>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.c:2801 function parameter 'addr' not described in 'mxl862xx_fdb_add_per_fid'
>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.c:2801 function parameter 'vid' not described in 'mxl862xx_fdb_add_per_fid'
>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.c:2801 function parameter 'fid' not described in 'mxl862xx_fdb_add_per_fid'
>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.c:2801 function parameter 'port_id' not described in 'mxl862xx_fdb_add_per_fid'
>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.c:2820 function parameter 'ds' not described in 'mxl862xx_fdb_del_per_fid'
>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.c:2820 function parameter 'addr' not described in 'mxl862xx_fdb_del_per_fid'
>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.c:2820 function parameter 'vid' not described in 'mxl862xx_fdb_del_per_fid'
>> Warning: drivers/net/dsa/mxl862xx/mxl862xx.c:2820 function parameter 'fid' not described in 'mxl862xx_fdb_del_per_fid'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
