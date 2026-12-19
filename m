Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685167;
	b=h6GsWn4k4lBn9TF9EV/TSL9wR1rGrJM33IiLgiyt1Vllc0/OgbADb0J/FB89LjNvrCsN
	 iP9/WtYlzaOH7NBECFugd0KuAc/dOzGkpbUqYNUWXvliybkc5dg+ADqgF68Wi9YK5UVi0
	 8Tz1K8/RuGF5VvsHBG5OjmvQrtvbsdIl88HwlbF8BFL8NoBVVAMCknwShjs0JnVou0ThA
	 aN3QAVVq+f1eqhrd54FtDVhdZqpp53uyxIs5H0jhIrJ5MVANNDV0EXRBKFdWV2nHu8I2s
	 gr5fEeemPt3UusL+DI4vWl8vmW0MGeyr6BTsLngJ4/Fya//4xyzeJMuGMpMuHGPZySw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685167;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=xvEn9dNk+Dx+qA0OXnPO60P9wrVonLQf4Oc/YfSuKaw=;
	b=LsAikzmjxrJV+Oh09fOkDdawaeJCF4sJM3xvpRy2DiBst/eSCUqUquGAE9Tv8/buZKh9
	 6RwPim8EjOjkG3U0Uzg7FK81c3SWMefLNtnyTBwlW1TBF7ZaZaVBTyufvukPaNd6ISgOC
	 lZuvvjWUpTiS5Rku/FBKega5kXBj+gycmX/BFyjS08nG54vMNtgnNJtfAB+FG7tLMeZ1R
	 PtJZf3WkOp6T0P0rMsNcdWLOeDUeFPY2bWtf+750TfeSCydiBha4zIx7WQKOutn4NuDfm
	 abal4wLP+4a4XIEovEeY3OY2Yy39+9406uSArlQF4Y0jGCAPdXp7Nft/GaR0NBHJ6RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S3ShvUwy;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED851606A32F
	for <oe-kbuild-all@lists.linux.dev>; Sat, 19 Dec 2026 12:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED851606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S3ShvUwy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797685168; x=1829221168;
  h=date:from:to:cc:subject:message-id;
  bh=xvEn9dNk+Dx+qA0OXnPO60P9wrVonLQf4Oc/YfSuKaw=;
  b=S3ShvUwy4jsw53gw2glKoxZipZJJTMiyRsGwjRecVECzLqSKfNoEZTUx
   vS8Du6gOS7y49jQ/1SqS1imuo9uv/gCFjf8lmLnZTgfovb4ottKZAYy5R
   SgjWJz+Rng7NQDeE2x14F5Hjtgug4nKzLQmcgBva3eAdvcGRGwtOJKcAH
   p5QQA6Tj3PfygBG8nn/bdJl/+tbLD5SNPD9BT4juIb6kZxBEOSqbhydjP
   dVxkAlJA30Lg+j5JC4PHcw1Xyi3vzcflogMVdo19k0bPnCUApgPhBapxP
   PTl9Lp0VVQzQPQwneKKVSg/DI6C2OB0BTycCk6E5QsDToa4gup+fwnN9R
   Q==;
X-CSE-ConnectionGUID: 1/X8VjV5QNeCb/VhV193tQ==
X-CSE-MsgGUID: GTp4WvVhSauVUd0pKNt3Rg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6811450"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6811450"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 04:59:27 -0800
X-CSE-ConnectionGUID: 0jv5ccqPRtmmRYimXCenZQ==
X-CSE-MsgGUID: tzXEfOR9QPa9caW1OHrLCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18551627"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 19 Dec 2026 04:59:26 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeu1y-000000004xZ-48BX;
	Sat, 19 Dec 2026 12:59:22 +0000
Date: Sat, 19 Dec 2026 13:59:13 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-5.15 1/1]
 kernel/gki_module.c:35:6: warning: no previous prototype for
 'gki_is_module_protected_export'
Message-ID: <20261219135749.7xF8rlDr-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Ramji,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android14-5.15
head:   4dee399da40022117c91fd6e2302b5ce558101b7
commit: fd1e768866606ff230280f26faca797bb47bd8c0 [1/1] ANDROID: GKI: Protect exports of protected GKI modules
config: arm-randconfig-r2100-20261219 (https://download.01.org/0day-ci/archive/20261219/20261219135749.7xF8rlDr-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219135749.7xF8rlDr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261219135749.7xF8rlDr-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> kernel/gki_module.c:35:6: warning: no previous prototype for 'gki_is_module_protected_export' [-Wmissing-prototypes]
      35 | bool gki_is_module_protected_export(const char *name)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   kernel/gki_module.c:46:6: warning: no previous prototype for 'gki_is_module_unprotected_symbol' [-Wmissing-prototypes]
      46 | bool gki_is_module_unprotected_symbol(const char *name)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for SND_JACK
   Depends on [n]: SOUND [=y] && !UML && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_VMASTER
   Depends on [n]: SOUND [=y] && !UML && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_PCM_IEC958
   Depends on [n]: SOUND [=y] && !UML && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_SOC_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_JACK_INPUT_DEV
   Depends on [n]: SOUND [=y] && !UML && SND [=n] && SND_JACK [=y]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_PCM_ELD
   Depends on [n]: SOUND [=y] && !UML && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]


vim +/gki_is_module_protected_export +35 kernel/gki_module.c

    29	
    30	/**
    31	 * gki_is_module_protected_export - Is a symbol exported from a protected GKI module?
    32	 *
    33	 * @name:	Symbol being checked against exported symbols from protected GKI modules
    34	 */
  > 35	bool gki_is_module_protected_export(const char *name)
    36	{
    37		return bsearch(name, gki_protected_exports_symbols, NR_PROTECTED_EXPORTS_SYMBOLS,
    38			       MAX_PROTECTED_EXPORTS_NAME_LEN, cmp_name) != NULL;
    39	}
    40	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
