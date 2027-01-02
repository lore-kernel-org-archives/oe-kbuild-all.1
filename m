Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798887971;
	b=2enh/w7GJq/nrhZ+hJfVr4oXqAbeQ9QROdfychBMfxo3zBK4WWgHL/iS0yYDgGGG3Ncp
	 ELF5N/aA5XE4UfkSO90114K6bnb+kz/yTt2AgTbl1Cz7TDxk9W2GQ0btVb7hB0drauTKq
	 yKAeQnglFkgDLVJ1da+qkruC/EHp/zZaD3ePVem3+7noVJwnNqc6Blu6HyrrENBPDaJav
	 3zRHQcHeG3OdF59bThoLeGRFphZ9h88NrAih0GdIsdP20qp2a8jlfEQLLlt0zIAPajPHo
	 tW4h6OVwJJKIUQ+Hbt8gm2SADZo1eHxAWflBjT7U66VXgrMb113SGUNq4zGPVqaISKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798887971;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=oa8M+mueEVfjOLv00l2kIf9pasz8OPvYBXHP+7LkPdo=;
	b=vT+09VI9w5T+yfcaoPNsW0xCCHWcuLwUk3QzU6qy3ZTfCcZnoOdqftrfEorw7y4rWR4I
	 ywm/jNgpyxHV7sHVBj3nhFxgcXq06+Tkfb9BgGXrmI8rsBDJACGD118Nvb8U7PiX6megI
	 /aQAXPtPFmaTErCx5+C8yUBxarD1bWuZTOgvgfYaYeNK6YfQJ9i1UrcRI761SE7DqkcD/
	 oGPMF6SIHWU38hlSAK5jV0GLWcjOUuugFyDZrRXDafGOew7HArnvkSe8Jnn/BS7YFSsAl
	 ychGm21O5g5EM+k/6P29ApqfRyJg/IxSgS0aW7yfsgjPZxSIRCiUeFnEoh6hRefgsRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XptUPgyU;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEA2606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 11:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DEA2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XptUPgyU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798887971; x=1830423971;
  h=date:from:to:cc:subject:message-id;
  bh=oa8M+mueEVfjOLv00l2kIf9pasz8OPvYBXHP+7LkPdo=;
  b=XptUPgyUcPumzQEmp0KajNNDATPAhVBX3v1jdPwf/hEYmnEkRTXAUQZZ
   wkaivvXNPCQIJ/IjXpyX2/jzXFLkwYyjhJ2K+ohHz0VEkl1Skp2FpzJQQ
   WdFOIlljCpNsDRoDf/w297GMmQ1cnacGutdqKwFNCHMUCzV7nKRDoHTwX
   HcRW3ZgHQRaczx2I+9crS52TwC417PDfNoO3yqZRS9Q928KbUX6MUCPLt
   3IdO5Maf1t9mvnQrycXUoAGoIRbkuoPqa5+eowouztdKp8NJgxq5mc7P7
   lF+gaWRw85WoeOh5esi0Fe3pmK+ZTk6JQsvI7/lAM2JKwLV70jzcXGCA5
   A==;
X-CSE-ConnectionGUID: rzgl/PDYTOCy30BrcGVHtw==
X-CSE-MsgGUID: 1Cln8VkHQeazuHmNdD93YQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7709007"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7709007"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 03:06:11 -0800
X-CSE-ConnectionGUID: rEPucvoNR1e1/05WIzLIgA==
X-CSE-MsgGUID: DieB86vgT2qx+aOR1M31ZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="12762726"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 02 Jan 2027 03:06:09 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjww2-000000001FL-3ICK;
	Sat, 02 Jan 2027 11:06:06 +0000
Date: Sat, 02 Jan 2027 12:05:46 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12-p3s] htmldocs:
 ./include/linux/fs.h:998: warning: Excess struct member 'order' description
 in 'file_ra_state'
Message-ID: <20270102120415.U64EwAyu-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Ryan,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android16-6.12-p3s
head:   3eabdc1ede08313687006ee04e29aa043b1c4bfa
commit: 23aadcd1d9764a7dba1c6e3f6d63f89c2ebd435a BACKPORT: mm/readahead: store folio order in struct file_ra_state
date:   1 year, 1 month ago
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.2, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20270102/20270102120415.U64EwAyu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102120415.U64EwAyu-lkp@intel.com/

All warnings (new ones prefixed by >>):

   ./include/linux/usb.h:1289: warning: Function parameter or struct member 'ANDROID_KABI_RESERVE(4' not described in 'usb_driver'
   ./include/linux/usb.h:1686: warning: Function parameter or struct member 'ANDROID_KABI_RESERVE(1' not described in 'urb'
   ./include/linux/usb.h:1686: warning: Function parameter or struct member 'ANDROID_KABI_RESERVE(2' not described in 'urb'
   ./include/linux/usb.h:1686: warning: Function parameter or struct member 'ANDROID_KABI_RESERVE(3' not described in 'urb'
   ./include/linux/usb.h:1686: warning: Function parameter or struct member 'ANDROID_KABI_RESERVE(4' not described in 'urb'
>> ./include/linux/fs.h:998: warning: Excess struct member 'order' description in 'file_ra_state'
   ./include/linux/fs.h:1086: warning: Function parameter or struct member 'ANDROID_KABI_RESERVE(1' not described in 'file'
   ./include/linux/fs.h:1086: warning: Function parameter or struct member 'ANDROID_KABI_RESERVE(2' not described in 'file'
   ./fs/eventpoll.c:2068: warning: Function parameter or struct member 'ep' not described in 'ep_get_upwards_depth_proc'
   ./fs/eventpoll.c:2068: warning: Function parameter or struct member 'depth' not described in 'ep_get_upwards_depth_proc'
   ./include/drm/drm_drv.h:372: warning: Incorrect use of kernel-doc format:          * @fbdev_probe


vim +998 ./include/linux/fs.h

^1da177e4c3f41 Linus Torvalds          2005-04-16  975  
c790fbf20a53e8 Matthew Wilcox (Oracle  2021-04-07  976) /**
c790fbf20a53e8 Matthew Wilcox (Oracle  2021-04-07  977)  * struct file_ra_state - Track a file's readahead state.
c790fbf20a53e8 Matthew Wilcox (Oracle  2021-04-07  978)  * @start: Where the most recent readahead started.
c790fbf20a53e8 Matthew Wilcox (Oracle  2021-04-07  979)  * @size: Number of pages read in the most recent readahead.
84dacdbd5352bf NeilBrown               2022-03-22  980   * @async_size: Numer of pages that were/are not needed immediately
84dacdbd5352bf NeilBrown               2022-03-22  981   *      and so were/are genuinely "ahead".  Start next readahead when
84dacdbd5352bf NeilBrown               2022-03-22  982   *      the first of these pages is accessed.
84dacdbd5352bf NeilBrown               2022-03-22  983   * @ra_pages: Maximum size of a readahead request, copied from the bdi.
23aadcd1d9764a Ryan Roberts            2025-06-09  984   * @order: Preferred folio order used for most recent readahead.
c790fbf20a53e8 Matthew Wilcox (Oracle  2021-04-07  985)  * @mmap_miss: How many mmap accesses missed in the page cache.
c790fbf20a53e8 Matthew Wilcox (Oracle  2021-04-07  986)  * @prev_pos: The last byte in the most recent read request.
84dacdbd5352bf NeilBrown               2022-03-22  987   *
84dacdbd5352bf NeilBrown               2022-03-22  988   * When this structure is passed to ->readahead(), the "most recent"
84dacdbd5352bf NeilBrown               2022-03-22  989   * readahead means the current readahead.
^1da177e4c3f41 Linus Torvalds          2005-04-16  990   */
^1da177e4c3f41 Linus Torvalds          2005-04-16  991  struct file_ra_state {
c790fbf20a53e8 Matthew Wilcox (Oracle  2021-04-07  992) 	pgoff_t start;
c790fbf20a53e8 Matthew Wilcox (Oracle  2021-04-07  993) 	unsigned int size;
c790fbf20a53e8 Matthew Wilcox (Oracle  2021-04-07  994) 	unsigned int async_size;
c790fbf20a53e8 Matthew Wilcox (Oracle  2021-04-07  995) 	unsigned int ra_pages;
c790fbf20a53e8 Matthew Wilcox (Oracle  2021-04-07  996) 	unsigned int mmap_miss;
c790fbf20a53e8 Matthew Wilcox (Oracle  2021-04-07  997) 	loff_t prev_pos;
^1da177e4c3f41 Linus Torvalds          2005-04-16 @998  };
^1da177e4c3f41 Linus Torvalds          2005-04-16  999  

:::::: The code at line 998 was first introduced by commit
:::::: 1da177e4c3f41524e886b7f1b8a0c1fc7321cac2 Linux-2.6.12-rc2

:::::: TO: Linus Torvalds <torvalds@ppc970.osdl.org>
:::::: CC: Linus Torvalds <torvalds@ppc970.osdl.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
