Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157359;
	b=0d0tRPHQzywyDueFN2exOI/c+eQDabXipCaSjcbAmyw+NijHeeuqsfzScFbQ1FIuGPbD
	 mgRPLcvN79wpW2GQeINZes9XOR0KJqX4Xxc+7AnmxiTUK+PbLv6RbxQCUPQ/FLVIzwQSh
	 sJBk1241e675AX3wHH9eRWT7wiuPTadYrp988Q/dqlGp7L76uzWeJUbyvVanUGbcMzks2
	 IwdoP6MjRNQmj/YI704CT6gvztP6s1hioS6liEt90yo+sbih4zwNQ0sr7eBboTvYtafaQ
	 QTV7X3lN/wuwKnTYZT0NbP4ShcmDThWaVuYokyG+kscJMgd4U8JPHwlpnB/K1c+g9Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157359;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=PzjFYJMzVU+DoDpSNwWSqaEsXYvfFEEUjv2O5jyU9vY=;
	b=z189NWJX7D9IQJTLHi3GEuXn6gx0uNCLL49eKR2EuBrPiTkC60PdJ4V3CpZjiGPJZXEQ
	 xrufK2GdQXG9mkr8Mws3uwpEMEOXiknJXEM2rNDVbDNp8I6bFcoxgNCI3mRW7eFXEUxwn
	 lvo9TMydT4YtyjNT+QuUXtCRX1dCAczZfY4rKy4HD5780ydvU/Bze9KZRbChf1izMw2eK
	 iUQ+XbydeoR+QaJgwnP1O66/SODFE+i6tH3GMMfMeG/7xcXO0GmLlIXl6q/IJdd8K6bAK
	 ycfgaymsEwPCiTz/8oi/Vj2gNuzXghNMIpt4KwOBAPFJFNyhnDwnO9qUBBr16jvlq6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZZXF1hLO;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D43D606A31A
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 00:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D43D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZZXF1hLO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798157358; x=1829693358;
  h=date:from:to:cc:subject:message-id;
  bh=PzjFYJMzVU+DoDpSNwWSqaEsXYvfFEEUjv2O5jyU9vY=;
  b=ZZXF1hLOM6TRLk8exTOf+23N1GKX9DuZZ31dTbBNWwVp1593UpnaQR16
   MBvBYr9qsefm0cs6cTydXXDP/XFEZW9UKY2Mhj/Doj5L2bIJp4lOVme+c
   AlgwKIK1aMsCxiq5EnlWAHOfw1Rjnllp6aJEzkHwLV01DK2fQc595dELb
   YmukRa2CmwZTR0h2Z46Z0Y3xHWOEfNAWe4nRX76wQVzDRJ64uR/ZwbB/b
   T+WFKLm9w6yKQQoDSg5rjpmh4Ev0XCxUiZN3YfPWhUi++1554HTyeubja
   cnPgGE8h16R1oO21HTC+jKnGWp6X1/a7jLa9LQnjjfE/ZyhrGN0j7Yj+D
   w==;
X-CSE-ConnectionGUID: U0QHxeXvTQ6OC4jgt1cXoQ==
X-CSE-MsgGUID: sMMFXbIBQKyxOdBryreNSA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7186854"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7186854"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 16:09:18 -0800
X-CSE-ConnectionGUID: o39VF/N4RsSrkvAcZVeJkg==
X-CSE-MsgGUID: piJYoFeUR4yoO+RNUDou3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19398775"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 24 Dec 2026 16:09:17 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgsry-0000000024h-2qzA;
	Fri, 25 Dec 2026 00:09:14 +0000
Date: Fri, 25 Dec 2026 01:08:51 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 20/84]
 drivers/spi/spi-atcspi200.c:402: undefined reference to
 `spi_mem_compat_data_dummy_nbytes'
Message-ID: <20261225010056.gj6fSnYl-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/miquelraynal/linux-0day.git macronix/upstreaming/spi-mem-cycles
head:   f3ae4ecf33642ae2cfbdf230fab1a66d39f74d44
commit: 4e925efb87ee599ad6f8aebc4435c10e02b2b63d [20/84] spi: atcspi200: Consume dummy cycles directly
config: powerpc-randconfig-2000-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225010056.gj6fSnYl-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225010056.gj6fSnYl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225010056.gj6fSnYl-lkp@intel.com/

All errors (new ones prefixed by >>):

   powerpc-linux-ld: drivers/spi/spi-airoha-snfi.o: in function `airoha_snand_exec_op':
   drivers/spi/spi-airoha-snfi.c:973: undefined reference to `spi_mem_compat_dummy_buswidth'
   powerpc-linux-ld: drivers/spi/spi-airoha-snfi.c:974: undefined reference to `spi_mem_compat_dummy_nbytes'
   powerpc-linux-ld: drivers/spi/spi-atcspi200.o: in function `atcspi_mem_supports_op':
>> drivers/spi/spi-atcspi200.c:402: undefined reference to `spi_mem_compat_data_dummy_nbytes'
   powerpc-linux-ld: drivers/spi/spi-atcspi200.o: in function `atcspi_exec_mem_op':
   drivers/spi/spi-atcspi200.c:189: undefined reference to `spi_mem_compat_data_dummy_nbytes'


vim +402 drivers/spi/spi-atcspi200.c

   398	
   399	static bool atcspi_mem_supports_op(struct spi_mem *mem,
   400					   const struct spi_mem_op *op)
   401	{
 > 402		int dummy_nbytes = spi_mem_compat_data_dummy_nbytes(op);
   403	
   404		if (!spi_mem_default_supports_op(mem, op))
   405			return false;
   406	
   407		if (dummy_nbytes < 0)
   408			return false;
   409	
   410		return true;
   411	}
   412	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
