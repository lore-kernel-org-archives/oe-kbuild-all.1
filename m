Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795917126;
	b=0EEFg/8KVVk4gtoK2pKAa+SalhZs5nwmsIVPYkjhKYTEbXzhWoSmpMjhPRWn42HdSVPq
	 rXKRntm2jCcLEhaU6VHsenpoRNt5GbiB8PEyk9eqjqTJhvOdJ9ygvmth5ccIoARwK5qhu
	 bNIR6qLMr4hR303fwDAhRylbZT36VHKuzSCOd2RPOE8bdocIQAsX8GmVrTkCsepU+9O87
	 eiMWUmg5tlKhTXKPmJbf/q6JrJcv3lTZhUVWT15LpBSOcjw+lL9Vfh2dNsN5P6QO1GjlB
	 DNDDDOjCAl4leHu0ZJAyc6yb61drhYo9HQ9gIygVQHgZ/xxdIZ7lDA0jh1RzZWGDpAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795917126;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bKrGWhaQK5z61v5BX1x0ZjRpTah8RiL9sBrP0IV56Ds=;
	b=QRBjtVGKAnWB4gL9WHSqjmFCzaXIHnFcZgerRb+1Le9h1S3XuXy6X3Y+dOqHK/aAf8v8
	 R7/dpB79ty68FafuKsLiN5v+aqvb15fZXGEbbraDQXj/ByG3sBT4WDP/ZJCsaS5haqyLn
	 7BK+GH4hwtqKSL2Rd4v4ad4N2MSpc1rCK6JLcwBz0TrMvMZvtQJikYB0vELcXpd08KW5m
	 ZfACaKnXADpcPhTv5/fRtLgcPG3JULEdzWGkwMd4+uNyVtcX8F4irLn9OdYkiMUWnvFTU
	 Nk0ycXtEGAQhibsPgmlaqdqX2dRL/x2nqjhFQE3o1y2OjQTMYK8UaAabqKnDtu3dM5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aclsaSc+;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71909606A32C
	for <oe-kbuild-all@lists.linux.dev>; Sun, 29 Nov 2026 01:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71909606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aclsaSc+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795917125; x=1827453125;
  h=date:from:to:cc:subject:message-id;
  bh=ZkCzM8cevkA0j0kgRXD5IjufDA4+NcoqFmAgSodsz04=;
  b=aclsaSc+W4X5bPmCxBq5GwudgW7e8BJ+YhBwsC/M9h4wafpxhbbDcGLD
   xEUSiFIkMmTKtFP8zpzeMIU9xoCLX5nr0cwxyrURL/gFt1N7QF2LNhu4M
   wEZcCmTYD1C3B8HA7WkbUpRPKYrNfx+GxqIyUK60pSKO5R1QnnjmXF2Vm
   kAIVVN3CRQP8xMkG3a2j0XUzeCZ5Jjj+4zV0haGeq6ZAbrbkmJ4L2XVgl
   kJodNptkyfuuws3cJP0twAfTkhRqHW2SQaa7OfncKSTTeyC7yIlj/EPGH
   XQit3ucmGdulrqX1WE/MatJeHkZAvToi5qmMngGYIwhUTtaUzPgfQMT6U
   Q==;
X-CSE-ConnectionGUID: NsJbRVfjQPeFYzeOJM9qiA==
X-CSE-MsgGUID: 5a3FKax6Qn+YFIhIDT63MQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4675285"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4675285"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 17:52:05 -0800
X-CSE-ConnectionGUID: yIhibjStRLevxbBUmRIrsg==
X-CSE-MsgGUID: nPaerW+lQWywrd3SBFPrsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="13188200"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 28 Nov 2026 17:52:04 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXU5B-000000000u2-1neV;
	Sun, 29 Nov 2026 01:52:01 +0000
Date: Sun, 29 Nov 2026 02:51:09 +0100
From: kernel test robot <lkp@intel.com>
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-media@vger.kernel.org,
 "Bryan O'Donoghue" <bod@kernel.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [linuxtv-media-pending:next 235/284] camss-vfe.c:undefined
 reference to `clk_set_rate_range'
Message-ID: <20261129024745.kWnbfDxS-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.linuxtv.org/media-ci/media-pending.git next
head:   fb8b2c10a588f1384b98280b1c32307da9db4747
commit: b3c9799138d8b822b49fee12dce25a6a605ffb5c [235/284] media: qcom: camss: share VFE clock sources by the highest rate
config: sh-allyesconfig (https://download.01.org/0day-ci/archive/20261129/20261129024745.kWnbfDxS-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129024745.kWnbfDxS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129024745.kWnbfDxS-lkp@intel.com/

All errors (new ones prefixed by >>):

   sh4-linux-ld: drivers/media/i2c/tc358746.o: in function `tc358746_probe':
   tc358746.c:(.text+0x1d2c): undefined reference to `devm_clk_hw_register'
   sh4-linux-ld: tc358746.c:(.text+0x1d38): undefined reference to `devm_of_clk_add_hw_provider'
   sh4-linux-ld: tc358746.c:(.text+0x1d3c): undefined reference to `of_clk_hw_simple_get'
   sh4-linux-ld: drivers/media/platform/qcom/camss/camss-vfe.o: in function `vfe_set_clock_rates':
>> camss-vfe.c:(.text+0x1394): undefined reference to `clk_set_rate_range'
   sh4-linux-ld: drivers/media/platform/qcom/camss/camss-vfe.o: in function `vfe_release_clock_rates':
   camss-vfe.c:(.text+0x1478): undefined reference to `clk_set_rate_range'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
