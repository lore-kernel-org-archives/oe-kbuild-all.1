Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420594;
	b=zFfjCYMIpp0W+udEbeOwe9yWCmcl/Btw+yAzChoXz/+TKSwO91p3oWsnlIVpwVLrH3vd
	 xLLz5fr5pPsMy9o/be80yWeE9T4XMc3J4sNNcs/zS6o8oH13dg5r/WGJFjaC9BqrGP/QZ
	 l4wrVSiOJmiCdWtt8kzSAbcC408F5wx46Ldl5850rM+mieBnllYiu2f2ie06YHOHHFUFS
	 AOuCljgip1OoMO60M90RhoJqI78ApaHs7LlCT1gU/sn/YjAMcJ3m0+UR4vpHq9uxhv6AR
	 tv4ZgLjeU8/P5QuNW5u8eed93y+Hva3P8b4gHxr9RFHdXHkit4slYsfinLTDfXDXU6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420594;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wMtDBDdMCfa1h+htniNNUrEVTGFlUIvwDP07f2Rgttk=;
	b=XVvfhVIoyY0yFaX03sp+VkD9INRh0MpYcRhOfWZTiEAkxzNJqKTzDsgfUW56Y7qy32RU
	 kjGkZS29CfZaPwOJ7pyKxi/KN0dnMC5gz/v9wTsNuX2JRyJgGVEqu5ECPGcrep5qksCQK
	 hrJrtBqAK5W+ZFztsDpcogYGjDIwcZMSic1G3V5NC9BcvnMWsBeRTG1UwLcd+xkAMnG9E
	 rA/dO0S5GoWro5ANJiEuPKUjf4qNXnMdMOqdMDhPiVZeR+nnMZEqkqR4JfS36k6OI6Sq5
	 atO6wvcTjsVPFb3duJ2lOlZEFIJ38hbV+8XDd6YSMLWrx2PFCuKT6Nd2na6QwE9eaEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P68QBpTP;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE82C606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 11:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE82C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P68QBpTP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797420594; x=1828956594;
  h=date:from:to:cc:subject:message-id;
  bh=pkrw6GtRudn+Wq4KnJ+IH22SBQ/BtHus9u24IJjGDVc=;
  b=P68QBpTP+ph1DDavblfV7CpIq3vsktEDJoqRhZDzMdF5YATSMpuAE1pm
   5ANexDX0RI6KKWdxLVkcz93Uds3/KuoSmMHNlxondZN3emWxvI52TYb46
   fBvvhO12dbZvp83RptcVmFDE4DMcWOEyd7b7VKKjSLaxF7C8aBDyeCOqJ
   VCuwtSuFkVp/SCjZEWwQKAJTzoQbI1LAgkICBSv+0IqkjUiKgfU9QJ/Rf
   rTVUHDgwfdL0M6on5+eHyjwhURTb2vJXn/PtBeYp2C+YJ/MimMdZF38ow
   M3cT9suB81MAZ3PeeE6Py0JiRfAkYDnfSfLGNf6M/MPdaK6KvBJGZ5OiG
   A==;
X-CSE-ConnectionGUID: /1xnyMzeSHaIESWKeOE+bQ==
X-CSE-MsgGUID: 8I9UBhjlSu+wkEOEbtEAhA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="153246"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="153246"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 03:29:53 -0800
X-CSE-ConnectionGUID: e1DvYbIXQEKfvVhsxl3kpg==
X-CSE-MsgGUID: 3yS2MB5cSCuQcqDJXW78nw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17479393"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 16 Dec 2026 03:29:52 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdnCf-000000003jF-1oz9;
	Wed, 16 Dec 2026 11:29:49 +0000
Date: Wed, 16 Dec 2026 12:29:23 +0100
From: kernel test robot <lkp@intel.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [morimoto:sound-cleanup-2026-12-16-2 159/288]
 sound/soc/codecs/aw88261.c:912:35: error: implicit declaration of function
 'snd_soc_component_get_drvdata'; did you mean 'snd_soc_component_set_jack'?
Message-ID: <20261216122159.PhD50qOY-lkp@intel.com>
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
commit: fd8758021224ed13fbee34016f293e218b1162b8 [159/288] ASoC: soc-component: remove snd_soc_component_{set/get}_drvdata()
config: i386-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216122159.PhD50qOY-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216122159.PhD50qOY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216122159.PhD50qOY-lkp@intel.com/

All errors (new ones prefixed by >>):

   sound/soc/codecs/aw88261.c: In function 'aw88261_startup':
>> sound/soc/codecs/aw88261.c:912:35: error: implicit declaration of function 'snd_soc_component_get_drvdata'; did you mean 'snd_soc_component_set_jack'? [-Wimplicit-function-declaration]
     912 |         struct aw88261 *aw88261 = snd_soc_component_get_drvdata(dai->component);
         |                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                                   snd_soc_component_set_jack
   sound/soc/codecs/aw88261.c:912:68: error: invalid use of undefined type 'struct snd_soc_dai'
     912 |         struct aw88261 *aw88261 = snd_soc_component_get_drvdata(dai->component);
         |                                                                    ^~
   sound/soc/codecs/aw88261.c: In function 'aw88261_mute_stream':
   sound/soc/codecs/aw88261.c:922:68: error: invalid use of undefined type 'struct snd_soc_dai'
     922 |         struct aw88261 *aw88261 = snd_soc_component_get_drvdata(dai->component);
         |                                                                    ^~


vim +912 sound/soc/codecs/aw88261.c

028a2ae256916e Weidong Wang         2023-08-04  908  
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  909  static int aw88261_startup(struct snd_pcm_substream *substream,
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  910  			   struct snd_soc_dai *dai)
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  911  {
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17 @912  	struct aw88261 *aw88261 = snd_soc_component_get_drvdata(dai->component);
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  913  
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  914  	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  915  		aw88261->nonatomic = substream->pcm->nonatomic;
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  916  
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  917  	return 0;
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  918  }
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  919  

:::::: The code at line 912 was first introduced by commit
:::::: 8b9cb258abf67a96d126564eb063e8842b7c5113 ASoC: codecs: aw88261: complete the start at trigger time

:::::: TO: Vladyslav Tymoshchuk <tvlad744@gmail.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
