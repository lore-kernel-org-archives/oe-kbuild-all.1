Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012787;
	b=z1xbFNiWQgfw0I2pNWMWlGHg5oh0O7hs7p/uqJ8N8BI+hDMBLcMgSotkK5/OPB7TuDEB
	 NnWWNfyQOKE3fTiODBvbabN0GNwu0/oORdYsQH4A11XtKy95wWYww4G1BJ/GWkNI4I7zb
	 G4ii2Iq0VxK4acoiYOn1MFSk8+fmv/i7CIEkUkmBbv3H2pWL0s4pzwZmzjiOtlGskBzwd
	 QQUaiQQH1Z0ewGeanRq6aP+ZLqbYha7MexiqwgU770Ov8ycny9eyd+SlTUXl5/qKyaiwE
	 UEF5Ji59iCAzvJ0y4QpFUH4PJuPqJIkBWjCc1khoJqrPYydI5GivVckABd6QC0OC38w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012787;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=pk6G9oSPvLa7M/7vmGK9w6UXCAHXhQO2X9L3xBUjiH4=;
	b=ioVGxkemlaWEehgT7euAf79MYwFllWFLsjyqvTQ0UU3vO5kGcm5NVIFrQM8CVUSCx/UD
	 FDcEWvL6nVD6BcKr5pX7dz5CSa33Ko3aLrC3gpo2ENBs4m8CIiB3NT4v2TbUPdMaj8E6x
	 d86OvskKuVRwuSmYg8MWcJ1+2vVCoYo3Hrh0kHFJhLckffR527Iplp1KmuAHKeXh1g1E8
	 X5LyQ9ltiggHZyiKtgqI5200Prh7TVgoKE3l/mu9WJYj9lF+K6Gj/BYUBio2r1Or5cL97
	 K3bPITZSCTAgoaM3wIi6yMab45sdcPtREEQv2iq3pSMlyjh0yH3KIvqxemtjKPboYBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nDV5fKTj;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9580606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 07:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9580606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nDV5fKTj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798012787; x=1829548787;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=pk6G9oSPvLa7M/7vmGK9w6UXCAHXhQO2X9L3xBUjiH4=;
  b=nDV5fKTjuUMSUr7Vh5zpvZ+KPHiremhPLZggrPs6cbOU16xLMr2kkeJw
   IXkURa6VEXFIG1aRVAG3+wcR4QA9L8+50zKlf7tP/Tr1wpgNwkDTgt9dP
   xE+EG3J5jsJF5xk6of08GWr8xzqBsc9CeidtQmYCSEobS8DGCVbVu/ZGr
   +L10oxqJnELzGU5l7/d6imAbTPCfVOtcLxMaw2TGN6tEPy2gnn9PhozgJ
   urTYm31WSjVtwYUuSZSkLCNwkgUKu0eE5qliLjx3XOs0XwuNnLfk86jB9
   71Nt6wo4XkK/lyw6WdZv2Pc6EAiiJdlAgf4ijrwNdao4xah7RmJLpjswW
   w==;
X-CSE-ConnectionGUID: mdBboPx5SfCRlerKPCO8HA==
X-CSE-MsgGUID: Lao4HlotRO+HR3+ks5x8SQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7053310"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7053310"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 23:59:46 -0800
X-CSE-ConnectionGUID: zHHJsK8US2q5q9tMqFWWEg==
X-CSE-MsgGUID: OTj4BcwRRPaQmiY2Ss65hw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="15893645"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 22 Dec 2026 23:59:40 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgHG6-000000001FD-3L3H;
	Wed, 23 Dec 2026 07:59:38 +0000
Date: Wed, 23 Dec 2026 08:58:55 +0100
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
Message-ID: <20261223084339.sW0bRioU-lkp@intel.com>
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
config: csky-randconfig-2200-20261222 (https://download.01.org/0day-ci/archive/20261223/20261223084339.sW0bRioU-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 12.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223084339.sW0bRioU-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223084339.sW0bRioU-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from drivers/pci/of.c:20:
>> drivers/pci/pci.h:135:31: warning: 'enum pcie_bus_config_types' declared inside parameter list will not be visible outside of this definition or declaration
     135 |                          enum pcie_bus_config_types mode);
         |                               ^~~~~~~~~~~~~~~~~~~~~
   drivers/pci/pci.h:137:44: warning: 'enum pcie_bus_config_types' declared inside parameter list will not be visible outside of this definition or declaration
     137 |                                       enum pcie_bus_config_types mode);
         |                                            ^~~~~~~~~~~~~~~~~~~~~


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
