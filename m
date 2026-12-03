Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299624;
	b=wLPVUxZW+nPfdAUja5FiQgBsMDslvPWGPN9QeGC9nGkekwC7NYUSM9ZcZ7hABzy1Rei9
	 xlAjhmQrwSQoWQDPaaFxMdor7LF2xrbMDQUZzZnEDgrVB3q8NK+HTGMwiQp1q1KVkL6HM
	 RW9AZ8prb9A7/DFY7qgMbOPDk7M77quYCgDbNTp7uYyN7i6NYRqfCtko0LbHgoGHqKBaN
	 M/Rgbs3VUODC19rkUFz6s1kbgXJeB/1mzUUIQLxsfkPtVy4JX4azfg5xmQZ0ewfErfA3p
	 9nWEzKEVl15u8psonsg5xDYQ2eZ2O82jfsz8rpFFvGUyUvltByx/SQ4QQc67K7u4gAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299624;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qkaH2czVx3ciIaKTIDz6a9H1ToZtlSwCrWsr2bAx8jI=;
	b=zIuMtwEyY4yHvm+RABvTDXLWVb0ZcRXthB/C8E5AoaA05WQIsL0v5g/MiTesL1OxO4hB
	 p4FDd5ncdTZVwHFbhfl0OxAt0pOk9i58B8ykHWSC44oNB4gJmd5znXIlk0J/U/ctDgx3l
	 OA6vChd8XSAVuVeQwpziUPNKM0v2mYwHBkq7CEDqWhNs4ZPdSBsHp2Rp6I00tqnu2qSbI
	 FavJktl6/m6gWe1yhHc5VNZGEl6AuXn1K/GXUs+kaTgH+y6UmLhGAaIUb59kbCCWEdM/s
	 GEjVMEh8YxDzG1NV35lG7F/7+LWpPevZ4ajRCdXt+gqC7h2KxJ9ELBrwWw81TTEPQ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mHkTmUWg;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 032E0606A69A
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 12:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 032E0606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mHkTmUWg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796299624; x=1827835624;
  h=date:from:to:cc:subject:message-id;
  bh=48Pw2VXD5pnJHwKTMW1SrWDbO+peVcsnTzZq3CHVIZU=;
  b=mHkTmUWguZAwrqeueb5HJj8u8TWcerAREy7NIqcRYV1O+qLThGvz15LI
   SRgMpLwaNx9xME2qQj5H4cOmfVfzKvvHfUbsJBe+OIskI2jwJXMIp17EK
   YLuSMU2XKbPsNNg7GB+qtYWWOCpItaj7WYfKicAO7r2+4lbe5k6403t/P
   2a9NmPoRj8dRUzDu5R77f1NyZS/MynZqG3vQzuBG7pmha76MIYMV4a8K0
   jt62WY+Ye77Aoc4QT2JYXL2gPalDW6+/MYMeSpdz3awzl4bxVwrbFApjO
   yGIEgnhO1nF0N0T6EBI6oXilaesVwn+ggqBviBhBfuuSgx/ByLSkKSPW3
   Q==;
X-CSE-ConnectionGUID: eKTI56DXRuCA0m3uO5GKqg==
X-CSE-MsgGUID: QsA5GgWqRbCFnFRRXNv4gg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5989"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5989"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:07:03 -0800
X-CSE-ConnectionGUID: hRFOsYJvQCWBxVchBOIQJA==
X-CSE-MsgGUID: gTvCd9aJTkqsvHc8zr00bQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14303495"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 03 Dec 2026 04:07:01 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ5aV-000000003j4-0opJ;
	Thu, 03 Dec 2026 12:06:59 +0000
Date: Thu, 03 Dec 2026 13:06:57 +0100
From: kernel test robot <lkp@intel.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Mark Brown <broonie@kernel.org>
Subject: drivers/regulator/mt6316-regulator.c:329:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203130446.zIt70YtP-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: a87a7b3530728fb7477a74c27fc27e060bf5684f regulator: Add support for MediaTek MT6316 SPMI PMIC Regulators
date:   1 year, 1 month ago
config: m68k-randconfig-r2302-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203130446.zIt70YtP-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203130446.zIt70YtP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: a87a7b353072 ("regulator: Add support for MediaTek MT6316 SPMI PMIC Regulators")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203130446.zIt70YtP-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/regulator/mt6316-regulator.c:329:9: sparse: sparse: Initializer entry defined twice
   drivers/regulator/mt6316-regulator.c:330:9: sparse:   also defined here

vim +329 drivers/regulator/mt6316-regulator.c

   325	
   326	static const struct of_device_id mt6316_regulator_match[] = {
   327		{ .compatible = "mediatek,mt6316b-regulator", .data = (void *)MT6316_TYPE_2PHASE },
   328		{ .compatible = "mediatek,mt6316c-regulator", .data = (void *)MT6316_TYPE_3PHASE },
 > 329		{ .compatible = "mediatek,mt6316d-regulator", .data = (void *)MT6316_TYPE_4PHASE },
   330		{ /* sentinel */ }
   331	};
   332	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
