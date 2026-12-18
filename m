Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553287;
	b=0z0ZhremUeYq9laj6rrp6wgmLX5PQS5U157t1SuQnScPpwYtvpTY/agLiL16wDrcQQVK
	 QMoLSpS9mn67LTAc81oTpMxom+w7E8dfWBQftOrggUK3DwZFCOyfniRoImk0Gv2iDI/yI
	 PqFnGQtHUVhEl6KhTZoWhCzZC4tSMagUGaJxacFro54tZU46xF6HejQOSlSv6ZB+ABsgi
	 CQ6InGSPyAJ1M/8iiAa1bng9niGbz1IFD+vKMNayMZWICn01emfHhZtFzdjrgSjsl15Ag
	 Sh8HCAIudXKJXdWhLB7QycgC0ueDyS6Sw/qwl3x9KzvpbjkJRIF+owrcAew+SekEXUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553287;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qQZ8xjK7BBIycktMc244QqIZyg7ZnqVBqrBwysIRScU=;
	b=FsvBA985oTjzMx3kd7CYq95ocVE7oISkOHn6CA+qh0cckv3ZiVc0AXcuFLXa+7/IFjV2
	 hr3vOdSu3JErsYPr8iNLCrFjAb2J8MoPWR0NWKCPpqg4h17uVDY/n/+L6+UXB4Eul3jCF
	 IoNbwLbK2zWrarggMcWxEtGZWxHfr7wwBqicjmv9fhVVpzKr4LT+JnPLlReEdnGY9YYAz
	 FX5c0O4S0bWe61lD5xK5qHsvOOXwB7QuGwkh24NCK21f0yeWQmhPCeGTThFwSAsrjSqeq
	 WM3HCdMFS7BIrpe7jicODmyQA17Jy+2oP/az+vdqwTLiYaT26XRfV5RI6oplPTu1dLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MxXEHSGh;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3784D606A339
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 00:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3784D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MxXEHSGh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797553286; x=1829089286;
  h=date:from:to:cc:subject:message-id;
  bh=qQZ8xjK7BBIycktMc244QqIZyg7ZnqVBqrBwysIRScU=;
  b=MxXEHSGhey+NNDax23qPSpWcRmMJB7GiREYfGnv+Z1SaACJw4Zlli99r
   5v+4fnhi0dyqskqwrA3cGEZCqTtw4yePH3rp8qrgq/hjkFV9w5kpU/xOj
   bsKdBTuWmlzsqJr/NBPOjW3DRrP8ijuZ0DiIMUce3vDlPJNAEtUUnGIxZ
   iKCDvErSbtmGjxFUcJ5TGwWO8gk4A0vDtv/BjnTyMvfpKzjJrTOtgwMOh
   WxJa4iidriwDcaNMkKaP9RKptSkuZ8ni9ILJDMbKsbGzRXOY8e4Mef6mR
   eTxeLC7KmlzTdqg8g2rpJR3qU5brRYBFNOj0lVGneyrfWQfgP1kj3F7zj
   A==;
X-CSE-ConnectionGUID: yjziOlnjQr6LjU2rfif/1w==
X-CSE-MsgGUID: sWMOrlG9QmOUC6/0QOLx1g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6719804"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6719804"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 16:21:25 -0800
X-CSE-ConnectionGUID: ynad5da0SlGwYGS49zL+hw==
X-CSE-MsgGUID: ETBjZUiwTJSpjHS5iKHrDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9360403"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 17 Dec 2026 16:21:24 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeLiq-000000004LV-3rM8;
	Fri, 18 Dec 2026 00:21:20 +0000
Date: Fri, 18 Dec 2026 01:20:25 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Min <Frank.Min@amd.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Alex Deucher <alexander.deucher@amd.com>,
 Kevin Wang <kevin.wang@amd.com>
Subject: [linux-next:master 21086/22923]
 drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c:176:17: sparse: sparse: cast to
 restricted __le16
Message-ID: <20261218011617.xwn9UlYr-lkp@intel.com>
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
head:   4ec6bc80cce1534fe02ad10f031a47952b7affa7
commit: 64182f29b71531d0503cf5218c814aaa8a7a1c6d [21086/22923] drm/amdgpu: add lsdma v8 fw loading support
config: i386-randconfig-2300-20261217 (https://download.01.org/0day-ci/archive/20261218/20261218011617.xwn9UlYr-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218011617.xwn9UlYr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218011617.xwn9UlYr-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c:176:17: sparse: sparse: cast to restricted __le16
>> drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c:184:34: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c:185:39: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c:192:25: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c:192:25: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c:192:25: sparse: sparse: cast to restricted __le32

vim +176 drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c

   157	
   158	int amdgpu_lsdma_init_microcode(struct amdgpu_device *adev)
   159	{
   160		const struct lsdma_firmware_header_v1_0 *hdr;
   161		struct amdgpu_firmware_info *info;
   162		char ucode_prefix[30];
   163		int err;
   164	
   165		/* LSDMA before v8 has no firmware */
   166		if (amdgpu_ip_version(adev, LSDMA_HWIP, 0) < IP_VERSION(8, 0, 0))
   167			return 0;
   168	
   169		amdgpu_ucode_ip_version_decode(adev, LSDMA_HWIP, ucode_prefix, sizeof(ucode_prefix));
   170		err = amdgpu_ucode_request(adev, &adev->lsdma.fw, AMDGPU_UCODE_REQUIRED,
   171					   "amdgpu/%s.bin", ucode_prefix);
   172		if (err)
   173			goto out;
   174	
   175		hdr = (const struct lsdma_firmware_header_v1_0 *)adev->lsdma.fw->data;
 > 176		switch (le16_to_cpu(hdr->header.header_version_major)) {
   177		case 1:
   178			break;
   179		default:
   180			err = -EINVAL;
   181			goto out;
   182		}
   183	
 > 184		adev->lsdma.fw_version = le32_to_cpu(hdr->header.ucode_version);

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
