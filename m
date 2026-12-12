Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058965;
	b=zF1CFolGHPO7aujGxppmmusJnqBqq9pUNMm9V37nosBEDFepjmUPa88BFjsRAePRlT5F
	 P/aJA1ndJqpc+TbuuqUDmNAm3Z5I9KIyMyUT2QgexKL07za8ups5/rJEmqAIDxACkoq2l
	 227BdzQQ06wGhnmrOwxHUR86FbZI8gxs7e9yQKAxq99DioXHrB4lHWYGd1FW3hrSmVMdA
	 YTINzwDL+YlTNJxeNdFN8SIV6cHnHKI7+9tGJS+00aq9sqjCI0qHmBnwo3DSVhevyqzNX
	 JQ7KS2TaGfrlsRA4K+JjKH/MeTXZNpOpISVWdb0cMHIF5Z+pdPJjK9oBbmDMM6SVdhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058965;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qYRZebfkYxPXz+grkyONmAjE3h2htl7qXNQqAZBUO7E=;
	b=wmpLY4f3FGSXllnpevyeiEG0o2zUz3RgFUJbQJv3dNcAwCFkDCyUjFSW+O0D6RtQG27A
	 WBuOUW1P+wEGTjo9WG9cN0g/Sce9z5Wmq9cOE9v+XCRxEDB+jKj6USjeO1rSnherNOC2m
	 omjqJLLftnShpxdpRTucykgzB3r5JUxvfWCZlygbHcJtJMSejyeQmneIgyCtmAlUeNQjB
	 +53CUiSwBw+dqFOu2jMSOAvvDzjJ+flHCuf4Amn80myrtQJcfqTQxY41UHSuSLj3dD3Wu
	 vl7n9NWsdAvP806xegFDPrE1OqIRJV7UuTJV0BkPAU+F1lOts7LNzJUZRh6Oc5W6FFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EQzZ+YzS;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC862606A327
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 07:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC862606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EQzZ+YzS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797058965; x=1828594965;
  h=date:from:to:cc:subject:message-id;
  bh=qYRZebfkYxPXz+grkyONmAjE3h2htl7qXNQqAZBUO7E=;
  b=EQzZ+YzSTtOOzt3hdsF51NbUw/nEXtwoDalfPLWXmh3oneI6DKGi2ZL/
   GlU3QB4D1rC+4snGG8HK24AGC5yTNf7CSFroKubo4iLUh7MEyyDSA6lRl
   rOGyDnF7gf03w2p7pTz82cTy1v3bL6laOvb6hpnXYm2ouaKWFiRCF+BuA
   wdX3uKX03ADqWrRbv1jQLg5sYYm8R/EUZL7bJZxCSpk++9YfKSnOADrH6
   tfDa0DdB7WfhagTUDp02vEfnmzHPiRtFvUH4G99+FX5V/n43k5uk7OzDe
   zgSxUtrsWoxfROunMSRfYtow3bhIiwjIMhkJzTMvuIokn5f764F7bKpP1
   w==;
X-CSE-ConnectionGUID: LmOSLsdvQkSAH+vrVnssnQ==
X-CSE-MsgGUID: 8KlORVWtRC+YkJ3LZe2AUw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5980156"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="5980156"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 23:02:44 -0800
X-CSE-ConnectionGUID: 6PR0uuScSqWbL8iuU5Cqsw==
X-CSE-MsgGUID: Wp00B3LYTT+jQ7GunUcTRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="15856004"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 11 Dec 2026 23:02:43 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcH7v-0000000027U-3bc7;
	Sat, 12 Dec 2026 07:02:39 +0000
Date: Sat, 12 Dec 2026 08:02:06 +0100
From: kernel test robot <lkp@intel.com>
To: Elson Serrao <elson.serrao@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Bjorn Andersson <andersson@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>, linux-doc@vger.kernel.org
Subject: [linux-next:master 14822/20321] make[3]: ***
 [Documentation/devicetree/bindings/Makefile:26:
 Documentation/devicetree/bindings/soc/qcom/qcom,eud.example.dts] Error 1
Message-ID: <20261212075836.ZhUWW6Gd-lkp@intel.com>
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
head:   b9e6e52465c9671bf006314041a9f8fd5277f9b1
commit: 931e632655ccd9737e76a51769c2b774145246be [14822/20321] dt-bindings: soc: qcom: eud: Add per-path child nodes for UTMI routing
config: microblaze-allnoconfig (https://download.01.org/0day-ci/archive/20261212/20261212075836.ZhUWW6Gd-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212075836.ZhUWW6Gd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212075836.ZhUWW6Gd-lkp@intel.com/

Note: the linux-next/master HEAD b9e6e52465c9671bf006314041a9f8fd5277f9b1 builds fine.
      It may have been fixed somewhere.

All errors (new ones prefixed by >>):

>> make[3]: *** [Documentation/devicetree/bindings/Makefile:26: Documentation/devicetree/bindings/soc/qcom/qcom,eud.example.dts] Error 1
   make[3]: *** Deleting file 'Documentation/devicetree/bindings/soc/qcom/qcom,eud.example.dts'
   make[3]: Target 'dt_binding_check' not remade because of errors.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
