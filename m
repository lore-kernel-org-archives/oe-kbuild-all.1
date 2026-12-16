Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431100;
	b=mYpS5A5cJsK3bwdkTQK1VmPsTU1VMyAZE707j3Zy51N2/4dq/TNV5ggGrlyejGrSE1s7
	 PGw2f6HSsuSXXhjwsm+8anqpsI1SL3rOK9QumiiX0UcfkXETYKACemgH74jzU2BmZUMdX
	 1awI1BR9KbGYuEUX8MVNh2GqXxmzDNtefVUqy2a8wGQEgWtc3vBK/dXIiZLRXzACjj6k7
	 ZKTGBaHaF1BB7tKFcAeAIxM6Ih0AFQzLmv6Fqecqfr8jSCklDI+U8SLyOSZGKIbrIELbo
	 knpJsNv55PJLvhumxaPB/+FtAX3WaU5f1+PgOFpd3AifuwVP2wGZvi3yztjsMz+9nCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431100;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=YqCegcELdAdIbiUg0ENcDR6ASqmYS/gXRrGyRL673mg=;
	b=H6Uo/gYFnEHJppX1yjF9w6iX/PEOJIF88dP8yL5jQ6oAFdZp7vUiU4UtxMM73YUe5PnD
	 Pr5FDjn4FVjwDEyBV2SYb21CaU7DclQ7ipm5wyYdDcLSY88qRvYVi/q4SIouB+ZdxZjyw
	 PaG/s6knof7i1eg11TeKy4gkCJxOjqatTqz6zyeweQtbwezHIddaQS/RGzxTTLV0EiDb1
	 XSu5EsxsxRGGK1xYPuss7zTE7mgR4Z8dU5bTubd9lowCRGNELivOhiqYVUQQeVE2blp5w
	 0bCvT1yGpW4XR6xcoHtdJI+P1XbdU9DoohrWJpgIPg9DbQTxAY852CnxvIskqR7a+5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="nSQ7Qbz/";
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA743606A321
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 14:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA743606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nSQ7Qbz/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797431100; x=1828967100;
  h=date:from:to:cc:subject:message-id;
  bh=02bjYBKSw7RC4kFpZAPRIeIcBT3ydVIKj7mRyVJgXVk=;
  b=nSQ7Qbz/UdKHn/0n1RknyFkASFlwWgoDBhVKLLdAmCbFpIzYXm4gnePK
   +GJZrVOx8rPSofLY+KYzpi3ttKymtze9oYtxWLQyliDLzPhi2hsdOr1dQ
   y4Fp7ZroZSXLH+jqkhvIb4XzBUQQvqXcRTZ/BmalFPs3dWzXaJGyckic5
   lmnWPNbaHRgnpa4XWvAMlqZpB6E/oh6mZ0EFZcYSqyzWNOGKwhvD6sYhg
   KK09K/Qijc9LUFZrM5MnmVmAXuxtWDD6fPkPT+Q3cebX1iSbsJHVJqSEk
   IqXbzbN/CWrPPuXSMdqYACTeC7ejwphwCwhqP8jLpMMN26eFBkeL0AHdC
   A==;
X-CSE-ConnectionGUID: 5rErGgivTi2YD98x0H84/A==
X-CSE-MsgGUID: VWMGFDH/RmKFkd5r8x1LCw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="154502"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="154502"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:24:58 -0800
X-CSE-ConnectionGUID: wu7Bnh8XQnmZe56NgfCMag==
X-CSE-MsgGUID: W7aNu7VCQaSMsfAW0wLnrA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17306403"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 16 Dec 2026 06:24:57 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdpw7-000000003m1-2Ca6;
	Wed, 16 Dec 2026 14:24:55 +0000
Date: Wed, 16 Dec 2026 15:24:07 +0100
From: kernel test robot <lkp@intel.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [morimoto:sound-cleanup-2026-12-16-2 177/288]
 sound/soc/sdw_utils/soc_sdw_ti_amp.c:35:29: error: invalid use of undefined
 type 'struct snd_soc_card'
Message-ID: <20261216151950.BE6UGihQ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/morimoto/linux sound-cleanup-2026-12-16-2
head:   c97cbcd0278895db76de46684cfd2dffd15ec506
commit: f250a538c3aa9894d17b54ffab61f22c2b79f08c [177/288] ASoC: move struct snd_soc_card/snd_soc_card_driver to soc-card.[hc]
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261216/20261216151950.BE6UGihQ-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216151950.BE6UGihQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216151950.BE6UGihQ-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/device.h:15,
                    from sound/soc/sdw_utils/soc_sdw_ti_amp.c:8:
   sound/soc/sdw_utils/soc_sdw_ti_amp.c: In function 'ti_spk_limit_volume':
>> sound/soc/sdw_utils/soc_sdw_ti_amp.c:35:29: error: invalid use of undefined type 'struct snd_soc_card'
      35 |                 dev_err(card->dev, "%s update failed %d\n",
         |                             ^~
   include/linux/dev_printk.h:110:25: note: in definition of macro 'dev_printk_index_wrap'
     110 |                 _p_func(dev, fmt, ##__VA_ARGS__);                       \
         |                         ^~~
   sound/soc/sdw_utils/soc_sdw_ti_amp.c:35:17: note: in expansion of macro 'dev_err'
      35 |                 dev_err(card->dev, "%s update failed %d\n",
         |                 ^~~~~~~
   sound/soc/sdw_utils/soc_sdw_ti_amp.c:24:24: warning: unused variable 'dev' [-Wunused-variable]
      24 |         struct device *dev = snd_soc_card_to_dev(card);
         |                        ^~~


vim +35 sound/soc/sdw_utils/soc_sdw_ti_amp.c

96384a34dd15b0 Niranjan H Y      2025-09-12  20  
f8c76399a515b9 Niranjan H Y      2026-12-10  21  static int ti_spk_limit_volume(struct snd_soc_card *card,
f8c76399a515b9 Niranjan H Y      2026-12-10  22  			       const char *name_prefix, int max_volume)
96384a34dd15b0 Niranjan H Y      2025-09-12  23  {
5be715ca417ad7 Kuninori Morimoto 2026-12-16  24  	struct device *dev = snd_soc_card_to_dev(card);
96384a34dd15b0 Niranjan H Y      2025-09-12  25  	char *volume_ctl_name;
96384a34dd15b0 Niranjan H Y      2025-09-12  26  	int ret;
96384a34dd15b0 Niranjan H Y      2025-09-12  27  
96384a34dd15b0 Niranjan H Y      2025-09-12  28  	volume_ctl_name = kasprintf(GFP_KERNEL, "%s Speaker Volume",
96384a34dd15b0 Niranjan H Y      2025-09-12  29  				    name_prefix);
96384a34dd15b0 Niranjan H Y      2025-09-12  30  	if (!volume_ctl_name)
96384a34dd15b0 Niranjan H Y      2025-09-12  31  		return -ENOMEM;
96384a34dd15b0 Niranjan H Y      2025-09-12  32  
f8c76399a515b9 Niranjan H Y      2026-12-10  33  	ret = snd_soc_limit_volume(card, volume_ctl_name, max_volume);
96384a34dd15b0 Niranjan H Y      2025-09-12  34  	if (ret)
f8c76399a515b9 Niranjan H Y      2026-12-10 @35  		dev_err(card->dev, "%s update failed %d\n",
96384a34dd15b0 Niranjan H Y      2025-09-12  36  			volume_ctl_name, ret);
96384a34dd15b0 Niranjan H Y      2025-09-12  37  
96384a34dd15b0 Niranjan H Y      2025-09-12  38  	kfree(volume_ctl_name);
96384a34dd15b0 Niranjan H Y      2025-09-12  39  	return 0;
96384a34dd15b0 Niranjan H Y      2025-09-12  40  }
f8c76399a515b9 Niranjan H Y      2026-12-10  41  

:::::: The code at line 35 was first introduced by commit
:::::: f8c76399a515b93d2d718525e86a4e57482ca510 ASoC: sdw_utils: limit tac5xx2 speaker volume to 0 dBFS

:::::: TO: Niranjan H Y <niranjan.hy@ti.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
