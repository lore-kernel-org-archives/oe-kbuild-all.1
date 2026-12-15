Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318879;
	b=b044vB4H4MpWjXJ7v57ZD9tszty2o5Ktcl2jZbtqcIvI8cVXJUeT/K2pPSaKFIHpHyet
	 H/h5sKCHKQNj52aJ/P/ZBktPrwWDHB/vvPWrL+SSvvPpWwYuKAXW+O9+NqoJRycJk1LO0
	 YJzz/sMyuxgKQylNt0cdzmBEZnn/nDcU8IjvQi7qJaUmXMlR1YjnIkQp8goSHOd3hOEIr
	 Cn3VJIzj2uHnR19sJASWSi/oz6mJdHhfXJwxvxC+RX7uuC6SH7JGBipEBxeiiJVKACpLi
	 Mg7QCU/LWV5M3uIa5gDObXUwYvbm5cnIlsWdUwxS31fVdFrWwoeVve/bjBqCbA2kVrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318879;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=epKZ3DN8UTFHKsmmoaarFWMmwJ75HkUWrKCeMuR5Puo=;
	b=lVe7ec9qUCMlP8E6wg7PAZRhivryZLG9yQoAE3jbQDi62O/po4wYMsd7To1TCIqskisf
	 /RgwUDOjosrdj2370EC12K3mxjDoHy9HrQN12xEKCiAsm4fyyaZvCqKevcBtJeK+PWJdt
	 2x3t91O8r0ro6fNfwJWb0T8bTii9CYGpWdDIHt2/Bgw7ygDX4T5cOnKg5Qdf4Hf0LoFZT
	 7EXEAXbmvlVIHdrCAcF5D33uC5CGFconYIsWW7c43zJDkV/3CmarjqltN31czdiKkdsKj
	 ++qbXkkCVAS3hZDGE1VsX50mtP1Bq0tMX2NZmC86mSI9ogZw4XkmrILXajuGIB9un7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dOWexDL1;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDF3606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 07:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CDF3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dOWexDL1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797318879; x=1828854879;
  h=date:from:to:cc:subject:message-id;
  bh=o5wK+d/5rk3tPccU48vMjmRHNy4taFs5+v0HO2rztpE=;
  b=dOWexDL1WrYFr7k8BnYcVgm8sDGkuSS2V3JZ6KRWZqrj5hQTsF9IBNJz
   DhXkij8Sra6S9zZGdsbHFoS2KM24+d1lsDtegj/WGbFsbhNyWq5Yx21qv
   NYeJf9/U8JkDnz/78f/UeV9V3mvMav0m8Kx420gJU1snbjFrgYm0wGO0X
   NCfSmKHZTPWmbeWMD0+L5yYJzzLltkfQWb5W3GKv0KDUKIToDU8XLxMzm
   pI4Q1DZtuCZkNn1EpiLfYvx0NpiNVyJXFjwIDmOUj4x/r3cqBlzNbjw85
   Dv9SBeB087ZJtNTCFXynfWwCYyg+tyCylvnJ7Qqpq0K2ldQz8O2vI0YeN
   A==;
X-CSE-ConnectionGUID: 9PFRbhhTRs+vsw+qnJx7vQ==
X-CSE-MsgGUID: tkuincnXTrOXfNwR8ov82w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="636187"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="636187"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 23:14:38 -0800
X-CSE-ConnectionGUID: wV/xZ2j3TVO7wAB5sTkW/g==
X-CSE-MsgGUID: zuo8SGCVS6adFErbG6j7Kg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="8413118"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 14 Dec 2026 23:14:37 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdMk6-000000003A1-1UZI;
	Tue, 15 Dec 2026 07:14:34 +0000
Date: Tue, 15 Dec 2026 08:14:20 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 1/1]
 security/selinux/hooks.c:3899: warning: Function parameter or member
 '__always_unused' not described in 'selinux_mmap_backing_file'
Message-ID: <20261215081221.ZrtaJk5z-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   17e911df94167eb60af4be8b5523b1eac8eb157b
commit: bc6c380c1159de52a252ed11f19a42c47f60a735 [1/1] selinux: fix overlayfs mmap() and mprotect() access checks
config: x86_64-defconfig (https://download.01.org/0day-ci/archive/20261215/20261215081221.ZrtaJk5z-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215081221.ZrtaJk5z-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215081221.ZrtaJk5z-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> security/selinux/hooks.c:3899: warning: Function parameter or member '__always_unused' not described in 'selinux_mmap_backing_file'
>> security/selinux/hooks.c:3899: warning: Excess function parameter 'user_file' description in 'selinux_mmap_backing_file'


vim +3899 security/selinux/hooks.c

  3880	
  3881	/**
  3882	 * selinux_mmap_backing_file - Check mmap permissions on a backing file
  3883	 * @vma: memory region
  3884	 * @backing_file: stacked filesystem backing file
  3885	 * @user_file: user visible file
  3886	 *
  3887	 * This is called after selinux_mmap_file() on stacked filesystems, and it
  3888	 * is this function's responsibility to verify access to @backing_file and
  3889	 * setup the SELinux state for possible later use in the mprotect() code path.
  3890	 *
  3891	 * By the time this function is called, mmap() access to @user_file has already
  3892	 * been authorized and @vma->vm_file has been set to point to @backing_file.
  3893	 *
  3894	 * Return zero on success, negative values otherwise.
  3895	 */
  3896	static int selinux_mmap_backing_file(struct vm_area_struct *vma,
  3897					     struct file *backing_file,
  3898					     struct file *user_file __always_unused)
> 3899	{
  3900		unsigned long prot = 0;
  3901	
  3902		/* translate vma->vm_flags perms into PROT perms */
  3903		if (vma->vm_flags & VM_READ)
  3904			prot |= PROT_READ;
  3905		if (vma->vm_flags & VM_WRITE)
  3906			prot |= PROT_WRITE;
  3907		if (vma->vm_flags & VM_EXEC)
  3908			prot |= PROT_EXEC;
  3909	
  3910		return selinux_mmap_file_common(backing_file->f_cred, backing_file,
  3911						prot, vma->vm_flags & VM_SHARED);
  3912	}
  3913	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
