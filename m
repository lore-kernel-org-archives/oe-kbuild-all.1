Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813031;
	b=WEMgd6bT2ZeSQUwjf4RPFTTzcvj6W1X8UlEhNxcR5tZBreJsdpaRWAUFmoMJS73AiGci
	 q5apTMXhvxuJH4GpboJz1wCcYMMKkHvDPpVaqeCt/g3eH8QPCuimLEBVGwVVuGzsF14L8
	 pqsXZwubpjWcaazq2BOIj0WD4zcOaaQRJMczL3J61L5fsuB4ApLdEQCC2MM2+CXn/P63k
	 Y3qRnVTDbnD+s/7sgLkisLLabSEDX7gHA0dhiXQfUDsjcR1uKc80CtfUkPQFBwOmf1aPx
	 X+G0AzwtLPHvoWUiLFYUwL0yQ/973TjX/41lCSa2OV2La/AWMmNVcYiiMXMPz/8iorA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813031;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=OrKx5JmOimU19hAEXTVx9xeDWIEr+PAKWvxR7ujQVmI=;
	b=hDlW9GRhStyRUXA9xhbtVVjhpGHxLH7SZbElOIhjIeIQjdhbQLHWYGE55sohwuadDtVd
	 lLAG8R2A+wfqiaMq4OHfaAjilq2qHUKyukY62fKwWovD6tYtcg4+Em73wIlLDItOgMyJC
	 X3XjkU71eeCGSG+yz5bcpsQkD8tNlbQZxtRS19mHuKxdzLsDZrB2U27B2z2J/wkL+CF9D
	 fOUgV6E0HUTARGfhEAHoyyAnxs/3PD10dxW2jzBpwg/6aYeNwM47aNe1G6GPWkE3OLE4l
	 dE3pMJtAZTceCDp/cB5HHtnuQTXsAWIZsdROJZCU9rQxeTvhalF0/eimUWsZ0D/0p+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NxT9eLXH;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA86606A335
	for <oe-kbuild-all@lists.linux.dev>; Wed,  9 Dec 2026 10:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA86606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NxT9eLXH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796813031; x=1828349031;
  h=date:from:to:cc:subject:message-id;
  bh=OrKx5JmOimU19hAEXTVx9xeDWIEr+PAKWvxR7ujQVmI=;
  b=NxT9eLXHndcWyoLFclSw9gp7tW3UeldoT0YZtLsafc86NviYQWxqrIui
   0BjYqAYB+tX0Fi7jyD8q2wKwVBqBmmDY1kAk1wcVfyA3+K/ZgHenn6JxJ
   7mHfYM4X51GHT3RjT6wuXkX5QyhVEXevKvEQtsm1cK6nTrZIMTrdmCNuh
   D6/HzsbmMH3dJqmSjEWtjG7ViZoeLxAkfBQUb//INpIRVaNQrqnxbrlnb
   2sOFJx8AdYu4jej0qADu5zgviHb8oL4jMeCovW3IrkXAVJFmXrLQl6hi1
   K77ahHj2XM9cmf4o2rfolpxks91tYckYO4V1dKs5/6JFnB3WYCVZbI2Fv
   w==;
X-CSE-ConnectionGUID: 1FTObJXMS1Cb8fvGcYyULQ==
X-CSE-MsgGUID: UadU/ecOS86PWd4B7Tq8LQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5645833"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5645833"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 02:43:50 -0800
X-CSE-ConnectionGUID: Cj2QxnV6RFyzu2rnpj0Yaw==
X-CSE-MsgGUID: JgoGdeL9R2afnxxKu5rVhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="16977009"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 09 Dec 2026 02:43:48 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbF9G-000000001FD-1BsI;
	Wed, 09 Dec 2026 10:43:46 +0000
Date: Wed, 09 Dec 2026 11:43:19 +0100
From: kernel test robot <lkp@intel.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-nonmm-unstable 225/236]
 security/integrity/digsig_v1.c:240:47: sparse: sparse: incorrect type in
 argument 1 (different base types)
Message-ID: <20261209113812.La1lBrcx-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-nonmm-unstable
head:   1396601ad86117ac364bb191a24bc6c5d3ac7631
commit: 81ad9c1a8311040318ddf1f2609c23ffbb28cebf [225/236] lib, integrity: move digsig.c into security/integrity/
config: openrisc-randconfig-r2306-20261209 (https://download.01.org/0day-ci/archive/20261209/20261209113812.La1lBrcx-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209113812.La1lBrcx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261209113812.La1lBrcx-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> security/integrity/digsig_v1.c:240:47: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected restricted __be64 const [usertype] *p @@     got unsigned long long [usertype] * @@
   security/integrity/digsig_v1.c:240:47: sparse:     expected restricted __be64 const [usertype] *p
   security/integrity/digsig_v1.c:240:47: sparse:     got unsigned long long [usertype] *

vim +240 security/integrity/digsig_v1.c

051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  208  
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  209  /**
81ad9c1a83110403 security/integrity/digsig_v1.c Eric Biggers     2026-12-08  210   * integrity_digsig_v1_verify() - digital signature verification with public key
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  211   * @keyring:	keyring to search key in
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  212   * @sig:	digital signature
54b14f40c5b13aeb lib/digsig.c                   Fabian Frederick 2014-06-04  213   * @siglen:	length of the signature
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  214   * @data:	data
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  215   * @datalen:	length of the data
54b14f40c5b13aeb lib/digsig.c                   Fabian Frederick 2014-06-04  216   *
54b14f40c5b13aeb lib/digsig.c                   Fabian Frederick 2014-06-04  217   * Returns 0 on success, -EINVAL otherwise
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  218   *
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  219   * Verifies data integrity against digital signature.
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  220   * Currently only RSA is supported.
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  221   * Normally hash of the content is used as a data for this function.
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  222   *
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  223   */
81ad9c1a83110403 security/integrity/digsig_v1.c Eric Biggers     2026-12-08  224  int integrity_digsig_v1_verify(struct key *keyring, const char *sig, int siglen,
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  225  			       const char *data, int datalen)
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  226  {
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  227  	struct signature_hdr *sh = (struct signature_hdr *)sig;
191cac349c8eeeb6 lib/digsig.c                   Eric Biggers     2025-08-14  228  	struct sha1_ctx ctx;
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  229  	unsigned char hash[SHA1_DIGEST_SIZE];
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  230  	struct key *key;
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  231  	char name[20];
191cac349c8eeeb6 lib/digsig.c                   Eric Biggers     2025-08-14  232  	int err;
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  233  
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  234  	if (siglen < sizeof(*sh) + 2)
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  235  		return -EINVAL;
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  236  
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  237  	if (sh->algo != PUBKEY_ALGO_RSA)
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  238  		return -ENOTSUPP;
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14  239  
051dbb918c7fb7da lib/digsig.c                   Dmitry Kasatkin  2011-10-14 @240  	sprintf(name, "%llX", __be64_to_cpup((uint64_t *)sh->keyid));

:::::: The code at line 240 was first introduced by commit
:::::: 051dbb918c7fb7da8e64a2cd0d804ba73399709f crypto: digital signature verification support

:::::: TO: Dmitry Kasatkin <dmitry.kasatkin@intel.com>
:::::: CC: Dmitry Kasatkin <dmitry.kasatkin@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
