Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563322;
	b=JBukMpRuAV7ufyPFg1FjxXN3kbbCpihg6e37l2cqDD/h8MhOT82FNz+KMtR7lJ5COlBp
	 rLD4AApDZ6FEDDgNAYEo8xxCECv/vp/vOYIC5HruROoeunEYQeSwrb6SbHtX3FTgHkuEs
	 NtSzd6g+OvKOcW/8NxLJn5bmQaAb3iO1ITBBwxfIuQoBmvgm8BGKpbgJgbDlYId0Qqh4u
	 X/hWnuAxMpLce09/YsZD1GqMgyq6MFoh/ecTHd72x5WkHhUqVGF7Ldyf0UnxhbLtnMu4f
	 JJAvmSh0M3f6XMPmiyJ7HCi2+4Hk0Q3TSUUhqUuTMhYCDdUF86ECtn8JWZu0MzvMMUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563322;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=/9Xi0qRSbh90+NSFqVKy+Zh11f0qeq+6YHV9HkmdFK0=;
	b=qIjz/EqomuCGNlxp4TCEuMsZjVPfC7AoWQzaWleIrRc7hlVJjVE585MrZIFdLRDjUcRi
	 DIwZrogsjRALDIlYDHEbT0gTzRomZGcaT3SQW6RtnyIEBIiV5dmZTUdxbS5QJ/NkZBJ2c
	 jsvvZ5tK6idjfXAS+N7x12mzEbGF2fA/88+amS/cyBm/YSjgiv+AxfaeJRHhysJ4jvtja
	 WRu7LVTQ2tEfvfqBsTit7F9vCQGGBpqblVEO5zYLOm2DDoMZqJ+6gGQrTPbu3dMH824FA
	 4GpH5UQQo2dHgD2qX6OxDfFUirqbeXeQ2owhDdHtfmDoC3+0hHvva6WAviAlc4eJrBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W85dpBEX;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E95606A322
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 13:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E95606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W85dpBEX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796563321; x=1828099321;
  h=date:from:to:cc:subject:message-id;
  bh=/9Xi0qRSbh90+NSFqVKy+Zh11f0qeq+6YHV9HkmdFK0=;
  b=W85dpBEXJTrPYsGXt+IuOcL82SrGUCExG0rs3vFQxqE2iwmb/oe/rxeB
   w1jGehaeTMS06hixHHyiVNMsd3VmrJUAi/TTyssTlOZGYjZm6zwSfBxS8
   ii3xCs1/zQ2717JICyLOGQTa4fLf7Ai+dG1gn1f73kThvmArIro/6rxc4
   N1kEsTHz4KVGdOrImJNNTlp2hZqoZzf9C5nM3Boa3RdX4N9Yc6t0l1gZE
   x5fLnCW4J7HXpjTrqFTR0+vwkrYy97nLNplSwtoV+H5LXN2kn9f021ERl
   ipEl/kfShjYn4mVVJYht/tfrdAYbiTYTHPYUuy6gaTFl4nOjJnofvS32d
   A==;
X-CSE-ConnectionGUID: 60xUzqsHSuS3hxDS/idhNQ==
X-CSE-MsgGUID: cGCt1inQSNCR1wEZTgN54g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5409633"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5409633"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 05:22:01 -0800
X-CSE-ConnectionGUID: KmM+guugTJmENl9pjFOO4w==
X-CSE-MsgGUID: Ib+T29/XTU6f6GVVNBv2oA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14595477"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 06 Dec 2026 05:22:00 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaCBh-0000000052K-3CUD;
	Sun, 06 Dec 2026 13:21:57 +0000
Date: Sun, 06 Dec 2026 14:21:02 +0100
From: kernel test robot <lkp@intel.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Herbert Xu <herbert@gondor.apana.org.au>
Subject: ld.lld: error: undefined symbol: acomp_request_clone
Message-ID: <20261206141450.25tEi6fX-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d14d00a5fea1ee2540be6a2238314b7ba1e41f86
commit: cdadc14359378c0cf02251c86ffbc606f55bfadd crypto: cryptomgr - Select algorithm types only when CRYPTO_SELFTESTS
date:   8 months ago
config: arm-randconfig-2200-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206141450.25tEi6fX-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 41615e87e7aabd6a85e3cb2f1bbfaced36e0f9fb)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206141450.25tEi6fX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: cdadc1435937 ("crypto: cryptomgr - Select algorithm types only when CRYPTO_SELFTESTS")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206141450.25tEi6fX-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: acomp_request_clone
   >>> referenced by compress.c
   >>>               fs/ubifs/compress.o:(ubifs_compress_common) in archive vmlinux.a
   >>> referenced by compress.c
   >>>               fs/ubifs/compress.o:(ubifs_decompress_common) in archive vmlinux.a

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
