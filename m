Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798759715;
	b=oefyj3S8UErMHC0JPsw3qZ6OqzGixIXEZnVOjYglYMBXRHf/6Ot3OoKP23A0sOZdna3n
	 xMFoSo+OGnCSMsAV1QqUt/+/Ekclnn5zYIQyxAe29vWSsQVrqooKibdKwGew0FG3Z/zNl
	 QNKFg0LF/NOUpsTTRAs0hHtmC48O6P/1468mWnHe5/MmRXDXBJODNLByrSyDLYAGrWPI8
	 CsQsU6KfX5jekNYCFd/9gv1Uh7UGapXC9w3BkCU6Qyfdtf7Yz0Mw5uYaxzEeNKXKe2Gc2
	 bC7dDHqytyrpxZ2TxibxqokjsauP3m4sfE/Vz6vLFQC+iQ8kAXfl4/CiOFhqNGiXC3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798759715;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7hErfPWlvVI9Aot0Cg/MgTzdqr0Un4K4qAYeVBpxUPw=;
	b=TMQhd3A7T71bQkQL+RvG5U1nYAT+xVbplIKsSLVRagcMjj02cA6myGDCJmesgsJG0JqT
	 ecvDVWwVOu626o8leyTU54Xf9NJ4R2fnDPC8DoXyp8Sb/02C+JweqZHYGxXjjxehFNd5J
	 LF7RJJH4qrMqD8FLBYrZH5KF0Xd/afNkVnn2TNjkjXFhq3RHqTi+7iWYyld1NPnD3++hX
	 U8y3K7f5FBnh9M2RaBTZ4tqim6gOAdLGYfr11OypZZ0mBrfUuz5+iRQ4Nd5hQuT+qTRd9
	 pVosKLRySaom5GntpfSalf9FBixi79CXbGoNIwvgz8YVWUKRmJEO14IgkyfMO7Lbfbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a5PmAQNx;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9E5606A31F
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 23:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B9E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a5PmAQNx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798759716; x=1830295716;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=7hErfPWlvVI9Aot0Cg/MgTzdqr0Un4K4qAYeVBpxUPw=;
  b=a5PmAQNxOHQCKvzfepQ1i7/7ispu937cxaa1rIST2NUWlpN8YS/Wq7x8
   CSzFPjfAD/sLryFBr0DUczffpzwRAj/yH0bsMfpnEFlRZLjwNjw9ipxSB
   cC2A0X7WB48sKbNQxBMcANCigc/pxxaKyIxmDaefItg4pmXnuLPOpwdQl
   EVdAq5UhojVJ9yrMRattG2pVeonjEdrAgP/J0nXr7wqAGVOzv1SHuTfO+
   FN1I5LcUke8JipzwoK5xNKF/SUntPj2+8z2j1b7zkAaeegP7VL/VtJnzI
   JCYuEJx1rCmeP467PJtOcz0wNyK+3TzfDaZBLlCBXIdkarEm4KeFqsocV
   g==;
X-CSE-ConnectionGUID: BYM9wQltRnSP2BLnhC8uoA==
X-CSE-MsgGUID: /aIRp9NNRd6kmckN6iwNQw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7592637"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7592637"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 15:28:34 -0800
X-CSE-ConnectionGUID: hAiVCV1CTQ6S01g23OzaFA==
X-CSE-MsgGUID: jYWPO7QCS7Gk2AjogvHlGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21304922"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 31 Dec 2026 15:28:27 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjPZJ-000000000hD-2TVE;
	Thu, 31 Dec 2026 23:28:25 +0000
Date: Fri, 1 Jan 2027 00:27:47 +0100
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
Message-ID: <20270101001808.1zQZ5knV-lkp@intel.com>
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
config: x86_64-randconfig-2103-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101001808.1zQZ5knV-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101001808.1zQZ5knV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101001808.1zQZ5knV-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/pci/pci.c:7707:
>> drivers/pci/pci_kunit_test.c:931:8: error: no member named 'pasid_cap' in 'struct pci_dev'
     931 |         pdev->pasid_cap = 0x100;
         |         ~~~~  ^
>> drivers/pci/pci_kunit_test.c:950:8: error: no member named 'pasid_cap' in 'struct pci_dev'
     950 |         pdev->pasid_cap = 0;
         |         ~~~~  ^
   2 errors generated.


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
