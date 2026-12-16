Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439089;
	b=HaW3l7oIBlX/laUF2pwAYY8ZiImt4fILPmr2GWwbPTE5+U8gHNElIiMSTfK5UYKnUdIC
	 /BJjNEkaMjLFBDnFe5LN9FakedLKtZeCsqY2Mxv7hstry678m2hLowErRFjFMn+VYxurL
	 oupTNTNtMlinls/WVDIN+nX0npt9jejwRiMjfn7uCwNJxdCuV+ygAYSRxMP/6eoqkWiyV
	 MoWvU0U5jgMHBkPxvZQYBZeyqgFkekLtSQOiahBooDiGSpP5VDjh65d9d2bbBSKqDvXpK
	 yEyxuNesFCjH2QUp9TPYn3VZxAPW+zAfDcXnVnpcO06arWotz1a+qzLGVCu68/g9R6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439089;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=sdPUGx0RGJdLONLfr+LGjOIuW8ifGSsQ5TszeBYXGaw=;
	b=Btvdfh83rcmC7Xfv/IFGGlVJai7a8FFBZiSlV+o5/1N4jTsdrvHSRrBkQ94zCSYTbRtA
	 FwRdrBF1XQjjq6XO9zUArCKKSOIM+d+9uP4PcUWX9PuAlr91xj3TX16GkV6wAk/PSFRqe
	 pBEZavnoD7E/Kt1NVa4R4X8+XvtGUJxhqCXvgfWe0x65fiDA/u4feePXWj2BiMSTBUwkD
	 yrUVv8U1kVL/LXMA9fzPjAMBvwAzNAkzh1L9RYlTWRGP4/bHDeH2Hryb+Jwq9hQMiV/NW
	 o05aPO9BTI/vhxsRnuOEprZIIDtZZ7cSco7jG1Y9/Oiq/7HdaIBAfBmQn3YspkTeZ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KZwZi1IK;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3421606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 16:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3421606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KZwZi1IK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797439089; x=1828975089;
  h=date:from:to:cc:subject:message-id;
  bh=sdPUGx0RGJdLONLfr+LGjOIuW8ifGSsQ5TszeBYXGaw=;
  b=KZwZi1IKQoZ1Lu5aa+kh+t1Z1qvMWM3jHDkis5Bu/Rb5uvUP2rBeKNx2
   TSW3sRTbXi7nR0DIxNxG9qHFcLbOzJcw170HFAZG27dZ5SiRid9VFdxl7
   90NH6CQq2xVlB1MiE2nyJHfixE0ZIomJdiB5U//hJwbOHDwsH7axGsEzv
   /oWGQnNMkuDo6fHpPNPL8UtHQoxgyVpfs8qYK0rPWGSr7nW+QHRTwVP9k
   tfoBwpMoEwyUDjb5Nh01byjEhLvNABFBtcfS2WniEHjAN9t6qvoMbjabm
   SEbVr4j1CMuLrtpbee+DJy43msmUzEXP195nRJjrYvb4BK7X6y425Y25q
   Q==;
X-CSE-ConnectionGUID: ILy6Aq6sTNmXiuMRhlgPoQ==
X-CSE-MsgGUID: EyyLIFn3SQ+IxrDMttwTAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6491753"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6491753"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:38:09 -0800
X-CSE-ConnectionGUID: TGWJRdUQQqKMh67kf4qoQA==
X-CSE-MsgGUID: 8lgz4dvuTh6D7d5e+M7v1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19120034"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 08:38:07 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xds0z-000000003on-0RqI;
	Wed, 16 Dec 2026 16:38:05 +0000
Date: Wed, 16 Dec 2026 17:37:58 +0100
From: kernel test robot <lkp@intel.com>
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [vireshk:virtio/msg-dnu 15/24]
 include/linux/dma-buf.h:682:52: warning: omitting the parameter name in a
 function definition is a C2x extension
Message-ID: <20261216173320.f6bwnalO-lkp@intel.com>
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
commit: f9eedbc61eb9588e60314edfdd05ef4ff98a7533 [15/24] dma-buf: add no-op stubs when CONFIG_DMA_SHARED_BUFFER is disabled
config: powerpc-tqm8xx_defconfig (https://download.01.org/0day-ci/archive/20261216/20261216173320.f6bwnalO-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216173320.f6bwnalO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216173320.f6bwnalO-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from block/fops.c:22:
   In file included from include/linux/dma-buf-io.h:5:
>> include/linux/dma-buf.h:682:52: warning: omitting the parameter name in a function definition is a C2x extension [-Wc2x-extensions]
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
