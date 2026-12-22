Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928965;
	b=O6MaNyzMngtbrvjcFgw9AqPwf5m+NWifSsn2RzihUlZRBA3y64quzybfXaLAEv4j6GQ8
	 l1P0P6wDGmRrlj0e9sYIBQ7OSURqhSJ2mx1Yxj7uhvHGZ9XwQ872AdBTrtP7W5qbT9B/Q
	 mI9RNWE1ekuEIxckiDdgP9Mh/nfkG5soGTYskM8xwyOSBtkM5b0QahGgsHToH5z7kBTSl
	 QIt2janNQ4r5h1B73tPxFTspKm6Y0OBKICppfCDdHjxggzGZEch2QONDyTXiPgzHc/tvb
	 klC9PvE0MzW62LCdXNjD+azDgOWo6K2gVlf5FDb1gzPyY6FNokmMd6/dLoZ2AzcOseQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928965;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=LmiG2WnHTPNTW5DZZqD2JCIOpz4k8cplhVMheK+hcn4=;
	b=3UXj/AXLL0L8aT+I+0ZxRKBYotCW0WFwwsd5TL8H/7rv44t38UR4dgD1th7qGPC9oBSg
	 q4KkbUHl0LEOC1hGoKqkZzD50nuzbHUQYqNq7v7ShgY6+28B1Z9xKtR9f5x0x7h9JITAu
	 UmBqCw39d6Ob7F2lqtMvEnmFpUDEl5PgwGKFGxvh83Wh6nCcPn2CK+yEAnptVRPBuPGy+
	 Lb9KJuZjRObu0Fu2PiOybhLM+gIfy0GtE6RoF33gLwU/ZlHULAOFqnEOAmoWDLMRjecBQ
	 PTbTC6h+ialJy8INUPePa8hpAID8mGgEhAyYxPrqlGtiB3tmfrl4C1tKm/4l/F0x9MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DU2alesy;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CDB606A31A
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 08:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CDB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DU2alesy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797928965; x=1829464965;
  h=date:from:to:cc:subject:message-id;
  bh=LmiG2WnHTPNTW5DZZqD2JCIOpz4k8cplhVMheK+hcn4=;
  b=DU2alesyP0xYvPzNmzhnwscWDCox7XDb9YGzy9ZTDTAdKqn0CRIpOT5n
   oeEMgsFp1Ba5XkpYwYUb5mJN/b9RfieUs9yHlR6aE8tiS9IMBEsU78NbN
   PeI55xk2upqj+ge+ITpMQLyRkNexXerlnkmEZV9gX26hzoHADgTHQox7x
   0oU0ynHQO7GWTHzoMSYK/SjPE9rZuX8Huf00wvnXYE2joajMF0avoEou7
   8ZT3ql+8XE4uQLh7qAQ3IjS+C+E3/bASLk/PC5jDHyWqf+mVmERX4S2zv
   eXZUxxm5YaEzRY7MW3tWxqaGI37pxQoP/PXe0hMmpN2Hsm4u8mtr14afk
   w==;
X-CSE-ConnectionGUID: uQfrHC2dRvK98wUrxyqd8w==
X-CSE-MsgGUID: +nrGOBXMRAuk+43p0S8+Ww==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6947835"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6947835"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 00:42:45 -0800
X-CSE-ConnectionGUID: oJ7GgQL8TUaciNYml5f83w==
X-CSE-MsgGUID: e5drftlOQXCTLwkeKrSAuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18900930"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 22 Dec 2026 00:42:43 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfvSD-000000000jL-0fjY;
	Tue, 22 Dec 2026 08:42:41 +0000
Date: Tue, 22 Dec 2026 09:42:04 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 1/1] kismet: WARNING: unmet
 direct dependencies detected for CRYPTO_ENGINE when selected by
 GKI_HIDDEN_CRYPTO_CONFIGS
Message-ID: <20261222093848.QFSEuoOs-lkp@intel.com>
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
commit: 77002c324012cf3931a613f828b37abe7ab4392a [1/1] ANDROID: gki_defconfig: Enable req modules in GKI
config: arm64-kismet-CONFIG_CRYPTO_ENGINE-CONFIG_GKI_HIDDEN_CRYPTO_CONFIGS-0-0 (https://download.01.org/0day-ci/archive/20261222/20261222093848.QFSEuoOs-lkp@intel.com/config)
reproduce: (https://download.01.org/0day-ci/archive/20261222/20261222093848.QFSEuoOs-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222093848.QFSEuoOs-lkp@intel.com/

kismet warnings: (new ones prefixed by >>)
>> kismet: WARNING: unmet direct dependencies detected for CRYPTO_ENGINE when selected by GKI_HIDDEN_CRYPTO_CONFIGS
   WARNING: unmet direct dependencies detected for SND_VMASTER
     Depends on [n]: SOUND [=n] && !UML && SND [=n]
     Selected by [y]:
     - GKI_HIDDEN_SND_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for CRYPTO_ENGINE
     Depends on [n]: CRYPTO [=n]
     Selected by [y]:
     - GKI_HIDDEN_CRYPTO_CONFIGS [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
