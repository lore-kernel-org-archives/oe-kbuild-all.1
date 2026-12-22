Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903721;
	b=ygsr1/Xape2tg2UruFaV3HEts1BMM/KMY8gmEi4vmq5QH3XPQFbVok5v9iBdfcs8RAfg
	 uhVuWIbDrau62mfZ49lAqvQWB0zCPWt+RNBjOeWGHyWfa4ITsjeyOnfL+dCmb9ltoKfu6
	 5+i22H99MFOWs4opLVSoX3dSS4OPx4eH+yO6sJpaNAgaGOw7cpPw+np7SaLEKajk3RhDI
	 JbjAhIiFFGx3c2OE56+zIKl8WYRaV1l1q77/UYcIIOTUBUJI+d2TtpfSKDWahxXlSryZU
	 UjcmmJJSN1/uvgBL0Zibmm2QUVYw9uyE82EHzI8wcneyuxAlCKwtNggLcs4bClIF3GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903721;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TalQ84uFjUNji1ZZHIMHL1CJCpXZQZj4fHyB7EhECa8=;
	b=OBIZiIwzL51Z2BXGuo58ujwAIori3s7dqfRJTIxe7UeNW98OIkjJXY09IUZ4U3j//gKa
	 bHWlHKlM4KRsJz/dXSgb66B85nna9TBxUWdO4jlcpM3lE7903BHfSCzbdcl0qwwn0+Mf5
	 FtvxdiIcGoFz71AjpkFAsaIC9aRmQ4RGemXxXP51Y+fxF8lDBX5YUV0QW4wwSaMCgZDzy
	 kaX2m6NcvaEsgcqbjnWBCPoiR10Zv+NEtL4zb6CRxnOrgroU1XQJFSU5/r4n1aE63OcPD
	 cTA7ojuQSeR1kzkzILL4Gd75OYobdL2Zp+r4LWoLVRWLrElqs4UrRn9x/gHMXGqmFdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GV0yH662;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1591E606A31A
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 01:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1591E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GV0yH662
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797903720; x=1829439720;
  h=date:from:to:cc:subject:message-id;
  bh=dlwk0W4xOUtuWL10XKXIgbSrHIKXSGQSITBM5W4xHoY=;
  b=GV0yH662WRNc9jVIYafD4zeUZpCSfra5Q602XpXCRm7XnafjHScrAsaF
   RasIz1UUyY7w0U8TGLwmzBPC4+TJec5SHTSKMFeAHBBrQPcWY0MTmz8e4
   LnLi5RTlMrc7+bRN5Ni4I5VZhJ4HDoYMIUxtbSGjZ/zRPqweIGh7Psjdc
   YXF2wPmtWZHgXx35S7H8gXaVFnQTHZmM4zuztuketGNxadyRnkuFdZHwJ
   H939GnV/7jm/dzjJ1fb34nT5HJcUn43UuhVYlM9TsW0HF5nxgAeZToFyT
   2gSzQCnXgXPZKOe3BjcySpw7KSarveofpFZk5MWl0n+QRBV6+HpdzPvYl
   Q==;
X-CSE-ConnectionGUID: SDr0n5AqR2aeZqQqm6HQiw==
X-CSE-MsgGUID: xjPEMSVjTEyX3d44wOfSmA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="1760084"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="1760084"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 17:41:59 -0800
X-CSE-ConnectionGUID: RxE0Ja3GQQeT4agdFn/bXg==
X-CSE-MsgGUID: sqoNc+EgTWWCqUE+FesZ3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20861595"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 21 Dec 2026 17:41:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfot1-000000000bv-32Cz;
	Tue, 22 Dec 2026 01:41:55 +0000
Date: Tue, 22 Dec 2026 02:41:22 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-main 50/198]
 drivers/net/ethernet/mediatek/mtk_eth_soc.c:5535:13: warning: variable
 'flags' set but not used
Message-ID: <20261222023618.0ExIulrR-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/frank-w/BPI-R2-4.14 7.4-main
head:   7cd38be6ab23e7f2f816164cc05153570e6a8f33
commit: 96f5b87a9cf3c8c14d8374e0f740cefe36db4312 [50/198] net: pcs: mtk-lynxi: add phya tx rx clock path
config: loongarch-randconfig-2200-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222023618.0ExIulrR-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222023618.0ExIulrR-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222023618.0ExIulrR-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/net/ethernet/mediatek/mtk_eth_soc.c: In function 'mtk_sgmii_init':
>> drivers/net/ethernet/mediatek/mtk_eth_soc.c:5535:13: warning: variable 'flags' set but not used [-Wunused-but-set-variable=]
    5535 |         u32 flags = 0;
         |             ^~~~~


vim +/flags +5535 drivers/net/ethernet/mediatek/mtk_eth_soc.c

  5530	
  5531	static int mtk_sgmii_init(struct mtk_eth *eth)
  5532	{
  5533		struct device_node *np;
  5534		struct regmap *regmap;
> 5535		u32 flags = 0;
  5536		int i;
  5537	
  5538		for (i = 0; i < MTK_MAX_DEVS; i++) {
  5539			np = of_parse_phandle(eth->dev->of_node, "mediatek,sgmiisys", i);
  5540			if (!np)
  5541				break;
  5542	
  5543			regmap = syscon_node_to_regmap(np);
  5544			if (IS_ERR(regmap)) {
  5545				of_node_put(np);
  5546	
  5547			if (of_property_read_bool(np->parent, "mediatek,phya_trx_ck"))
  5548				flags |= MTK_SGMII_FLAG_PHYA_TRX_CK;
  5549	
  5550			of_node_put(np);
  5551	
  5552			if (IS_ERR(regmap))
  5553				return PTR_ERR(regmap);
  5554			}
  5555	
  5556			eth->sgmii_pcs[i] = mtk_pcs_lynxi_create(eth->dev,
  5557								 of_fwnode_handle(np),
  5558								 regmap,
  5559								 eth->soc->ana_rgc3);
  5560			of_node_put(np);
  5561		}
  5562	
  5563		return 0;
  5564	}
  5565	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
