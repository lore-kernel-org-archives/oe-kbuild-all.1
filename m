Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872727;
	b=PZs0VSEnUMgfkSVxx3EG8tYPT/sb85nrmIL3MX9dhuRG7Vz3ubs3zUWWf72UxN/JZqE4
	 f3A4SYzmUBSLEQvk1Nxvikb3qKk5DwAgzpnSPbRDRjTlh7s3WeXa7NzqoBgU7OxStzGdA
	 8ugSrVXBPycXZm1gArRLOmhjn+1GJjGQzIiiJH7PHxvd7Y23EUXNGw8x1zQ66PPAAaHIi
	 zBoCxhcg5s9tDMGFnVyP/39eU32L0VGcvfLV59TPluQFLaOyrJCqKTA60TnNRKOKM5lVr
	 6BIgkq3RZQKPLtc96DCKWh8zB1MERcXGgad2TmR0dmvh03wg3943hfEf7fiYA8ovvBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872727;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=uRVJzO/WT6yXjFcBN5+fuYicbIx4G/WLJ4A0rNKdfS4=;
	b=CAllqZjP9cUhcOvE3ai+to/PykkdLoNmK4OPOVoSqdDpSCc39knk0uyOFmuf9UKQmRHi
	 sKmwK6qFe7Ff3YpWRk+gdXRX/D/ip5zgncb5YZpUdrT2BfeaiddPdxmmbcRdo0gHRgtyf
	 tWgXsAmH3j0fSOG/DIWIo/rmvNSjMVZzBXzbIMlAtPWR77+SDZW8bhptdSD253w6BLrw2
	 f0MVsJpH4O9aKPpHgC2HF6/RCVYepoEarfHzl6/Qb1qAy3rsApfMYVKWpeMzDOWhbA9vc
	 tocWeAQVb71r4xsiDU88bSU74TMbOd5mDk896+FZfUa4AGpVJSRmAhVvmtCR/Ihtx8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QUbjKnC2;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCED606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 06:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFCED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QUbjKnC2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798872726; x=1830408726;
  h=date:from:to:cc:subject:message-id;
  bh=uRVJzO/WT6yXjFcBN5+fuYicbIx4G/WLJ4A0rNKdfS4=;
  b=QUbjKnC2bWFX7GJi0LgPv3RQYygDm5/eoHsabQ4xjY71B0Fzv85swHF/
   sRCJisoWb9BGCOl4wfGtdD5DvsXjxuha6+nnBcCS+Yorm6o3TJENtfXuw
   g9ubUcEdF+WYzraqBeQzMW+dxmr7gCJainKKzm3mLyNnlrvCRPVAsyXqB
   wi1QsgR1UfS8wCaAq4kKtQUdl6OQDouEKf3cpMToTj+0LvoeIvsjxG/+0
   XNvF0oSRvaCYjLuEm/IkHgxeBxwDcfMGA+w0gddBW7EhTg6eWVYKvWHr/
   GuTkTtkATggFXcXQg5UJSBhRFtpSfGbYl249v3QWnCGgyLWoCs8NUmMko
   w==;
X-CSE-ConnectionGUID: gG5N7t18SXSZTVklNp3bAQ==
X-CSE-MsgGUID: eOaavHlLTxepLoA71Ngd1w==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7558216"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7558216"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 22:52:05 -0800
X-CSE-ConnectionGUID: VOMDJum4RQWL/R0K579TrA==
X-CSE-MsgGUID: vLF20S7gS4qrQMOdI8UmJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="18371403"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 01 Jan 2027 22:52:05 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjsy9-000000001AX-42h8;
	Sat, 02 Jan 2027 06:52:01 +0000
Date: Sat, 02 Jan 2027 07:51:48 +0100
From: kernel test robot <lkp@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bvanassche:thread-safety 250/612] Warning:
 drivers/spi/spi.c:5284 function parameter 'local_buf' not described in
 '__spi_write_then_read'
Message-ID: <20270102074255.OzmAt9UL-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: 1261a6bc842c28bb89e2ab970484cdfaaa0ce395 [250/612] spi: Extract __spi_write_then_read()
config: nios2-randconfig-2003-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102074255.OzmAt9UL-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102074255.OzmAt9UL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102074255.OzmAt9UL-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/spi/spi.c:5284 function parameter 'local_buf' not described in '__spi_write_then_read'
>> Warning: drivers/spi/spi.c:5284 expecting prototype for spi_write_then_read(). Prototype was for __spi_write_then_read() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
