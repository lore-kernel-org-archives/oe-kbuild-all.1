Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035276;
	b=kbTO29VTNXDbIbc6gSyJHy8vLJi0NeB2V8CfuSCanTA1lQCiSToJmvCanoZufpsmoXN8
	 2lZGkjVxZ+78e587xKTF4u16I1x+zm8hmc22xtAlwKMf2+bwZUCyrn6YLKizjkyUSIj0K
	 V/v5RpS9YwQj5a5iDwhR0XzRIwLgXc7d7VJSmbmMtZ89xhiQT8KJeExH1/7FvSp1s6tTH
	 JDmZBgkZrZ5fuynfCT6s0x8glG+8yny2diiUZ09fqSCK+KTjBr98x2AuCFuyqyguqTQSX
	 Timg7E3AsnFWWBQzWPOL3lCJ19cubu2Y3bI67tbhoR8G2esfFDC9FpA+8SHBgL0q83g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035276;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=wqlO69TuWSLAnwXuK1PPuRulnQ1A40X05UXTYIyETps=;
	b=gNsShWOFV2JKIFHUnuHWS2JWF/950ZzJ3PO5s96BPbSW5xf276SLanaUrgoyzMw1h2T2
	 M9iSLoAbTMgSDEYESrR+x8aWqHbObNzyVjyZ3S23sd8obrEgHv80wV53NXFDCFZo4thLV
	 4Dfg6j5zfZQFlAXZka0FJFs3sxNg05ZoT1zdQ367CPKRM3PMlvzyNOTSuQgsWqalyhFj+
	 6RuAIeR5+f5FPvBLmL4+z9VIHPZNsevFwIdUsdVF2VBDPOVKGtv4/AbWmTzdxlxlUX9wX
	 vWr6jN2lA6DunVtHhQnscgaKes5eSJw4carbaBdQuu/PJQawOiUcjEIhC695YGw3Pgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jDPAPE1z;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B556606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 14:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B556606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jDPAPE1z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798035276; x=1829571276;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=wqlO69TuWSLAnwXuK1PPuRulnQ1A40X05UXTYIyETps=;
  b=jDPAPE1zeT/PwrGjRLIjTd8m4me50VKAVHDLwLRfikOSVsK8SsYrq6TX
   lgO7y2WUU1DLgbX5RodMWylIwELfGavrHyG0mtuLSuMSjRsI+UT606BtL
   hJ5nHpdSDQzhyaAuwQQvY0FQY412p+0G/vjJr1SFz3zy4IYOJ4iKxC8Q4
   E4gfANkx8ewZ8i5S9O8drHZ8OWQXFgUAFELwCkg7Ck6P9cdIa4PoXupHK
   OuWgZIqMEDWDrwhdvBlYkdT6y4HSRAOHNyKAO6DVg/RoSkkhlVgKl+swI
   KiW+9I+YOufAHgQMETjv9DwyDMqgN7bIZ3CZX+ouS8oV4n97T3pkczVFF
   Q==;
X-CSE-ConnectionGUID: Ymx1TfqhQlOFBcyrfmQVIA==
X-CSE-MsgGUID: vZi6CM/wRsK/+CWwlh1NPA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7071006"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7071006"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 06:14:35 -0800
X-CSE-ConnectionGUID: tMFqS5wpQl21ZAwzMh5loQ==
X-CSE-MsgGUID: p656A9ihSK+cRBaqld1IOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="16465065"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 23 Dec 2026 06:14:30 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgN6p-000000001Kh-22Np;
	Wed, 23 Dec 2026 14:14:27 +0000
Date: Wed, 23 Dec 2026 15:14:06 +0100
From: kernel test robot <lkp@intel.com>
To: Kai-Heng Feng <kaihengf@nvidia.com>, Jonathan Corbet <corbet@lwn.net>,
	Bjorn Helgaas <helgaas@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"H. Peter Anvin" <hpa@zytor.com>, Rob Herring <robh@kernel.org>,
	Jon Mason <mason@myri.com>, Jesse Barnes <jbarnes@virtuousgeek.org>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-doc@vger.kernel.org, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	mochs@nvidia.com, Kai-Heng Feng <kaihengf@nvidia.com>
Subject: Re: [PATCH v2 4/4] PCI: Test pcie_bus_perf MRRS tuning with KUnit
Message-ID: <20261223150321.UueM8jxd-lkp@intel.com>
References: <20261222081254.35582-4-kaihengf@nvidia.com>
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
In-Reply-To: <20261222081254.35582-4-kaihengf@nvidia.com>

Hi Kai-Heng,

kernel test robot noticed the following build warnings:

[auto build test WARNING on pci/for-linus]
[also build test WARNING on v7.4]
[cannot apply to pci/next linus/master next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Kai-Heng-Feng/PCI-Verify-MRRS-programming-and-retry-smaller-values/20261222-161252
base:   https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git for-linus
patch link:    https://lore.kernel.org/r/20261222081254.35582-4-kaihengf%40nvidia.com
patch subject: [PATCH v2 4/4] PCI: Test pcie_bus_perf MRRS tuning with KUnit
config: hexagon-randconfig-2200-20261222 (https://download.01.org/0day-ci/archive/20261223/20261223150321.UueM8jxd-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223150321.UueM8jxd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223150321.UueM8jxd-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from drivers/pci/of.c:20:
>> drivers/pci/pci.h:135:10: warning: declaration of 'enum pcie_bus_config_types' will not be visible outside of this function [-Wvisibility]
     135 |                          enum pcie_bus_config_types mode);
         |                               ^
   drivers/pci/pci.h:137:16: warning: declaration of 'enum pcie_bus_config_types' will not be visible outside of this function [-Wvisibility]
     137 |                                       enum pcie_bus_config_types mode);
         |                                            ^
   2 warnings generated.


vim +135 drivers/pci/pci.h

   131	
   132	int pcie_read_mps(struct pci_dev *dev);
   133	int pcie_mrrs_limit(struct pci_dev *dev, int rq, bool bus_locked);
   134	int pcie_set_readrq_mode(struct pci_dev *dev, int rq,
 > 135				 enum pcie_bus_config_types mode);
   136	void pcie_bus_configure_settings_mode(struct pci_bus *bus,
   137					      enum pcie_bus_config_types mode);
   138	int pcie_program_mrrs(struct pci_dev *dev, int limit);
   139	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
