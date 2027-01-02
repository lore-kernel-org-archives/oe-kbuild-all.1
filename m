Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874648;
	b=OICb70Hvz/8j7akoqCLc85UvnY7T+XMJ7VJILqsppWgBJgjCs7N+u+XB/Ne2Dic6ePF9
	 RxJNXzPzkeIVA5g/CnLQaL85312ins6R2sQaXE+GSeA2E57D/udU5W6tcXod1hItBgPu1
	 UX8gv8GTBnpOd/aXHnKUetCDSbs4nilf1UQp/H3Ug0sWK+5vnGYM5fXO80FJhtY1ANZHh
	 cwx+/MSEkbkcELPj+47u8rirOPOfEDTzsPargysUFfhcVsyq9VDMsUSpN9y0JBUos0y5h
	 I02NvYLpjMuIBBF3mZZM/pPK0+vFmieGu0tn56qPhbXVDTrBUIsmdFuJQ7hQCZS0yfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874648;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jDLIg56sRxyIUTseJQK4f2YlZ1Tu5SzXWKFWhe+zmv0=;
	b=XSOz8Emm+IpyOQ1mnDhr3Jcwa7uCEmlMM8Juz/LSvzsmDM38JtZfma65W1kDFEnc+/Q6
	 KBVdhr1X7rH5Fmy84kDIWCm0XRFo4OlHTYNfxmSaDuoZjMny7YBEXWY6SD12Ic53CnPdy
	 BOVgAsUoK+u3tjgJ+k+qB9cD7jjrPZl4a4bpyMEIcuF09bNTSSSW9mAPhKCX9F93EWjau
	 lyrYIT2TymqwhClImKseK5o7fqcilUUMmXQFl9louqXqpuwKvieqEF4F8XtmE2Z3lgZht
	 9HmM73bAcNwthIVYPXK+xrL5uEn6lsdMMisupBvyfcI/q1TGXSJ2Ec/JEvd7IiWLSiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cPSJheIT;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC86606A684
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 07:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC86606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cPSJheIT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798874648; x=1830410648;
  h=date:from:to:cc:subject:message-id;
  bh=jDLIg56sRxyIUTseJQK4f2YlZ1Tu5SzXWKFWhe+zmv0=;
  b=cPSJheIT8ec8ng/EQZEoQAhKHALWF0UawktJpc59X5SDYFVO+EbOyII8
   mC5PJGkhI8/ceKwkVcjATwEp2OJHxEcHhzaTjn9vkQHBtHE9jnc4fNFFY
   g/UVor7LKdjafAhCBWBjTjYk8HPFxrvEGQQ06bAKNQP5jQg77MsqVLYVG
   4hGGXeExXjpQcv7Y2WMDBiS3E3pXOP8dB8DEd1uDJbe7vFz3zZW2rbdYY
   lE1lTsN5+5Ful6TGe89t4FaLKLz5ouywJSTlRC2ODwNSFZIjGATjEGBm0
   q15QgCu3Oz9rusPjfMHId/6KykqVG+i7F8fY3E55NAwO/QzriTj8mNj9p
   Q==;
X-CSE-ConnectionGUID: hcDCY16fRVyBdTGF902sbw==
X-CSE-MsgGUID: pPATHOr4RQqGrvtOslEikw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7712983"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7712983"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 23:24:06 -0800
X-CSE-ConnectionGUID: aIqCx4IqTDON2dE6x/WrKg==
X-CSE-MsgGUID: MrnGn7K4RJaxXk/AmnBvLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21505146"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 01 Jan 2027 23:24:04 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjtT8-000000001BH-2YDq;
	Sat, 02 Jan 2027 07:24:02 +0000
Date: Sat, 02 Jan 2027 08:23:33 +0100
From: kernel test robot <lkp@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bvanassche:thread-safety 264/612] Warning: fs/d_path.c:159
 function parameter 'b' not described in 'prepend_path_inner'
Message-ID: <20270102082114.WSp8auf3-lkp@intel.com>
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
commit: 70a0adff9085b70a14d54206940ed906345f6235 [264/612] fs: Refactor locking in aio, d_path, and direct-io
config: m68k-randconfig-2200-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102082114.WSp8auf3-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102082114.WSp8auf3-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102082114.WSp8auf3-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: fs/d_path.c:159 function parameter 'b' not described in 'prepend_path_inner'
>> Warning: fs/d_path.c:159 expecting prototype for prepend_path(). Prototype was for prepend_path_inner() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
