Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674558;
	b=mHSHzfcql3Rhzcc2/hI0dXc30+/DWHatRcS9fHeYIIeNUE2k0oru0gcVBpW2CWsBppo1
	 0LZRs5hfISVeLrdHxUYCfjCrjdme3RYDgKp8UA8gcWABxszLq46TMbDtRSdpNc7dvis9f
	 fstuIP+CfsqYUZRkGi78PaVKcfcSE5eMahaOa6dZ5iKa/ctzLhTC7j+v/WgEumjjtkcMC
	 cEEWUrThw9K4qdQx/ekmltE/hc+1wL5jdCC8H54x6Uhy4E4iCtj4cBmaXA8ZIX6nL8ANu
	 TW4cDmj7woBms78Yb4pB8nXASFaW2zZ++IHiRp5NB44oCIsClKTs4YcRdCF5H9dFCRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674558;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=GaKdaHYiWgoRjt/RvSDZVP2tdmzMUO9NePJ2mM5WUnM=;
	b=KWlbuCaEYC28rHarXONrI2ke2KMLDxw0/bliMI5O+km6M+kC7jX/XptiT8MXLFLFBt9C
	 v8dx8guN3Bj5dA1qtSBGuIVZrSz1psNNFPIeP6qh7QfCxkLY0sa9oP1c9jgL9qCFJbbxF
	 X+/iCT9VLfcf9ejxARGssEz/TxShsA5W5O6Sb/XkqBkodW5YlCoYM9Mjhcrk9hYvMCxau
	 4LF9ZCU+HvKEFnkAT1/p6SSQm1DA15c+/ERufPcZI0erXFftjznYp3sF/D5mQwtHEgnFc
	 raY6QFo82O9p++JkYeb7oiZsqbCu40RrJWJIs5QiiJO5Eq6ZBCK0QzcNuuTEeL1J3jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PC9zUKZr;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72799606A686
	for <oe-kbuild-all@lists.linux.dev>; Mon,  7 Dec 2026 20:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72799606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PC9zUKZr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796674555; x=1828210555;
  h=date:from:to:cc:subject:message-id;
  bh=GaKdaHYiWgoRjt/RvSDZVP2tdmzMUO9NePJ2mM5WUnM=;
  b=PC9zUKZrQyMAF+/EV7TJoHQ3LDhOswI/9JJAw4Zm/PNN6hKJQMUA54Cu
   DAOmSJRU2Q/OqxEjohImF7ySuFuQwZt2jKoMOknS4oV8sN7q6kMtnWyRM
   gTHkldOiiCNmh3WCEymDkeXtE3SMow8QQ3nGmMc0nfgKGljT9JD1zigcu
   0g81TRn9B3pF/FICFvnTJRMIxyvRg3HrV4mdmlKta6ijUTCXe+DmmjweK
   EUM8NdIo6ZyWG3ZP1GKXqfUSbwIX31wS7yoi24bmB1pLuvORXXXBhCFaP
   ERNcDUdUU3NZy+Iv7izc9mMUPM6S75o6dOnx8+kVvGwOT3VOS434bH4kk
   g==;
X-CSE-ConnectionGUID: ypDYz2OQQDqFkiZJvbz8Sw==
X-CSE-MsgGUID: 4yxKTNN5SR2o0ehdJEUC0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5510170"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5510170"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 12:15:55 -0800
X-CSE-ConnectionGUID: bTP2dCBTSSqmSkjy+jqh3w==
X-CSE-MsgGUID: vfvtAgxzS0iDoCVwWTIiKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14847663"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 07 Dec 2026 12:15:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaf7n-000000005dG-2Kki;
	Mon, 07 Dec 2026 20:15:51 +0000
Date: Mon, 07 Dec 2026 21:15:09 +0100
From: kernel test robot <lkp@intel.com>
To: Badal Nilawar <badal.nilawar@intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [linux-next:master 1805/17698]
 drivers/gpu/drm/xe/xe_sysctrl.c:236:35: sparse: sparse: Using plain integer
 as NULL pointer
Message-ID: <20261207211125.XWcfh20o-lkp@intel.com>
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
head:   065bc586f60ad077f3887e9d1ebf3b8b9600aecf
commit: 918e85a4f597eac1f566bfc9f315d18def8ec8d3 [1805/17698] drm/xe/xe_late_bind_fw: Add support to load Ocode firmware
config: sh-randconfig-r2308-20261207 (https://download.01.org/0day-ci/archive/20261207/20261207211125.XWcfh20o-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 14.4.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207211125.XWcfh20o-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261207211125.XWcfh20o-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_sysctrl.c:236:35: sparse: sparse: Using plain integer as NULL pointer

vim +236 drivers/gpu/drm/xe/xe_sysctrl.c

   220	
   221	/**
   222	 * xe_sysctrl_sdk_api_version - Get SDK API version
   223	 * @xe: Xe device
   224	 * @version: SDK API version
   225	 *
   226	 * Return: 0 on success, negative error code on failure.
   227	 */
   228	int xe_sysctrl_sdk_api_version(struct xe_device *xe, u16 *version)
   229	{
   230		struct xe_sysctrl_sdk_api_resp resp = {};
   231		struct xe_sysctrl_mailbox_command cmd = {};
   232		size_t out_len = 0;
   233		int ret;
   234	
   235		xe_sysctrl_create_command(&cmd, XE_SYSCTRL_GROUP_CORE, XE_SYSCTRL_CMD_SDK_API_VERSION,
 > 236					  0, 0, &resp, sizeof(resp));

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
