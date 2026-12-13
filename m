Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141148;
	b=0WFHyEMMwCR14bj6K22uxnXzwWnn5rDdMJIJvs2lwapiEBnHDK43MkJlnRWF/zFSLjpr
	 erLrgt11vDCFhfveRRVc9AQU/18Gq8YwrAwtjIvbD58dEzUaTgWLGyqW+ZoUifsc7+DiJ
	 +jTUCFWOrEQuUnsfUsxOe8XRrPGmw6VxLTAx8ciPqktgCwhHiR+GKtmAoy7pB/zF7rKTW
	 HfSF97eAN4mqsHibYPneD9UdywkDAIIjYpajkuxAjmVkjgw7v03trz6o7sJpMAoJYEfTV
	 dTsKTK1xfsaz66BkEcfDPD56XLQtqNZq9Tluxs7lZqiWLIW+E4aOjnwbNMr4FP4LlDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141148;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3XL4FiC95Z32dFQiS2Jq8Vd+Ettu+72+8tQSR0Jxq4A=;
	b=PcC5/F9/FLJ4b3x9QbPfdLHTMiU2aekzwO3iUh0KLOq8FdZ7mE7ocbVtVBhuwMNgTIzA
	 V6DBGWfh4SKvQ5nLEbTaC3HSOJGjfmvlBasetBBhxAsZCY0C+gIigklrqbstBXfDFUurZ
	 CTr/vycQoCoBnHxIN3fBMex1ErvK1CzoTgkp7a2NG9wvcp6mDIMBqlcDfkWkJjMc6FuXU
	 dIClcBTHjzZ9eCmWjWcy505dUPtMzS+cOFY6zmYVjL/3fBkXMG9NRhXFKnk22CHKByIBh
	 Bf8OaE0M/UjQJOQpjcAn896lGKbb3g8zQ91rhGv5XO7PIsrjlFyxcfJnPtGL3L07KlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l6kAjz+5;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FA0606A336
	for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 05:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2FA0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l6kAjz+5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797141148; x=1828677148;
  h=date:from:to:cc:subject:message-id;
  bh=3XL4FiC95Z32dFQiS2Jq8Vd+Ettu+72+8tQSR0Jxq4A=;
  b=l6kAjz+5cFxP521r/fwcKOmPfysSAg4y04qHuOVvplYim3i1Wx6v8HBh
   BVmxl6b7EdmDd98T+1RF79+0oQ1A+wYo444mixAfIwInOjUL4YMlIBikq
   PbRckIkl2+ZpGaE3YOID0ds5YxiUTqymFs6/8Nek+iYdHKCJyD7JJ7fHO
   U+3Q89vvSDyqbfAJcWqOCVp57YPR//jgZHhL+9tL47z1KnIJ64+H5UFAB
   Zc2F4pFyHA3dSo1gq93JPt0jPxwpIgov2bAi/yb9zsYx2Yhh8WkZno6dH
   oLITH7ZmVnmLeuE1bmpwe72xMJRUzV5wCxqK3HbzVrU8PabaFM76nWSps
   Q==;
X-CSE-ConnectionGUID: WaJJ2GBeSimN7StW9fgkFA==
X-CSE-MsgGUID: EKHFp6eaQYOin8QbFySRgw==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6161028"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6161028"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 21:52:26 -0800
X-CSE-ConnectionGUID: QzVr5194QeaeYMTd7mr8tQ==
X-CSE-MsgGUID: YZ6167+pQrKR8rU2KLFWNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16189558"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 12 Dec 2026 21:52:25 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xccVT-000000002Kx-04Lg;
	Sun, 13 Dec 2026 05:52:23 +0000
Date: Sun, 13 Dec 2026 06:51:31 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-rc 184/184]
 pcs-mtk-usxgmii.c:undefined reference to `mtk_xfi_tphy_valid_ctle'
Message-ID: <20261213064515.qGJpJovw-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/frank-w/BPI-R2-4.14 7.4-rc
head:   d1d831fda4234a5b69e0dddb7d91bf5371c5ee8b
commit: 71ebc34157f52de481ea2bfa16a4b15b26ff0469 [184/184] net: pcs: mtk-usxgmii: check link status and phy ctle before reset
config: sparc-randconfig-r2105-20261212 (https://download.01.org/0day-ci/archive/20261213/20261213064515.qGJpJovw-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213064515.qGJpJovw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213064515.qGJpJovw-lkp@intel.com/

All errors (new ones prefixed by >>):

   sparc64-linux-ld: drivers/net/pcs/pcs-mtk-usxgmii.o: in function `mtk_usxgmii_pcs_link_up':
>> pcs-mtk-usxgmii.c:(.text+0x498): undefined reference to `mtk_xfi_tphy_valid_ctle'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
