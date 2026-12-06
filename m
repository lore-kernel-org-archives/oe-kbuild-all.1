Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556477;
	b=bWUNiKPzR6Go3aLoT5sLnAJ/BxNszE7y3DYeZkR49G0AmckY6kewvU1BmuGEdZJrsvIY
	 AsrPJnJQyadVvQdXpPsh4p0uiH7REnYikqPydhYl6oQqLGGDCt+livvBK1ANNdTgmOaPa
	 Fk8Zlwj19ARYavDx4hlv0gpS1TqwkSoapLwOBkfH6WsmfcZl5cZNMauYJ3Rap1OIZtYDR
	 pDoCw5vJzVwZIX6e3EFBu8CXmjYzPe0ue5inAUKZPKXmqoDTgSa/8bEREe1IDo7AdRwG6
	 +0T+vVDtWb21SMBzY/5yjzEe7zIhAdfyXLrOQI9j8T0VtIAWy5XJ5ToGv4q+OQal+kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556477;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=f0xrwrUArk24JHooWWtIBP2JW8GXqmB/sRzjftuI5VQ=;
	b=2K5CfxUgT7nz1/XJw4T8sI5zgDFXtEj0i/AlRBX32mJon773j9mqGVZW0fYxi4V9wsZL
	 hRWxMs49/auXfXWlC5TEB0Iw0g1UGBsscOwcCrqCmPeSuUbOTLdbgCWJPodWHj7WV6wHB
	 vSSePJva+/dD8wsIMN1ujU57HKPBRqzCPQ+UVGQ2qbZCS9u0kr6/WH1qpayvFm+e2e50P
	 5893XPI4RCufVCvHQQz+6h+cF3laqTK7rKlv+2PQ2pplyE/T7TCXSEkGcqqSbi99godZy
	 Qgf7tQluqfOTLudgzdetdFOxIHrD72sLnS1eIJor7Ps9NGNxx0o4iIgsu4E0G4z+wSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iwfl3soS;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944DD606A681
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 944DD606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iwfl3soS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556476; x=1828092476;
  h=date:from:to:cc:subject:message-id;
  bh=f0xrwrUArk24JHooWWtIBP2JW8GXqmB/sRzjftuI5VQ=;
  b=iwfl3soSBS8YJ6fp/KQDx2IO/FeGT3Lo2Pd9zRqFpddmRqeiuyzZ2Npk
   EMnj3vrlV1rW8cAGAXzPxFqtgINIpFq9YDxkjZfTpPOIOKm1GlHMC5GTr
   vVUdFFoU1o4yeL4NLJdTuHvEjci0z24rzessSGPEFaK9S5pLmZIPzziJB
   TmJesOnSLaUrJs6ksMRBor1MJFOmMi+rT0STgugBXiodL8LC6fBNz/7mX
   TwnnGgOVp3AMucARYiZGCYRLETBP/evTnWFfLiCTXhJT6TTfyQ61jHcVr
   IWbTXGjuFELtRTS4o8aC7J4RJPDF/DgSdDVHdLGZt0mkFF218pqLNnQPy
   A==;
X-CSE-ConnectionGUID: tF3iBDWFTKu0KzkgVg1RNQ==
X-CSE-MsgGUID: S0OTGL96QgC9qsfC2+TVUw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498631"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498631"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:53 -0800
X-CSE-ConnectionGUID: aPBeKZykQRWxNohRMBqxng==
X-CSE-MsgGUID: STUNW2FDQBSrxodBSWZ4+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14803996"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:27:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004tR-38jn;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:31 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Min <Frank.Min@amd.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Alex Deucher <alexander.deucher@amd.com>
Subject: [linux-next:master 13285/15362]
 drivers/gpu/drm/amd/amdgpu/mes_v13_0.c:943:20: sparse: sparse: cast to
 restricted __le32
Message-ID: <20261204121353.mXRPm5wL-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 25f395b13722b293f7cdef66328aa90f255abb47 [13285/15362] drm/amdgpu: add mes v13 ip block
config: alpha-randconfig-r2300-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204121353.mXRPm5wL-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204121353.mXRPm5wL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204121353.mXRPm5wL-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/amd/amdgpu/mes_v13_0.c:943:20: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/mes_v13_0.c:944:19: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/mes_v13_0.c:977:20: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/mes_v13_0.c:978:19: sparse: sparse: cast to restricted __le32

vim +943 drivers/gpu/drm/amd/amdgpu/mes_v13_0.c

   930	
   931	static int mes_v13_0_allocate_ucode_buffer(struct amdgpu_device *adev,
   932						   enum amdgpu_mes_pipe pipe)
   933	{
   934		int r;
   935		const struct mes_firmware_header_v1_0 *mes_hdr;
   936		const __le32 *fw_data;
   937		unsigned fw_size;
   938	
   939		mes_hdr = (const struct mes_firmware_header_v1_0 *)
   940			adev->mes.fw[pipe]->data;
   941	
   942		fw_data = (const __le32 *)(adev->mes.fw[pipe]->data +
 > 943			   le32_to_cpu(mes_hdr->mes_ucode_offset_bytes));
   944		fw_size = le32_to_cpu(mes_hdr->mes_ucode_size_bytes);
   945	
   946		r = amdgpu_bo_create_reserved(adev, fw_size,
   947					      PAGE_SIZE,
   948					      AMDGPU_GEM_DOMAIN_VRAM,
   949					      &adev->mes.ucode_fw_obj[pipe],
   950					      &adev->mes.ucode_fw_gpu_addr[pipe],
   951					      (void **)&adev->mes.ucode_fw_ptr[pipe]);
   952		if (r) {
   953			dev_err(adev->dev, "(%d) failed to create mes fw bo\n", r);
   954			return r;
   955		}
   956	
   957		memcpy(adev->mes.ucode_fw_ptr[pipe], fw_data, fw_size);
   958	
   959		amdgpu_bo_kunmap(adev->mes.ucode_fw_obj[pipe]);
   960		amdgpu_bo_unreserve(adev->mes.ucode_fw_obj[pipe]);
   961	
   962		return 0;
   963	}
   964	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
