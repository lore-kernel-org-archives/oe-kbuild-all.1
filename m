Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828719;
	b=Z7A1SQ/Fif6S37xxw6HmDstdkEneVfNnPsGVlbyfF+8jX6aj3gIcskdBI/d+tAbOXfzM
	 0h8lXCleElbX/C10TZcjPHkhaVwQUkk6/RYyG7GI4qQlg3DPEjrLVzTBCAUxXN0OONivf
	 wIy56TSy7PqL7vbniPE6c8bMFB1xO5RErpgz2vUL6JdZOebH1/siFwKm2EZV/H5GVQCr5
	 wJUnOLw3SFr0EBlfi7d+9Wr6HyXwkqB5/dAJhXMRVRJpL59GlrS/7tngb2rMR4ayisa0G
	 6mSmmb9fKv1D1fkLWA0PL494vtArKL5G18Qv1hNqODRRsU2exBs+dK6bZqzXEDBEKJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828719;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=UYuGX9e0IN+ioH2GvZ5RrP/0tBI8ApNlvq2cNhCW/OA=;
	b=BuCD0fnpH6P3iii1PSkkG7F/v0KmpL1uDcgpsxlFfGLhUIVqen+cfqWiT4c4hli99W8N
	 fCNJqsWSClNKUmxgglwrzRT6vgydsTRyPFCsLeEzFiQXr92nrIFwUYNRkGiuYXi7zDewC
	 sQhjNWglZw7uvq9ImlLN/uhixh4Z9UdrlP3hLOOdz9MSAs4dOOmZpbFl9LKIBrDriYUsk
	 A3hDzbTPhH2h/MAth8SPyfST5ViUrEHgRHNSJ81Mf+rEuXCBrS4HuFkkGy8Ts9lU7Hrvw
	 ejlGN9Ytr5RY8N7sxN5QzbViiUok+WJbfJcnnZlDQSsTTnukXUinxl7mCGKmfzjD94w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BRtPcB1b;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF458606A332
	for <oe-kbuild-all@lists.linux.dev>; Mon, 21 Dec 2026 04:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF458606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BRtPcB1b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797828718; x=1829364718;
  h=date:from:to:cc:subject:message-id;
  bh=UYuGX9e0IN+ioH2GvZ5RrP/0tBI8ApNlvq2cNhCW/OA=;
  b=BRtPcB1bh+WNeHwHl64/EuqCDMkfevMRPlTTbdofk/2JWL0RO4qhorIu
   NjHDyhnTgidNJNoBmcleuc7M6fdHi7UaWGdVNharxZUtUB4xDPblNZ0DF
   8iIZrKiVl9V015B9BlXMwqJE58nUkG8ozgBqqb5Qo11UbAnwljt4FfLdW
   BYM5P0XVNanEf4kITOMnuakGmVoHL9mlDwgnVNATRiyrVJGw106Ks39WO
   jUoJ3T7UMufHJfvrEyWBl5Z1XGDkiIF34zx5C6YrxuNhtlhgf8rp70ZGb
   0aYGyyJtAK/wQIP4YZlci0kaht+vGSxSN3nZggHb9xtLXrQLDuWCuKBq+
   Q==;
X-CSE-ConnectionGUID: m2UA5WG0TMu3MKx4psjY/g==
X-CSE-MsgGUID: Fq+x3ARYSl+TyNNg77Vt3g==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6969265"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6969265"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 20:51:58 -0800
X-CSE-ConnectionGUID: 5v1WtOYrQladlM/HNOnCKA==
X-CSE-MsgGUID: PLBmCqj8QXS/pBpKcErqhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18643482"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 20 Dec 2026 20:51:56 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfVNK-000000000K1-0aez;
	Mon, 21 Dec 2026 04:51:54 +0000
Date: Mon, 21 Dec 2026 05:51:35 +0100
From: kernel test robot <lkp@intel.com>
To: Venkata Prasad Potturu <venkataprasad.potturu@amd.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Alex Deucher <alexander.deucher@amd.com>
Subject: [agd5f:asdn-7.2 730/1311]
 sound/soc/amd/acp/acp-mach-common.c:907:34: warning: unused variable
 'drvdata'
Message-ID: <20261221054139.1eXYj4zi-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://gitlab.freedesktop.org/agd5f/linux.git asdn-7.2
head:   daebab22691416366c30db2ad13ef2d18adf912b
commit: 95623b8d0196baac6dae92fc33ddb23e7a61ae18 [730/1311] ASoC: amd: acp: Remove amp_codec_id condition check in acp_card_max98388_init
config: i386-randconfig-2300-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221054139.1eXYj4zi-lkp@intel.com/config)
compiler: gcc-12 (Debian 12.4.0-5) 12.4.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221054139.1eXYj4zi-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221054139.1eXYj4zi-lkp@intel.com/

All warnings (new ones prefixed by >>):

   sound/soc/amd/acp/acp-mach-common.c: In function 'acp_card_max98388_init':
>> sound/soc/amd/acp/acp-mach-common.c:907:34: warning: unused variable 'drvdata' [-Wunused-variable]
     907 |         struct acp_card_drvdata *drvdata = card->drvdata;
         |                                  ^~~~~~~


vim +/drvdata +907 sound/soc/amd/acp/acp-mach-common.c

ac91c8c89782d7d Venkata Prasad Potturu 2023-07-07  902  
ac91c8c89782d7d Venkata Prasad Potturu 2023-07-07  903  static int acp_card_max98388_init(struct snd_soc_pcm_runtime *rtd)
ac91c8c89782d7d Venkata Prasad Potturu 2023-07-07  904  {
ac91c8c89782d7d Venkata Prasad Potturu 2023-07-07  905  	struct snd_soc_card *card = rtd->card;
6b1b50ed3c9409a Kuninori Morimoto      2025-11-11  906  	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
ac91c8c89782d7d Venkata Prasad Potturu 2023-07-07 @907  	struct acp_card_drvdata *drvdata = card->drvdata;
ac91c8c89782d7d Venkata Prasad Potturu 2023-07-07  908  	int ret;
ac91c8c89782d7d Venkata Prasad Potturu 2023-07-07  909  
6b1b50ed3c9409a Kuninori Morimoto      2025-11-11  910  	ret = snd_soc_dapm_new_controls(dapm, max98388_widgets,
ac91c8c89782d7d Venkata Prasad Potturu 2023-07-07  911  					ARRAY_SIZE(max98388_widgets));
ac91c8c89782d7d Venkata Prasad Potturu 2023-07-07  912  
ac91c8c89782d7d Venkata Prasad Potturu 2023-07-07  913  	if (ret) {
ac91c8c89782d7d Venkata Prasad Potturu 2023-07-07  914  		dev_err(rtd->dev, "unable to add widget dapm controls, ret %d\n", ret);
ac91c8c89782d7d Venkata Prasad Potturu 2023-07-07  915  		/* Don't need to add routes if widget addition failed */
ac91c8c89782d7d Venkata Prasad Potturu 2023-07-07  916  		return ret;
ac91c8c89782d7d Venkata Prasad Potturu 2023-07-07  917  	}
919a4a941863c53 Alper Nebi Yasak       2023-08-18  918  
919a4a941863c53 Alper Nebi Yasak       2023-08-18  919  	ret = snd_soc_add_card_controls(card, max98388_controls,
919a4a941863c53 Alper Nebi Yasak       2023-08-18  920  					ARRAY_SIZE(max98388_controls));
919a4a941863c53 Alper Nebi Yasak       2023-08-18  921  	if (ret) {
919a4a941863c53 Alper Nebi Yasak       2023-08-18  922  		dev_err(rtd->dev, "unable to add card controls, ret %d\n", ret);
919a4a941863c53 Alper Nebi Yasak       2023-08-18  923  		return ret;
919a4a941863c53 Alper Nebi Yasak       2023-08-18  924  	}
919a4a941863c53 Alper Nebi Yasak       2023-08-18  925  
6b1b50ed3c9409a Kuninori Morimoto      2025-11-11  926  	return snd_soc_dapm_add_routes(dapm, max98388_map,
ac91c8c89782d7d Venkata Prasad Potturu 2023-07-07  927  				       ARRAY_SIZE(max98388_map));
ac91c8c89782d7d Venkata Prasad Potturu 2023-07-07  928  }
ac91c8c89782d7d Venkata Prasad Potturu 2023-07-07  929  

:::::: The code at line 907 was first introduced by commit
:::::: ac91c8c89782d7d0781120a74c9bd939e3ce2831 ASoC: amd: acp: Add machine driver support for max98388 codec

:::::: TO: Venkata Prasad Potturu <venkataprasad.potturu@amd.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
