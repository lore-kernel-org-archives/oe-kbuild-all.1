Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680306;
	b=IByeYkg1eN7lSsyZsHV/pYKs9doSZGndL5XMNOzLoPDSUKgBzJcajVLFSL48/GBGU4KF
	 aIWOKjv6tdTyldleMwX1SVDXDKVWn0vKN5SLERONLBZ4t22W3dQK9yuMVbXDpEAlr2E6q
	 kInN3v49cmuwwPpwwg+FB2XYa89w2OOadl1Cc72XJkp8QThcqNSAxSkTAHrKlNrhSGq2t
	 oVJQE6YZS/SXAZlQtBMn9FxyEw30UTt4QlazecR1G+PB4wMWX7X2nWS2wG5AAHRUQdfoU
	 24X291+h7YyO+1xCWei65l82nJAhGAAjiv7ncIeiCNQ230+l9QNf5RdvCA062pUQNDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680306;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=aqZYjpRdFyX4cYq9aD/5nyfOTKMpfsbtpLdeydD2aKE=;
	b=xRl286gzlTTgRSljY4EqFBUH7vI+Qb4UWJC4XxgUfRRhoCILKOfiz0Z+QotQiYQ8bSl3
	 r82h52G4lHaSIQaLbEyp5xM7n27+9a5JrQdAmOqW5tASgkPTrumX7sd8RvfJdMFGSyziD
	 w8ULlrzLI7n6ZzhfVAyK/VEM506z/DGiR37XNw4JDJr4xOpMbOzSL5/UWHFhkuTtJcKJl
	 x27oBN0QNM2TvUvxevRbXz1CNDIl4cSAqgJb75L48dytorvrm/vmQIfUxUccFUaSJrsWy
	 e6yw4jxOGWud5Am9NMwvntNa+hWz/UWN2UvPLoorTuNERu9tetSwe7pnC7hk8uv5w4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nZsdrxEU;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D94606A32F
	for <oe-kbuild-all@lists.linux.dev>; Sat, 19 Dec 2026 11:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D94606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nZsdrxEU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797680306; x=1829216306;
  h=date:from:to:cc:subject:message-id;
  bh=aqZYjpRdFyX4cYq9aD/5nyfOTKMpfsbtpLdeydD2aKE=;
  b=nZsdrxEU7KaTCU4GeiNupa00+bLA0RRWB0U0i7+2OdBsKkee0cEiX5CE
   faYJvCfqjtx/IJJzUvadDJtaS/o5dx4aubE14wbri0ZTj4DDEqS/tYzZ1
   jtXuWRdODxMHKpEHcnxBQmaDshP5Qc7QV//a5eZc/mO8P/oA7fr28p7Sa
   eNVFMjAKcAhfbeXZw1jqp1+2YRHFEAhxlGQMLkOU3GI9yLNX25yUgnvqQ
   KEFRkSiLv3uVQvGCJb8K66h38qe+RBlNjbHYFEjyo86QMIjoun3dZzZUo
   6E4u/+FfnYGZ0IZXvfLGZTZe/ZlBGyg3B5FM8MeWdBMKw9thfDlQ3+PrC
   w==;
X-CSE-ConnectionGUID: k28THjg7SfywWtMJzqnj9g==
X-CSE-MsgGUID: E32B/YS3Q0+g7qchGhYvLA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6753173"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6753173"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 03:38:25 -0800
X-CSE-ConnectionGUID: KtXKDSasRgW0Rc1+kTlX8w==
X-CSE-MsgGUID: 3OwajfWSTP+Z2hfO8MTaXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18152198"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 19 Dec 2026 03:38:25 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xesla-000000004wr-0ecD;
	Sat, 19 Dec 2026 11:38:22 +0000
Date: Sat, 19 Dec 2026 12:38:02 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-5.15 1/1]
 kernel/gki_module.c:31:6: warning: no previous prototype for
 'gki_is_module_unprotected_symbol'
Message-ID: <20261219123419.TdY2dtiq-lkp@intel.com>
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
commit: e7451150cb701de01d6b836c496e1bd012d885cd [1/1] ANDROID: GKI: Add module load time symbol protection
config: arm-randconfig-r2100-20261219 (https://download.01.org/0day-ci/archive/20261219/20261219123419.TdY2dtiq-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219123419.TdY2dtiq-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261219123419.TdY2dtiq-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> kernel/gki_module.c:31:6: warning: no previous prototype for 'gki_is_module_unprotected_symbol' [-Wmissing-prototypes]
      31 | bool gki_is_module_unprotected_symbol(const char *name)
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


vim +/gki_is_module_unprotected_symbol +31 kernel/gki_module.c

    25	
    26	/**
    27	 * gki_is_module_unprotected_symbol - Is a symbol unprotected for unsigned module?
    28	 *
    29	 * @name:	Symbol being checked in list of unprotected symbols
    30	 */
  > 31	bool gki_is_module_unprotected_symbol(const char *name)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
