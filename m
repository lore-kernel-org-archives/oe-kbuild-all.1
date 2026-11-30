Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008366;
	b=J72Me0NQhadc+QpwX9N7LoC1fpPt3m+2CJJfNZUSPfBwa2dYDq5P6/Rq0Tbl9GHlcEf9
	 ZytSAcgC44/xrTTbYpDHRRnIO6mhH5+jA2oFiYSy1L3DKGKirg1/NQSqFSUbnuNbEhs+2
	 jo7VuP4h/eBaTtjFaU/8j52J/z0qg1vvV5PELpZfRUZTruiESXrTwpBVTN944uKljvAiX
	 beXdvr1CDPHMjMVnya5EmcFGafsgcBd/VvtNZzzZdwWaFZMb2ayX/c1WV7CPoUdAGVfnH
	 CfrR0j287wuoU1lx73UkBmDoZVlCxAp6SEHCuhidUjqSX+Nr6OlU5TPHAts32pCthWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008366;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ndHEFZAlrSgNQITVtEp1UG+pjYHk0INzvVlh1SsUX1A=;
	b=M5t8AFakgpfCBplxs3nud7J5URtZMxsZmROkBMDc+uvFt4NP57RHgNPMV0isoMZJ1EhH
	 FWxJlgw5HQnrm2zvPRyOW6rPzpOSGhUU97hEImynD+khvE+wZM6Yk4qoGyvvflePL16As
	 v339gDD0upudON1Ap9CxScBXMDoMsZR4yQoEupBP2BDEYM5ifqchnTa/LFaSiBqbpMyPY
	 +FjAbo1INPRaLN7gloKQ5xMHeic9i2ZZjUQolkCnswdLmckfs2TqdwqJV8VnXo/uajtgi
	 jpJ8SwTLuedilygWMin7CeSgFO4kF54jZyKzSX6f+V/9NIBcDVIR21yOKPh/+eYqWNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GDemeHTI;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383B6606A31C
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 03:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 383B6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GDemeHTI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796008366; x=1827544366;
  h=date:from:to:cc:subject:message-id;
  bh=JjgMUV1qimMGUpve5R91rKnQBj5qpiylUEOQ1IbRQq8=;
  b=GDemeHTI/oCdeZsUPrzuGFvNKqnSlIHWoR2mtYS7j3fHScfvZZcXYTUz
   1PSPZvQ0nWAvnb0MuGrQcw/yLZRGKtgD/QMoZBJwMMMzBbInC85uQ2+N+
   uusN629xlBjjYCysSYDQFOEpWOiXauf1LVmdhqYbkm0DSwOMkbxPfXJqp
   jzo1RPtADAsJMIh0zxeSGF2xvEtfUN7lYXh/bOd+q5N/IqBQBfUKC5eeH
   ZR9yUKvWXEW+23heAjNR1/orzEpsJO08hZcYEipKS8ERuS5Dow2QdHEl3
   j6RGrtN/m0xOo0icBU8ya88AaTNOS4chkI/DtfKoV6rccCq88F0v3NfA8
   w==;
X-CSE-ConnectionGUID: TJ1JxmwvSLCaQeAZfclwhA==
X-CSE-MsgGUID: aawisaECQeSnUAErH0TonQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4875348"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4875348"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 19:12:46 -0800
X-CSE-ConnectionGUID: Cu4e2WIZTxavoisklmVrxw==
X-CSE-MsgGUID: wvkWsvllTOujO1YzYpqLQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12858080"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 29 Nov 2026 19:12:45 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXron-000000001F8-3U6F;
	Mon, 30 Nov 2026 03:12:41 +0000
Date: Mon, 30 Nov 2026 04:12:13 +0100
From: kernel test robot <lkp@intel.com>
To: Qu Wenruo <wqu@suse.com>
Cc: oe-kbuild-all@lists.linux.dev, David Sterba <dsterba@suse.com>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [kdave-btrfs-devel:misc-next 14/111] {standard input}:18274:
 Error: operand out of range (0xffffffff not between 0 and 0x3f) `l.slli
 r7,r14,-1'
Message-ID: <20261130040429.OYlXuuj3-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/kdave/btrfs-devel.git misc-next
head:   4927a8fb73269da2bd218ecabeac25e286d3bab8
commit: 45871ef877f556038fb7a0c4cbb03757d8f71032 [14/111] btrfs: add a new 'stripe_len' parameter to btrfs_stripe_nr_to_offset()
config: openrisc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130040429.OYlXuuj3-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130040429.OYlXuuj3-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130040429.OYlXuuj3-lkp@intel.com/

All errors (new ones prefixed by >>):

   {standard input}: Assembler messages:
>> {standard input}:18274: Error: operand out of range (0xffffffff not between 0 and 0x3f) `l.slli r7,r14,-1'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
