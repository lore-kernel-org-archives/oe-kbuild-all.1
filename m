Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021384;
	b=TRfPZxoULPAIWMi3BEUD9UZ+Chj7RuTCOLr0P1qoK49UZ1jot93XH9IEmOecue09PQtB
	 EjIttgVDphGdNOEwyBG0lmOvNFuxGrfTNwQDNfMgQ0ESiCJQMS2YzwYyKcykBViwUbZrz
	 38iA5kyRr8UhxPLAFO/9Fg3gElJ6yscMULQ5zm3MrEjfp9+XlEjFagYQnerGUVzWYfFSI
	 AaQ8ISAtadGotNRSwO8BaHyKeljBOP3RPbZ4MS7c66p20kjGzJdCqRnz9o1FeDj9Pk9bk
	 Tt2O+7AjB378EvYfZWd/dOdsx5rO+QZfB8z/RZZvNPd0i9KIRSdVpb243eEosy5USig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021384;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=VaPnpH2za4yG2Rxpte79p3dK5CqtVaSGQJmkCqgJWTI=;
	b=305ZSBrVebf982t3PVT2UEmCMVCXzM/MaALFtkkiMFHfe9m3Q6SW1x88UJMmEXObWjrB
	 CDUQOQwk+ZXq0ni5QOI6j8s3tygrDDHP/aasqskr+XU8GmUHgC98T1Bjlmnvk7/6vKgwC
	 15kYc6auqnFlra4hOLGH+hUenQCgoCT0Qfg27dFz6JOZ6MNtAm+2U2iaQuUdwc0AgpT5c
	 uwLD3KEyiiQqRihdbFBFU3I/rOFNcuGDErPozYZV63qq3gxjgUDu9S6rRrAXEHOh5Xap5
	 VMyIU/qA4Z8luCln01nF6MdjJcBuD9NgW5zj7dIfg4rUGpRRS87kbk4+ZCbqKJhkbdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S5pi0tfM;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74738606A329
	for <oe-kbuild-all@lists.linux.dev>; Fri, 11 Dec 2026 20:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74738606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S5pi0tfM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797021384; x=1828557384;
  h=date:from:to:cc:subject:message-id;
  bh=VaPnpH2za4yG2Rxpte79p3dK5CqtVaSGQJmkCqgJWTI=;
  b=S5pi0tfMYlJHVWWVlfb0WXAFbxwXJ/ueIBsKXpjGvSlqZH9soaN/HMyX
   k6qyQQkiL3lMdKdkRjMK6jAMmEFjdF/2umD4ywBDmNvwv+V6ydY5uA1Oy
   DdXXE5f6auq0h6P64KehgqXSeOf2m2i5C2GpDKgWpiDXOE2BVlTz1OU0X
   pO+sHK12V/MS9t5558W14R0qQG1K28ihsc/HfLprDY6lMgOLtJavncYPo
   eFC+PcfedCCtZtUELww8XxBjQ90swmRIbu03lJq/BQwcL9Tk79c8y1Ocv
   A0JNMWmu7CamyCjjvay1OaQbziQK5WaiToGFDhx/Wf5Gkz1kycTxWBXqv
   w==;
X-CSE-ConnectionGUID: BcRgj1qxTG23G1k1mBYEOQ==
X-CSE-MsgGUID: k/q9rOkvR5aXoRsqB7x5kA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5969444"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5969444"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 12:36:23 -0800
X-CSE-ConnectionGUID: TOhehdYyRaeaqbn72Y36mw==
X-CSE-MsgGUID: OAVFhCk7RPqV2Xia3RNA7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="7469808"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 11 Dec 2026 12:36:21 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc7Ln-000000001zV-0d6V;
	Fri, 11 Dec 2026 20:36:19 +0000
Date: Fri, 11 Dec 2026 21:36:17 +0100
From: kernel test robot <lkp@intel.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Mark Brown <broonie@kernel.org>
Subject: [linux-next:master 20182/20321]
 arch/mips/pci/pci-xtalk-bridge.c:820:9: error: implicit declaration of
 function 'pci_bus_assign_resources'; did you mean 'pci_bus_claim_resources'?
Message-ID: <20261211212713.kErTrPVT-lkp@intel.com>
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
commit: c57bfa51cadc10dadf38224e33ca7a3ddaa82afb [20182/20321] Merge branch 'next' of ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/pci/pci.git
config: mips-ip27_defconfig (https://download.01.org/0day-ci/archive/20261211/20261211212713.kErTrPVT-lkp@intel.com/config)
compiler: mips64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211212713.kErTrPVT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211212713.kErTrPVT-lkp@intel.com/

All errors (new ones prefixed by >>):

   arch/mips/pci/pci-xtalk-bridge.c: In function 'bridge_setup_ppb':
>> arch/mips/pci/pci-xtalk-bridge.c:820:9: error: implicit declaration of function 'pci_bus_assign_resources'; did you mean 'pci_bus_claim_resources'? [-Wimplicit-function-declaration]
     820 |         pci_bus_assign_resources(ppb->subordinate);
         |         ^~~~~~~~~~~~~~~~~~~~~~~~
         |         pci_bus_claim_resources
   In file included from arch/mips/include/asm/pci/bridge.h:19,
                    from arch/mips/pci/pci-xtalk-bridge.c:18:
   arch/mips/include/asm/xtalk/xwidget.h: At top level:
   arch/mips/include/asm/xtalk/xwidget.h:126:46: warning: 'widget_idents' defined but not used [-Wunused-const-variable=]
     126 | static const struct widget_ident __initconst widget_idents[] = {
         |                                              ^~~~~~~~~~~~~


vim +820 arch/mips/pci/pci-xtalk-bridge.c

258a9415889d86 Imre Kaloz 2026-10-13  777  
258a9415889d86 Imre Kaloz 2026-10-13  778  static void bridge_setup_ppb(struct pci_dev *ppb,
258a9415889d86 Imre Kaloz 2026-10-13  779  			     struct xtalk_bridge_platform_data *bd,
258a9415889d86 Imre Kaloz 2026-10-13  780  			     struct resource *io, struct resource *mem)
258a9415889d86 Imre Kaloz 2026-10-13  781  {
258a9415889d86 Imre Kaloz 2026-10-13  782  	u32 start, end;
258a9415889d86 Imre Kaloz 2026-10-13  783  	u8 io_type;
258a9415889d86 Imre Kaloz 2026-10-13  784  
258a9415889d86 Imre Kaloz 2026-10-13  785  	pci_read_config_byte(ppb, PCI_IO_BASE, &io_type);
258a9415889d86 Imre Kaloz 2026-10-13  786  	if (io && (io_type & PCI_IO_RANGE_TYPE_MASK) != PCI_IO_RANGE_TYPE_32) {
258a9415889d86 Imre Kaloz 2026-10-13  787  		pci_warn(ppb, "no 32-bit I/O window\n");
258a9415889d86 Imre Kaloz 2026-10-13  788  		io = NULL;
258a9415889d86 Imre Kaloz 2026-10-13  789  	}
258a9415889d86 Imre Kaloz 2026-10-13  790  	if (!bridge_ppb_window(ppb, PCI_BRIDGE_IO_WINDOW, io))
258a9415889d86 Imre Kaloz 2026-10-13  791  		io = NULL;
258a9415889d86 Imre Kaloz 2026-10-13  792  	if (!bridge_ppb_window(ppb, PCI_BRIDGE_MEM_WINDOW, mem))
258a9415889d86 Imre Kaloz 2026-10-13  793  		mem = NULL;
258a9415889d86 Imre Kaloz 2026-10-13  794  	if (!io && !mem)
258a9415889d86 Imre Kaloz 2026-10-13  795  		return;
258a9415889d86 Imre Kaloz 2026-10-13  796  
258a9415889d86 Imre Kaloz 2026-10-13  797  	if (io) {
258a9415889d86 Imre Kaloz 2026-10-13  798  		start = io->start - bd->io_offset;
258a9415889d86 Imre Kaloz 2026-10-13  799  		end = io->end - bd->io_offset;
258a9415889d86 Imre Kaloz 2026-10-13  800  		pci_write_config_dword(ppb, PCI_IO_BASE_UPPER16,
258a9415889d86 Imre Kaloz 2026-10-13  801  				       (end & 0xffff0000) | (start >> 16));
258a9415889d86 Imre Kaloz 2026-10-13  802  		pci_write_config_word(ppb, PCI_IO_BASE,
258a9415889d86 Imre Kaloz 2026-10-13  803  				      (end & 0xf000) | (start >> 8 & 0xf0));
258a9415889d86 Imre Kaloz 2026-10-13  804  	} else {
258a9415889d86 Imre Kaloz 2026-10-13  805  		pci_write_config_dword(ppb, PCI_IO_BASE_UPPER16, 0);
258a9415889d86 Imre Kaloz 2026-10-13  806  		pci_write_config_word(ppb, PCI_IO_BASE, 0x00f0);
258a9415889d86 Imre Kaloz 2026-10-13  807  	}
258a9415889d86 Imre Kaloz 2026-10-13  808  	if (mem) {
258a9415889d86 Imre Kaloz 2026-10-13  809  		start = mem->start - bd->mem_offset;
258a9415889d86 Imre Kaloz 2026-10-13  810  		end = mem->end - bd->mem_offset;
258a9415889d86 Imre Kaloz 2026-10-13  811  		pci_write_config_dword(ppb, PCI_MEMORY_BASE,
258a9415889d86 Imre Kaloz 2026-10-13  812  				       (end & 0xfff00000) | (start >> 16));
258a9415889d86 Imre Kaloz 2026-10-13  813  	} else {
258a9415889d86 Imre Kaloz 2026-10-13  814  		pci_write_config_dword(ppb, PCI_MEMORY_BASE, 0x0000fff0);
258a9415889d86 Imre Kaloz 2026-10-13  815  	}
258a9415889d86 Imre Kaloz 2026-10-13  816  	pci_write_config_dword(ppb, PCI_PREF_MEMORY_BASE, 0x0000fff0);
258a9415889d86 Imre Kaloz 2026-10-13  817  	pci_write_config_dword(ppb, PCI_PREF_BASE_UPPER32, 0);
258a9415889d86 Imre Kaloz 2026-10-13  818  	pci_write_config_dword(ppb, PCI_PREF_LIMIT_UPPER32, 0);
258a9415889d86 Imre Kaloz 2026-10-13  819  
258a9415889d86 Imre Kaloz 2026-10-13 @820  	pci_bus_assign_resources(ppb->subordinate);
258a9415889d86 Imre Kaloz 2026-10-13  821  }
258a9415889d86 Imre Kaloz 2026-10-13  822  

:::::: The code at line 820 was first introduced by commit
:::::: 258a9415889d86ef6c6eb1fdb951de2987fd42e3 MIPS: PCI: xtalk-bridge: assign slots the PROM leaves unconfigured

:::::: TO: Imre Kaloz <kaloz@kernel.org>
:::::: CC: Thomas Bogendoerfer <tsbogend@alpha.franken.de>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
