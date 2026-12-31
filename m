Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798716187;
	b=tDejqm90aK9opSvdLD6Cd2aRzdlMyUYPU9RxhWETUr9fG81sYKMHsNfEXsxl8kz326la
	 HDnFHx31CHQIkJrCYA+69FZl5lTeMJs1c5l4CuWngbCmqddopIi/UYeat4cp/14oBSE37
	 Cl9TX3x3oj6dWIuAvzhdz5p/ksW33KzQEG5LHMfrsmJ7EUo7U+gl3HPQxsA0lwiaFsWv8
	 zbWNyNZ/Psck1YEixExhNkRZDIyRkV2GmYeyTtfrnp1BI94jf37RxjV7Y44haAnWl3MWT
	 Klc3F9w2M1HAD5qAikbovu292PZUkrAFmEX2oJoU0jistAmV8BKPKt3CnpCQHviUN1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716187;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Jmm2M/hXpQXBDYvQKWaCxbWzm8qDNzKrY/x6RMIO/3o=;
	b=hme7jAfEnMOvNca1rTBenIOulc/Bmle16PxmFfA9ojSPdm+WCAtrTy9Q0Q3G3CkLBX3R
	 TLLJsAuuwF2dx/jj39et3FSViWJh4yHiYIOu8Rt9+TH0OhpKrZnElowwBAAi2T5K/T+jS
	 M2MToHJeNWGknuTKMtLYfnRbCFdp13hKsKeY+NYxu0Qg14y0Fi7tlijY0vuaQbSiVjVFS
	 jytp9826NQUuStAj8m9r4Kx5HqJ3fzeBV5JYvEyxUpCslnpsDsk6H1R+6nSrD0XVIxQrb
	 X2Chl9yfW07MJt2HyxvgD80ptefLbu2xVetsbiOE4E0df3lnAueOpG9ktLxcIXG2ZNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P025d1q2;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963AE606A31F
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 11:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 963AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P025d1q2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798716187; x=1830252187;
  h=date:from:to:cc:subject:message-id;
  bh=Jmm2M/hXpQXBDYvQKWaCxbWzm8qDNzKrY/x6RMIO/3o=;
  b=P025d1q2qwYqifj0fqrkToCk0eTa+HVHadii9twfOV7PLkPYG/g70UQL
   yCeKyBylKhHxrtI33hvkWK8V+cdQ58Z5byf3M7cvuzRBHfIsrFxHPvoXL
   7mS311BGS3V48I4MwIgrbmjPLzXXdOcWZfTrlzN0gW4CnA3hTP3l3L02+
   sudiCQ8oznO/SVlIm/F3UPR0e1brUHPxclYaxvOyxl4tCScmZgbpeQXsT
   1J0PlIS9muQermP5V2nSSvPEs93vSB+FD1GB1Lfp7KmpOhBp2WbpCxQ8v
   RkOe3ieF1cwFcAoQIC28h28YCnzx3XeiLdWuB954y4vvr119gKLVS52Ty
   Q==;
X-CSE-ConnectionGUID: Diqt2K5cR1GfgVsu5sgf7Q==
X-CSE-MsgGUID: ITg/Kp18Qu26jotEMsXFfA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7516356"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7516356"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 03:23:06 -0800
X-CSE-ConnectionGUID: KFwjSQP/QgSBqHy+qFQI4A==
X-CSE-MsgGUID: 0Ni8DRAuQEybMesOFJtiLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20541903"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 31 Dec 2026 03:23:04 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjEFK-000000000Q3-25kd;
	Thu, 31 Dec 2026 11:23:02 +0000
Date: Thu, 31 Dec 2026 12:22:40 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12-p3s] kismet: WARNING: unmet
 direct dependencies detected for SND_HDA_ALIGNED_MMIO when selected by
 GKI_HIDDEN_SND_CONFIGS
Message-ID: <20261231121440.TroTznEg-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android16-6.12-p3s
head:   3eabdc1ede08313687006ee04e29aa043b1c4bfa
commit: 7ae1ce18e14d5a7eea5e69e2c3ce9c4316ee4a04 ANDROID: Enable SND HDA ALIGNED MMIO
date:   4 months ago
config: arm64-kismet-CONFIG_SND_HDA_ALIGNED_MMIO-CONFIG_GKI_HIDDEN_SND_CONFIGS-0-0 (https://download.01.org/0day-ci/archive/20261231/20261231121440.TroTznEg-lkp@intel.com/config)
reproduce: (https://download.01.org/0day-ci/archive/20261231/20261231121440.TroTznEg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231121440.TroTznEg-lkp@intel.com/

kismet warnings: (new ones prefixed by >>)
>> kismet: WARNING: unmet direct dependencies detected for SND_HDA_ALIGNED_MMIO when selected by GKI_HIDDEN_SND_CONFIGS
   WARNING: unmet direct dependencies detected for SND_HDA_ALIGNED_MMIO
     Depends on [n]: SOUND [=n] && SND [=n]
     Selected by [y]:
     - GKI_HIDDEN_SND_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for SND_COMPRESS_ACCEL
     Depends on [n]: SOUND [=n] && SND [=n]
     Selected by [y]:
     - GKI_HIDDEN_SND_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for SND_JACK
     Depends on [n]: SOUND [=n] && SND [=n]
     Selected by [y]:
     - GKI_HIDDEN_SND_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for SND_VMASTER
     Depends on [n]: SOUND [=n] && SND [=n]
     Selected by [y]:
     - GKI_HIDDEN_SND_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for SND_JACK_INPUT_DEV
     Depends on [n]: SOUND [=n] && SND [=n] && SND_JACK [=y]
     Selected by [y]:
     - GKI_HIDDEN_SND_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for SND_PCM_ELD
     Depends on [n]: SOUND [=n] && SND [=n]
     Selected by [y]:
     - GKI_HIDDEN_SND_CONFIGS [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
