Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417525;
	b=pVS53Eg9os4q35NwhBilcrsrXsOrek9j8HthFXgtySnI7AKdQLPragYzM9THoAukAF7D
	 ouymTT+yAS4LKVjk6VhlbTKIMS7xmxlzIABKSJmkPhplNEmQbCfWi1McUDJnUCeJfIt1Y
	 n3m/8z38Zw1IlFlaq0tKNNbYHhUwBpEs3JXVRA2FoLHVZHQ4SJH+fkm/y4eTY34XLK/JC
	 l67pBo3IaGZdnMoKxRSFOWQifMnMizKq9NDbGHKUwKJrXS2E13w8pMwBoTH/2dTFAwF8U
	 nT6Z3XhyFgSS1rlwZgqx0NyGirwjs/0FlaK4CXfrNF5KIPlG44jpCmC8tOnntKo5AtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417525;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=xuSBnvylkyw9BrfnmjJbJb6UWtoWkKZ8x1TBNdsdhyg=;
	b=b+1Lesg9l0AgpAkBXkdkkgAWQAxBmda/wqQkKV1BjCir8HJjMDAp5/OkB5LzTo+/Tb+T
	 QlF8oJbAtXQ3152AhEcS70gBk7zaLXq4V3PDXk0z9k3k6p3st5P/OsCvBni4Rp+xUpHEX
	 tINcLA82JK13YASZRoxgV+2GnRm0LgmYooM7ODba/BS6v435bQzhZw3PpYcvv3ZVbAWZt
	 zFn8d08EEGTdw3cMah872MPrecchx3WZYbigRy0Uwzm3/DSs23ffAV4D88YmxXBEuteBK
	 8Zn8EsyM1No/7Ltb9Guc5zXNsyfFf9pK+suuvZYgtM9H7QNfj5bs5G9UruCGZw2CB0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X5L6NmUj;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B697B606A688
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 10:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B697B606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X5L6NmUj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797417524; x=1828953524;
  h=date:from:to:cc:subject:message-id;
  bh=xuSBnvylkyw9BrfnmjJbJb6UWtoWkKZ8x1TBNdsdhyg=;
  b=X5L6NmUjkSJ+eNOwIbi/pzsFNn/xEjRhPgBpdx7rCtacUNoF5NLkY++8
   d8LBcFwRObECtof+WePO6mbJuieTuwFFh7fM84rQSjIzQN22itQZT1xu4
   e4jB8omzvq7UT3ufk+hab0gijNVPwlatbk/Xk51xBahqChekUAFninJR4
   ec8PYtbbz9kGZqlu9SUWh7Ey8KBqvcCaFcrB3fM9ROBQ1wzFHZuA+xCA2
   UzF9dpaobmkrHGBT2QUrCLbOVOwJnOxTkCjlVH7qzlzff6WN34KG1U0DS
   hLAU3zSNzmnwLu/gseISb0LMYBDy3u3XDJD+GvQ+ArS8sOAowHNjdA7NH
   g==;
X-CSE-ConnectionGUID: tJXKormnT6KDSn6Ds4VDzA==
X-CSE-MsgGUID: FTYr0ZVwTMCPwS73LnMsBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6444629"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6444629"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:38:43 -0800
X-CSE-ConnectionGUID: Avnqc0IGR5uJ233q6vKedg==
X-CSE-MsgGUID: 876iCWhhQhCNoUud4yzpaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17521313"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 16 Dec 2026 02:38:42 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdmP9-000000003et-2x7e;
	Wed, 16 Dec 2026 10:38:39 +0000
Date: Wed, 16 Dec 2026 11:38:29 +0100
From: kernel test robot <lkp@intel.com>
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [vireshk:virtio/msg-dnu 14/22]
 include/linux/dma-buf.h:682:52: warning: omitting the parameter name in a
 function definition is a C23 extension
Message-ID: <20261216113631.QEzQNehO-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vireshk/linux.git virtio/msg-dnu
head:   9faf9aea0107f1e4a36383055801aa9717fd40dd
commit: 863cd4c0dd45d1f4f3527107db92e11d9b091f4c [14/22] dma-buf: add no-op stubs when CONFIG_DMA_SHARED_BUFFER is disabled
config: powerpc64-alldefconfig (https://download.01.org/0day-ci/archive/20261216/20261216113631.QEzQNehO-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 2026b46b7de9262c76a75cc97c8daf3af7bc261e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216113631.QEzQNehO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216113631.QEzQNehO-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from block/fops.c:22:
   In file included from include/linux/dma-buf-io.h:5:
>> include/linux/dma-buf.h:682:52: warning: omitting the parameter name in a function definition is a C23 extension [-Wc23-extensions]
     682 |                                struct vm_area_struct *vma, unsigned long)
         |                                                                         ^
   1 warning generated.


vim +682 include/linux/dma-buf.h

   675	
   676	static inline void
   677	dma_buf_unmap_attachment_unlocked(struct dma_buf_attachment *attach,
   678					  struct sg_table *sg_table,
   679					  enum dma_data_direction direction) { }
   680	
   681	static inline int dma_buf_mmap(struct dma_buf *dmabuf,
 > 682				       struct vm_area_struct *vma, unsigned long)
   683	{
   684		return -EOPNOTSUPP;
   685	}
   686	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
