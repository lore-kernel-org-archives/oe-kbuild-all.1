Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798787798;
	b=qNr6hj2hTCK4EcNH31j3u3AcfxjCc1+BCxJI+pMbym72rAo2o7vmtm1CHGcegBFZW0gA
	 jZZZV1Ji830GxhzoWr0a5A9/MFwHQkjgzUiZ/Qaq+kNT5XWZkCUdLxARc2UBNmn7MjBre
	 2Kjxtrp9AgQnkyuh2E3bPxeLNoake1z2kKg7wHyBUO8yD9GNC6BTEyuk8Ytl7YoDfIOSx
	 CjhJoAKLS4POFWuiGRZG9kw1K+rCtWeACMe0DtcSLYYAXk6q7qnvLXsVLVqoNxavcW7fX
	 6+9pPTs673XABQ9GB4Xk2Qj4+YoYmv4fK3fiaHy1O7k7/39Kho4TRkE5uSJrE+t0vxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798787798;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Ge7NPvwWsw0TleJ7HMKke5FZjZ6uo25cBnIPlziqcfQ=;
	b=En0wdUu21f1QH4yyuRQ6xaytetrZ6ica3mjqWqfOwjeTBXZLqSSQbOyh0N16l1KOk84B
	 Cvx1M0OziWmWh9z1R9WoEgCmEDyB3qo99UFoTbtpN8J3/NEv++NYeVeU6WfSSmt7cECnc
	 ecpKmVBpHiBTOYmA4lN+8NWasu3LF4zjE6ybhHtT7kzTHWdYbaPJSU3iKa2tG44X6kKtO
	 9S2WUW+dczkU/6hiKyHis67gCh05/ulhACoKzg+ZzDjaQQ+K48Xaq8wCJt0spY8XIXwir
	 gMc2SPusixQDIhM2S2WcDwa+L1ml8GUnIUFAaFfh/NuEOreXwKdMxE4U4vAdSvsfsXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="DTsFh6L/";
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DBB6606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 07:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DBB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DTsFh6L/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798787798; x=1830323798;
  h=date:from:to:cc:subject:message-id;
  bh=Ge7NPvwWsw0TleJ7HMKke5FZjZ6uo25cBnIPlziqcfQ=;
  b=DTsFh6L/ruNutSeZ4cjMJimc2xLog5ATNLl10lywuaQbcphwp7BMI778
   yz3O9RM3G7zuYmBEo1lWyWdkn5vPiSWCzQUYs2ucI/0HgtkLr/bcsvGi6
   sum8yZKuddPKUg2rMjzQxbAZlt3wu1llKjQRB/vozqgaea+5oOtYxAPeM
   ZkKfvVA+U9dMk47jOQWzZdVYAijwZx0M5CtIgwkHaj5KQanMXFYWOuCB9
   eSe+fBJ0OGsrsEdrUbNYYNALCBbdvgoXlWHy/8MIs9lN04ekI5tttyKTc
   2iWQDhgZrvN7Sok3MHtXX5IcATc35kkBDeHHK9ULjVu10VjDDtiCrhi5c
   Q==;
X-CSE-ConnectionGUID: negfp7A0Qq+VxF2nRAomUA==
X-CSE-MsgGUID: 2j92+mlOQF+BJJFU0vskRA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7568806"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7568806"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 23:16:38 -0800
X-CSE-ConnectionGUID: D33sVFuYTgOBfUQx26AMtg==
X-CSE-MsgGUID: sB3GYZufQl2sGCp5TBkeLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21079435"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 31 Dec 2026 23:16:36 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjWsM-000000000qJ-1QNQ;
	Fri, 01 Jan 2027 07:16:34 +0000
Date: Fri, 01 Jan 2027 08:16:20 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:pr/239]
 drivers/pci/controller/cadence/pcie-cadence-debugfs.c:230:46: sparse: sparse:
 mixing different enum types:
Message-ID: <20270101081227.7QiJMqVf-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/frank-w/BPI-R2-4.14 pr/239
head:   c2d16d462690310ee8fe226b4470ece74b5eb8ea
commit: d70e964dc099821f6c159d8f40aa7be2c62ecfd2 PCI: cadence: Add LGA IP debugfs for LTSSM status
date:   6 months ago
config: arc-randconfig-r2301-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101081227.7QiJMqVf-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-508-g28d5bf99
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101081227.7QiJMqVf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d70e964dc099 ("PCI: cadence: Add LGA IP debugfs for LTSSM status")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101081227.7QiJMqVf-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/pci/controller/cadence/pcie-cadence-debugfs.c:230:46: sparse: sparse: mixing different enum types:
   drivers/pci/controller/cadence/pcie-cadence-debugfs.c:230:46: sparse:    unsigned int enum cdns_pcie_hpa_ltssm
   drivers/pci/controller/cadence/pcie-cadence-debugfs.c:230:46: sparse:    unsigned int enum cdns_pcie_lga_ltssm

vim +230 drivers/pci/controller/cadence/pcie-cadence-debugfs.c

   209	
   210	static int ltssm_status_show(struct seq_file *s, void *v)
   211	{
   212		struct cdns_pcie *pci = s->private;
   213		enum cdns_pcie_lga_ltssm lga_ltssm;
   214		enum cdns_pcie_hpa_ltssm hpa_ltssm;
   215		const char *str_ltssm;
   216		u32 val;
   217	
   218		if (pci->is_hpa) {
   219			val = cdns_pcie_hpa_readl(pci, REG_BANK_IP_REG,
   220						  CDNS_PCIE_HPA_PHY_DBG_STS_REG0);
   221			hpa_ltssm = FIELD_GET(CDNS_PCIE_HPA_LTSSM_STATUS_MASK, val);
   222			str_ltssm = cdns_pcie_hpa_ltssm_status_string(hpa_ltssm);
   223		} else {
   224			val = cdns_pcie_readl(pci, CDNS_PCIE_LM_BASE);
   225			lga_ltssm = FIELD_GET(CDNS_PCIE_LGA_LTSSM_STATUS_MASK, val);
   226			str_ltssm = cdns_pcie_lga_ltssm_status_string(lga_ltssm);
   227		}
   228	
   229		seq_printf(s, "%s (0x%02x)\n", str_ltssm,
 > 230			   pci->is_hpa ? hpa_ltssm : lga_ltssm);
   231	
   232		return 0;
   233	}
   234	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
