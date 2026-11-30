Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006506;
	b=Vm8pL1uome+whm/kAaClZkszxHcwmcua4OgfWoion9c5iwbgU5lXb8jlWDt23OE+0PbW
	 aR5D3enLHOfLPBZRRyZFnL0jcYZOTvMpIl4f6A5EXnlsE1DcsWpEWJyCZesUfhQGmDgHm
	 N2rOd06+7jwhkguZZRGPABUWr8yLeV9auFnTZZtQpvjIZtRgSZICn9iTzAY5IPF3eo6om
	 xW7uXeoPXzK+hn2vZ3RTne8owFi9f0zPtiXUgCFL96+p7jY+WzPRvv7lj5iHer18/ICKN
	 WVjAZAT3KPihUDxBX8j6ZRHFg/tRApEARiHXBnsbWmiolB9Et+YeZzMVzzaZdnDEa1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006506;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4flUblf62Z3aVUJ9ignITeyOCs/bJM0xlsNDXJmrpxk=;
	b=SexTOijbrTEcLCcubeu8FEAC9lZIJhlr9xYJFNbAIAUltnXc+VIaklV1L1VeYxzBJpyK
	 6Y9EbWcnNyFR/PY+4uiGekyFzLVmcvOg5z7ZsEPmN+hdI//xEMDlkfMyqR9wYn3ibRCAO
	 15932EfeqCIGC32fsbT9PBylHeO1brXd4A+hr9uUlSfTMlfmLWQUnGlu5Bng/QV4FfErT
	 c/VwISH9DKz+K4R937LXOez2ok01AL32Ien38NrEMW28jDf5k7aHgtzsZvAYEAmW3vG1w
	 sjKz2gVAaOehxZR6HN0qJmKuqTjT/IqlibYSJpJmNB3s0yjemZCn2am6arEhsEYyMuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JCQh9+yF;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABED5606A333
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 02:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABED5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JCQh9+yF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796006503; x=1827542503;
  h=date:from:to:cc:subject:message-id;
  bh=CpqFE0ED9Lkfm0scMFASYmR4xY6O5dgSaws5JJhWsg0=;
  b=JCQh9+yFmmfv/cHB/mT9gz5jRkM58BJ5oIBAtFhPqi3Zy0kzW/C7h8xz
   dLjCdS8hYHpFt47UA/bw2+PisS71mMTebjLZllgxcWads6max7vyB3wCa
   MiJ2mSx9Exu5WNSaJMQ5UKGwmrgctZR+7q/se0AxoOnt2848Ll8L9R22R
   0GUpUGobChsZOnnEAk7PWx6B9isT0kXk5sHVyE3BT8UgeWjO1sg+dn9BT
   cFE2rpN9ZXW56sZqDleTS9cIeYZji6365iYF3pDse6MElHyCsdpmH4DBc
   tgM8/BEoiOTOKYvPdRTme70v6xwiTnUm8GZfckZib+2fqiBFBPRWI6vfP
   A==;
X-CSE-ConnectionGUID: 2FO9zoVqTAyDZSRQ4PiUeg==
X-CSE-MsgGUID: g/yrt5N+RXqFAinQrvLSwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4753804"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4753804"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:41:43 -0800
X-CSE-ConnectionGUID: ayfyKeJRTsyXnn4s15Zh7g==
X-CSE-MsgGUID: wNXWfjZuT5uyuyWV6u4mJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12858264"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 29 Nov 2026 18:41:41 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXrKk-000000001EU-2xCi;
	Mon, 30 Nov 2026 02:41:38 +0000
Date: Mon, 30 Nov 2026 03:41:03 +0100
From: kernel test robot <lkp@intel.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [drm-msm:msm-next 75/83]
 drivers/gpu/drm/msm/msm_iommu.c:224:2: error: positional initialization of
 field in 'struct' declared with 'designated_init' attribute
Message-ID: <20261130033851.XvzzLGV5-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Rob,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://gitlab.freedesktop.org/drm/msm.git msm-next
head:   dca2f1b25860f8caa0406f858e76a3a21671a012
commit: aa20cf2a2960b170c25152ee00cece5f021efc63 [75/83] drm/msm: Extract out map/unmap helpers
config: arm-randconfig-2200-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130033851.XvzzLGV5-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130033851.XvzzLGV5-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130033851.XvzzLGV5-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/gpu/drm/msm/msm_iommu.c:224:2: error: positional initialization of field in 'struct' declared with 'designated_init' attribute [-Werror=designated-init]
     __unmap_pgtable, __map_pgtable, __flush_pgtable
     ^~~~~~~~~~~~~~~
   drivers/gpu/drm/msm/msm_iommu.c:224:2: note: (near initialization for 'pgtable_ops')
   drivers/gpu/drm/msm/msm_iommu.c:224:19: error: positional initialization of field in 'struct' declared with 'designated_init' attribute [-Werror=designated-init]
     __unmap_pgtable, __map_pgtable, __flush_pgtable
                      ^~~~~~~~~~~~~
   drivers/gpu/drm/msm/msm_iommu.c:224:19: note: (near initialization for 'pgtable_ops')
   drivers/gpu/drm/msm/msm_iommu.c:224:19: error: initialization of 'void (*)(void *)' from incompatible pointer type 'int (*)(void *, phys_addr_t,  u64,  size_t,  size_t,  int,  size_t *)' {aka 'int (*)(void *, unsigned int,  long long unsigned int,  unsigned int,  unsigned int,  int,  unsigned int *)'} [-Werror=incompatible-pointer-types]
   drivers/gpu/drm/msm/msm_iommu.c:224:19: note: (near initialization for 'pgtable_ops.flush')
   drivers/gpu/drm/msm/msm_iommu.c:224:34: error: positional initialization of field in 'struct' declared with 'designated_init' attribute [-Werror=designated-init]
     __unmap_pgtable, __map_pgtable, __flush_pgtable
                                     ^~~~~~~~~~~~~~~
   drivers/gpu/drm/msm/msm_iommu.c:224:34: note: (near initialization for 'pgtable_ops')
>> drivers/gpu/drm/msm/msm_iommu.c:224:34: error: initialization of 'int (*)(void *, phys_addr_t,  u64,  size_t,  size_t,  int,  size_t *)' {aka 'int (*)(void *, unsigned int,  long long unsigned int,  unsigned int,  unsigned int,  int,  unsigned int *)'} from incompatible pointer type 'void (*)(void *)' [-Werror=incompatible-pointer-types]
   drivers/gpu/drm/msm/msm_iommu.c:224:34: note: (near initialization for 'pgtable_ops.map')
   cc1: some warnings being treated as errors


vim +224 drivers/gpu/drm/msm/msm_iommu.c

   222	
   223	static const struct map_ops pgtable_ops = {
 > 224		__unmap_pgtable, __map_pgtable, __flush_pgtable
   225	};
   226	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
