Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796337690;
	b=W/YCveEHTQmpEmfTYBgnjWTmphdKLTc6f5CELDvL8MUz42v0Vm+XphmUAQqBUPRavjpR
	 0MsRDQ6JJItwAxCWw+9nc6yxMre4lAY3BtV3NTfpH680Fg9r/zv+rjnrrDDA9QjufvZ8T
	 Df1hDrnl5f0uod24wTZGRf7G7eZT2QZSP9UtOsfTnEbKfmSFvXvYMF9z4mYeTAMUCKbiY
	 ER4C5Ke3RbOHs/u7Iqqw8eTAm/oRIFGWUX6zBPoVw28J0qK5wPuy83yNlUqqSzN2FlwfJ
	 v1Zr8om/9mICLYF3E1GgDrNiSfmgZk0vcXRABWXwihhLDY+3kBF+bnXVafqTLzZWGAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796337690;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+/GWA2pgTXz8OavyGMr2fMcxTS3peif9aArVouf7PmA=;
	b=RYdM/XalGS1XWIIXEV3TaD8D8lmM7zQKYNU55n1SO2IH5FGEFppug+M3CGa4BztX16wZ
	 pthJ7onaxPxgY9XIujXAgoGqo4yLmjI6dPtZV2nyzpXHGjW5WnKxgerb4Wi+2bJfpgiR9
	 UPObcCaOrcH73Au8iAvBDee+y4TEerohG5A15ljCP2R9BlQ1M3RFam5vSq9nvdnvYLJbg
	 2SXg346tlLA1Rf/RJGD3GlpXVXhFIK/hZI2juYzwH65LZJfJ1trlEuWX4Nriaz3j07oTl
	 WYeViSklo5SKNI/nPGsN1HATRfCRRQu6JTXJWn3Focfw2paqTyABkAsllwccTo0xl3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B+PUAZZU;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28870606A336
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 22:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28870606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B+PUAZZU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796337690; x=1827873690;
  h=date:from:to:cc:subject:message-id;
  bh=+/GWA2pgTXz8OavyGMr2fMcxTS3peif9aArVouf7PmA=;
  b=B+PUAZZUr+SJ571qsAfpNDPPcuu5B2lU0er3nFA0vbobtMj10ZQvQyQJ
   d7eUdK3XLfyUavOqErftss+83878Kc1VX9xwfuwFkYDvrHGq4n5Rs2Wsm
   8yH3JfQp9hf7L58P9ykRa4rp8NcOhCwbrhubW+ezBg58IEnJYja42TCMS
   ExriMilwxSdb0NtY4tqvO+pMsbAiUSQg4TcQMztrQ3VERHtXUS3mguwe8
   wQZep4KM7JBfanwXRTWpvFoSBRGy6VChXCKjdzQCsiIlse8HqhpO2M6aN
   CQgAdxNq4HXVN4SzCV2LlaSuHsFJgb1o26MVCECaKLudxcXyVbHufKzq/
   A==;
X-CSE-ConnectionGUID: YhQL5JPoSiCQwvWitMnLBw==
X-CSE-MsgGUID: ISAP0rpaQwuYX2VYP2JHUg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5218832"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5218832"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 14:41:29 -0800
X-CSE-ConnectionGUID: 1gLEYNNMQPmyfUtxa2pRCA==
X-CSE-MsgGUID: 0vjAOXaNRQ6iZMyZ5wW9zQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13834844"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 03 Dec 2026 14:41:28 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZFUT-000000003zy-3ImR;
	Thu, 03 Dec 2026 22:41:25 +0000
Date: Thu, 03 Dec 2026 23:40:42 +0100
From: kernel test robot <lkp@intel.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [ardb:single-pass-kallsyms 9/9] s390-linux-ld: warning:
 orphan section `.kallsyms_offsets.text' from `arch/s390/boot/kaslr.o' being
 placed in section `.kallsyms_offsets.text'
Message-ID: <20261203233743.Aq05tkki-lkp@intel.com>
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
config: s390-randconfig-r2103-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203233743.Aq05tkki-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203233743.Aq05tkki-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203233743.Aq05tkki-lkp@intel.com/

All warnings (new ones prefixed by >>):

   s390-linux-ld: warning: orphan section `.kallsyms_offsets.head.text' from `arch/s390/boot/head.o' being placed in section `.kallsyms_offsets.head.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.data' from `arch/s390/boot/als.o' being placed in section `.kallsyms_offsets.data'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/als.o' being placed in section `.kallsyms_offsets.rodata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/als.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.MODULES_END' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.MODULES_END'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.MODULES_VADDR' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.MODULES_VADDR'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.VMALLOC_END' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.VMALLOC_END'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.VMALLOC_START' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.VMALLOC_START'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.__abs_lowcore' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.__abs_lowcore'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.__memcpy_real_area' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.__memcpy_real_area'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.clock_comparator_max' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.clock_comparator_max'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.max_mappable' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.max_mappable'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.memcpy_real_ptep' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.memcpy_real_ptep'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.oldmem_data' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.oldmem_data'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.page_noexec_mask' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.page_noexec_mask'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.region_noexec_mask' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.region_noexec_mask'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.segment_noexec_mask' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.segment_noexec_mask'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.stfle_fac_list[16]' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.stfle_fac_list[16]'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.tod_clock_base' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.tod_clock_base'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.vm_layout' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.vm_layout'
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
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/kaslr.o' being placed in section `.kallsyms_offsets.text'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.bss'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.data.rel.ro' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.data.rel.ro'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.rodata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.vmlinux.info' from `arch/s390/boot/info.o' being placed in section `.kallsyms_offsets.vmlinux.info'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
