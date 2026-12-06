Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599042;
	b=GD5ubCr55o+wa1AOXdHeTh0CHkykdA8ooQ33YTCjHu8Xeg1Q6FunT4+I7cfeeLucPMZP
	 U5sfzlS3iez1ffBzeHuAN9HFSGOp19nDrmyV9K/9yl1nHdw3hObIxWKSLLuhhFGo0YuGL
	 Ac666TpXt2GR1Dfz+SmltlyqkZt/ZWBV2IdNAXnla4U7XTp3ihKA8LmZMWJgeGI+MFvlE
	 DtjIPjgnr2uIrlWnIeybCHt/aUxUDdwnVyPvWos98uVfB6rT1glx2rp6ThvVWKL9TfJ4F
	 0C9eDo0RNMOjqzPDpz0U2NvLceBEw1xuR4Y/Y/DkMIXNp9ou6wc/5by1a7S4Sg4Pyjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599042;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TMH3EnQ3TTXPnJTyoV56SIpCs0Pl93XGbi7xhpE7/R4=;
	b=2mL084aEz9vzYW/RbpbtVQMi0uwnMomXtt7XGIraW2uRB0cmCcN1EXxHtev8VcT5Xtu+
	 A1so0DLVWNUgUQ2gmL2uuY38aO1zQx3/nBNrfElcy9cTEzqWH72nC/unto4wm1EXA9fg6
	 yndtiNgZ4Kk4Z/gpVgJXtSujO/JaQK4G1dl4eVZV32VRjG2PGLpJ9dYTwOfHn6fEnfLid
	 XlB2qvSNDT3dWXSBmruEOg+ByTGFb6V28lmp0dTOjlx1ntmSZrFH6y20/ENvF3JE7XAmY
	 h2XOq5s1kuGoPXVI9o5CSBan4fbCC9cifdCoJ2Lsue6y3fZnlKVg/Vy6qeW6tHr5N/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L2Q8OXYc;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D70606A321
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 23:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34D70606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L2Q8OXYc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796599043; x=1828135043;
  h=date:from:to:cc:subject:message-id;
  bh=TMH3EnQ3TTXPnJTyoV56SIpCs0Pl93XGbi7xhpE7/R4=;
  b=L2Q8OXYcrbpGfJpdMr63O1CIkX/09SXPuiVvPVstk8qWXk+ea7wjyAGa
   GeQnnuvzz59XfHJ+0WOTTyK+4QCcr8tOCip/gIzCVlXnffLGCbtbDvvlY
   +pWahyRNYFglvpDvdvytpgadM9kNLF6EbIgX9Icwy5mESqhYh4Ap8Z3aq
   1paxe2ZMO/SqHS/q/cv+CRiGfry0ppoixSsI2Klxr9FcDxZy/LwVpj0Nh
   asDyaJbSN5IXyE+s4MoI76unb08WYDiWd3ezmBhkNmR+ijWcfI2RYuLed
   Ioo6jIT9x5I4ufHjLtLxj+i3VHNSwkz/gmdKp9CovMkXPP/6lF5MyvCsI
   g==;
X-CSE-ConnectionGUID: W5L8VV7mQcu6b2PVOFTXiQ==
X-CSE-MsgGUID: 44XUeqnyTBCBEEBvz3JaBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5521380"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5521380"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 15:17:22 -0800
X-CSE-ConnectionGUID: uk28v81DTLa0QqrloHSIVQ==
X-CSE-MsgGUID: Mx7cOcaGTFO697dW6CQojA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14850834"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 06 Dec 2026 15:17:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaLTp-000000005Ei-29cU;
	Sun, 06 Dec 2026 23:17:17 +0000
Date: Mon, 07 Dec 2026 00:16:38 +0100
From: kernel test robot <lkp@intel.com>
To: Janne Grunau <j@jannau.net>
Cc: oe-kbuild-all@lists.linux.dev, Sven Peter <sven@kernel.org>,
 Michael Reeves <michael.reeves077@gmail.com>
Subject: [linux-next:master 15490/16297]
 arch/arm64/boot/dts/apple/t8122-j433.dtb: spmi@2e4714000 (apple,t8122-spmi):
 compatible: 'oneOf' conditional failed, one must be fixed:
Message-ID: <20261207000755.uqBtUc7q-lkp@intel.com>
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
head:   29beb21c21ada7207692b2d69fc58dcd15dab6e9
commit: ab8224429ddd008acbc953cf3be69261d9f9821c [15490/16297] arm64: dts: apple: t8122: Add NUB SPMI controller and PMIC
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261207/20261207000755.uqBtUc7q-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207000755.uqBtUc7q-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261207000755.uqBtUc7q-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/apple/t8122-j433.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
>> arch/arm64/boot/dts/apple/t8122-j433.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']
--
>> arch/arm64/boot/dts/apple/t8122-j434.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
>> arch/arm64/boot/dts/apple/t8122-j434.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']
--
>> arch/arm64/boot/dts/apple/t8122-j504.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
>> arch/arm64/boot/dts/apple/t8122-j504.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']
--
>> arch/arm64/boot/dts/apple/t8122-j613.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
>> arch/arm64/boot/dts/apple/t8122-j613.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']
--
>> arch/arm64/boot/dts/apple/t8122-j615.dtb: spmi@2e4714000 (apple,t8122-spmi): compatible: 'oneOf' conditional failed, one must be fixed:
   	'apple,t8122-spmi' is not one of ['apple,t6020-spmi', 'apple,t8012-spmi', 'apple,t8015-spmi']
   	'apple,t8122-spmi' is not one of ['apple,t8103-spmi', 'apple,t6000-spmi', 'apple,t8112-spmi']
   	'apple,spmi' was expected
   	from schema $id: http://devicetree.org/schemas/spmi/apple,spmi.yaml
>> arch/arm64/boot/dts/apple/t8122-j615.dtb: /soc/spmi@2e4714000: failed to match any schema with compatible: ['apple,t8122-spmi', 'apple,t8103-spmi']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
