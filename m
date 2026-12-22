Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924041;
	b=ODYokMuuGYGsF43/Q83myJTyNlGRrXg57ZOoarNzoDLv8AFEJZtxzT72Z4rzVmS8IahY
	 lRTtx2xpSt4KLDxFU7bJUVKX4/JxyGNQY2kFEPq0N8fIjWOuO5w/M/2B9kCo/XxDHGW+t
	 rn9dDX3Xa+TnTbLw0K4jldGxoXG5fzBgQN4cZBwg02wd4SRGgu9IHlbop4q0oNTdF9vNJ
	 d4MNXp+Pwzc6wLKtRcwumNh0aXhzewCaJgGTW9807FgGUS+QB5ApmdoeIsZ4aovpdIkf6
	 hJeA+ZXSsKnQ6/mqHKoOXG14UOt51mf+l5x8nYGG/itcK3rGVPBf5tA3M4X/G2wZ70g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924041;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bM/nn8ql5/k1vyL/BWlrEW8S9vjUvhhrVq8C9LDWIVY=;
	b=M0v3t07g41B8qcI7S+jYafOYcBDYcFAYrPhAzIKJnloC3lFhKswXJffYkKL1IlccetbS
	 SmIaBvq87tPy1YF73+jbb87mcy6w4hdzaq6aYFl5nRwewC+/e/Bgw8hCcNO2+2Bnqxx0J
	 E+UkBz0KNy95MfhUrNtS93CnLLekpVY6JQLHS58A1Yds5DkyNqPMbMtscALG6pESY9vKv
	 bO94gWpIahjwGkOLVQh6YD3A0s9NDuYWHnbWY+87oTgYyJeeRAxy1Q8IV1R19rc/+eSNk
	 p9GOyM3MYpaIl4LqkEda5nr1lpl53wsALgwK1Q8XRKEWOohUwU54YwRNqIZngrDyMZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n4zt2ZSu;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C40606A31A
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 07:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C40606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n4zt2ZSu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797924039; x=1829460039;
  h=date:from:to:cc:subject:message-id;
  bh=bM/nn8ql5/k1vyL/BWlrEW8S9vjUvhhrVq8C9LDWIVY=;
  b=n4zt2ZSu43lVhfkkZqvqHw5e0V2/uTRQxYxyl5XZreSHHOVxoaNoRWcf
   15e+FOf/MZr3gyoewlQGNrr0DpYxube/qAm1NH/fnQVKCm/ufC6G5h1Hx
   ZFqXIC2Tm5FfcuAiUQb/bVJ1c3hpjsEe50e1N1fWIRvxzSdGy9bH2aIPl
   Rhk8gH8vhoLq+uhwarvUK85uRG6BE3jeSCSx/2lh7M26ySUq8lqXquGdn
   287SrFu5veHWDPRhPe8OUJu4GrQYCUsrHTc0fF1DYwlU6qpvkPxzMpzqD
   0URiGXQmLnqmwTup3Mh2nel7rb3WiS21ELsBoH2iIaUJZMLwvXOGN4a5S
   A==;
X-CSE-ConnectionGUID: sqgqXyOEQ3imIRdEpjKO3w==
X-CSE-MsgGUID: JpwNcA2ESxWVE96p2aOYyA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6963197"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6963197"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 23:20:39 -0800
X-CSE-ConnectionGUID: 3+od+MdsTtqTscSHLJ/MWA==
X-CSE-MsgGUID: DRKAcXjPSdC6OKrp4LOHHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="15805312"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 21 Dec 2026 23:20:38 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfuAl-000000000hT-2gUI;
	Tue, 22 Dec 2026 07:20:35 +0000
Date: Tue, 22 Dec 2026 08:20:09 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 1/1] kismet: WARNING: unmet
 direct dependencies detected for BALLOON_COMPACTION when selected by
 GKI_HIDDEN_MM_CONFIGS
Message-ID: <20261222081242.RLx8zdh2-lkp@intel.com>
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
commit: 0041f84975dcf2f25a9b508fe299a017fe0f4da2 [1/1] ANDROID: Add GKI_HIDDEN_MM_CONFIGS to support ballooning.
config: arm64-kismet-CONFIG_BALLOON_COMPACTION-CONFIG_GKI_HIDDEN_MM_CONFIGS-0-0 (https://download.01.org/0day-ci/archive/20261222/20261222081242.RLx8zdh2-lkp@intel.com/config)
reproduce: (https://download.01.org/0day-ci/archive/20261222/20261222081242.RLx8zdh2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222081242.RLx8zdh2-lkp@intel.com/

kismet warnings: (new ones prefixed by >>)
>> kismet: WARNING: unmet direct dependencies detected for BALLOON_COMPACTION when selected by GKI_HIDDEN_MM_CONFIGS
   WARNING: unmet direct dependencies detected for BALLOON_COMPACTION
     Depends on [n]: COMPACTION [=n] && MEMORY_BALLOON [=y]
     Selected by [y]:
     - GKI_HIDDEN_MM_CONFIGS [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
