Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623838;
	b=LJV7vITl7jqphjJej5iLA+2VFv03a4OS/2UJgCILtjjJXMdeZxANtm3xgCyaQONr6C+z
	 Cr1EO2tuTpbVBonf+RxQoYRPSWu1BAQOj0hmZAC8bUkkBwpfoAnpOvEsaG4wgjl5ZoWP2
	 cuLT+TD/wy/0/1lnYO3IdGYyBesnBZeUzwyk48mGDhjjicZT6q5H8nEFWRYckC6r1R2GT
	 bBbsyZV3GICxxvT2mmva9e6zsbRDlV2IFPBx1Npise3PiIrcMGDsmkQOdG9n29tVitDKh
	 LcFTtbB0aoL+GbXw9Uj3kby/vh7aHxklwjkUIu+EQOLFzGLV9uuiEeN7hA67Z3VVibA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623838;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Jump4jKSUxtWEtzWYzlczEM10acJQrFTIdgmyrHJp1U=;
	b=AdwxdrMXnDptUYN3JJGs5mTa/MD5lHg40YbNyUapmdr/pCU9G7w9rynRybgeP7ctPgJv
	 2v8vu7EkHNzjsNnOSQuRKOzIebqFi+mzAqTot1+eRzbNpXsaiRR/tZ70tDj6vjL6i8O8f
	 VzQ9mumCLL84CFia42AzptBxlVhieOxHi9GnIEimOjlN/r8CoNiUgcHGU5hYVuZFsKnQu
	 GoAPDBkF99DLXlokQ+964JXImy/i2gIzl0efkLafDnqMap1P23fJKNg/Jpm5Vx3AaW5AF
	 rqD5T2QBiqSxT65FK21wnhGgmFGD9SM++vbgrIPsbmtWSYn9fvrePbLN+oHgdWL7x/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IqEGy+fG;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B86606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon,  7 Dec 2026 06:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IqEGy+fG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796623837; x=1828159837;
  h=date:from:to:cc:subject:message-id;
  bh=Jump4jKSUxtWEtzWYzlczEM10acJQrFTIdgmyrHJp1U=;
  b=IqEGy+fGwKJk9RNJIdTBopGkh3LFZodRVxTJfcB66QNFmriUE0iimHCa
   ljRNRKVLoTpE8Vy293/g1b58roHGsv9Gz3TNYhHnSMQNkB7w6r3jK/xuT
   CKmw8GiLSQDvFAiN5BH3cApsvWA+Kp2DiLceeIzF4Yh0Z+8WDmLv6BGpi
   0RMA0pKXpuvc0UY0uP3sp2FNAw3M620i/ZAEwWVoyIizsEcgmep/6w+0g
   jYg3qo6mpBp+dJlUhdWMgh7b2p2GGi1X+FGa9qysU86KLBl80PsiNabtI
   gRpXhJO62384SXsPc0rUxKfg4NHmhvWXeQA9EozNhZIZVxGyMJVYpZty2
   Q==;
X-CSE-ConnectionGUID: 6+y6QCBLQM+BZOTdtA2DPQ==
X-CSE-MsgGUID: bciIeglCS2eijflEuc3H2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5441944"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5441944"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:10:37 -0800
X-CSE-ConnectionGUID: 2m9x6hh6RXC6RdqX+PGLIw==
X-CSE-MsgGUID: oMeqdmZFQ6KeCiVY4ZS9KQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15123029"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 06 Dec 2026 22:10:36 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaRvl-000000005Oo-1ybz;
	Mon, 07 Dec 2026 06:10:33 +0000
Date: Mon, 07 Dec 2026 07:10:24 +0100
From: kernel test robot <lkp@intel.com>
To: YanXin Li <fadouse@pm.me>
Cc: oe-kbuild-all@lists.linux.dev, Xiang Gao <xiang@kernel.org>,
 linux-erofs@lists.ozlabs.org
Subject: [xiang-erofs:fixes 5/5] fs/erofs/super.c:275:54: error:
 'data' undeclared; did you mean '_data'?
Message-ID: <20261207070336.o4KZjUmJ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs.git fixes
head:   83e569b475d337ee14dd9dd6c940b6797473e717
commit: 83e569b475d337ee14dd9dd6c940b6797473e717 [5/5] erofs: validate fsoffset alignment and fix metadata reads
config: arc-randconfig-2200-20261207 (https://download.01.org/0day-ci/archive/20261207/20261207070336.o4KZjUmJ-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207070336.o4KZjUmJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261207070336.o4KZjUmJ-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from fs/erofs/xattr.h:9,
                    from fs/erofs/super.c:15:
   fs/erofs/super.c: In function 'erofs_read_superblock':
>> fs/erofs/super.c:275:54: error: 'data' undeclared (first use in this function); did you mean '_data'?
      erofs_err(sb, "cannot read erofs superblock: %pe", data);
                                                         ^~~~
   fs/erofs/internal.h:25:41: note: in definition of macro 'erofs_err'
     _erofs_printk(sb, KERN_ERR fmt "\n", ##__VA_ARGS__)
                                            ^~~~~~~~~~~
   fs/erofs/super.c:275:54: note: each undeclared identifier is reported only once for each function it appears in
      erofs_err(sb, "cannot read erofs superblock: %pe", data);
                                                         ^~~~
   fs/erofs/internal.h:25:41: note: in definition of macro 'erofs_err'
     _erofs_printk(sb, KERN_ERR fmt "\n", ##__VA_ARGS__)
                                            ^~~~~~~~~~~


vim +275 fs/erofs/super.c

dfeab2e95a75a42 fs/erofs/super.c              Gao Xiang           2021-10-14  265  
99634bf388db040 fs/erofs/super.c              Gao Xiang           2019-09-04  266  static int erofs_read_superblock(struct super_block *sb)
ba2b77a8202287d drivers/staging/erofs/super.c Gao Xiang           2018-07-26  267  {
2c534624ae70100 fs/erofs/super.c              Hongzhen Luo        2024-08-06  268  	struct erofs_sb_info *sbi = EROFS_SB(sb);
ed6e0401e68bdfe fs/erofs/super.c              Jeffle Xu           2022-02-09  269  	struct erofs_buf buf = __EROFS_BUF_INITIALIZER;
0259f209487c839 fs/erofs/super.c              Gao Xiang           2019-09-04  270  	struct erofs_super_block *dsb;
ba2b77a8202287d drivers/staging/erofs/super.c Gao Xiang           2018-07-26  271  	int ret;
ba2b77a8202287d drivers/staging/erofs/super.c Gao Xiang           2018-07-26  272  
83e569b475d337e fs/erofs/super.c              YanXin Li           2026-12-07  273  	dsb = erofs_read_metabuf(&buf, sb, EROFS_SUPER_OFFSET, false);
83e569b475d337e fs/erofs/super.c              YanXin Li           2026-12-07  274  	if (IS_ERR(dsb)) {
bb6713757f26cb1 fs/erofs/super.c              Zhiguo Niu          2026-12-01 @275  		erofs_err(sb, "cannot read erofs superblock: %pe", data);
83e569b475d337e fs/erofs/super.c              YanXin Li           2026-12-07  276  		return PTR_ERR(dsb);
ba2b77a8202287d drivers/staging/erofs/super.c Gao Xiang           2018-07-26  277  	}
ba2b77a8202287d drivers/staging/erofs/super.c Gao Xiang           2018-07-26  278  
ba2b77a8202287d drivers/staging/erofs/super.c Gao Xiang           2018-07-26  279  	ret = -EINVAL;
0259f209487c839 fs/erofs/super.c              Gao Xiang           2019-09-04  280  	if (le32_to_cpu(dsb->magic) != EROFS_SUPER_MAGIC_V1) {
4f761fa253b49f6 fs/erofs/super.c              Gao Xiang           2019-09-04  281  		erofs_err(sb, "cannot find valid erofs superblock");
ba2b77a8202287d drivers/staging/erofs/super.c Gao Xiang           2018-07-26  282  		goto out;
ba2b77a8202287d drivers/staging/erofs/super.c Gao Xiang           2018-07-26  283  	}
ba2b77a8202287d drivers/staging/erofs/super.c Gao Xiang           2018-07-26  284  
d3c4bdcc756e60b fs/erofs/super.c              Jingbo Xu           2023-03-13  285  	sbi->blkszbits = dsb->blkszbits;
d3c4bdcc756e60b fs/erofs/super.c              Jingbo Xu           2023-03-13  286  	if (sbi->blkszbits < 9 || sbi->blkszbits > PAGE_SHIFT) {
d3c4bdcc756e60b fs/erofs/super.c              Jingbo Xu           2023-03-13  287  		erofs_err(sb, "blkszbits %u isn't supported", sbi->blkszbits);
d3c4bdcc756e60b fs/erofs/super.c              Jingbo Xu           2023-03-13  288  		goto out;
d3c4bdcc756e60b fs/erofs/super.c              Jingbo Xu           2023-03-13  289  	}
83e569b475d337e fs/erofs/super.c              YanXin Li           2026-12-07  290  	if (sbi->dif0.fsoff & ((1UL << sbi->blkszbits) - 1)) {
83e569b475d337e fs/erofs/super.c              YanXin Li           2026-12-07  291  		erofs_err(sb, "fsoffset %llu is not aligned to block size %lu",
83e569b475d337e fs/erofs/super.c              YanXin Li           2026-12-07  292  			  sbi->dif0.fsoff, 1UL << sbi->blkszbits);
83e569b475d337e fs/erofs/super.c              YanXin Li           2026-12-07  293  		goto out;
83e569b475d337e fs/erofs/super.c              YanXin Li           2026-12-07  294  	}
d3c4bdcc756e60b fs/erofs/super.c              Jingbo Xu           2023-03-13  295  	if (dsb->dirblkbits) {
d3c4bdcc756e60b fs/erofs/super.c              Jingbo Xu           2023-03-13  296  		erofs_err(sb, "dirblkbits %u isn't supported", dsb->dirblkbits);
d3c4bdcc756e60b fs/erofs/super.c              Jingbo Xu           2023-03-13  297  		goto out;
d3c4bdcc756e60b fs/erofs/super.c              Jingbo Xu           2023-03-13  298  	}
d3c4bdcc756e60b fs/erofs/super.c              Jingbo Xu           2023-03-13  299  
b858a4844cfba3d fs/erofs/super.c              Pratik Shinde       2019-11-04  300  	sbi->feature_compat = le32_to_cpu(dsb->feature_compat);
de06a6a375414be fs/erofs/super.c              Gao Xiang           2021-03-29  301  	if (erofs_sb_has_sb_chksum(sbi)) {
83e569b475d337e fs/erofs/super.c              YanXin Li           2026-12-07  302  		ret = erofs_superblock_csum_verify(sb, dsb);
b858a4844cfba3d fs/erofs/super.c              Pratik Shinde       2019-11-04  303  		if (ret)
b858a4844cfba3d fs/erofs/super.c              Pratik Shinde       2019-11-04  304  			goto out;
b858a4844cfba3d fs/erofs/super.c              Pratik Shinde       2019-11-04  305  	}
b858a4844cfba3d fs/erofs/super.c              Pratik Shinde       2019-11-04  306  
0508c1ad0f264a2 fs/erofs/super.c              Wei Yongjun         2021-05-19  307  	ret = -EINVAL;
2c534624ae70100 fs/erofs/super.c              Hongzhen Luo        2024-08-06  308  	sbi->feature_incompat = le32_to_cpu(dsb->feature_incompat);
2c534624ae70100 fs/erofs/super.c              Hongzhen Luo        2024-08-06  309  	if (sbi->feature_incompat & ~EROFS_ALL_FEATURE_INCOMPAT) {
2c534624ae70100 fs/erofs/super.c              Hongzhen Luo        2024-08-06  310  		erofs_err(sb, "unidentified incompatible feature %x, please upgrade kernel",
2c534624ae70100 fs/erofs/super.c              Hongzhen Luo        2024-08-06  311  			  sbi->feature_incompat & ~EROFS_ALL_FEATURE_INCOMPAT);
5efe5137f05bbb4 drivers/staging/erofs/super.c Gao Xiang           2019-06-13  312  		goto out;
2c534624ae70100 fs/erofs/super.c              Hongzhen Luo        2024-08-06  313  	}
5efe5137f05bbb4 drivers/staging/erofs/super.c Gao Xiang           2019-06-13  314  
14373711dd54be8 fs/erofs/super.c              Gao Xiang           2021-03-29  315  	sbi->sb_size = 128 + dsb->sb_extslots * EROFS_SB_EXTSLOT_SIZE;
d3c4bdcc756e60b fs/erofs/super.c              Jingbo Xu           2023-03-13  316  	if (sbi->sb_size > PAGE_SIZE - EROFS_SUPER_OFFSET) {
14373711dd54be8 fs/erofs/super.c              Gao Xiang           2021-03-29  317  		erofs_err(sb, "invalid sb_extslots %u (more than a fs block)",
14373711dd54be8 fs/erofs/super.c              Gao Xiang           2021-03-29  318  			  sbi->sb_size);
14373711dd54be8 fs/erofs/super.c              Gao Xiang           2021-03-29  319  		goto out;
14373711dd54be8 fs/erofs/super.c              Gao Xiang           2021-03-29  320  	}
61ba89b57905579 fs/erofs/super.c              Gao Xiang           2025-03-10  321  	sbi->dif0.blocks = le32_to_cpu(dsb->blocks_lo);
0259f209487c839 fs/erofs/super.c              Gao Xiang           2019-09-04  322  	sbi->meta_blkaddr = le32_to_cpu(dsb->meta_blkaddr);
b17500a0fdbae10 drivers/staging/erofs/super.c Gao Xiang           2018-07-26  323  #ifdef CONFIG_EROFS_FS_XATTR
0259f209487c839 fs/erofs/super.c              Gao Xiang           2019-09-04  324  	sbi->xattr_blkaddr = le32_to_cpu(dsb->xattr_blkaddr);
6a318ccd7e08372 fs/erofs/super.c              Jingbo Xu           2023-04-08  325  	sbi->xattr_prefix_start = le32_to_cpu(dsb->xattr_prefix_start);
6a318ccd7e08372 fs/erofs/super.c              Jingbo Xu           2023-04-08  326  	sbi->xattr_prefix_count = dsb->xattr_prefix_count;
fd73a4395d477ae fs/erofs/super.c              Jingbo Xu           2023-07-22  327  	sbi->xattr_filter_reserved = dsb->xattr_filter_reserved;
e0bf7d1c074dc42 fs/erofs/super.c              Hongzhen Luo        2026-01-23  328  	if (erofs_sb_has_ishare_xattrs(sbi)) {
e0bf7d1c074dc42 fs/erofs/super.c              Hongzhen Luo        2026-01-23  329  		if (dsb->ishare_xattr_prefix_id >= sbi->xattr_prefix_count) {
e0bf7d1c074dc42 fs/erofs/super.c              Hongzhen Luo        2026-01-23  330  			erofs_err(sb, "invalid ishare xattr prefix id %u",
e0bf7d1c074dc42 fs/erofs/super.c              Hongzhen Luo        2026-01-23  331  				  dsb->ishare_xattr_prefix_id);
e0bf7d1c074dc42 fs/erofs/super.c              Hongzhen Luo        2026-01-23  332  			ret = -EFSCORRUPTED;
e0bf7d1c074dc42 fs/erofs/super.c              Hongzhen Luo        2026-01-23  333  			goto out;
e0bf7d1c074dc42 fs/erofs/super.c              Hongzhen Luo        2026-01-23  334  		}
e0bf7d1c074dc42 fs/erofs/super.c              Hongzhen Luo        2026-01-23  335  		sbi->ishare_xattr_prefix_id = dsb->ishare_xattr_prefix_id;
e0bf7d1c074dc42 fs/erofs/super.c              Hongzhen Luo        2026-01-23  336  	}
b17500a0fdbae10 drivers/staging/erofs/super.c Gao Xiang           2018-07-26  337  #endif
8a76568225deae1 fs/erofs/super.c              Gao Xiang           2019-09-04  338  	sbi->islotbits = ilog2(sizeof(struct erofs_inode_compact));
2e1473d5195f9ce fs/erofs/super.c              Gao Xiang           2025-03-10  339  	if (erofs_sb_has_48bit(sbi) && dsb->rootnid_8b) {
2e1473d5195f9ce fs/erofs/super.c              Gao Xiang           2025-03-10  340  		sbi->root_nid = le64_to_cpu(dsb->rootnid_8b);
0b96d9bed324a1c fs/erofs/super.c              Gao Xiang           2025-08-07  341  		sbi->dif0.blocks = sbi->dif0.blocks |
0b96d9bed324a1c fs/erofs/super.c              Gao Xiang           2025-08-07  342  				((u64)le16_to_cpu(dsb->rb.blocks_hi) << 32);
2e1473d5195f9ce fs/erofs/super.c              Gao Xiang           2025-03-10  343  	} else {
61ba89b57905579 fs/erofs/super.c              Gao Xiang           2025-03-10  344  		sbi->root_nid = le16_to_cpu(dsb->rb.rootnid_2b);
2e1473d5195f9ce fs/erofs/super.c              Gao Xiang           2025-03-10  345  	}
cb9bce79514392a fs/erofs/super.c              Jingbo Xu           2023-04-07  346  	sbi->packed_nid = le64_to_cpu(dsb->packed_nid);
414091322c6363c fs/erofs/super.c              Bo Liu (OpenAnolis  2025-07-22  347) 	if (erofs_sb_has_metabox(sbi)) {
643575d5a4f24b2 fs/erofs/super.c              Gao Xiang           2025-12-29  348  		ret = -EFSCORRUPTED;
414091322c6363c fs/erofs/super.c              Bo Liu (OpenAnolis  2025-07-22  349) 		if (sbi->sb_size <= offsetof(struct erofs_super_block,
414091322c6363c fs/erofs/super.c              Bo Liu (OpenAnolis  2025-07-22  350) 					     metabox_nid))
643575d5a4f24b2 fs/erofs/super.c              Gao Xiang           2025-12-29  351  			goto out;
414091322c6363c fs/erofs/super.c              Bo Liu (OpenAnolis  2025-07-22  352) 		sbi->metabox_nid = le64_to_cpu(dsb->metabox_nid);
414091322c6363c fs/erofs/super.c              Bo Liu (OpenAnolis  2025-07-22  353) 		if (sbi->metabox_nid & BIT_ULL(EROFS_DIRENT_NID_METABOX_BIT))
643575d5a4f24b2 fs/erofs/super.c              Gao Xiang           2025-12-29  354  			goto out;		/* self-loop detection */
414091322c6363c fs/erofs/super.c              Bo Liu (OpenAnolis  2025-07-22  355) 	}
0259f209487c839 fs/erofs/super.c              Gao Xiang           2019-09-04  356  	sbi->inos = le64_to_cpu(dsb->inos);
ba2b77a8202287d drivers/staging/erofs/super.c Gao Xiang           2018-07-26  357  
2e1473d5195f9ce fs/erofs/super.c              Gao Xiang           2025-03-10  358  	sbi->epoch = (s64)le64_to_cpu(dsb->epoch);
2e1473d5195f9ce fs/erofs/super.c              Gao Xiang           2025-03-10  359  	sbi->fixed_nsec = le32_to_cpu(dsb->fixed_nsec);
cc69a681b2573e8 fs/erofs/super.c              Huang Xiaojia       2024-06-24  360  	super_set_uuid(sb, (void *)dsb->uuid, sizeof(dsb->uuid));
ba2b77a8202287d drivers/staging/erofs/super.c Gao Xiang           2018-07-26  361  
1cf12c7177410af fs/erofs/super.c              Bo Liu (OpenAnolis  2025-09-23  362) 	if (dsb->volume_name[0]) {
1cf12c7177410af fs/erofs/super.c              Bo Liu (OpenAnolis  2025-09-23  363) 		sbi->volume_name = kstrndup(dsb->volume_name,
1cf12c7177410af fs/erofs/super.c              Bo Liu (OpenAnolis  2025-09-23  364) 					    sizeof(dsb->volume_name), GFP_KERNEL);
3afa4da38802a4c fs/erofs/super.c              Gao Xiang           2025-12-29  365  		if (!sbi->volume_name) {
3afa4da38802a4c fs/erofs/super.c              Gao Xiang           2025-12-29  366  			ret = -ENOMEM;
3afa4da38802a4c fs/erofs/super.c              Gao Xiang           2025-12-29  367  			goto out;
3afa4da38802a4c fs/erofs/super.c              Gao Xiang           2025-12-29  368  		}
1cf12c7177410af fs/erofs/super.c              Bo Liu (OpenAnolis  2025-09-23  369) 	}
1cf12c7177410af fs/erofs/super.c              Bo Liu (OpenAnolis  2025-09-23  370) 
7cef3c8341940fe fs/erofs/super.c              Gao Xiang           2026-01-29  371  	if (IS_ENABLED(CONFIG_EROFS_FS_ZIP)) {
efb4fb02cef3ab4 fs/erofs/super.c              Gao Xiang           2023-10-22  372  		ret = z_erofs_parse_cfgs(sb, dsb);
dfeab2e95a75a42 fs/erofs/super.c              Gao Xiang           2021-10-14  373  		if (ret < 0)
dfeab2e95a75a42 fs/erofs/super.c              Gao Xiang           2021-10-14  374  			goto out;
7cef3c8341940fe fs/erofs/super.c              Gao Xiang           2026-01-29  375  	} else if (dsb->u1.available_compr_algs ||
7cef3c8341940fe fs/erofs/super.c              Gao Xiang           2026-01-29  376  		   erofs_sb_has_lz4_0padding(sbi)) {
7cef3c8341940fe fs/erofs/super.c              Gao Xiang           2026-01-29  377  		erofs_err(sb, "compression disabled, unable to mount compressed EROFS");
7cef3c8341940fe fs/erofs/super.c              Gao Xiang           2026-01-29  378  		ret = -EOPNOTSUPP;
7cef3c8341940fe fs/erofs/super.c              Gao Xiang           2026-01-29  379  		goto out;
7cef3c8341940fe fs/erofs/super.c              Gao Xiang           2026-01-29  380  	}
dfeab2e95a75a42 fs/erofs/super.c              Gao Xiang           2021-10-14  381  
ba73eadd23d1c2d fs/erofs/super.c              Jeffle Xu           2022-05-12  382  	ret = erofs_scan_devices(sb, dsb);
ab92184ff8f1297 fs/erofs/super.c              Yue Hu              2021-12-28  383  
0f24e3c05afeac9 fs/erofs/super.c              Gao Xiang           2025-03-10  384  	if (erofs_sb_has_48bit(sbi))
0f24e3c05afeac9 fs/erofs/super.c              Gao Xiang           2025-03-10  385  		erofs_info(sb, "EXPERIMENTAL 48-bit layout support in use. Use at your own risk!");
414091322c6363c fs/erofs/super.c              Bo Liu (OpenAnolis  2025-07-22  386) 	if (erofs_sb_has_metabox(sbi))
414091322c6363c fs/erofs/super.c              Bo Liu (OpenAnolis  2025-07-22  387) 		erofs_info(sb, "EXPERIMENTAL metadata compression support in use. Use at your own risk!");
ba2b77a8202287d drivers/staging/erofs/super.c Gao Xiang           2018-07-26  388  out:
ed6e0401e68bdfe fs/erofs/super.c              Jeffle Xu           2022-02-09  389  	erofs_put_metabuf(&buf);
ba2b77a8202287d drivers/staging/erofs/super.c Gao Xiang           2018-07-26  390  	return ret;
ba2b77a8202287d drivers/staging/erofs/super.c Gao Xiang           2018-07-26  391  }
ba2b77a8202287d drivers/staging/erofs/super.c Gao Xiang           2018-07-26  392  

:::::: The code at line 275 was first introduced by commit
:::::: bb6713757f26cb11a12723b7a8ae0ec6e7200eeb erofs: print error code in erofs_err() of erofs_readdir

:::::: TO: Zhiguo Niu <zhiguo.niu@unisoc.com>
:::::: CC: Gao Xiang <xiang@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
