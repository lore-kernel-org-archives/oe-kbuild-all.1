Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120854;
	b=IrOe/P4fFTLr2j1K51+48XOYaOS+tpC7g/KxEpNzJq0xEkHTN3dAkqNISm6smlGp1Ddc
	 oFrc9xD7lOrLTnwKL4QoT+pyv4Fh0HscMlplM/2U7FUEdHIF/a3qwkcHa6Mar60UTizoy
	 AfDnMyGy1MrlBAjnKqmZdr0Rq3Bgn2rAzNuDUgXYfbegLK77GOXFY6KKadLK/5P5zNsnw
	 +eksKbm7avwXfnAG5jX8jzyOICiJyOLbnM7BMZm1ZFQ7n0yU1/hAbGXl7TFSVKh61Qt+I
	 odzBfzRJiaBXQ4o6N7h1A1WzzqAYnlP4C0Q5u32Mjmy1i/040JR/KOXKbbclCZNyqZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120854;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jO9sYQsGui6Y1iEIHBVON8mtIAtERawRqOQiDmkgkZk=;
	b=e9tjLnxkphOUhD+Y4XeY58Msp86nTli08nXX7Cmt7Ea5yWGL5vjFhJ5At40kWCMBJrRx
	 AsuV3ROiCbfy8OtaUNPJynJ4Ib9t3mhK/F8ZI+nzjE59Oed+fckR5G8IjEKwEjNSP9+2T
	 BfQaAABTXDZ5sGmiGmSbAU3ELeU1ITd98+ap7xWLZLycBE5gDWPR9SX73D3K1AMgLh3oZ
	 +bS1JB6qECkEmwmJb3E11TWRzV1msAmacS8kpaAsNc0ly3RzvV+pgCdd73v+VWwG/HyYa
	 BCLQlYGQriSP+5WvivqAAs40No2YnR7BYv2FsPtYV0W9WHN0U5Db5TlX3J69xQWr5bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Vsvy/GGw";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6AB3606A329
	for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 00:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6AB3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vsvy/GGw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797120854; x=1828656854;
  h=date:from:to:cc:subject:message-id;
  bh=jO9sYQsGui6Y1iEIHBVON8mtIAtERawRqOQiDmkgkZk=;
  b=Vsvy/GGwptz3+E0f4LQ1hnu3ORGIj+uD7nW5e6GvgWdIXc1rmcWpxWn0
   W+Fq1+dKhWIdgLVgCHwbWXyLrKBDM7LdvWjbYoOQFBh1fwAZMCWDqoX+E
   KYPH7vOZLHTsEe8x7Fok09FKUhCUZgF1cax9Rsrny5++ip+pfbKVoTETD
   69FaV16YndbpJaYSnCuYh8fUvjkWq9PTnnBQ0IbZc2TFFXWJ4Q8ZnHfeZ
   Fm8yhAiUojyXzmqrjtF8RL1i24recwwNPSxwsrBUzw+W1/hO5hf14WNqT
   yA7h8jEjrQhLFajfaw9LVqp0Bs/0+JgAW5Fgwhs2frNTTLcb/n4mSJM9N
   w==;
X-CSE-ConnectionGUID: L/x6uUf4Sd2Q73aRHxZzeA==
X-CSE-MsgGUID: 6JGEK+u9SgCCYnMipHFEzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6187839"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6187839"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 16:14:12 -0800
X-CSE-ConnectionGUID: 2W26yXyQRMiHb/nVInZUgg==
X-CSE-MsgGUID: WbeyrwO0R/WaCPtcReR8TQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16836016"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 12 Dec 2026 16:14:11 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcXE8-000000002HZ-0nbs;
	Sun, 13 Dec 2026 00:14:08 +0000
Date: Sun, 13 Dec 2026 01:13:09 +0100
From: kernel test robot <lkp@intel.com>
To: Christophe Leroy <christophe.leroy@csgroup.eu>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Thomas Gleixner <tglx@linutronix.de>
Subject: lib/iov_iter.c:59:38: sparse: sparse: incorrect type in
 argument 2 (different address spaces)
Message-ID: <20261213010524.jTpcv9tS-lkp@intel.com>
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
head:   368c8aaaef5e76664339c54d364cd65e0a1970b0
commit: 4db1df7a7217827ee7f8a3414932e250f1ac2204 iov_iter: Convert copy_from_user_iter() to masked user access
date:   1 year, 1 month ago
config: csky-randconfig-r2301-20261212 (https://download.01.org/0day-ci/archive/20261213/20261213010524.jTpcv9tS-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213010524.jTpcv9tS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 4db1df7a7217 ("iov_iter: Convert copy_from_user_iter() to masked user access")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213010524.jTpcv9tS-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   lib/iov_iter.c:25:40: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void *to @@     got void [noderef] __user *iter_to @@
   lib/iov_iter.c:25:40: sparse:     expected void *to
   lib/iov_iter.c:25:40: sparse:     got void [noderef] __user *iter_to
   lib/iov_iter.c: note: in included file (through include/linux/sched/task.h, include/linux/sched/signal.h, include/linux/rcuwait.h, include/linux/percpu-rwsem.h, ...):
   include/linux/uaccess.h:105:38: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void const *from @@     got void const [noderef] __user *from @@
   include/linux/uaccess.h:105:38: sparse:     expected void const *from
   include/linux/uaccess.h:105:38: sparse:     got void const [noderef] __user *from
>> lib/iov_iter.c:59:38: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void const *from @@     got void [noderef] __user *[assigned] iter_from @@
   lib/iov_iter.c:59:38: sparse:     expected void const *from
   lib/iov_iter.c:59:38: sparse:     got void [noderef] __user *[assigned] iter_from

vim +59 lib/iov_iter.c

4f18cd317a118c mm/iov_iter.c  Al Viro              2014-02-05  15  
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  16  static __always_inline
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  17  size_t copy_to_user_iter(void __user *iter_to, size_t progress,
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  18  			 size_t len, void *from, void *priv2)
09fc68dc66f759 lib/iov_iter.c Al Viro              2017-06-29  19  {
4d0e9df5e43dba lib/iov_iter.c Albert van der Linde 2020-10-15  20  	if (should_fail_usercopy())
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  21  		return len;
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  22  	if (access_ok(iter_to, len)) {
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  23  		from += progress;
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  24  		instrument_copy_to_user(iter_to, from, len);
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25 @25  		len = raw_copy_to_user(iter_to, from, len);
09fc68dc66f759 lib/iov_iter.c Al Viro              2017-06-29  26  	}
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  27  	return len;
09fc68dc66f759 lib/iov_iter.c Al Viro              2017-06-29  28  }
09fc68dc66f759 lib/iov_iter.c Al Viro              2017-06-29  29  
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  30  static __always_inline
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  31  size_t copy_to_user_iter_nofault(void __user *iter_to, size_t progress,
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  32  				 size_t len, void *from, void *priv2)
4f80818b4a58c9 lib/iov_iter.c Lorenzo Stoakes      2023-03-22  33  {
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  34  	ssize_t res;
4f80818b4a58c9 lib/iov_iter.c Lorenzo Stoakes      2023-03-22  35  
4f80818b4a58c9 lib/iov_iter.c Lorenzo Stoakes      2023-03-22  36  	if (should_fail_usercopy())
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  37  		return len;
4f80818b4a58c9 lib/iov_iter.c Lorenzo Stoakes      2023-03-22  38  
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  39  	from += progress;
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  40  	res = copy_to_user_nofault(iter_to, from, len);
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  41  	return res < 0 ? len : res;
4f80818b4a58c9 lib/iov_iter.c Lorenzo Stoakes      2023-03-22  42  }
4f80818b4a58c9 lib/iov_iter.c Lorenzo Stoakes      2023-03-22  43  
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  44  static __always_inline
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  45  size_t copy_from_user_iter(void __user *iter_from, size_t progress,
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  46  			   size_t len, void *to, void *priv2)
09fc68dc66f759 lib/iov_iter.c Al Viro              2017-06-29  47  {
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  48  	size_t res = len;
33b75c1d884e81 lib/iov_iter.c Alexander Potapenko  2022-09-15  49  
4d0e9df5e43dba lib/iov_iter.c Albert van der Linde 2020-10-15  50  	if (should_fail_usercopy())
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  51  		return len;
4db1df7a721782 lib/iov_iter.c Christophe Leroy     2025-11-17  52  	if (can_do_masked_user_access())
4db1df7a721782 lib/iov_iter.c Christophe Leroy     2025-11-17  53  		iter_from = mask_user_address(iter_from);
4db1df7a721782 lib/iov_iter.c Christophe Leroy     2025-11-17  54  	else if (!access_ok(iter_from, len))
4db1df7a721782 lib/iov_iter.c Christophe Leroy     2025-11-17  55  		return res;
4db1df7a721782 lib/iov_iter.c Christophe Leroy     2025-11-17  56  
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  57  	to += progress;
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  58  	instrument_copy_from_user_before(to, iter_from, len);
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25 @59  	res = raw_copy_from_user(to, iter_from, len);
f1982740f5e770 lib/iov_iter.c David Howells        2023-09-25  60  	instrument_copy_from_user_after(to, iter_from, len, res);
4db1df7a721782 lib/iov_iter.c Christophe Leroy     2025-11-17  61  
33b75c1d884e81 lib/iov_iter.c Alexander Potapenko  2022-09-15  62  	return res;
09fc68dc66f759 lib/iov_iter.c Al Viro              2017-06-29  63  }
09fc68dc66f759 lib/iov_iter.c Al Viro              2017-06-29  64  

:::::: The code at line 59 was first introduced by commit
:::::: f1982740f5e77090bde41a9b84e257d69ec46598 iov_iter: Convert iterate*() to inline funcs

:::::: TO: David Howells <dhowells@redhat.com>
:::::: CC: Christian Brauner <brauner@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
