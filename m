Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936534;
	b=06LweQ004MKwzYKuo0LLtI63mjUVgVda1Y3zVd+Zhv1WtgpbonEn+7TgtXzN7kYr5lE4
	 0JXpql+JNN0ygS4FN1qqphKV93lWuxdHgDBz47Kyn/anutqmyyHTsTsEcW0zJU5oGzoaP
	 K3Ed+nNmgmcwfrkyTJheh6EOzj1nkH0fXaH4P/60ICtTSXYad+wD4a25Lty6+JZ9XFe3e
	 9MPnMNIjQbvNBZTf9TE45TSG/Lmx14YBc2GQUgxwgK6hiCSWZTKLT4Ng4BPxOBDBtsJOP
	 jCfrEDGzqMLojpyYAFhYyUfyaKUmu5ylfybYHjLcDakXXBW39Prd2l8lbBXii7dDf6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936534;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6wTh36dZc0MChFWvXfSKH6JHVGYF8eE77Xctm5E4Tog=;
	b=nbUXHmy3QxrC49JAi2RoBudjykAQj4xxdUvRcT9bwRvadXAJ6+yTSwBByg1wW5mlI4AP
	 F4Mmxho3+QW1nQslWS5lswqjXawk5XLEp8btBz6ZwoU2yseYFOOLOa7mxXcSdoq0CdhYv
	 GhrXzlRGWP2SiLeElWLvfdCa1wVOp2w6/VnzWt6BIOuMm4qdmh8t8SWSnaVEpyfQOgs46
	 NviIiFgLzmUs7YAKa47sBV50eTMyvfIw5gKQhwp90+zZM5nAyc8SQgMwa8JI0xRL8wLYi
	 Pwt2FYU41QOMa9g0x2F/Ism/IOz32Oxy+GQ8jxr34wMHDh8EkaX5d6v9K4L5EudLgHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RsOyMHTl;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C35A6606A680
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 10:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C35A6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RsOyMHTl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797936533; x=1829472533;
  h=date:from:to:cc:subject:message-id;
  bh=6wTh36dZc0MChFWvXfSKH6JHVGYF8eE77Xctm5E4Tog=;
  b=RsOyMHTlhe3aKM03+EsYH/5zeMtIRACnfg06tF+7cZa0ZM97mPMIwezI
   ku/YT7ICn8dF0wzMomSwOmN4sELX1XVbVEK7s4rAv+4+e9xl8nAhPvDhD
   V4AAQ8mGVBfwZMzo6/VBG2ANe1x1HcaJf03Lw7of3E5vSFBe5aur9roq8
   ZFB+06qRWtxuLjyDly1sbDqgn18chONzyJgiz8ZAQDgGhis2LFF/BnzKm
   IZBPpfwwmIgrYcXTXWEG/oWK4ueVKMMHN3RSKzu7wUcj20YkM+jooDNb/
   hvr5OdAoGh24nExfLqUMuizveRoDmppCFiPrjBjB79AIFRhG1LzkcIfAS
   w==;
X-CSE-ConnectionGUID: eqwYeiQ5S/2FJm6/bTRmDw==
X-CSE-MsgGUID: xcsX7ijwSoewsrRHkd3aQw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6923931"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6923931"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 02:48:52 -0800
X-CSE-ConnectionGUID: ha/uFq79T5SNzQ+l5grDPA==
X-CSE-MsgGUID: P3zRXEIwTCKMLpmkw/B92Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19738253"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 22 Dec 2026 02:48:51 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfxQG-000000000mp-2Y6A;
	Tue, 22 Dec 2026 10:48:48 +0000
Date: Tue, 22 Dec 2026 11:47:59 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-kiwi-6.1 624/624]
 fs/incfs/verity.c:167 incfs_calc_verity_digest_from_desc() warn: unsigned
 'incfs_hash_alg' is never less than zero.
Message-ID: <20261222114159.kwFVBekN-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android14-kiwi-6.1
head:   433461570c8f6b26d83c4cb37fddcaf360d0d79f
commit: ca9597811d3918855d51caf88f8e73c68fd6fe7c [624/624] ANDROID: Incremental fs: Add FS_IOC_ENABLE_VERITY
config: arm-randconfig-2200-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222114159.kwFVBekN-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222114159.kwFVBekN-lkp@intel.com/

smatch warnings:
fs/incfs/verity.c:167 incfs_calc_verity_digest_from_desc() warn: unsigned 'incfs_hash_alg' is never less than zero.
fs/incfs/verity.c:167 incfs_calc_verity_digest_from_desc() warn: error code type promoted to positive: 'incfs_hash_alg'

vim +/incfs_hash_alg +167 fs/incfs/verity.c

   151	
   152	/*
   153	 * Calculate the digest of the fsverity_descriptor. The signature (if present)
   154	 * is also checked.
   155	 */
   156	static struct mem_range incfs_calc_verity_digest_from_desc(
   157						const struct inode *inode,
   158						struct fsverity_descriptor *desc,
   159						u8 *signature, size_t sig_size)
   160	{
   161		enum incfs_hash_tree_algorithm incfs_hash_alg;
   162		struct mem_range verity_file_digest;
   163		int err;
   164		struct incfs_hash_alg *hash_alg;
   165	
   166		incfs_hash_alg = incfs_convert_fsverity_hash_alg(desc->hash_algorithm);
 > 167		if (incfs_hash_alg < 0)
   168			return range(ERR_PTR(incfs_hash_alg), 0);
   169	
   170		hash_alg = incfs_get_hash_alg(incfs_hash_alg);
   171		if (IS_ERR(hash_alg))
   172			return range((u8 *)hash_alg, 0);
   173	
   174		verity_file_digest = range(kzalloc(hash_alg->digest_size, GFP_KERNEL),
   175					   hash_alg->digest_size);
   176		if (!verity_file_digest.data)
   177			return range(ERR_PTR(-ENOMEM), 0);
   178	
   179		err = incfs_compute_file_digest(hash_alg, desc,
   180						verity_file_digest.data);
   181		if (err) {
   182			pr_err("Error %d computing file digest", err);
   183			goto out;
   184		}
   185		pr_debug("Computed file digest: %s:%*phN\n",
   186			 hash_alg->name, (int) verity_file_digest.len,
   187			 verity_file_digest.data);
   188	
   189		err = __fsverity_verify_signature(inode, signature, sig_size,
   190						  verity_file_digest.data,
   191						  desc->hash_algorithm);
   192	out:
   193		if (err) {
   194			kfree(verity_file_digest.data);
   195			verity_file_digest = range(ERR_PTR(err), 0);
   196		}
   197		return verity_file_digest;
   198	}
   199	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
