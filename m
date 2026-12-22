Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933951;
	b=5DTHujjTJ/gxTFYPDr7EE2TVQAapUCb3s1WbGoSq4v8Hgdc9h7zzRxg/pMhZKWGjZ69B
	 tu5IZqRaL2sqTNx3FSmurjkTohQPHuVEza469/svc/ed6Rvje/DrtpEdgs9eDhSF6hbtx
	 XSYB8qLA4SEYc3l3hL/uit9J5UyFmR9WS2CrLZH9i1gBm0K/wAuBcjwbOT7pS48VuBopM
	 oHYVasrJ5JYZbI5bgQaW1yWT7o1HLBG4q/5vfzjieJ+ZH38jdtsl7RvePImkbXLW/W3sz
	 d/6fVlXhpap/DA1FBv00R3mtMWxDDx915tSLNk2bKd3TQSm21U7WxWYhT+BgYc5z8/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933951;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=rs8LKKpDh16ekUVVtRK4P19zvfD/Rfy1rV8pnza0H68=;
	b=lOnM1gDEQBefDyUiaN2HyISAMoy1rbObfzCiJNd8O/oQFkIMyeIMDkQN/ejOTxJPDcGS
	 453xQBwNi5RPRkN+6OnbfCFUcmvto4UoqFtUswQpyKZCS0qRTyjqX2BeAHDkMWQVF3PTo
	 NrMIXvdwuTq06ISg8TBoVrjRyWMN7aTBULwE4Xgs3RVfugPN5T2lTdmLNTKdrO59JWC8Z
	 CX+WdGRdwM9teCMwWEBxDFPXDHHx/TSYYbtT70u8PY+rwfYkiiMHIpWFTth34uRaV0Rix
	 ZepdiMggFtn4F5xLkLb6LSLtFy/gstgnyfEraxhy7Jl++KntL3sI3LFAWK70QJkpqNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="fwW3ugy/";
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD1A606A31A
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 10:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fwW3ugy/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797933950; x=1829469950;
  h=date:from:to:cc:subject:message-id;
  bh=rs8LKKpDh16ekUVVtRK4P19zvfD/Rfy1rV8pnza0H68=;
  b=fwW3ugy/y0ZZ6YX3ey+zF17A5Orstm0iNNCYM/0JJL+RJxyHKxN3FyIn
   1SftHbiZ/w2fHT5mLZeW5pRUvLn5F1WxvKkRRa3BSV3ydaCMFJ6i1LYqD
   4pMVQ2SCt0gSKk6bD+9UD6ozTsa5FhcNr/p098A8JYKlDIh7mVPr96MNO
   KaYhZCvyCOYVf7i1Y3p7lCH5xEJNG+VR73cwHVKK6UZyBoTXsVVK2CuPj
   L96epQ825tKSHVXSY1K4NUOYnE8k8pbEo3ETHguizaTQSQNPdTlUAM+ku
   yd+cjYakuvBQQjShB+qvUmr3q3MqNGoCX9QXjOui4X2hDcNLcmNbrsBDZ
   w==;
X-CSE-ConnectionGUID: QuTM3SchRTSW1wDMmhXq/w==
X-CSE-MsgGUID: kOha+SlVQ+O1vpH9zkBH0A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7173555"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7173555"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 02:05:50 -0800
X-CSE-ConnectionGUID: LWxGlS0YSIycHytgYdBmrg==
X-CSE-MsgGUID: 712P4dVCQ4601rI9t0udMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="20961838"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 22 Dec 2026 02:05:48 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfwkb-000000000ld-43ZZ;
	Tue, 22 Dec 2026 10:05:45 +0000
Date: Tue, 22 Dec 2026 11:05:32 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 1/1] kismet: WARNING: unmet
 direct dependencies detected for CRYPTO_SHA256 when selected by
 INCREMENTAL_FS
Message-ID: <20261222110330.CESy0mK3-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   83e61af78a91f6739c14cd2eb99dffe1daeead00
commit: a95005100dd1e4f70c4fce3abead12cb5f1d7b0d [1/1] ANDROID: Incremental fs: Remove unnecessary dependencies
config: arm64-kismet-CONFIG_CRYPTO_SHA256-CONFIG_INCREMENTAL_FS-0-0 (https://download.01.org/0day-ci/archive/20261222/20261222110330.CESy0mK3-lkp@intel.com/config)
reproduce: (https://download.01.org/0day-ci/archive/20261222/20261222110330.CESy0mK3-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222110330.CESy0mK3-lkp@intel.com/

kismet warnings: (new ones prefixed by >>)
>> kismet: WARNING: unmet direct dependencies detected for CRYPTO_SHA256 when selected by INCREMENTAL_FS
   WARNING: unmet direct dependencies detected for DRM_MIPI_DSI
     Depends on [n]: HAS_IOMEM [=y] && DRM [=n]
     Selected by [y]:
     - GKI_HIDDEN_DRM_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for DRM_KMS_CMA_HELPER
     Depends on [n]: HAS_IOMEM [=y] && DRM [=n]
     Selected by [y]:
     - GKI_HIDDEN_DRM_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for SND_VMASTER
     Depends on [n]: SOUND [=n] && !UML && SND [=n]
     Selected by [y]:
     - GKI_HIDDEN_SND_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for CRYPTO_SHA256
     Depends on [n]: CRYPTO [=n]
     Selected by [y]:
     - INCREMENTAL_FS [=y] && BLOCK [=y]
   
   WARNING: unmet direct dependencies detected for SND_JACK
     Depends on [n]: SOUND [=n] && !UML && SND [=n]
     Selected by [y]:
     - GKI_HIDDEN_SND_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for SND_JACK_INPUT_DEV
     Depends on [n]: SOUND [=n] && !UML && SND [=n] && SND_JACK [=y]
     Selected by [y]:
     - GKI_HIDDEN_SND_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for SND_PCM_ELD
     Depends on [n]: SOUND [=n] && !UML && SND [=n]
     Selected by [y]:
     - GKI_HIDDEN_SND_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for DRM_GEM_CMA_HELPER
     Depends on [n]: HAS_IOMEM [=y] && DRM [=n]
     Selected by [y]:
     - GKI_HIDDEN_DRM_CONFIGS [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
