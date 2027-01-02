Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798877228;
	b=vVgnNHB0dlFVkpoG/TUll0IwSluk64pnzVpYW51mM6NxQYJE6qqak5Ru2gW/EeKKV0FN
	 n/lA5nj7+V3otgaujYssxTyqHnAxnn5AdDfxYbbIzFI/tnp/lW4CYTMfZA3Oh36NqcZWv
	 yA0l4PlwfWX3guIhnntx7UV0ehAjQlN0MGcvUL426nznV+j/NtVPHzZ0dUiOccmSggKsh
	 qf7BpYuTy8Xwqldl27HX84EgJ8cnccqTcCoM62yCCYhY8nusycSRM/g209H50FC/KzOQe
	 lJaFA6y2eo/rfMwkb4wbEhulWmBQRD1KzMAe1uQB+o1LyNEZPO4YZQjMe1+xJ00mWhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798877228;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Bhyh6CNKF+5jVn6Q/MaFZ7d6MjXXSLHDGhza+3Yppk4=;
	b=FlaX1Xdw8RQCIejw11434+jeuzIpkpXBqQGVq4xMg/oK3TPzTVfkcoihVrxZc/Giebqy
	 3s/tgKgjCaxfDG6+D3Um3x6Qh7BQFUvJw5D+4GShs2VRwygGXqJVvI3C4VD7U+rmSlgfr
	 rdZqg3UTTAqURKQgGN7lEmH/Q6BduH1NCOx1QUctl826IVotn6EHU0KSZqEl12J7mKrZp
	 hwKd+Edst23VNYdVr5uDHGCbd599S2oCSuIuiHoyQpXD9gNtkwDBpm63HTJzn3KcRE+R/
	 PlrHWJMiM16H/kJxUVy9bVpgU3ezCK4oMVBFkS/XqeRSohDROzchGFCEGzsMdImTEgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Y6NLPb/l";
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 584DD606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 08:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 584DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y6NLPb/l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798877228; x=1830413228;
  h=date:from:to:cc:subject:message-id;
  bh=Bhyh6CNKF+5jVn6Q/MaFZ7d6MjXXSLHDGhza+3Yppk4=;
  b=Y6NLPb/lrRkMv3WOVO6C6Q34DweN54cw0ZLTQEDDQbZB7CTyFWIZDVrB
   XZnQp10ShRFADTkQrFaWFI7p2WhdbPY2db/iK2EtaWcfW3hZfovkThkhq
   gDm/FwFuxHD7pgQKYjoUejoXIYpyBTby/RYbWJVrxLy1Myj9h93cKNw4B
   jLuBaHMbCs9ciDGrM61OIwgXsesdLm63/Zg7K0B07pJ7mtZH17hHCbZvi
   JhNVFoqzki9+KbgFRX1BZVAOBZ1B5wjsoZR+cAza62HcRfwGwPSp0N5Rt
   8UkeK4ubxA/lNjAaXXuJ2spTOzRFpDv8JpVrU5IRSHh8fg3bK3tCv96Zz
   w==;
X-CSE-ConnectionGUID: Vx4HIekwTCu49+Z7T6HYXg==
X-CSE-MsgGUID: aevEDpaYRb2ao4+K+ee+DQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7713675"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7713675"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 00:07:07 -0800
X-CSE-ConnectionGUID: WRrQo8B6S1mkOimPGSK02Q==
X-CSE-MsgGUID: 8LVi4KiGTUe4khd2drfeLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21492699"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 02 Jan 2027 00:07:06 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xju8l-000000001C7-3pjT;
	Sat, 02 Jan 2027 08:07:03 +0000
Date: Sat, 02 Jan 2027 09:06:27 +0100
From: kernel test robot <lkp@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bvanassche:thread-safety 269/612] Warning: ipc/util.c:347
 expecting prototype for ipcget_new(). Prototype was for ipcget_new_locked()
 instead
Message-ID: <20270102085547.71W2ybdg-lkp@intel.com>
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
commit: 778ea5f5f1fcbc89271f327a9db2575b6ef22b14 [269/612] ipc: Split ipcget_new_locked() from ipcget_new()
config: m68k-randconfig-2200-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102085547.71W2ybdg-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102085547.71W2ybdg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102085547.71W2ybdg-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: ipc/util.c:347 expecting prototype for ipcget_new(). Prototype was for ipcget_new_locked() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
