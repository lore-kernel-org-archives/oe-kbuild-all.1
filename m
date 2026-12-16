Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408221;
	b=iMSX4CyaIZEAyah2WFkP4KXP5G+sek40SHiIbA4Fm6G3728LKZuz2yoW2DH2wUZE1aRw
	 jtcn1KXEpJ9O72xCR6VqrD/VXpoonmeDa/cjWmk2bT7Ito7pQSW3pFtm5tVn4knDtB10h
	 vmldc/nANVpKWd3iuuMMCZmrWWIPuRYSKKnaklQEewzP/yHhNvmw2jr7zj1OmNinTVlTE
	 wawBRMh1wjOjQkbhbMyQrY519Oz0aGiweTqJ3/U/KtqDqUu85sTsTJfj2gDrzw3OC1FRD
	 nf8+RSk90kizRyIq8EGveIrHZHVxJw6M/vi/bfGoryUAFpJ2pSF0qLziMxFRwZOe0+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408221;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=e0Avx93/A/qsCvJmiPuNTfeeKUxHjfhA2Y1wul2XJ+o=;
	b=oxpqYjhdpV+ifSSuXOvoW1bfu7m9D1xNMWZUgdKDGz4TaXcN6vXmceWL+xceS43ZI88K
	 57xspyy8G45eZ9HzoCKwxmnASKEDdOdcpvHSaI1NZMba/pQn6aOpdCpfEQQlKSArSX8b3
	 2C6/2Xz8fWM3oc/10uw9CZ3Z32lty/wFJTjuKkJnSxkkYfA7Vy6irpOyb5/hwJHi6PtNn
	 +4tuHUoMyAluSKuNYa9DVtQngn5MNZeJ2elZcrHJTOrjMvrLZr56VSKz/z8kVYlAL/2dv
	 +IV4jduBiHizwZna5JdEimbHRazDljvxH1xEa9vtAydO2sLw4HCEfam7PwAqhYF02BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EQcKwjtw;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD13606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 08:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBD13606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EQcKwjtw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797408221; x=1828944221;
  h=date:from:to:cc:subject:message-id;
  bh=e0Avx93/A/qsCvJmiPuNTfeeKUxHjfhA2Y1wul2XJ+o=;
  b=EQcKwjtwTG7NH/xskIK46I3MiR7de/H/0CR1yfS+hRUuLNWMiPenqI2Q
   YVj10i9AZydp4GMWjyj3IPPW8EXMIGXIJh4f32EZJLydyeVNNz9vf5tYo
   mFUfz10LUKI9ogjB3JOvxwMogh4NrQRRLuSy41ikXvs00v775GFJkQWml
   hhrd0+2JAx+nGE6e6cM+ubVuIkeeNNAhpkZhezjM+PxF6VOdDYyXzlNXG
   Jdu4VHrbMiTSsJnJ4KeybMGiX57VxSAm7JKRf05M6VCW5T7sDYonsfBph
   DeDG0F/jIpogY0IHuOGkoR45DSiT/yUOlByFOdAHRmiutIgWCtetdcm2a
   g==;
X-CSE-ConnectionGUID: QPTzdlixQteZDas7HgiLiQ==
X-CSE-MsgGUID: 4z4hf7dgQyeUWAasVkkEEw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6507888"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6507888"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:03:40 -0800
X-CSE-ConnectionGUID: etpPBRnKQVSfCIxTrra4sQ==
X-CSE-MsgGUID: Md4zf3khTtOVpAvmxE0xPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17364551"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 16 Dec 2026 00:03:38 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdjz5-000000003c9-2WIS;
	Wed, 16 Dec 2026 08:03:35 +0000
Date: Wed, 16 Dec 2026 09:02:40 +0100
From: kernel test robot <lkp@intel.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [morimoto:sound-cleanup-2026-12-16-2 155/288]
 sound/soc/sdw_utils/soc_sdw_ti_amp.c:24:24: warning: unused variable 'dev'
Message-ID: <20261216085823.hKhGGRUw-lkp@intel.com>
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
commit: 5be715ca417ad74655ab27264e16f3bece0c27b9 [155/288] dai
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261216/20261216085823.hKhGGRUw-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216085823.hKhGGRUw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216085823.hKhGGRUw-lkp@intel.com/

All warnings (new ones prefixed by >>):

   sound/soc/sdw_utils/soc_sdw_ti_amp.c: In function 'ti_spk_limit_volume':
>> sound/soc/sdw_utils/soc_sdw_ti_amp.c:24:24: warning: unused variable 'dev' [-Wunused-variable]
      24 |         struct device *dev = snd_soc_card_to_dev(card);
         |                        ^~~


vim +/dev +24 sound/soc/sdw_utils/soc_sdw_ti_amp.c

    20	
    21	static int ti_spk_limit_volume(struct snd_soc_card *card,
    22				       const char *name_prefix, int max_volume)
    23	{
  > 24		struct device *dev = snd_soc_card_to_dev(card);
    25		char *volume_ctl_name;
    26		int ret;
    27	
    28		volume_ctl_name = kasprintf(GFP_KERNEL, "%s Speaker Volume",
    29					    name_prefix);
    30		if (!volume_ctl_name)
    31			return -ENOMEM;
    32	
    33		ret = snd_soc_limit_volume(card, volume_ctl_name, max_volume);
    34		if (ret)
    35			dev_err(card->dev, "%s update failed %d\n",
    36				volume_ctl_name, ret);
    37	
    38		kfree(volume_ctl_name);
    39		return 0;
    40	}
    41	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
