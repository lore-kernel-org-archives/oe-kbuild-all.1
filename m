Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325565;
	b=UrVHXSrZcSvsvDIClj4RdxzjpG4EvPbbztG71YAmB696E6m3qEmk1FZh6kZd9lNOdcXt
	 oKfbYKonoyqyFis4dp2RIx5TZqSA7PsWVUcANlxhuLujrOAo4v6PXCyMJqOeAENf7wlbK
	 3oNNKuDHHCAL01kEKTDJ3Agd0PNowWmA4XE2DN3jdytQCEQUT16LwoYg6uhTGexoIGe0B
	 YeDbBQFe+CuRK9YUNLPJmM/XoDsuZ/TMdt/Zv3wkaYHvDHEIKn3MlYFvHebmJZ5FiFwFF
	 bbVdMv4gKyn7tC+hNXDVqIykRx4v/bWhzPGTWXFFiPt8g/Dl2z2Z5xfHdxonLXSdjpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325565;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=RzxZWH/Mlcm9kvo9J+oTqC5JyNclJbmokl3uj3v92ZU=;
	b=jBIFfbwSuzoPT3gf7CrOKJoybOvcVrkqPYZ6zaBNAFbUYRLt0J+Caa3NO87h2Cvg8Dc1
	 fUHENtjGJhTMKb9V0V+u2Q9Ei4uCrpUR8p6JMBs1BlLgNQ+lmKKdLIYjSkwrBCN66rOYN
	 sNiAdIJTEsDy4W8sRDBxgTVD6UepV9Td5He/f9q7VHG+DwD+iH1ImFDWWRTMcXteNkQjF
	 XnAAR5p/ZOSIXSbaQR8rLsrb87TWdkpG6BRWJ0onYPQXTvmX+CwlbuQdUQIugUN48R/Bx
	 wtwYQTPPStqkAmPLjYRmxjfl/Gz9qo5amA4wZbPh5JTVpuxs5Er7fNE6RHynEsmDF7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="E/X8VY1k";
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA13606A6B3
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 19:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BA13606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E/X8VY1k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796325564; x=1827861564;
  h=date:from:to:cc:subject:message-id;
  bh=RzxZWH/Mlcm9kvo9J+oTqC5JyNclJbmokl3uj3v92ZU=;
  b=E/X8VY1k3f/jm4PYSSgbuPwlVp0kpQgQ6w7MvcYx0ylAIQnf1gJ9FDoD
   2yIXK8MMa+S9TIyC8UU0O6yOAUyh9njtebGJsMT1z/A6vWvgLlB5r2DKY
   4KLQM2fFHuAHmfr732nGoXZeZgA639nI7L0x2g6DigTX/CHmhG7toQIYI
   eAdrkoMbSleEBiX1+BG5cwFzCwT6zDAV0YkXw7CLw4eIQpT8Lr98wY0Pe
   PjyFjgQ24xSzbV3YzAZieUCtiY3gJEIxVCr8jmZDMTqjiEKGObQWmFzc6
   QLjpGhFVYqIDZx2qepb52kcF7QEPZ3JjACKI669JI/6SB7Z1SJD7/Sk7I
   w==;
X-CSE-ConnectionGUID: 3G71bdF+SVuq52daGoJMcg==
X-CSE-MsgGUID: BovWRgLNTsaoNtyCE9XJiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5154747"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5154747"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:19:22 -0800
X-CSE-ConnectionGUID: 3BUJUXArRSmwwHgfc2PAcQ==
X-CSE-MsgGUID: 4Yc1o6YFTUWz+mLTTdcFGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13723927"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 03 Dec 2026 11:19:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZCKs-000000003t8-1aQq;
	Thu, 03 Dec 2026 19:19:18 +0000
Date: Thu, 03 Dec 2026 20:18:33 +0100
From: kernel test robot <lkp@intel.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [ardb:single-pass-kallsyms 9/9] s390-linux-ld: warning:
 orphan section `.kallsyms_offsets.head.text' from `arch/s390/boot/head.o'
 being placed in section `.kallsyms_offsets.head.text'
Message-ID: <20261203200838.tn1SVU9Q-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git single-pass-kallsyms
head:   02d3ccd09ab6cdb8028b42a5a3d8d58161fbe3e4
commit: 02d3ccd09ab6cdb8028b42a5a3d8d58161fbe3e4 [9/9] kallsyms: Generate the tables from the objects of vmlinux
config: s390-randconfig-2003-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203200838.tn1SVU9Q-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203200838.tn1SVU9Q-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203200838.tn1SVU9Q-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.head.text' from `arch/s390/boot/head.o' being placed in section `.kallsyms_offsets.head.text'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.data' from `arch/s390/boot/als.o' being placed in section `.kallsyms_offsets.data'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/als.o' being placed in section `.kallsyms_offsets.rodata'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/als.o' being placed in section `.kallsyms_offsets.text'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.MODULES_END' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.MODULES_END'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.MODULES_VADDR' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.MODULES_VADDR'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.VMALLOC_END' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.VMALLOC_END'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.VMALLOC_START' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.VMALLOC_START'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.__abs_lowcore' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.__abs_lowcore'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.__memcpy_real_area' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.__memcpy_real_area'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.clock_comparator_max' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.clock_comparator_max'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.max_mappable' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.max_mappable'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.memcpy_real_ptep' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.memcpy_real_ptep'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.oldmem_data' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.oldmem_data'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.page_noexec_mask' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.page_noexec_mask'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.region_noexec_mask' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.region_noexec_mask'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.segment_noexec_mask' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.segment_noexec_mask'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.stfle_fac_list[16]' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.stfle_fac_list[16]'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.tod_clock_base' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.tod_clock_base'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.vm_layout' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.vm_layout'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.vmemmap' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.vmemmap'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.vmemmap_size' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.vmemmap_size'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.bss'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.rodata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.physmem_info' from `arch/s390/boot/physmem_info.o' being placed in section `.kallsyms_offsets.boot.data.physmem_info'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/physmem_info.o' being placed in section `.kallsyms_offsets.bss'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/physmem_info.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.early_command_line' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.boot.data.early_command_line'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.__kaslr_enabled' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.boot.preserved.data.__kaslr_enabled'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.cmma_flag' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.boot.preserved.data.cmma_flag'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.ipl_block' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.boot.preserved.data.ipl_block'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.ipl_block_valid' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.boot.preserved.data.ipl_block_valid'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.zlib_dfltcc_support' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.boot.preserved.data.zlib_dfltcc_support'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.bss'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.data' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.data'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.parmarea' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.parmarea'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.early_ipl_comp_list_addr' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.boot.data.early_ipl_comp_list_addr'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.early_ipl_comp_list_size' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.boot.data.early_ipl_comp_list_size'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.ipl_cert_list_addr' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.boot.preserved.data.ipl_cert_list_addr'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.ipl_cert_list_size' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.boot.preserved.data.ipl_cert_list_size'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.ipl_secure_flag' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.boot.preserved.data.ipl_secure_flag'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.bss'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.direct_pages_count[PG_DIRECT_MAP_MAX]' from `arch/s390/boot/vmem.o' being placed in section `.kallsyms_offsets.boot.preserved.data.direct_pages_count[PG_DIRECT_MAP_MAX]'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.s390_invalid_asce' from `arch/s390/boot/vmem.o' being placed in section `.kallsyms_offsets.boot.preserved.data.s390_invalid_asce'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/vmem.o' being placed in section `.kallsyms_offsets.bss'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/vmem.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.noinstr.text' from `arch/s390/boot/string.o' being placed in section `.kallsyms_offsets.noinstr.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/string.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.data' from `arch/s390/boot/ebcdic.o' being placed in section `.kallsyms_offsets.data'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/ebcdic.o' being placed in section `.kallsyms_offsets.rodata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.sclp_info_sccb' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.boot.data.sclp_info_sccb'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.sclp_info_sccb_valid' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.boot.data.sclp_info_sccb_valid'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.sclp_early_sccb' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.boot.preserved.data.sclp_early_sccb'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.bss'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.init.text' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.init.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/ipl_vmparm.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/cmdline.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/version.o' being placed in section `.kallsyms_offsets.rodata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/pgm_check.o' being placed in section `.kallsyms_offsets.rodata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/pgm_check.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/ctype.o' being placed in section `.kallsyms_offsets.rodata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.ipldata' from `arch/s390/boot/ipl_data.o' being placed in section `.kallsyms_offsets.ipldata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.alt_debug' from `arch/s390/boot/alternative.o' being placed in section `.kallsyms_offsets.boot.preserved.data.alt_debug'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.machine_features[1]' from `arch/s390/boot/alternative.o' being placed in section `.kallsyms_offsets.boot.preserved.data.machine_features[1]'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/alternative.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.prot_virt_guest' from `arch/s390/boot/uv.o' being placed in section `.kallsyms_offsets.boot.preserved.data.prot_virt_guest'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.prot_virt_host' from `arch/s390/boot/uv.o' being placed in section `.kallsyms_offsets.boot.preserved.data.prot_virt_host'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.uv_info' from `arch/s390/boot/uv.o' being placed in section `.kallsyms_offsets.boot.preserved.data.uv_info'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/uv.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.boot_earlyprintk' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.boot.data.boot_earlyprintk'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.boot_rb' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.boot.data.boot_rb'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.boot_rb_off' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.boot.data.boot_rb_off'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.bootdebug' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.boot.data.bootdebug'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.bootdebug_filter' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.boot.data.bootdebug_filter'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.bss'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.data' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.data'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.rodata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/trampoline.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.data.rel.ro' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.data.rel.ro'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.rodata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.vmlinux.info' from `arch/s390/boot/info.o' being placed in section `.kallsyms_offsets.vmlinux.info'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
