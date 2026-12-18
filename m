Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556952;
	b=TksNgAYlvQQdINKbFgV5MFR+tgkaczV313f1vx22Do2AasLYesaGxlaS/LyimmqYBnG0
	 hD+s/JgPqt/SVYp3/dITLdFnZnCsKw+0vWFW83Odm27SS0itO7NV0C42eftc1MIKNawKh
	 b588fjWo5vGWaRVePuaKj6b1ZL5IDEDjqlLG2PtEuTR7HGqK3gTzUF9lgyt/hbbJUCJEQ
	 5qZWo7sE5f4EPT6m3uN/nmfLX27AC3Hp3CGlnY9PaElj3ezmdvSP+3ymIcSONalIhp5RB
	 4/der0EdkLKn/0CZzGwN1NAm4mHsSx8ygwXAeX/Xo1e4r1z2gJ09s4MvPFhYv7nhS1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556952;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wl4/cVoEwT2j4cDxdrJk18IOuWdhQlyStDjOEtFOE6Y=;
	b=q/D1GcZFETtISxpQiKnUZDKx7BKKSPFbgURZQp+ifFqCZjtvlN1ODRXctFRtm73B2XUQ
	 bTWs4X8gfvoII0gRyMksxVzZV9CT/xUsDaOGXYZKf7F7wiE3ceqsqL/eTkoQMAgNDpRRE
	 nq3jVWv9Kf+PXc8fTBmc3BoBIKk+kleybRM7HHODao+COckKK9rZfDmcQG7K36TfldVb7
	 dgh0jWqqoFVME4kvMT3cseMTir55o+oV9oIl26e7Ejhex6sIxJhpeuYY9/RWjMUkubFom
	 B2wnbUGMmN1dEvlZjYDE41D8nvUk2fVCSuFJ27Goj9hzSgXb+v93n6pUdPNmUxkHdSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="bu/FcUSN";
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506C2606A32C
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 01:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 506C2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bu/FcUSN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797556952; x=1829092952;
  h=date:from:to:cc:subject:message-id;
  bh=mw3tY1bsRXebYD63xCsr8KHZ16Gsw//QGxAN6V1ukBI=;
  b=bu/FcUSNC2UFjwGzBhShnnuVFY3OrjPK0VDaIC0g324c4+1E2Y+ZtTXl
   Or937+tfl7jUonrZLoVXj+eJcBgxqmB2DNiApL9CYQLkIot8w3/7FludH
   wTZDyZBeP/6P+eY0wAhMVsDQA3Ah36pOLW+Sy2YDZe9rs+1PWR5FTjT+n
   aq1cJcUk9LbsbMkQQ+iICUQQvFIPhl46Am1R4WXA8slZ1qYTqqvFrgh5r
   a8Osp5HSYVF9C576K69S8lmET/0AJjVXZb/gOvWi3QNqqRodgbwwpa4FA
   2GBk27tAxQW1Y5vyMksxlJvAv8JytmWgc68NmJUeThGqBp7u2Uie7qWZ9
   Q==;
X-CSE-ConnectionGUID: FJuduPjbRxG+igUU+Kfl7Q==
X-CSE-MsgGUID: EyH01QDVStOZH3x7LUMEaA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="825622"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="825622"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 17:22:32 -0800
X-CSE-ConnectionGUID: 2dRbJwEOQXa6odHPlOnMdw==
X-CSE-MsgGUID: 892y4m2WRdao90WXPD7+Jg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17945052"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 17 Dec 2026 17:22:29 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeMfz-000000004Nl-0I5u;
	Fri, 18 Dec 2026 01:22:27 +0000
Date: Fri, 18 Dec 2026 02:22:22 +0100
From: kernel test robot <lkp@intel.com>
To: Mukul Joshi <mukul.joshi@amd.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Alex Deucher <alexander.deucher@amd.com>,
 Kent Russell <kent.russell@amd.com>,
 Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>,
 linux-doc@vger.kernel.org
Subject: [linux-next:master 21079/22923] htmldocs:
 Documentation/gpu/amdgpu/module-parameters:7:
 ./drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c:799: WARNING: Block quote ends
 without a blank line; unexpected unindent. [docutils]
Message-ID: <20261218021536.WXhsLkuO-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Mukul,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   4ec6bc80cce1534fe02ad10f031a47952b7affa7
commit: 61b43cf7076234a488409506a6e75e7437dedcd1 [21079/22923] drm/amdgpu: make halt_if_hws_hang a bitmask of halt points
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.1, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261218/20261218021536.WXhsLkuO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218021536.WXhsLkuO-lkp@intel.com/

All warnings (new ones prefixed by >>):

   AMD plane color pipeline
   ------------------------ [docutils]
   WARNING: ./drivers/gpu/drm/amd/display/dc/dc.h:2259 union member 'bits' not described in 'dc_probe_outstanding_req'
   WARNING: ./drivers/gpu/drm/amd/display/dc/dc.h:2259 union member 'bits' not described in 'dc_probe_outstanding_req'
   Documentation/gpu/amdgpu/module-parameters:7: ./drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c:797: ERROR: Unexpected indentation. [docutils]
>> Documentation/gpu/amdgpu/module-parameters:7: ./drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c:799: WARNING: Block quote ends without a blank line; unexpected unindent. [docutils]
   Documentation/gpu/driver-uapi:31: ./include/uapi/drm/xe_drm.h:2554: ERROR: Unexpected section title.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
