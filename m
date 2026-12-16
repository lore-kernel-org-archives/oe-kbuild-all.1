Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423656;
	b=UTVgUnuxQ30VlvNwl6qshXocUl5NEvXWy9fGzVHaby9+JJ9r3vBr6nhbSngLEZE6AszX
	 6BfuMxiMdExjs5dbqwAAEg73b26zZUARfeoYl5Oe/zxvD4lJQ2z1cUNJbQ2oK0ZwRaUkA
	 1r83wnnAyed4QSY2sQP/neBREQtJzhhY1ChZtcTvrgxmcZVgksoIxBe9DM8EfgtSiwUwH
	 J4+0Xs9cb3z8+DKQtogSgHEnaX1rkJBc4dbG6LoMonXt+IXiWf3VfboLVACWKt6akglC2
	 Q+OYYdDArnv0Zv2n77KrsZgV0mEX8/ymukoINrDVZpN6MlenBICPVJ2KQcE532GYmcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423656;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=e1RFCvnKt5IOhXJUZXkgLIIzkriU9NABKNMHEHXrrtI=;
	b=ZsZUxrGdoDuaaocwWOL56a6hXBkBuLvYmn+7vWpkUby5w4tU6lGqhyyKlIvQ45zzfGJi
	 NGdKXSQcbzNwtps82g7vqLv7JW+ub+olz7+O7LJXhIwEXVHh3dV+isTrSnLXZ+EYSerGQ
	 7FwR/QaO34N8QA+IL6abwtRzx2RNXgZ34QPuW1g4R63Z4n8Tbb5e7usmQG0u+8NmYzGze
	 m6WicJM+cuMgKbJXEMMUeQ4pPFeB1El7lMa2cHPSLEA4O+MeiKxNHib4T8uBpRCdzBgJG
	 RvusArB2K8eoCtjJw7cPwy0euPSz4etPA3i2+9z03DHobxN7RbY7CdSENxo7ciqt7WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZTMWuXkm;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6401606A320
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 12:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6401606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZTMWuXkm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797423656; x=1828959656;
  h=date:from:to:cc:subject:message-id;
  bh=e1RFCvnKt5IOhXJUZXkgLIIzkriU9NABKNMHEHXrrtI=;
  b=ZTMWuXkmlW6SIkX5pdEO/6B4OIVHPZe1KYjppnZWSEsmz/8STXL8SDFb
   bkSmJMr9wIsDQGLo7pjFhtqy7KYs/Q7me4EviL7f8RkrWhhg7T7+wRfCl
   EB2iDgQ01/qZBMCCm8FRtyt5CWl+x8Fqj7jaEtsv60RJNegUgFLq2PeZa
   I3u33QWSLeUx3WbET3ij9iTjfiwhkfljDjmwC852VI+PrUMrTvRSOYneA
   ZnvFDHkPsHFTFzlrybDUfiYm4HJiDbu0tsGbmgvsekt+zYKTXbrt6eG0C
   XBHfEBM1/1lMIzHy3BVv01cIbluLvXYAPUtb5vV+vNl4jOAU+FpERKSxU
   A==;
X-CSE-ConnectionGUID: PHQcy/FURsy//3JgMEwsPA==
X-CSE-MsgGUID: BRp0PNrFRSCgzct3tkFANg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6518800"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6518800"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:20:56 -0800
X-CSE-ConnectionGUID: MrR8i+q6TD2AnN5rXnDx0A==
X-CSE-MsgGUID: 7ZypcD0kSouGaqQH7If6Cw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18950541"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 16 Dec 2026 04:20:54 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdo03-000000003jp-3UNQ;
	Wed, 16 Dec 2026 12:20:51 +0000
Date: Wed, 16 Dec 2026 13:20:51 +0100
From: kernel test robot <lkp@intel.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [morimoto:sound-cleanup-2026-12-16-2 163/288]
 sound/soc/intel/boards/bytcr_rt5651.c:718:43: error: implicit declaration of
 function 'snd_soc_card_get_drvdata'; did you mean 'snd_soc_card_set_priv'?
Message-ID: <20261216131652.TNap4khH-lkp@intel.com>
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
commit: 58e2da53b51bf4ab15f1b34a795f9c8bce96f169 [163/288] ASoC: soc-card.h: remove compatible definition
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261216/20261216131652.TNap4khH-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216131652.TNap4khH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216131652.TNap4khH-lkp@intel.com/

All errors (new ones prefixed by >>):

   sound/soc/intel/boards/bytcr_rt5651.c: In function 'byt_rt5651_exit':
   sound/soc/intel/boards/bytcr_rt5651.c:717:75: error: invalid use of undefined type 'struct snd_soc_dai'
     717 |         struct snd_soc_component *codec = snd_soc_rtd_to_codec(runtime, 0)->component;
         |                                                                           ^~
>> sound/soc/intel/boards/bytcr_rt5651.c:718:43: error: implicit declaration of function 'snd_soc_card_get_drvdata'; did you mean 'snd_soc_card_set_priv'? [-Wimplicit-function-declaration]
     718 |         struct byt_rt5651_private *priv = snd_soc_card_get_drvdata(runtime->card);
         |                                           ^~~~~~~~~~~~~~~~~~~~~~~~
         |                                           snd_soc_card_set_priv
>> sound/soc/intel/boards/bytcr_rt5651.c:718:43: error: initialization of 'struct byt_rt5651_private *' from 'int' makes pointer from integer without a cast [-Wint-conversion]


vim +718 sound/soc/intel/boards/bytcr_rt5651.c

aed859a2c7ac8c Hans de Goede 2018-03-04  714  
0d62b30c4be8f3 Suyuan Wang   2026-12-09  715  static void byt_rt5651_exit(struct snd_soc_pcm_runtime *runtime)
0d62b30c4be8f3 Suyuan Wang   2026-12-09  716  {
0d62b30c4be8f3 Suyuan Wang   2026-12-09  717  	struct snd_soc_component *codec = snd_soc_rtd_to_codec(runtime, 0)->component;
0d62b30c4be8f3 Suyuan Wang   2026-12-09 @718  	struct byt_rt5651_private *priv = snd_soc_card_get_drvdata(runtime->card);
0d62b30c4be8f3 Suyuan Wang   2026-12-09  719  
0d62b30c4be8f3 Suyuan Wang   2026-12-09  720  	if (BYT_RT5651_JDSRC(byt_rt5651_quirk) || priv->hp_detect)
0d62b30c4be8f3 Suyuan Wang   2026-12-09  721  		snd_soc_component_set_jack(codec, NULL, NULL);
0d62b30c4be8f3 Suyuan Wang   2026-12-09  722  }
0d62b30c4be8f3 Suyuan Wang   2026-12-09  723  

:::::: The code at line 718 was first introduced by commit
:::::: 0d62b30c4be8f3c61ab23980be2d8c07dde20458 ASoC: Intel: bytcr_rt5651: Disable jack detection on exit

:::::: TO: Suyuan Wang <stevewong@hust.edu.cn>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
