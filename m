Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572428;
	b=abk4KkL0rqz4YOzdYyGUVah9cBAJVMUjoUPqJfz7mTH12Am4eG9wyTlUiWy0y1fJO58j
	 0goZiWTL/Jb0+SXggO2hqXpm7BLSZYqh11gFJDY/1KweequFDC2bgnfaS3uV7RejullWF
	 SbKTPoELMPl2uTryOfXruhRFssIi/+UFGNXJ6aQBxZhEur9dvJ6t4zV5s2UZ8ouaRYd33
	 5AGjjWxsyztnzA0p+RJDx8+OZpgIknwIsZDRyfCrkRxS9cuGlNzAc/ftcDqmlD6fZ/7o8
	 6MkP72S8FrCQ7NAG9PvrY07lT0ExY8r25xlf5l9hgVmIQGL3HvbG9YgkVvCFv/qAVwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572428;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=Axf1FhEvPXf1q4oOowurf12VKpp2Z5GbLqfGBU3Bfvs=;
	b=mCGnQvQwrcwRkw2iQQ2tYD7tZvuNsrrihYt7qvA/VFic5+8avdrlj069kljEHtiN0Y6e
	 pLZ7qRhchWwneYXRxReXWW2FHHGdd+q0PPQj2UVCseqTbeCC12cC+HZDR5zVgJP0arQn2
	 o8dLXngTuWOXi9apfVbhN16IbXAMVLQYmff3V+3IUqsOwz/97aW9TAf5qvlUsFl9QYCdA
	 QfhKat+3M/isvmOoIRZWXVbMW8EDFgIM9U9IHKiNSfTVs+m9qBuzXAErDP9ZLp5gwv80T
	 ktond/Di/2bEP3ssT4PE5KG6DgSE6fHHiK6m+bjExHoGc8qTMJofVQjOkAxpt3c/4yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bLmccXiB;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3FD606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 19:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D3FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bLmccXiB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798572428; x=1830108428;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Axf1FhEvPXf1q4oOowurf12VKpp2Z5GbLqfGBU3Bfvs=;
  b=bLmccXiBLI3ED+OyXdI5sY/8U2SxUVpPpfKWUgnvYs+7nsyCoIPXDjvX
   /Lph3DQw2iVJcoIc/zC2iNwUW93XpYnEN8ohPC2Yxc7D/BPQtJsYse4xs
   PA0BgYVTYnYUluA6I2hdGvrXBU+DqELRP5vfcPzck1ovHTBeOrPTO9/DK
   KsNKRHkZxhjYns83NO+OF32Xa32/AQRBsVnlIWb7T87JYydh73dzQW7kA
   RZAzyjXHf81J4nCQ3B+kX9LFW0J+L9hqwtOLePTv/w8fU+ZCNG0V4Zqbr
   VSmR5OXDh3owNF5gUQM/fPU/rC96AzHXH2r6CLrpmr0SM4hIkDp8o+jNM
   w==;
X-CSE-ConnectionGUID: 3SKBv+BwROO+hvWWpdh3gg==
X-CSE-MsgGUID: yJct3YQtQ3emAu5Pmcc+ZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7643425"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7643425"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:27:07 -0800
X-CSE-ConnectionGUID: Aj+mLu4eQo29juyZVRtnpA==
X-CSE-MsgGUID: grXqMZDwR3i1CTfM/4p+fg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20855661"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 29 Dec 2026 11:27:05 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xicqd-000000004Jf-0uIo;
	Tue, 29 Dec 2026 19:27:03 +0000
Date: Tue, 29 Dec 2026 20:26:30 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh?= (Schneider Electric)" <thomas.weissschuh@linutronix.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 57/64] {standard
 input}:6: Error: symbol `__export_symbol_tk_aux_capture_mono_conv' is already
 defined
Message-ID: <20261229202146.u3nAxkeD-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/auxclock-nanosleep
head:   e8acf6dc4eb09f34d55db1fa93a8945f75107db1
commit: 7f901a590fad08d08f71a1dafbaa3a57e5869fd4 [57/64] deduplicate
config: nios2-randconfig-2000-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229202146.u3nAxkeD-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229202146.u3nAxkeD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229202146.u3nAxkeD-lkp@intel.com/

All errors (new ones prefixed by >>):

   {standard input}: Assembler messages:
>> {standard input}:6: Error: symbol `__export_symbol_tk_aux_capture_mono_conv' is already defined

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
