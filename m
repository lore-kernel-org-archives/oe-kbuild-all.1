Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976520;
	b=mog666gud8/T9J+y6scH3aEEDbeV/qiSHkDMq5ZZnphvLCo8PjiD+3g5Q7M0VuzJG1oC
	 NaHezMielUVteWNb/ZNHUWvpm8DrwotEzQlwdObBjmVkwS/1TLrFJPATbTyUZZsAEUb5d
	 qMhWEIjY+z2OEExFFzQPEGhpO6tEGQYIPMJeferOvGiIJh1PUo4weLBI7sWHgsAs7NRHw
	 aH6Vr0prJquejJRu5wJjRAQyu0Dabbf27gDI5XNcGlvfsMYJWjUMswYH1xbBBdq9AjSWl
	 25uWohxgYSxoxKxKo2Uo6fdwJ+vo4m7QybsvYJ64mpT4iV8RmSozhL/uMKSApJwH4Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976520;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=b8YMXljQwkeGkGfGghBY2hjFiVLWG1RmD1DglPRL6Rw=;
	b=q+D2HW+v03hAFVD2B5raUwstOtRCHvEVDAFk8oMr5QetXJeM9LiT85nrZADsjguv6VaF
	 jVokpS9Z/eRMfaWao8JoY7S6T7VVTf0RPLDWBHhD2WYtde82rQI3uStNq+p1fEErqkgQH
	 3OZD/sGe0GC1lSg9IZDAyJa9u36pG1lmr/4R8tC6KFPOy3EpPzS6WS++U/NuPeWa/FWw8
	 /DaBLDOMoJFJhf0Mc2RpVU4Q2WM2nqP6vV12HXV2uND0LvLGr6K2usG4xbbNgAtaONoiC
	 dawMhuWWbizAGOtEgIUCxr+mdt9KjWzuc8+zyRrMbBPkst5WEGjpV73hrgbJC5zYLpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GGXgm9f1;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 928B5606A6A5
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 21:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 928B5606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GGXgm9f1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797976520; x=1829512520;
  h=date:from:to:cc:subject:message-id;
  bh=b8YMXljQwkeGkGfGghBY2hjFiVLWG1RmD1DglPRL6Rw=;
  b=GGXgm9f1hkTeiV+M6kzx0eFdRFSpYxB3umPv6bUIAlKyoU/tbS78pGOc
   e8EqAN+pB9U+8tBuepTgJwp+uAU6oIgp7C6UsWEriIKzPtJBvAF4XAMan
   Q0qmLhIGNii69DBeS7WE9fVNm6GB9JMpR3gwqJXvmAC5LdFASjmoLN/S1
   ZPMV+20t70r0UJgnLGhV7PhqhmWfCV4Yikg6eily5+0mJR8BhXffp7xz0
   0PNsDkmfy4b74oEn8jIS7IS3Qzi7huacywTif0NfLcAUy7An8s32uLWwO
   Yvh8emJYP8z1/pFZiRY65Y1a8GaMzQfzXLvWfef2LPnp2DUV+MHMCg8L1
   A==;
X-CSE-ConnectionGUID: 9Pyif8M+TGmiavq7Odxvzw==
X-CSE-MsgGUID: Jjh/Pb/BRe2RyC1Cqbbleg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7092038"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7092038"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 13:55:19 -0800
X-CSE-ConnectionGUID: OiL9LgTyTxGjVowJeUgLYw==
X-CSE-MsgGUID: bwFvg9WfRj+DWPe3obnyJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="18877616"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 22 Dec 2026 13:55:18 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xg7pD-0000000013L-21zg;
	Tue, 22 Dec 2026 21:55:15 +0000
Date: Tue, 22 Dec 2026 22:54:05 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 1/1] kismet: WARNING: unmet
 direct dependencies detected for NET_PTP_CLASSIFY when selected by
 GKI_HIDDEN_NET_CONFIGS
Message-ID: <20261222224441.lOwhdMaP-lkp@intel.com>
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
commit: 30f31797fe80307598bc2502bfe2eb19b9bf13fe [1/1] ANDROID: GKI: enable networking; add hidden network configs
config: arm64-kismet-CONFIG_NET_PTP_CLASSIFY-CONFIG_GKI_HIDDEN_NET_CONFIGS-0-0 (https://download.01.org/0day-ci/archive/20261222/20261222224441.lOwhdMaP-lkp@intel.com/config)
reproduce: (https://download.01.org/0day-ci/archive/20261222/20261222224441.lOwhdMaP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222224441.lOwhdMaP-lkp@intel.com/

kismet warnings: (new ones prefixed by >>)
>> kismet: WARNING: unmet direct dependencies detected for NET_PTP_CLASSIFY when selected by GKI_HIDDEN_NET_CONFIGS
   WARNING: unmet direct dependencies detected for NET_PTP_CLASSIFY
     Depends on [n]: NET [=n]
     Selected by [y]:
     - GKI_HIDDEN_NET_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for PAGE_POOL
     Depends on [n]: NET [=n]
     Selected by [y]:
     - GKI_HIDDEN_NET_CONFIGS [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
