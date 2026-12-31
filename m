Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744106;
	b=finzChPuyzrKY3g0WcQKdDcUcmsZBnUM7dikZE7YvXq3z3GpfnzuWAAzGVris2hoiCoP
	 FRidOxVX3G6K/XO8Ab2JbaZoTkwEGI78RHfhHMcRlUujcINCRXHhg9EXiPYO6eBxUlYmu
	 5h6MIpUCLtRBwFhgVNIFQVCJ1gn7HgfmXYeagFChfOgYJy9X1cs4P62jxdkiXNOygrejW
	 BECP9/ke6qsG5uxYjJnpK6GpFR/F/EEwLHDxJJWoOcpAjo19kk0sQo0HqvWfPoIue8sUD
	 0TteBuh4akPDp7eoyWlh352XbXxhkFAy1/2H9pq7OvzDFnfQbKqsf/a8VoxRZ2WZW0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744106;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=k+USJlmLKjEdf40t2s4CibF8UUDIM6Gttd5hT5vtinM=;
	b=fJjemmTFuxzu3xtnHsqwSfeP0c5nEzeFEq1oNCsgzqy+a5ksdu5LmELQy0T49Po9iV2K
	 HkSAUeOp3NzM7liiFpLIYtf3niiGxrRsm/LSk6ZA8S/16Y4et7EKVf9sfT1kxcmON515Q
	 /j7iy5l+z/TBXz/fwyxHQWnxJrBshc/yl4sKQflefPqvtW3C06QUzitWcESQrwY/ZAMUx
	 4fq2wsPZCW01TXarL8DwRIBbxdaim0N9UW0M9ZGgNYa9zkD+6lDzMCWyDAortz/Pdezjr
	 S811Po1VGvAcpnVuWwfMtE4Ax7pfjZoXnCDSdY7obqipgR9f2vkkZIOnANutu6zrHWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L44h8Wg+;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1CB606A683
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 19:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B1CB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L44h8Wg+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798744105; x=1830280105;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=k+USJlmLKjEdf40t2s4CibF8UUDIM6Gttd5hT5vtinM=;
  b=L44h8Wg+kOA2WxWXH3Z2ogQF8mmbElvwIzdbhlJsARHyYuiCWa+rGn1y
   AKv6Ti8fwqiiQ+uPWcdcgnao9EWRDnI/hx2dCuj35PeoPR1ya+2hjTa2c
   pXQ8oRb9Ndn9WvVGJbKdAV93SrLF/TjiE4wMnBRUNVvWrvXZ5BL2aBMYS
   ODHaO8JqCFWXzhhi2tfGroQzvgPzSVd4+Np1Io6EfcWjtMGBDolJCwkth
   TXwGYWcix1rne7+e0BKN5c2tucKseAW+igTFzI6heQgYLNGmMKlndJ9pn
   mj7XmM4zWKxWVxxI5QYzYHygjj+2qr+1piQgJAX9ydKjCj1LDDbAv2RLX
   A==;
X-CSE-ConnectionGUID: hOzqMxixQOGcATUDN1qMsg==
X-CSE-MsgGUID: oeGp0xL5TVmB/T3i21mMcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7580718"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7580718"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 11:08:24 -0800
X-CSE-ConnectionGUID: hRgDJsTkQKeTrMhzldHyXA==
X-CSE-MsgGUID: EcCQXiPuRSWxgxFAMCEGBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="12506370"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 31 Dec 2026 11:08:18 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjLVY-000000000Z1-09QH;
	Thu, 31 Dec 2026 19:08:16 +0000
Date: Thu, 31 Dec 2026 20:08:05 +0100
From: kernel test robot <lkp@intel.com>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>,
	linux-pci@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Sourabh Jain <sourabhjain@linux.ibm.com>,
	Oliver O'Halloran <oohall@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Bjorn Helgaas <helgaas@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Niklas Schnelle <schnelle@linux.ibm.com>,
	Gerd Bayer <gbayer@linux.ibm.com>,
	Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Linux Memory Management List <linux-mm@kvack.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Kevin Tian <kevin.tian@intel.com>, Simon Song <xinmengs@nvidia.com>,
	Manish Honap <mhonap@nvidia.com>
Subject: Re: [PATCH v4 9/9] PCI: KUnit: Test IOMMU-aware slot and bus resets
Message-ID: <20261231195745.GxVF4g5W-lkp@intel.com>
References: <06ba2e16cedab3e191b757c8e8eb5d04ce80f591.1798619407.git.jiangtianfeng@linux.alibaba.com>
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
In-Reply-To: <06ba2e16cedab3e191b757c8e8eb5d04ce80f591.1798619407.git.jiangtianfeng@linux.alibaba.com>

Hi Jiangtian,

kernel test robot noticed the following build errors:

[auto build test ERROR on c912c0c963de8cfd561de2f7711a06eb3a623f6c]

url:    https://github.com/intel-lab-lkp/linux/commits/Jiangtian-Feng/IOMMU-Add-safe-group-handling-for-PCI-resets/20261230-170226
base:   c912c0c963de8cfd561de2f7711a06eb3a623f6c
patch link:    https://lore.kernel.org/r/06ba2e16cedab3e191b757c8e8eb5d04ce80f591.1798619407.git.jiangtianfeng%40linux.alibaba.com
patch subject: [PATCH v4 9/9] PCI: KUnit: Test IOMMU-aware slot and bus resets
config: arc-randconfig-2200-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231195745.GxVF4g5W-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231195745.GxVF4g5W-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231195745.GxVF4g5W-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/pci/pci.c:7707:
   drivers/pci/pci_kunit_test.c: In function 'reset_test_restore_pasid_stage':
>> drivers/pci/pci_kunit_test.c:931:8: error: 'struct pci_dev' has no member named 'pasid_cap'; did you mean 'pcie_cap'?
     931 |  pdev->pasid_cap = 0x100;
         |        ^~~~~~~~~
         |        pcie_cap
>> drivers/pci/pci_kunit_test.c:950:8: error: 'struct pci_dev' has no member named 'pasid_cap'; did you mean 'pcie_cap'?
     950 |  pdev->pasid_cap = 0;
         |        ^~~~~~~~~
         |        pcie_cap


vim +931 drivers/pci/pci_kunit_test.c

   919	
   920	static void reset_test_restore_pasid_stage(struct kunit *test)
   921	{
   922		struct reset_test_fixture *fx = test->priv;
   923		struct pci_dev *pdev = &fx->dev[0];
   924		struct pci_ops ops = {
   925			.read = reset_test_config_read,
   926			.write = reset_test_config_write,
   927		};
   928		struct pci_ops *saved_ops = fx->bus[0].ops;
   929	
   930		pdev->pasid_enabled = 1;
 > 931		pdev->pasid_cap = 0x100;
   932		fx->bus[0].ops = &ops;
   933		pci_restore_state_early(pdev, true);
   934		KUNIT_EXPECT_EQ(test, fx->config_writes, 1);
   935		KUNIT_EXPECT_EQ(test, fx->last_config_where,
   936				0x100 + PCI_PASID_CTRL);
   937		KUNIT_EXPECT_EQ(test, fx->last_config_value, PCI_PASID_CTRL_ENABLE);
   938	
   939		fx->config_writes = 0;
   940		pci_restore_state_late(pdev, true);
   941		KUNIT_EXPECT_EQ(test, fx->config_writes, 0);
   942		pci_restore_state_early(pdev, false);
   943		KUNIT_EXPECT_EQ(test, fx->config_writes, 0);
   944		pci_restore_state_late(pdev, false);
   945		KUNIT_EXPECT_EQ(test, fx->config_writes, 1);
   946		KUNIT_EXPECT_EQ(test, fx->last_config_where,
   947				0x100 + PCI_PASID_CTRL);
   948		fx->bus[0].ops = saved_ops;
   949		pdev->pasid_enabled = 0;
   950		pdev->pasid_cap = 0;
   951	}
   952	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
