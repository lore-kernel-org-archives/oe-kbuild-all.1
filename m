Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872067;
	b=Z/E9eDim8eEEDlQWNdzE4Ut5a1PaMdpo6NxSe8QitY17qzBM08iczbDMVhD3LCtbfcCt
	 4SBWw4I5uecjur8n+O/qR3AQyZAyuvcvKsuOmqz/wFS656nGxczXbhQ0TVLsBgAex+1l4
	 kNbN31bgIJhJRGDbCgsjYvMjVt8HuQSWqLdvFti4aT+q9T0A5UdaKLKzAIlJk9JlUYW+o
	 QibO/ncsXGBxFOLs4Bw9Fi/bJIIlwgVlVCS0HXCDhdxGQdbj8CyLg3BXNP/mLErgBDPyC
	 LqqhPIwzjYHdRd5x+zpTBcNLqm4axOiwXlp6yWn1JTO4pLqyDMOAMJEbMk4P+xcV9Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872067;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=2Qrda7oMXgI7Fbxiv60Xcczu5YE00M4rFuYxQvLN45g=;
	b=KfOziVimSvanL1k3alRSzBUo/4Hls0/nuKs0re4SBCdKLs2e2rKsf3cy1XksGQzK1aEx
	 poZAoLpBgk3UlCvnVl66ZZf4vSwmD5nHb1shd9/DfTIkv0sxLRdFqeVDCPg6jQsh/MQuU
	 ttWQIvwv49tpyT7b0AbqcU/jZm5gEB4VvENhThDhcvziIyDGfnHV6eJFiAFsbfAa6qNeU
	 1orBPU6paJoYhfZM7c0eehH046b7YoZyP5iA5ZU/6BhPTJyJjpBwy7ehT94w4aFdwVfnK
	 K0jrxTn+p2bzFscHGia4wz6nrmStAhe6ToUZolwJlvWTyCUIHiuYfiJm6Uu+73WrCOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ip+KUD2N;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF5E1606A688
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 06:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF5E1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ip+KUD2N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798872067; x=1830408067;
  h=date:from:to:cc:subject:message-id;
  bh=2Qrda7oMXgI7Fbxiv60Xcczu5YE00M4rFuYxQvLN45g=;
  b=Ip+KUD2N7PW5JYCCbBfgBEdiKAZ0Sht5dZj2LtMKrqKyGlHlaP3NoSmQ
   H4J8QLBwgE0SdlKvKDb34YlRpdlYZKde8EhMBn8fjPUjrKGWt01LZmqvd
   75jZUHxPKykcdPfrVQZiOE4hoQ0PFsg+NIy24jkT8FCHhJj5GBvinW0RX
   /o9wLbJksLbEkT/87mJ50q/doIDIrFWuJoZtgWg25Zp3EHcUgnv9H4cvi
   6r/gKasqMEq9vGQ1wolFigDBKQwC7CZZF8l8GKCWW8VxalwBBZNb8VnL2
   gkhmz8ywcsV+MLXeYaBmEEU7GinzhErcNQBf38rLGx+dSno3BvCnlDgi1
   Q==;
X-CSE-ConnectionGUID: aFF0eCw9TuC6NZ3muqJaBA==
X-CSE-MsgGUID: uV8c1K2JR2mEcio9Uvw5/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7645599"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7645599"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 22:41:06 -0800
X-CSE-ConnectionGUID: /G4qZKzFSvidzQ+JZBvIig==
X-CSE-MsgGUID: uhUrn427S8yQ3MS2ehDSMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="22929862"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 01 Jan 2027 22:41:04 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjsnV-000000001AH-3K8H;
	Sat, 02 Jan 2027 06:41:01 +0000
Date: Sat, 02 Jan 2027 07:40:48 +0100
From: kernel test robot <lkp@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bvanassche:thread-safety 532/612] Warning:
 drivers/usb/dwc3/gadget.c:230 function parameter 'dwc' not described in
 'dwc3_gadget_giveback'
Message-ID: <20270102073700.kowkxcXC-lkp@intel.com>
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
commit: b117c045f4a263eb82373d5d15135ec109074606 [532/612] usb: Replace __context_unsafe() with __must_hold()
config: nios2-randconfig-2002-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102073700.kowkxcXC-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102073700.kowkxcXC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102073700.kowkxcXC-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/usb/dwc3/gadget.c:230 function parameter 'dwc' not described in 'dwc3_gadget_giveback'
>> Warning: drivers/usb/dwc3/gadget.c:1087 function parameter 'dwc' not described in '__dwc3_gadget_ep_disable'
>> Warning: drivers/usb/dwc3/gadget.c:1885 function parameter 'dwc' not described in 'dwc3_gadget_start_isoc_quirk'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
