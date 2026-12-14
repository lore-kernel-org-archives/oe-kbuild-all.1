Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277754;
	b=T99ykRfCayOTUm4cp9loOVMCHqfm2njhXNwYeTUISQq1+lmWW8gL/8vfiyO+WwYoaLG4
	 gMFiCkuJJUhxHi+PpW+q9Ntx8bzMLt6AL0fxtfJCalz+kVcQDxfl3HIfFXISfZFHdbAnf
	 QzytkDgr69PgFVOmI++qqI/dvFCM7ya7Zmh1kAkvIUJSEtqfEXa7nmZFzRyLYbDlnoKex
	 Al+Yh3cpp20857mlq//N3VqbaQGj5g/+joPIAbSh1D6ekv/Gxn28/GOvqmE4kfoMNhuv3
	 673CmJj3jd0LZiPIU92aXumneW9z2JOaP1tGfnGmoPdJdXPOLAZVF8EbpdHQx4vmP3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277754;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=Zxtu3exSJjjJQtsvosnrnAG1cQNa3RVy2UR8feKYtKs=;
	b=YZQ27zLGGhCXlCPCDAtOiw/d0xPVGU+FWWLHkbV2dDV2+TqIiL7ZGkonjV/3nYAwOxPs
	 /sV7q+B+BwSR6phjOXJKg0u0X/ZWJaRL1GA7GCdMbPZnHBY55rkufTznW917h1gMxp/yf
	 +/eJYsS1Kw3eqdTtrLQK8N3ubGkadHQGKq3haxuvQ5SwiLzfiXSws+yIIAAExkGFv0Uu9
	 zbNnnEJOJmgGOxqv9PP2Giw5Iek2TGK0hkO6HRd/XRefz1Z7IxMYIj4MwGnZ9dilv2iou
	 LbZqSEr7TX63+G20tuNvLhRpEVfoeoZ9400Hz+/rw3aUkPGQXXe82AZJhwBk9/87t3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IOgE9Z9z;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CCA0606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 19:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CCA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IOgE9Z9z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797277754; x=1828813754;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Zxtu3exSJjjJQtsvosnrnAG1cQNa3RVy2UR8feKYtKs=;
  b=IOgE9Z9zCBjPtarN1cFal6TgDYbrw1jIlfU7pvVcLT6wVTxHH3TdUntE
   rJ2ZVOj1AZSwRigQzw0ujVhV5PB30i6PEAoUV1J2ayhkJsGnrkVZq0tgi
   Pj1O4bkdpxj7n8RjiIjhdML09D3Z7ihsZb/YpEJRSCxjXJY2e8lUTCYb/
   fCNzTMh+JcWKoczqvF9eYLzf0ltyJulne7vKg5t+I9o96QkMyy8wLUo7X
   88y1F7GZNjy5lqy7pGg4/mDgoESgldewpLBxAqYRgMyeadi5sKqweN3l7
   OQS6hnL9v+4uMksD9aNk81NZtpzp2wv/5GhimrnoFO7yqHj/s9Co0igqV
   Q==;
X-CSE-ConnectionGUID: cvj5IYjVTtqVz3rYoj9q2Q==
X-CSE-MsgGUID: tdHZYQKqRf242M72DkiZag==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6302239"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6302239"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:49:14 -0800
X-CSE-ConnectionGUID: Nc9yTyVOTJ+ND3A0Bcrlwg==
X-CSE-MsgGUID: AGonZ427T5CGDDF4IluBqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16780876"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 14 Dec 2026 11:49:12 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdC2n-000000002xF-0Tz8;
	Mon, 14 Dec 2026 19:49:09 +0000
Date: Mon, 14 Dec 2026 20:48:13 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh?= (Schneider Electric)" <thomas.weissschuh@linutronix.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 15/39]
 kernel/time/aux_clocks_kunit_test.c:113:9: error: implicit declaration of
 function 'tk_aux_capture_mono_conv'
Message-ID: <20261214204611.At7iYMUA-lkp@intel.com>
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
head:   72cac890598ac7e944948d2244156d0297be3f6f
commit: 1e1fc727d3d0cdade8814588a149538b7e70d787 [15/39] timekeeping: Add a test for auxiliary to monotonic clock conversions
config: i386-randconfig-2000-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214204611.At7iYMUA-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214204611.At7iYMUA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214204611.At7iYMUA-lkp@intel.com/

All errors (new ones prefixed by >>):

   kernel/time/aux_clocks_kunit_test.c: In function 'setup_aux_mono_conv':
>> kernel/time/aux_clocks_kunit_test.c:113:9: error: implicit declaration of function 'tk_aux_capture_mono_conv' [-Wimplicit-function-declaration]
     113 |         tk_aux_capture_mono_conv(conv, mono_base, mono_mult, aux_base, aux_mult);
         |         ^~~~~~~~~~~~~~~~~~~~~~~~


vim +/tk_aux_capture_mono_conv +113 kernel/time/aux_clocks_kunit_test.c

   104	
   105	static void setup_aux_mono_conv(struct tk_aux_mono_conv *conv, s8 speed_difference_percentage,
   106					ktime_t mono_base, ktime_t aux_base)
   107	{
   108		u32 mono_mult, aux_mult, shift;
   109	
   110		clocks_calc_mult_shift(&mono_mult, &shift, 1, 1, 200);
   111		aux_mult = div_u64((u64)mono_mult * (100 + speed_difference_percentage), 100);
   112	
 > 113		tk_aux_capture_mono_conv(conv, mono_base, mono_mult, aux_base, aux_mult);
   114	}
   115	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
