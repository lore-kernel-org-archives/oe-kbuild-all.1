Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556537;
	b=Elu2X4PIzxWYym8XSRGOIQ/K7Ucy/Lg3YTxhlLa9VQiQCTBjC4EQDWpXe8RUb2InPAtz
	 v6mhYVPDBwtb/wk1N4YOUWGwX1FU59cIFhU+A5KBBQpa0tMWZF4bg1yYV3N1103krr25A
	 grrQY0ShDoLx0YLbxOAS0/TgbY4JseKWU2HtiITrfu0t3UCLPI+nKSnheYjYtFcEERUo5
	 KznT7drhfxLzcuAQFrd3dRTtMeH+Ke4d9wmTj8gLS9dMu1gt94tGRzVmymyzr0npEaM2X
	 +77qmZx4oGJgGl5/GAd25RQa+hmMnoiBLWvS8v28f9VII1MwTGaTT1m6BhhTbH029Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556537;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=W+J7U22ICREph2VztVUaFJb7AQ85Iy+7+UcqUj0xCWc=;
	b=ZB1YNIWj33KXyWGNsjl+9IxhUuy+dUv/OPlnKKNh9GmLWFGrelhsaGaUpi0J9pRsscGr
	 ixBhiqs+QARmAj0QFAJRJXWDnpAQEpJJfkIL43UMLYMTPFny66VeJAUQfjpFfqoQUunA4
	 oHFYrSyZsJNWvcdNpaeqk2c/56saY8a+U025QMqg7PUGcFxSJZLoen9s5PYQRKSDOLrOr
	 yMq5qHeiIARn5qFs2fmsPTDzxnOrzw/nM01H/l97g+GOupGjPOYBvI+yJbzJvybJaKu2c
	 xfDVptYdwRiSXhnQnllXW0POTBgYCbHUL+lkCuzLzWUzQq9sc36TOm+z5SqECjdcPBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EzjKsWDo;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9BF6606A333
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9BF6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EzjKsWDo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556537; x=1828092537;
  h=date:from:to:cc:subject:message-id;
  bh=W+J7U22ICREph2VztVUaFJb7AQ85Iy+7+UcqUj0xCWc=;
  b=EzjKsWDoHedWArrWZlQzTCMWlC2EKycBATQQEzDnCMV/X4Ql4me/gxX2
   3xl9RyApiD3rqbYJKUgcplaeUMW0pOx3NT95+JbRHsARdrdNuETaBNtFX
   z6QyU5WMuG3utic49dUXXCnDVEM+j0vSO4bnM8CH7IF0ld0jhDPR9svsG
   mffDX8FK7yn/Hiq9kWmQp4GhFClOBw5wtDf6q2vfzQkLjwxfUMr3i73OS
   OWIhiuVKrYva/xWx3O+6CwIV4aCGXDoPMYzugNpBL/6bNf1nswE47ls9+
   EB/SH1X9s7oSsT/w5hX12d3ZXo7zs888KaSt4LAyvi88D94Zo8ZVuW3qT
   w==;
X-CSE-ConnectionGUID: X5ZS8lLwStGzYO4JFLFFaw==
X-CSE-MsgGUID: yDpl0pXQQ3SvaLWXT6bY4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393281"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393281"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:55 -0800
X-CSE-ConnectionGUID: LlK66oMtTOGB9mThIsBvzQ==
X-CSE-MsgGUID: uCkpX9TbTKeVvp+FqeC7zA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930774"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQF-000000004ut-2a6H;
	Sun, 06 Dec 2026 11:28:51 +0000
Date: Sun, 06 Dec 2026 12:28:36 +0100
From: kernel test robot <lkp@intel.com>
To: Victor Skvortsov <victor.skvortsov@amd.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Alex Deucher <alexander.deucher@amd.com>,
 Lijo Lazar <lijo.lazar@amd.com>
Subject: [agd5f:drm-next 320/345]
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c:37:12: sparse: sparse: symbol
 'amdgpu_virt_table_name' was not declared. Should it be static?
Message-ID: <20261205081416.T33dO2oY-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://gitlab.freedesktop.org/agd5f/linux.git drm-next
head:   43ddf7887581fc59f762454741f2c69177f763a3
commit: c2b34036cefa7c072227b42d98106040b94da871 [320/345] drm/amdgpu: Refactor virt_xchg structures
config: um-randconfig-r2302-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205081416.T33dO2oY-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project c99f32ca9e5361a2006927ca6839a4eb93832d0e)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205081416.T33dO2oY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205081416.T33dO2oY-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c:37:12: sparse: sparse: symbol 'amdgpu_virt_table_name' was not declared. Should it be static?

vim +/amdgpu_virt_table_name +37 drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c

    36	
  > 37	const char *amdgpu_virt_table_name[] = {
    38		"IP DISCOVERY",
    39		"VBIOS IMG",
    40		"RAS TELEMETRY",
    41		"DATA EXCHANGE",
    42		"BAD PAGE INFO",
    43		"INIT HEADER",
    44		"LAST",
    45	};
    46	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
