Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556599;
	b=NA7r3YVvwYidAdLWgcI5V/op9UStjX733cOY0FdcTQIJ/Ac2g9JeCczvoTbOrH9RmJVB
	 z9fEW0m/rSc2CK50SjuzmcL1wQgPIfcv6qOHdJ0VtWD2vu95lncmQaAUI1U0f6fhscegv
	 g6bppwFD+Z2C8RvFCfC9ZtienSf/ztbReER5w4hUUAo/x/1BkTaA6PvvxTE8r77SW+XMA
	 ntQJ1gbL1juoYlTVz4I6zLFGMftiW+T6zMNpyxOirXPTtmzrfhcwhJoK4I3DVzblcQldQ
	 Wf2HalU+oPQSP2Cv07nabUB8f9DvfwUpXKjoWu8aKXpPXGEYFN13F2BFf56PfGrxvtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556599;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=txMAVwdPi5cD/8bEQuI0J7hze44a6TW2WAXlQAAa0C4=;
	b=M3ibvAkH2nUnLDPg9NCYTU2ORbCXbXX/OA9eeku4v8mmaiy4P87fqRi9vPNJ0luaSQuH
	 UCIo0coVkSb+FDwQB70F+ckXrQFaLS8OLArHUWQO8zlAjfwiii3LPlOcvoAir5I0IZagn
	 zFhTC75g6KgCbv3W8FgHnkRdhiR+iPfh1XG1S4wK6TRj6uzZa5qy9BV96UB/Nz8PpRByy
	 Iru2LzNXFag0NOc3Qa+uQupkXjXQ1IrxPZcDtoRqsha2TphXIAwoiafVfZgjGUx+ptPQU
	 Dw0E8++aOrrksC8lrTT3SgavvSnlbdqU2r/jgBRKkwIxIMLjRO2+iON9DGIwVsgURag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mUVB5nnM;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141AD606A338
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 141AD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mUVB5nnM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556599; x=1828092599;
  h=date:from:to:cc:subject:message-id;
  bh=txMAVwdPi5cD/8bEQuI0J7hze44a6TW2WAXlQAAa0C4=;
  b=mUVB5nnMq6yZ3DxetDWjurgMfoW5r0G9FaXAGb0Bfki7NzYG+0x5cXbN
   h0r2iJaZKGfjHm5ZM0yqNs/4LPEPE/xt8WD3FSGhtLM6GjsHQMOZfPByW
   PfEcoUjh+3X3J1PHvFMtcOSqOKsGl7aFLA3AI21Nof03lyOR/UkbQLb05
   SHTmk1I3QA2MGixwYQ29nKfAbXPCyjYxc8lseeEBY6vn9iuluWW0oTVXa
   Q7TapqnOPinrzdNepUeUS4xBgft0Z2gTJ59ySRs+cV9j3pj7h7Yd0DGEw
   35phLI+mN07X4OhyxzcVOyLBLibLaoCTc8IQNRZ9/6iehlW4wBo/UuBkQ
   Q==;
X-CSE-ConnectionGUID: jJUX5nG9QoOlPOpJPTDh9A==
X-CSE-MsgGUID: art/iZLORGepqq7bNf3Mug==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455585"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455585"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:57 -0800
X-CSE-ConnectionGUID: 97UZJDlIT2aF5eK2Pek9jQ==
X-CSE-MsgGUID: gU3p8F7BS6CfTB5gNK9n9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693630"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARF-000000004yK-45bG;
	Sun, 06 Dec 2026 11:29:53 +0000
Date: Sun, 06 Dec 2026 12:28:59 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android18-7.3 1/1] drivers/pci/pci.c:426:9:
 warning: indirection of non-volatile null pointer will be deleted, not trap
Message-ID: <20261205140706.T8VkVhux-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Carlos,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android18-7.3
head:   b89408ff08b87f2dcead867c43ddd3f680c99e18
commit: e2f7a805a3cbfa7a546334d3409745e0b2037524 [1/1] Merge 1c2b4a4c2bcb ("Merge tag 'pci-v7.0-changes' of git://git.kernel.org/pub/scm/linux/kernel/git/pci/pci") into android-mainline
config: x86_64-randconfig-2200-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205140706.T8VkVhux-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205140706.T8VkVhux-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205140706.T8VkVhux-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from drivers/pci/pci.c:16:
   include/linux/iommu.h:1627:17: error: incomplete definition of type 'struct iommu_mm_data'
    1627 |         return iommu_mm->pasid;
         |                ~~~~~~~~^
   include/linux/mm_types.h:1074:8: note: forward declaration of 'struct iommu_mm_data'
    1074 | struct iommu_mm_data;
         |        ^
>> drivers/pci/pci.c:426:9: warning: indirection of non-volatile null pointer will be deleted, not trap [-Wnull-dereference]
     426 |         return PCI_FIND_NEXT_CAP(pci_bus_read_config, pos, cap, NULL, bus, devfn);
         |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/pci/pci.h:159:5: note: expanded from macro 'PCI_FIND_NEXT_CAP'
     159 |                                 *(u8 *)prev_ptr = __prev_pos;           \
         |                                 ^~~~~~~~~~~~~~~
   drivers/pci/pci.c:426:9: note: consider using __builtin_trap() or qualifying pointer with 'volatile'
   drivers/pci/pci.h:159:5: note: expanded from macro 'PCI_FIND_NEXT_CAP'
     159 |                                 *(u8 *)prev_ptr = __prev_pos;           \
         |                                 ^
   drivers/pci/pci.c:530:9: warning: indirection of non-volatile null pointer will be deleted, not trap [-Wnull-dereference]
     530 |         return PCI_FIND_NEXT_EXT_CAP(pci_bus_read_config, start, cap,
         |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     531 |                                      NULL, dev->bus, dev->devfn);
         |                                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/pci/pci.h:207:5: note: expanded from macro 'PCI_FIND_NEXT_EXT_CAP'
     207 |                                 *(u16 *)prev_ptr = __prev_pos;          \
         |                                 ^~~~~~~~~~~~~~~~
   drivers/pci/pci.c:530:9: note: consider using __builtin_trap() or qualifying pointer with 'volatile'
   drivers/pci/pci.h:207:5: note: expanded from macro 'PCI_FIND_NEXT_EXT_CAP'
     207 |                                 *(u16 *)prev_ptr = __prev_pos;          \
         |                                 ^
   drivers/pci/pci.c:599:8: warning: indirection of non-volatile null pointer will be deleted, not trap [-Wnull-dereference]
     599 |         pos = PCI_FIND_NEXT_CAP(pci_bus_read_config, pos,
         |               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     600 |                                 PCI_CAP_ID_HT, NULL, dev->bus, dev->devfn);
         |                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/pci/pci.h:159:5: note: expanded from macro 'PCI_FIND_NEXT_CAP'
     159 |                                 *(u8 *)prev_ptr = __prev_pos;           \
         |                                 ^~~~~~~~~~~~~~~
   drivers/pci/pci.c:599:8: note: consider using __builtin_trap() or qualifying pointer with 'volatile'
   drivers/pci/pci.h:159:5: note: expanded from macro 'PCI_FIND_NEXT_CAP'
     159 |                                 *(u8 *)prev_ptr = __prev_pos;           \
         |                                 ^
   drivers/pci/pci.c:609:9: warning: indirection of non-volatile null pointer will be deleted, not trap [-Wnull-dereference]
     609 |                 pos = PCI_FIND_NEXT_CAP(pci_bus_read_config,
         |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     610 |                                         pos + PCI_CAP_LIST_NEXT,
         |                                         ~~~~~~~~~~~~~~~~~~~~~~~~
     611 |                                         PCI_CAP_ID_HT, NULL, dev->bus,
         |                                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     612 |                                         dev->devfn);
         |                                         ~~~~~~~~~~~
   drivers/pci/pci.h:159:5: note: expanded from macro 'PCI_FIND_NEXT_CAP'
     159 |                                 *(u8 *)prev_ptr = __prev_pos;           \
         |                                 ^~~~~~~~~~~~~~~
   drivers/pci/pci.c:609:9: note: consider using __builtin_trap() or qualifying pointer with 'volatile'
   drivers/pci/pci.h:159:5: note: expanded from macro 'PCI_FIND_NEXT_CAP'
     159 |                                 *(u8 *)prev_ptr = __prev_pos;           \
         |                                 ^
   4 warnings and 1 error generated.

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for INTEL_SCU
   Depends on [n]: X86_PLATFORM_DEVICES [=n]
   Selected by [y]:
   - GKI_HIDDEN_X86_CONFIGS [=y] && X86 [=y]
   WARNING: unmet direct dependencies detected for DRM_MIPI_DSI
   Depends on [n]: HAS_IOMEM [=y] && DRM [=n]
   Selected by [y]:
   - GKI_HIDDEN_DRM_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for VIDEO_V4L2_SUBDEV_API
   Depends on [n]: MEDIA_SUPPORT [=y] && VIDEO_DEV [=n] && MEDIA_CONTROLLER [=y]
   Selected by [y]:
   - GKI_HIDDEN_MEDIA_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for IOMMU_SVA
   Depends on [n]: IOMMU_SUPPORT [=n]
   Selected by [y]:
   - GKI_HIDDEN_IOMMU_CONFIGS [=y] && (ARM64 || X86 [=y])
   WARNING: unmet direct dependencies detected for DRM_PRIVACY_SCREEN
   Depends on [n]: HAS_IOMEM [=y] && DRM [=n]
   Selected by [y]:
   - GKI_HIDDEN_DRM_CONFIGS [=y] && X86 [=y]
   WARNING: unmet direct dependencies detected for CAN_RX_OFFLOAD
   Depends on [n]: NETDEVICES [=y] && CAN_DEV [=n] && CAN_NETLINK [=n]
   Selected by [y]:
   - GKI_HIDDEN_MCP251XFD_CONFIGS [=y]


vim +426 drivers/pci/pci.c

687d5fe3dc3379 Michael Ellerman 2006-11-22  422  
f646c2a0a6685a Puranjay Mohan   2020-11-29  423  static u8 __pci_find_next_cap(struct pci_bus *bus, unsigned int devfn,
687d5fe3dc3379 Michael Ellerman 2006-11-22  424  			      u8 pos, int cap)
687d5fe3dc3379 Michael Ellerman 2006-11-22  425  {
a2582e05e39adf Qiang Yu         2025-11-09 @426  	return PCI_FIND_NEXT_CAP(pci_bus_read_config, pos, cap, NULL, bus, devfn);
687d5fe3dc3379 Michael Ellerman 2006-11-22  427  }
687d5fe3dc3379 Michael Ellerman 2006-11-22  428  

:::::: The code at line 426 was first introduced by commit
:::::: a2582e05e39adf9ab82a02561cd6f70738540ae0 PCI: Add preceding capability position support in PCI_FIND_NEXT_*_CAP macros

:::::: TO: Qiang Yu <qiang.yu@oss.qualcomm.com>
:::::: CC: Manivannan Sadhasivam <mani@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
