Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888632;
	b=zA7gfZfZN2iBhX5J2le4W+wx1V8KIE/YCx9t9gN+BYyem/5bHzTck760EnR31ovU/vgn
	 FSg2akVZXOLoF8TFGmdmsFzQOcWQkvMhH6HpqToSXtusaNM1fI9q7yqfKbkekbEFr4V8S
	 RtCCoe7TQyy022AirynXDCCMdR1Vqoy0JO8TZTe1HKuarMucE9ZSlSzCF7WCI/lKKWGYn
	 XtNOMqKAs2JyZZBGqL0YJSrKsKN2y6X/sTW/HQnm9ZGoN2agKoCHsqz78KSNgRZN7EGKG
	 yCyHJDdAf7LfKKsPCazoAADtznZVCWwBySrW2j8+LzjorGnzWnfwvzGXnc+wa77Z6aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888632;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=/FvNVuv/btkeq+rZ1tfKg8bTCz0AAUTZVvt6vLYTa3M=;
	b=fakZzuEmIxOvO9M9jQyWG/PBGF8ghnOt22BeskWc4ZN6z+KIngEqV3GY+SrT+4HMxfMk
	 zUdlVn3FtER2qnVH+XpZVMLMK5VQ/fN/kf/yFfju/H4S5HRhNERQImuU1GxJLiw6zYWXN
	 g3UFbMt3SSby56n5QRpy7GU1r7x03YVBsFJnvBfsUflfEdJ5+mB3wGWjXhCHcPAAyvuYi
	 FHRU9+7Q65Aeclw4x+uLoNsrboNJxiV/nLsQWcK6cafRZ5R6nR1UHVQn3+o7fk9GJqPJU
	 ungyQgOkBEjHHjrnYAsRtEMfcUniUBaGyj74V615AC4XjRTuEexBS7lHVAMsPp3lHHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BhS2lHV0;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4701B606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 11:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4701B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BhS2lHV0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798888632; x=1830424632;
  h=date:from:to:cc:subject:message-id;
  bh=/FvNVuv/btkeq+rZ1tfKg8bTCz0AAUTZVvt6vLYTa3M=;
  b=BhS2lHV0Uvf/7ZsXtChGXxze3sEx7+XqaKvqqw/3tApv87Cfbs2W8Trj
   4sis4D1uaJ4Goh85i/hFUpAZFvJUePycXQ4oYSQoSkvI48gfdwLLGvfP9
   Q8jpqlOUcWdq6ibyVUZqSCuPr1BBZWt4dx4feGs1UI70sdkz3rqq3gPoD
   Ey5iQTTKiZQSfmvNCe7vHaWruKjVSjRgX99ZxIc24HZ9KF6odtC4l2D/3
   6BYhZhCBbywYu4PFLn5EGQisJh7qQf3plTqfClEWZFAk1e/LxTa7A/Mm4
   eW5l/E8QkRM//PLw5juN9Oh7FDHvdV80MtFQ1zEdmg++wNMvY0Q4gbH3P
   A==;
X-CSE-ConnectionGUID: 3ksmSn+DSye4NsNLkUkFUQ==
X-CSE-MsgGUID: 7n55CANVSEKX+WxMKXs4Cg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7722656"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7722656"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 03:17:10 -0800
X-CSE-ConnectionGUID: d4zGj591T3eh8KnzhsnePQ==
X-CSE-MsgGUID: 6PnIT1baSxq1+Rv7wAWX/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="22954364"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 02 Jan 2027 03:17:09 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjx6g-000000001FV-41Id;
	Sat, 02 Jan 2027 11:17:06 +0000
Date: Sat, 02 Jan 2027 12:16:53 +0100
From: kernel test robot <lkp@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bvanassche:thread-safety 591/612] Warning: mm/folio.c:1024
 function parameter 'ip' not described in 'folios_put_refs_locked'
Message-ID: <20270102121332.p3vWHf7h-lkp@intel.com>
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
commit: 7b991d7a4f5ebcb65f264a32f506f2f47c71b8cc [591/612] mm: Replace __context_unsafe() with context annotations
config: m68k-randconfig-2200-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102121332.p3vWHf7h-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102121332.p3vWHf7h-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102121332.p3vWHf7h-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: mm/folio.c:1024 function parameter 'ip' not described in 'folios_put_refs_locked'
>> Warning: mm/folio.c:1024 function parameter 'jp' not described in 'folios_put_refs_locked'
>> Warning: mm/folio.c:1024 function parameter 'folio' not described in 'folios_put_refs_locked'
>> Warning: mm/folio.c:1024 function parameter 'lruvec' not described in 'folios_put_refs_locked'
>> Warning: mm/folio.c:1024 function parameter 'flags' not described in 'folios_put_refs_locked'
>> Warning: mm/folio.c:1024 expecting prototype for folios_put_refs(). Prototype was for folios_put_refs_locked() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
