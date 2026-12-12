Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094914;
	b=vDE1dlDwF+59EvqDfJeLQVKea9uDTtRUfhW96FPLaCgWps6ZT5QnDRgkp9Ucy14hbU3Z
	 psELvqVPRvmBLLFChQZxR4V6igO1aZy621vC8JutYnbqGclhEDe1DyUbJyS8dpuLKSeCw
	 Y8u+4yRIF+ryet/o+69GGgNNmAMOD+2wH78eGGME3zREas+60BvOuWj1lpz56xepWb0Hm
	 YHNzY7dhJlK9dhRbyAQK/vBCk+q2G4WweXgNNbP7h6bcTuXbguBfiD8eVuyDEd9EToAE1
	 /KL0Si62eusrvAyYZbOuKpmSCXqBR07DeUxUWuPUwzK98oHADYHT9bQo0jkwC7P/hOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094914;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TNgjAB89BD+CkIREMDS8N7gLqkKLMt4/ahFVHfSr9sg=;
	b=zltxzvXBC4XWmZKAp2CkbjA5QW5RQkVjxx4iLihbw+0TscxLFomr7ZzswdGTJAy2IwTp
	 TNwV4Jofxz3mPIDsRjJt6lOyoXnujHHrwDG67xYHcObqlmPeD/An1acqut1yLBWV2GeqE
	 QgP307YVUqcMQHvcer4AIKHPDaPYaszyUYvfdD80PWMvpMH4SS7sbwh6j2lTIQmlE/ku8
	 mVJ0OM+9TBK0okJjsDwhQMhlrJwqU3jcVy+kyzvVBE0Yr3Sk7V8JABlkFWlAbi348XjpR
	 5KSCiFzN9KSS0PknYkESvgEI6DhQs5eaeK2Okj4h6WOO4+Jihc8cUzQo4HGDZbXmHPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IxiVqns6;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD10606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 17:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD10606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IxiVqns6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797094913; x=1828630913;
  h=date:from:to:cc:subject:message-id;
  bh=TNgjAB89BD+CkIREMDS8N7gLqkKLMt4/ahFVHfSr9sg=;
  b=IxiVqns6ogGohbltg+UdQ0LfvOSlxCsW3yah3ott/7x2I5IV12v03jEl
   n58q3tYBgKVDZIpCFtC18F5fN/bJCSMa3/jo6grsgJqgiQ3tHWqxB+UIi
   OM16TqZPb/8um1xJS6e0dV9UjDtb9L2qhezFEt/X7mV41F7w5Nv3CuOTW
   SFesRvyAaBSAi+0R7gzIGNcZet6zJJGOBoSlalz1mbyAmpq/ZNv9/fKMf
   s4EwC2GRdBbRHP7OEKJ3Czow0AygYd9702aa9RuJgW8It3NLL70SmTXCS
   t388zkLCCfYY+KhyWBTpeybFtqOlQjdCg8QEs5+72HLnO1TwNALc3wy/s
   Q==;
X-CSE-ConnectionGUID: bM8D0Z/nQOmrSAtj6F7Hag==
X-CSE-MsgGUID: pbvCMQWYTqK8UWAm4WA3+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="5973934"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="5973934"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 09:01:53 -0800
X-CSE-ConnectionGUID: QlZWVZBgSWi2oL7qSLkuBg==
X-CSE-MsgGUID: f79LZ552TZ+vHhb7KL80cQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16216180"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 12 Dec 2026 09:01:51 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcQTl-000000002Cd-2L9U;
	Sat, 12 Dec 2026 17:01:49 +0000
Date: Sat, 12 Dec 2026 18:01:43 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-rc 184/184] Warning:
 drivers/net/phy/mxl-gpy.c:588 This comment starts with '/**', but isn't a
 kernel-doc comment. Refer to Documentation/doc-guide/kernel-doc.rst
Message-ID: <20261212175825.pveSuMsJ-lkp@intel.com>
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
commit: edd6710a735bfc2341cbd53fc88d97a79a5e3da3 [184/184] net: ethtool: report PHY firmware version in PHY_GET
config: arm64-randconfig-2200-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212175825.pveSuMsJ-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212175825.pveSuMsJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212175825.pveSuMsJ-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/net/phy/mxl-gpy.c:588 This comment starts with '/**', but isn't a kernel-doc comment. Refer to Documentation/doc-guide/kernel-doc.rst
    * in some cases the GPY211 will link up but not RX packets

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
