Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479504;
	b=solAgTN55eW35xdHK/PfHjKPKq7UKRvED7adfH5Nv+aYz4bof9s5n7doIkxwSqv+RA3Q
	 +Jf8q0yORsqZ4xjbi7EMymEFFDHvOOO35gOh52PNzhrkSEN8Q9ZOCJgiBFrR4Z4g2TDYw
	 w7szDnkDZTJcPhln862gY7Ua2fSw8hbkYgZb3g3HUSSiEAI4MjPnUbxfSmvK/INZKUyf7
	 EdmbCzywM4aUe/rwUIa+vV2WZS/cw2dSPJvdvp4niO8H1foZ7TfO4uG1kj/HYg0wnPLH/
	 Ar6JL4sBIg/HUHqy5hkYnz6JMjb6HS+yF6QPZqHtiJbcENxUcN8A1LHAY7owybReKwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479504;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=9VSLzKd1AtnvSw9ZaVjLMwqgaOjskcm9PwHAV6Sxq4M=;
	b=Fgx+2zYRRtBYvA4cpODhOCMm5D2HP0JbD4plnwQGxAZpBpuj6sAxX+kVMq6mg4LW13Qm
	 xmIWxKS+zgtcwZTfRkmLjdIcPEglGwxA8fx2b4D+6qE/C+wuV9XI2XGT/9sSzN5p2rZAx
	 8npkJRN3Kj8tnTOJDdQHP9TCGOx1L0WDtqiXBTgyu2llyQeAtX9bF//wG+gREnLxdppeY
	 WROLhVti9BcjS1qCi/zJ/PQXbkdBXqcfGYi34UNnZLPEPYjBioHAFtj53EKWsu2rs8864
	 QxCeqOZ5TuJM8FH9Is4SONZXldrir8OTHbYPbwz9jrhl/qqXIQk98ifdODNOZ/q8wLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SXoW34K3;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15AD606A31D
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 03:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SXoW34K3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797479502; x=1829015502;
  h=date:from:to:cc:subject:message-id;
  bh=9VSLzKd1AtnvSw9ZaVjLMwqgaOjskcm9PwHAV6Sxq4M=;
  b=SXoW34K3EWloczgG/Zsmk8Osxvft+T8Nd/VyJLefyS48fBewzRSgPzRQ
   P4aY17UrAA0JADejJonS+EHLjZKVs3C7j+qWFHQfU8ILC5f8dckr0E/Ub
   K44HPrSy7uKuk3s0m2tWiQ8jNeEbPGjC7lbkwfAsOMI9aSz3PZjCvswTK
   /Dtqx7EgDuBXvMa7pP0RrTSTd6OnT1T7lTss9d5H7E8+uAtDFovBrSEOk
   sNN8lENsNcaZ/TmCODtcu6Jihzhc3LBr8GUVdCg9HvtbBpnbkrGqqTUcT
   C6tUXdTNMb9liMQR33GuEZxmyVjyR2wEIwpShAT9oZzED/0JoXT3dcx11
   g==;
X-CSE-ConnectionGUID: NXnygfsJTRabZ+W4xkmPlg==
X-CSE-MsgGUID: Uzy4r6ioSZyAr9ziplIkUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6452177"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6452177"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 19:51:41 -0800
X-CSE-ConnectionGUID: VR/X1RdLR7WPBovx4dw0Dw==
X-CSE-MsgGUID: RkEVLFy5SMmytCRMXo8Hjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17323669"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 16 Dec 2026 19:51:40 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe2Wn-0000000041h-2lJS;
	Thu, 17 Dec 2026 03:51:37 +0000
Date: Thu, 17 Dec 2026 04:50:48 +0100
From: kernel test robot <lkp@intel.com>
To: Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thesofproject:topic/sof-dev 9554/9565] WARNING: modpost:
 vmlinux: section mismatch in reference: adis16480_probe+0x13c (section:
 .text) -> setcoherentio (section: .init.text)
Message-ID: <20261217044024.n3o70fxB-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/thesofproject/linux topic/sof-dev
head:   2c986d3819397389c8e394d23257d2e52f53b0db
commit: da579843183f2f54bf50d8596bed34968b277764 [9554/9565] Merge branch 'sound/upstream-20261210' into merge/sound-upstream-20261210
config: mips-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261217/20261217044024.n3o70fxB-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217044024.n3o70fxB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217044024.n3o70fxB-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

>> WARNING: modpost: vmlinux: section mismatch in reference: adis16480_probe+0x13c (section: .text) -> setcoherentio (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adis16480_probe+0x140 (section: .text) -> setcoherentio (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: adis16480_probe+0x24c (section: .text) -> setnocoherentio (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adis16480_probe+0x250 (section: .text) -> setnocoherentio (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: adis16480_probe+0x280 (section: .text) -> bootcmdline_scan_chosen (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adis16480_probe+0x284 (section: .text) -> bootcmdline_scan_chosen (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: adis16480_probe+0x298 (section: .text) -> bootcmdline_append (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adis16480_probe+0x29c (section: .text) -> bootcmdline_append (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: adis16480_ext_clk_config+0xac (section: .text) -> setnocoherentio (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adis16480_ext_clk_config+0xb4 (section: .text) -> setnocoherentio (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: adis16480_ext_clk_config+0xdc (section: .text) -> bootcmdline_scan_chosen (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adis16480_ext_clk_config+0xe4 (section: .text) -> bootcmdline_scan_chosen (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: adis16480_ext_clk_config+0xf4 (section: .text) -> bootcmdline_append (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adis16480_ext_clk_config+0xfc (section: .text) -> bootcmdline_append (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: adis16480_trigger_handler+0x460 (section: .text) -> __setup_str_early_parse_mem (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: adis16480_trigger_handler+0x464 (section: .text) -> __setup_str_early_parse_mem (section: .init.rodata)
>> WARNING: modpost: vmlinux: section mismatch in reference: adis16480_debugfs_init+0x30 (section: .text) -> __setup_str_early_parse_memmap (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: adis16480_debugfs_init+0x34 (section: .text) -> __setup_str_early_parse_memmap (section: .init.rodata)
>> WARNING: modpost: vmlinux: section mismatch in reference: adis16480_debugfs_init+0x48 (section: .text) -> __setup_early_parse_memmap (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: adis16480_debugfs_init+0x4c (section: .text) -> __setup_early_parse_memmap (section: .init.setup)
>> WARNING: modpost: vmlinux: section mismatch in reference: adis16480_debugfs_init+0x70 (section: .text) -> __setup_str_setcoherentio (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: adis16480_debugfs_init+0x74 (section: .text) -> __setup_str_setcoherentio (section: .init.rodata)
>> WARNING: modpost: vmlinux: section mismatch in reference: adis16480_debugfs_init+0x94 (section: .text) -> __setup_str_setnocoherentio (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: adis16480_debugfs_init+0x98 (section: .text) -> __setup_str_setnocoherentio (section: .init.rodata)
>> WARNING: modpost: vmlinux: section mismatch in reference: veml6040_probe+0x10c (section: .text) -> __setup_control_devkmsg (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: veml6040_probe+0x110 (section: .text) -> __setup_control_devkmsg (section: .init.setup)
>> WARNING: modpost: vmlinux: section mismatch in reference: stm32_lptim_trigger_probe+0x40 (section: .text) -> __setup_slub_nomerge (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: stm32_lptim_trigger_probe+0x44 (section: .text) -> __setup_slub_nomerge (section: .init.setup)
>> WARNING: modpost: vmlinux: section mismatch in reference: stm32_lptim_trigger_probe+0xa4 (section: .text) -> __setup_str_slub_merge (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: stm32_lptim_trigger_probe+0xa8 (section: .text) -> __setup_str_slub_merge (section: .init.rodata)
>> WARNING: modpost: vmlinux: section mismatch in reference: qup0_core_slave+0x0 (section: .data) -> need_page_alloc_tagging (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: qup1_core_slave+0x0 (section: .data) -> init_page_alloc_tagging (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: qup2_core_slave+0x0 (section: .data) -> alloc_tag_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: qnm_lpass+0x0 (section: .data) -> __setup_str_setup_early_mem_profiling (section: .init.rodata)
>> WARNING: modpost: vmlinux: section mismatch in reference: qnm_mnoc_hf+0x0 (section: .data) -> __setup_setup_early_mem_profiling (section: .init.setup)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
