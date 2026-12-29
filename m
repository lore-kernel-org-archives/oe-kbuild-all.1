Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519670;
	b=aMf4LEgo7jKqgpPZBUh7KoYAkdP5mbvxo1oVk90MlvIOimB+6x5eVJeYXWXTpfBa/eXO
	 dgUO0DxAxDS3UD54okvGgB9wqe1EJctYsWUVAReHd809fX5yE1lNnrRVzHqchYEUqjxro
	 88paRkfbhyMFDnE36U+ZYlz6MsE1W5ONWxoKwXRXOnfAjhT38D2blpC55z7LZii7AyMrb
	 xmuhMW7lzSsd7vbmWSjRSoIOP42tYyjfef2zcLe63Pc5SThRcMEYeBs7V5cTzRCC4ZtJT
	 4gUXgCCLoi0/HuT7XspIAEYg/r35/UV6hiK04lPGC4MRztFrm8PGsmi/MKBZFPVvj4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519670;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Ha0unps81bFFbLGM0tptuQahMT0Gps+q7jRvKef6Hgs=;
	b=lMDt76NC+Oj2TLfIx5yUIg86f9uzudi8kysaI057RWpfJoDahSFcxBNpdT1X1FL8ZA1A
	 DfRGWBC3bMv4XmVgCrFqgdl+Fh4yWiFsrIstfC7QSGg3L3M78qnn+OC0xH54oozW3sdXu
	 iw+tGuwnlk6wgXsTnHfJRXcf2VA0oXhy7bHe3mjz6mqQNB69579Q15IPE2aQl+KPYPD1U
	 qxYiEmdfcj/spf6FilVeVbNF9E4DLEnxF/PIuTN0wbh3babEpM37VTwjDFESeeAArNoEv
	 jyvAwaOpMIYqvnMj2MDZ1jcZGa7yNXBzDVhxAw/UXPHpzDhIK51iOUJyxCp/1x40Xeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G+u+byRO;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A20606A330
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 04:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A20606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G+u+byRO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798519669; x=1830055669;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Ha0unps81bFFbLGM0tptuQahMT0Gps+q7jRvKef6Hgs=;
  b=G+u+byRONO7QiRMfXidcZ8sQ4wUj/ohPMWXSizgwcqu0Vj8kbesnjgk3
   e8f3rg0cnmCIPAnhICWxm4waxIbG0zA3d2iWBmdmWWaA1NNHgKpjuz+6Q
   Dd2LAs+gbrj9DfiBeFQdHhz2SbRPps3DYi9G5nHGg7NhddZSGmxvH+kzu
   +Y/V6RPxeN30tRG1/gM+DdZNlR0ZOfcCKQzdd0ZxOGBMEDIAmR3supRtI
   CB5tMbN131Jn3aD5igRN+Q4FXqE69//Dk+clk82tuStbC4R3Wb7pHeMmC
   HVIJTPy7vb1la1eQpntGwa1CM34QPSe6Dw3z2sUY+9IZGISNYmR4zVCuW
   A==;
X-CSE-ConnectionGUID: xWXRtfW0Q7aRbHKlz0oO5g==
X-CSE-MsgGUID: cjcJXEkoTqmtBLuBNhuxlg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7512806"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7512806"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 20:47:49 -0800
X-CSE-ConnectionGUID: h9pztFajR4aQNyc088/VWA==
X-CSE-MsgGUID: kQtLEtPMQIebKwRIP4LuVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20543573"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 28 Dec 2026 20:47:46 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiP7f-0000000043r-3yl5;
	Tue, 29 Dec 2026 04:47:43 +0000
Date: Tue, 29 Dec 2026 05:47:32 +0100
From: kernel test robot <lkp@intel.com>
To: "Mario Limonciello (AMD)" <superm1@kernel.org>,
	Bjorn Helgaas <helgaas@kernel.org>, westeri@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	"Mario Limonciello (AMD)" <superm1@kernel.org>
Subject: Re: [PATCH v3 2/3] PCI/PME: Allow quirks to disable PME interrupts
 while suspended
Message-ID: <20261229053710.xjtvHQki-lkp@intel.com>
References: <20261228-amd-usb4-rp-no-msi-v3-2-d97ed5239f2a@kernel.org>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228-amd-usb4-rp-no-msi-v3-2-d97ed5239f2a@kernel.org>

Hi Mario,

kernel test robot noticed the following build warnings:

[auto build test WARNING on a79543c10b2022bbe6bc557a4c2f945f3b959e9e]

url:    https://github.com/intel-lab-lkp/linux/commits/Mario-Limonciello-AMD/PCI-portdrv-Refresh-saved-state-after-resuming-port-services/20261228-154433
base:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
patch link:    https://lore.kernel.org/r/20261228-amd-usb4-rp-no-msi-v3-2-d97ed5239f2a%40kernel.org
patch subject: [PATCH v3 2/3] PCI/PME: Allow quirks to disable PME interrupts while suspended
config: arm64-randconfig-r2301-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229053710.xjtvHQki-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229053710.xjtvHQki-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229053710.xjtvHQki-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/pci/pcie/pme.c:526:29: sparse: sparse: restricted pci_power_t degrades to integer
   drivers/pci/pcie/pme.c:526:69: sparse: sparse: restricted pci_power_t degrades to integer
   drivers/pci/pcie/pme.c:572:29: sparse: sparse: restricted pci_power_t degrades to integer
   drivers/pci/pcie/pme.c:572:69: sparse: sparse: restricted pci_power_t degrades to integer

vim +526 drivers/pci/pcie/pme.c

   516	
   517	static int pcie_pme_suspend_noirq(struct pcie_device *srv)
   518	{
   519		struct pcie_pme_service_data *data = get_service_data(srv);
   520		struct pci_dev *port = srv->port;
   521	
   522		if (!port->no_d3_pme_irq || port->skip_bus_pm ||
   523		    !pci_power_manageable(port))
   524			return 0;
   525	
 > 526		if (pci_target_state(port, device_may_wakeup(&port->dev)) < PCI_D3hot)
   527			return 0;
   528	
   529		if (pcie_pme_disable_interrupt(port, data, true)) {
   530			synchronize_hardirq(srv->irq);
   531			cancel_work_sync(&data->work);
   532		}
   533	
   534		return 0;
   535	}
   536	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
