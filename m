Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431699;
	b=2/gxlm5N2BKl6ztOmPpmXoyVZ1Py83JV6n+cclwlEhKwOhHt3Z9q8Ino+6+NlZr6AIEW
	 n0iveGNEaf0zUM+E/ToxPoycE3YpJ61rb88MvwLqVOaTUkymZiEGklXfwGo3DYPg003rF
	 23GsEbEehkybI+tsujZO06dXiQ+z+QlIrkQI8fk6LgzvFolxCQcejKcOxPB7vRgPXK8Kx
	 aJB3uAqTK5YL4Eilwn9zwU0acg+GQVIoiV7dLjg7StCvAq4unxvwOUyb/4dAFv/3GezKV
	 pAETQjWR5pckhl0JWsgb4HD8MaFj0dYA6mEw7rHXEPl+ucwmV//dQU93ovQDMQhPlyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431699;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=yiC0gd0U5S47rC1BbY7uod6iTkiJ5tvDx5NB3CZab5s=;
	b=hm8JP3bsLZkJI/A6BSBoxPCtdmdLs/tcDDYCYT3xDQq1tEbBlN05TeDqZ+eSWKr1e8N0
	 vKSrBMPU7KOYPUW4ruoSLS1XnzWih5h7VFCifOD2Aj8hshO3avCbt9a21zXUvLcprx+3r
	 3XPyzxUBYFBQPv0tObCKNZ5N2BnAV61ThxNVxASdYeFSVyRSPL54lP+OR3ybIquePvDIy
	 otmWTGRbALXhA/5cl/3QsU/COX+hGZjwqsajMLm3/PlUaHWOvlb0PoiaHejh0pPkuuism
	 KHMPlldLf612tnTGf/IemlI4xdkl/Esmqa92yaSjSCf/xpzHhytaP/YZT0smkfSZKMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XZp2jGVf;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6666A606A324
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 14:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6666A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XZp2jGVf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797431700; x=1828967700;
  h=date:from:to:cc:subject:message-id;
  bh=yiC0gd0U5S47rC1BbY7uod6iTkiJ5tvDx5NB3CZab5s=;
  b=XZp2jGVfUk0HjFGn8b4BudlVTWhSeGXuRxiWdTyZ7/K6xRY9vcuVprvM
   FH/ZcZwpUHGtwwOx3ghTeIdpsEX6LFnkWfU6ubOjpNp3F+cJruf1EIxaq
   TMXk0kwPrXa5eBKOjXLUbmufzEhSpYd5f2U3lh7YFo9+N/KwyKiG3m7IC
   L05m1kvqXSoLYapjAOdY7aT6wjCM2+ta4GimhL/s9TAXdVngYrPsqd4U2
   VXmz1W/FPhNlKe3J7IKjBxbRxfIYbFHL7MskithDW1S6s0OCkZBvdjv/s
   sbm8xmR7qoHAZudKwtiqfDyy+yjOdMbZ92epKNCOz/bPz+3eNOU+lOC8x
   A==;
X-CSE-ConnectionGUID: sB2oFcXbTACrhULz53/0BQ==
X-CSE-MsgGUID: IPq3bnrYSFezfCCCMErmmg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6522429"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6522429"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:35:00 -0800
X-CSE-ConnectionGUID: RBcMDFg4Rc2avipuD1O2+Q==
X-CSE-MsgGUID: SPEhsZJbQAmZXeEuqFV+zQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17274754"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 16 Dec 2026 06:34:58 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdq5n-000000003m9-2XdI;
	Wed, 16 Dec 2026 14:34:55 +0000
Date: Wed, 16 Dec 2026 15:34:53 +0100
From: kernel test robot <lkp@intel.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [morimoto:sound-cleanup-2026-12-16-2 159/288]
 sound/soc/codecs/aw88261.c:912:28: error: call to undeclared function
 'snd_soc_component_get_drvdata'; ISO C99 and later do not support implicit
 function declarations
Message-ID: <20261216153220.nUK9PcHZ-lkp@intel.com>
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
config: x86_64-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216153220.nUK9PcHZ-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216153220.nUK9PcHZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216153220.nUK9PcHZ-lkp@intel.com/

All errors (new ones prefixed by >>):

>> sound/soc/codecs/aw88261.c:912:28: error: call to undeclared function 'snd_soc_component_get_drvdata'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     912 |         struct aw88261 *aw88261 = snd_soc_component_get_drvdata(dai->component);
         |                                   ^
   sound/soc/codecs/aw88261.c:912:61: error: incomplete definition of type 'struct snd_soc_dai'
     912 |         struct aw88261 *aw88261 = snd_soc_component_get_drvdata(dai->component);
         |                                                                 ~~~^
   include/sound/soc.h:419:8: note: forward declaration of 'struct snd_soc_dai'
     419 | struct snd_soc_dai;
         |        ^
   sound/soc/codecs/aw88261.c:922:28: error: call to undeclared function 'snd_soc_component_get_drvdata'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     922 |         struct aw88261 *aw88261 = snd_soc_component_get_drvdata(dai->component);
         |                                   ^
   sound/soc/codecs/aw88261.c:922:61: error: incomplete definition of type 'struct snd_soc_dai'
     922 |         struct aw88261 *aw88261 = snd_soc_component_get_drvdata(dai->component);
         |                                                                 ~~~^
   include/sound/soc.h:419:8: note: forward declaration of 'struct snd_soc_dai'
     419 | struct snd_soc_dai;
         |        ^
   4 errors generated.


vim +/snd_soc_component_get_drvdata +912 sound/soc/codecs/aw88261.c

028a2ae256916ee Weidong Wang         2023-08-04  908  
8b9cb258abf67a9 Vladyslav Tymoshchuk 2026-10-17  909  static int aw88261_startup(struct snd_pcm_substream *substream,
8b9cb258abf67a9 Vladyslav Tymoshchuk 2026-10-17  910  			   struct snd_soc_dai *dai)
8b9cb258abf67a9 Vladyslav Tymoshchuk 2026-10-17  911  {
8b9cb258abf67a9 Vladyslav Tymoshchuk 2026-10-17 @912  	struct aw88261 *aw88261 = snd_soc_component_get_drvdata(dai->component);
8b9cb258abf67a9 Vladyslav Tymoshchuk 2026-10-17  913  
8b9cb258abf67a9 Vladyslav Tymoshchuk 2026-10-17  914  	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
8b9cb258abf67a9 Vladyslav Tymoshchuk 2026-10-17  915  		aw88261->nonatomic = substream->pcm->nonatomic;
8b9cb258abf67a9 Vladyslav Tymoshchuk 2026-10-17  916  
8b9cb258abf67a9 Vladyslav Tymoshchuk 2026-10-17  917  	return 0;
8b9cb258abf67a9 Vladyslav Tymoshchuk 2026-10-17  918  }
8b9cb258abf67a9 Vladyslav Tymoshchuk 2026-10-17  919  

:::::: The code at line 912 was first introduced by commit
:::::: 8b9cb258abf67a96d126564eb063e8842b7c5113 ASoC: codecs: aw88261: complete the start at trigger time

:::::: TO: Vladyslav Tymoshchuk <tvlad744@gmail.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
