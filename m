Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464562;
	b=lU6jL+QtKcdaurGPfIr1nsUrR2my218SorCMOsEfFx70ImNfVe+hDL6V5kR8Tuz1nLHh
	 kQvHcv+7GIL3wlYddCDFnOS2iQYSqoavrLt+msJA4gszAUk+dxHkHqHfrCr8Ur9ZPxice
	 hyo9lnu09QkT9jHbCvsAw6V9I4l0aU7JBeKDFDFHmmjfE9IefagIHncLxtqTbrPQYUlQr
	 v/euwRHorNiYRvlRvE4yOXlRbjrZ/r2Yt5rznC9aGQ4vGWMmQydjgj5Cw8JP/6uebtFEA
	 tAwzAj2LyYlivdGQmYk1eqn6e8k0lT+bPwRZDRVr9x1JrgVlV05iHplm1oGMu0DbcWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464562;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=DHA1eGK2GOEsX6XJHm0Rd7tn89eWamEFM/Pzrn8Z4hw=;
	b=x8YjhS8ixgLm5KXMFN5lU24c9P1l/LqJUW9eFY8A5LWxE7yziPw41XL7WlTZnMQYzJiI
	 MV9S7oOCbSatSqWlEiGN4DhsE3i6e30JBStFfechtSJmDcVHPJJ1TiUrIB9X06TpMYQ+8
	 35+XG708X9nzRtpnj57BR2IyTQhvnXNtyo4UXdkB2KgSSrf/hq4lcLzx8XncDOhu8iovP
	 r9skMiju+n8tiYw8/JWP1mvx6a0IpT8GZnvAeyQ512DOlBp6PEHHjl33NTzN97v3pnlpf
	 aR7DqeiBh10YtotvmnF7oJpNCNPuuQeBeYHKKjqjWjRTxwfVSzoOpsNLSZqhmPyBy5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Se9ofpjo;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50187606A681
	for <oe-kbuild-all@lists.linux.dev>; Sat,  5 Dec 2026 09:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50187606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Se9ofpjo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464562; x=1828000562;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=DHA1eGK2GOEsX6XJHm0Rd7tn89eWamEFM/Pzrn8Z4hw=;
  b=Se9ofpjoRjdj9KTJfQ8fHt8KV4KT8i3Lc5BeExa9C7IlJUPtiJUXxaS8
   9uBIDTDyP+5nY1xO8bzIrlxd5JqGoC17m5EPQ8KzuXUIFCZCZnzPqPlQA
   7Uc93ns3kEY74Wyk4xccGjCARQehnnutvtxl2Ym99rdN/GMdKsUnuim9Y
   /tnxq1bZJJs3YHYIy1HfbMtp9iY9SbPIC/zJ9fcAT09J0J8xLlqhQMpot
   ZpMn9gxhYij/DhnbY87tYHyOEd+41UWU/GDMocy2AIbf1CBNSPDBR+yUr
   iirg/zBuMM9kNXMysQJ/j6bDnKPSlv1eMTDjF8NKLJM9cow1YSS714cdg
   A==;
X-CSE-ConnectionGUID: v6turND4Sxuw8jUj6mvGeg==
X-CSE-MsgGUID: pecaBn0nQO632Xj1Ke3MMw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5457046"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5457046"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: 2evZvCyiSw626mXqoOxB2w==
X-CSE-MsgGUID: WHEbuce+TrqmQe0Unp7ZmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14169171"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUm-00000001m1q-45kE;
	Sat, 05 Dec 2026 09:55:56 +0000
Date: Sat, 5 Dec 2026 17:55:31 +0800
From: kernel test robot <lkp@intel.com>
To: Jani Nikula <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: oe-kbuild-all@lists.linux.dev, jani.nikula@intel.com
Subject: Re: [PATCH 4/8] drm/intel-display: introduce new kernel module for
 Intel display
Message-ID: <20261205061118.wPbQLc5V-lkp@intel.com>
References: <89d3ef4c53e7e69db6fc39f6a54631af4086c20b.1796304421.git.jani.nikula@intel.com>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <89d3ef4c53e7e69db6fc39f6a54631af4086c20b.1796304421.git.jani.nikula@intel.com>

Hi Jani,

kernel test robot noticed the following build errors:

[auto build test ERROR on 510efc2b4932f99250fd283990d633498e301ce2]

url:    https://github.com/intel-lab-lkp/linux/commits/Jani-Nikula/drm-xe-Enable-unclaimed-register-detection-on-xe-for-pre-LNL/20261203-153053
base:   510efc2b4932f99250fd283990d633498e301ce2
patch link:    https://lore.kernel.org/r/89d3ef4c53e7e69db6fc39f6a54631af4086c20b.1796304421.git.jani.nikula%40intel.com
patch subject: [PATCH 4/8] drm/intel-display: introduce new kernel module for Intel display
config: nios2-allmodconfig (https://download.01.org/0day-ci/archive/20261205/20261205061118.wPbQLc5V-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205061118.wPbQLc5V-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205061118.wPbQLc5V-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

   drivers/gpu/drm/i915/display/intel_rom.c: In function 'pci_free':
   drivers/gpu/drm/i915/display/intel_rom.c:88:9: error: implicit declaration of function 'pci_unmap_rom' [-Werror=implicit-function-declaration]
      88 |         pci_unmap_rom(rom->pdev, rom->oprom);
         |         ^~~~~~~~~~~~~
   drivers/gpu/drm/i915/display/intel_rom.c: In function 'intel_rom_pci':
   drivers/gpu/drm/i915/display/intel_rom.c:101:22: error: implicit declaration of function 'pci_map_rom'; did you mean 'pcie_caps_reg'? [-Werror=implicit-function-declaration]
     101 |         rom->oprom = pci_map_rom(rom->pdev, &rom->size);
         |                      ^~~~~~~~~~~
         |                      pcie_caps_reg
>> drivers/gpu/drm/i915/display/intel_rom.c:101:20: warning: assignment to 'void *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
     101 |         rom->oprom = pci_map_rom(rom->pdev, &rom->size);
         |                    ^
   cc1: some warnings being treated as errors
--
   drivers/gpu/drm/i915/display/intel_display_device.c: In function 'probe_gmdid_display':
>> drivers/gpu/drm/i915/display/intel_display_device.c:1534:16: error: implicit declaration of function 'pci_iomap_range'; did you mean 'pcim_iomap_range'? [-Werror=implicit-function-declaration]
    1534 |         addr = pci_iomap_range(pdev, 0, intel_reg_offset(GMD_ID_DISPLAY), sizeof(u32));
         |                ^~~~~~~~~~~~~~~
         |                pcim_iomap_range
>> drivers/gpu/drm/i915/display/intel_display_device.c:1534:14: warning: assignment to 'void *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
    1534 |         addr = pci_iomap_range(pdev, 0, intel_reg_offset(GMD_ID_DISPLAY), sizeof(u32));
         |              ^
>> drivers/gpu/drm/i915/display/intel_display_device.c:1542:9: error: implicit declaration of function 'pci_iounmap'; did you mean 'pcim_iounmap'? [-Werror=implicit-function-declaration]
    1542 |         pci_iounmap(pdev, addr);
         |         ^~~~~~~~~~~
         |         pcim_iounmap
   cc1: some warnings being treated as errors


vim +1534 drivers/gpu/drm/i915/display/intel_display_device.c

69d439818fe501e Matt Roper  2023-05-23  1524  
12e6f6dc78e4f4a Matt Roper  2023-05-23  1525  static const struct intel_display_device_info *
1a6330df069f90b Jani Nikula 2024-11-11  1526  probe_gmdid_display(struct intel_display *display, struct intel_display_ip_ver *ip_ver)
12e6f6dc78e4f4a Matt Roper  2023-05-23  1527  {
1a6330df069f90b Jani Nikula 2024-11-11  1528  	struct pci_dev *pdev = to_pci_dev(display->drm->dev);
fdf531b80345aa0 Jani Nikula 2024-05-22  1529  	struct intel_display_ip_ver gmd_id;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1530  	void __iomem *addr;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1531  	u32 val;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1532  	int i;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1533  
d1dc0c08e251728 Jani Nikula 2026-05-05 @1534  	addr = pci_iomap_range(pdev, 0, intel_reg_offset(GMD_ID_DISPLAY), sizeof(u32));
12e6f6dc78e4f4a Matt Roper  2023-05-23  1535  	if (!addr) {
1a6330df069f90b Jani Nikula 2024-11-11  1536  		drm_err(display->drm,
1a6330df069f90b Jani Nikula 2024-11-11  1537  			"Cannot map MMIO BAR to read display GMD_ID\n");
ae6daede02d2a31 Jani Nikula 2024-05-22  1538  		return NULL;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1539  	}
12e6f6dc78e4f4a Matt Roper  2023-05-23  1540  
12e6f6dc78e4f4a Matt Roper  2023-05-23  1541  	val = ioread32(addr);
12e6f6dc78e4f4a Matt Roper  2023-05-23 @1542  	pci_iounmap(pdev, addr);
12e6f6dc78e4f4a Matt Roper  2023-05-23  1543  
bf9e1bdaf125f8a Jani Nikula 2023-08-04  1544  	if (val == 0) {
1a6330df069f90b Jani Nikula 2024-11-11  1545  		drm_dbg_kms(display->drm, "Device doesn't have display\n");
ae6daede02d2a31 Jani Nikula 2024-05-22  1546  		return NULL;
bf9e1bdaf125f8a Jani Nikula 2023-08-04  1547  	}
12e6f6dc78e4f4a Matt Roper  2023-05-23  1548  
08b970ab01c94e9 Uma Shankar 2026-02-05  1549  	gmd_id.ver = REG_FIELD_GET(GMD_ID_DISPLAY_ARCH_MASK, val);
08b970ab01c94e9 Uma Shankar 2026-02-05  1550  	gmd_id.rel = REG_FIELD_GET(GMD_ID_DISPLAY_RELEASE_MASK, val);
08b970ab01c94e9 Uma Shankar 2026-02-05  1551  	gmd_id.step = REG_FIELD_GET(GMD_ID_DISPLAY_STEP, val);
12e6f6dc78e4f4a Matt Roper  2023-05-23  1552  
fdf531b80345aa0 Jani Nikula 2024-05-22  1553  	for (i = 0; i < ARRAY_SIZE(gmdid_display_map); i++) {
fdf531b80345aa0 Jani Nikula 2024-05-22  1554  		if (gmd_id.ver == gmdid_display_map[i].ver &&
fdf531b80345aa0 Jani Nikula 2024-05-22  1555  		    gmd_id.rel == gmdid_display_map[i].rel) {
fdf531b80345aa0 Jani Nikula 2024-05-22  1556  			*ip_ver = gmd_id;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1557  			return gmdid_display_map[i].display;
fdf531b80345aa0 Jani Nikula 2024-05-22  1558  		}
fdf531b80345aa0 Jani Nikula 2024-05-22  1559  	}
12e6f6dc78e4f4a Matt Roper  2023-05-23  1560  
1a6330df069f90b Jani Nikula 2024-11-11  1561  	drm_err(display->drm,
1a6330df069f90b Jani Nikula 2024-11-11  1562  		"Unrecognized display IP version %d.%02d; disabling display.\n",
fdf531b80345aa0 Jani Nikula 2024-05-22  1563  		gmd_id.ver, gmd_id.rel);
ae6daede02d2a31 Jani Nikula 2024-05-22  1564  	return NULL;
12e6f6dc78e4f4a Matt Roper  2023-05-23  1565  }
12e6f6dc78e4f4a Matt Roper  2023-05-23  1566  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
