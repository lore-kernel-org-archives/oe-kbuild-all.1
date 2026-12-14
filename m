Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273972;
	b=Yfok37qfLlW7+wDrog8Saxgu49y60F6whkfBQsvfzgw52bdJG86+HWTKlz8uLLKRURNy
	 tN7I/6HjFY+0+wSB33GZ32hD5e6zvU1m59y/opvrpQqQM1AGsiSYgrQmg+iAzMiynIFLQ
	 /J74b93jvWNBybKXLkwh8yE3oI/x4DdTsRNDUeuWjYc3xKTkB/Q4eNjavj++xJADYNoMi
	 ukwRQSi4Enhb4wb398e29oIdNF9r3GHpzLNJdyRW7GX0Unyhju7RkCvH9En5XM46VRUZY
	 7b7YYos+065I14korqN3vVHyKwTS4EjYcKbFLa0uOK2A+mR2y02XLCLu0H0kyo3NeFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273972;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=x/T0wv0qMO02eizecTfv/dcp8M115PWPSX/0t1pVQ9w=;
	b=FeMCaaKWmMKYjTKr4uVfUME5wmVtxEtpXTOeO+fE2Akx+tLgJtplQTuQBEBC1zlMY32i
	 Kcou8Pe5eY/NIfjjaVTo0eb94yZQBkHKCd2PiLqFHUHCLEB6QyVyijX2HNtTAeyeXmBLE
	 pOHRVKXFmFnQNxDOhqhA9yY3SZlP9tFBdKze+jM994X6bglUulSPYG/ncnDoq9R2OyiRe
	 wpTZLoGdIbNbgAKpK97vw2J1+ZWe/yWOUEPY+MFTfmKUw6v+JxpIw+oWeeMNRC/IF820P
	 lCLZDaVCZV8gg2mWVNzdUseQ435rkUIr9dZ43+qrWJ1XJowQUfkv8x+f7b7xrhEUmEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SSYXx5S4;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F8F606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 18:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SSYXx5S4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797273973; x=1828809973;
  h=date:from:to:cc:subject:message-id;
  bh=x/T0wv0qMO02eizecTfv/dcp8M115PWPSX/0t1pVQ9w=;
  b=SSYXx5S469b2VEzu9BF2G+2vH7RYmO1SGPxenpD/W4Uhm2UeeclTiYfz
   69+vjBiTu7at0WfhOel9acGeUwYo4fZIbPgC6h76QjoepNdfHG3V7OzNZ
   ekIqYKnygK2A2Dyxjz9DFAtdBqyuQHi5r9dVw79BYbPwMhtFnf0rPPMZu
   MgdvE+RrwUuRvYeTtqZhminYDjnw3/E9DENG6pqX20JAr9NUG30/tOZ7G
   Q8cItHwXr3M3W0lccJy6pLZEYJIReFqO9H8mBEWAiZGBFxs0ne3SyorJ6
   r8wAVFq0KFj9cEzLrBJ6oDj1Gt84Wpf0JwEGB8CbuMBSnczxCuyoO6nsX
   Q==;
X-CSE-ConnectionGUID: 9oxDKrCaQkWKOKmGvX5ocw==
X-CSE-MsgGUID: EN+JTeN7RtSQ1is2Bfdv7g==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6237177"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6237177"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:46:12 -0800
X-CSE-ConnectionGUID: RCH3zA2JRKajbfKKCFZ53w==
X-CSE-MsgGUID: 6GvzmMYWRyWeDzOk7czXQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16641992"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 14 Dec 2026 10:46:11 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdB3o-000000002wj-2IFn;
	Mon, 14 Dec 2026 18:46:08 +0000
Date: Mon, 14 Dec 2026 19:45:59 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:mirror-chromeos-5.10-arcvm 25/25] kismet:
 WARNING: unmet direct dependencies detected for RESET_TI_SYSCON when selected
 by SCSI_UFS_MEDIATEK
Message-ID: <20261214193528.0y387Pcb-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common mirror-chromeos-5.10-arcvm
head:   3feddb3494a9fdc8d327d6ffd8eb7ea069c42ab4
commit: 127a7e28adaf4eea024327d7a2eee7ef17a36abd [25/25] FROMGIT: scsi: ufs-mediatek: Create reset control device_link
config: arm64-kismet-CONFIG_RESET_TI_SYSCON-CONFIG_SCSI_UFS_MEDIATEK-0-0 (https://download.01.org/0day-ci/archive/20261214/20261214193528.0y387Pcb-lkp@intel.com/config)
reproduce: (https://download.01.org/0day-ci/archive/20261214/20261214193528.0y387Pcb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214193528.0y387Pcb-lkp@intel.com/

kismet warnings: (new ones prefixed by >>)
>> kismet: WARNING: unmet direct dependencies detected for RESET_TI_SYSCON when selected by SCSI_UFS_MEDIATEK
   WARNING: unmet direct dependencies detected for RESET_TI_SYSCON
     Depends on [n]: RESET_CONTROLLER [=n] && HAS_IOMEM [=y]
     Selected by [y]:
     - SCSI_UFS_MEDIATEK [=y] && SCSI_LOWLEVEL [=y] && SCSI [=y] && SCSI_UFSHCD_PLATFORM [=y] && ARCH_MEDIATEK [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
