Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568647;
	b=1eS4WHVcjnk7aCQkFGKQkgfXMJf2ajt+DeDgSd+5n8oqBcXOwRZe3BMtfaxx3S53Qknh
	 QNI0y19Xp4P+v/wQyKw/RL7YXBZnCcvdK23V1m89NPrU5btuA3ixzn5TTh4SrunaTGy1G
	 j4LstKO7I7qOrOFi5bHUmOLdF6AAccqyqDQ+7pMdMuW4oHs7jrKAF0Amo50H81r9URTg0
	 NTqH8nxEZpRUZWFREEpKrSl5gHZadgU7qaOMuZLv/Q87osEjIyIpfXRU1WCtvmkewYJVW
	 U9XnPEU2/R6G2FG94bX/1nnfgx0Mt9aKkMV+EyoH7FbBGiRdgneiZuhsCC0t7skRqgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568647;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=7dKUK/RBclxni74yCG5tsB822r3GghmEagL33iOFztU=;
	b=36YmT6fFQCBvU3EuB9FiUwg9o1ATP0JvMFar9y/hoil0MLZh0h/wuhSxPccHqrINRP5s
	 FuuFBgkrR/uEANQXOVWt9u8gfSwDckYQZwRGWR+K8HD7OBZgItoZvNWPHxoj9jm0rhpwU
	 9S++lA+qr7xkiA7X7NpfP9U85DBSTWfR8NbeC3plRF+v9D8yLANOVbbnltXi+nceptmhj
	 Sm+8B1leisryRvVi7g9oRj5CRiGkBFJR19PochiJSgCRwN+reOcCy21XtnxiOF7llEhT5
	 j8emwkmxfme+fRHVtB0rkSWV9hpKi9ybwyjHz3PY7al2+qHI6rEfHpBrrEcKYiHuEYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n2oPqXdw;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47001606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 18:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47001606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n2oPqXdw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798568647; x=1830104647;
  h=date:from:to:cc:subject:message-id;
  bh=7dKUK/RBclxni74yCG5tsB822r3GghmEagL33iOFztU=;
  b=n2oPqXdw+lN28K3mP+RcshQmWj/jZa//7HsAvT4PyynTBlx5FBiVpAkb
   Bb51DLXRK5iJvQapfupc89I54Xi6chHXsJdUoLokN+wmgeCesDZEXsdvk
   KLjPcAnjX5ZME09u+Wb+1SWKwT9JEPeWw7ytdtEYWiOrU2/HJ3PaIs7Oe
   6pgFN1kupg7tSbnegTa/ChkKGWzaRGIKYG4p+8v+xCEOGGuCT2dg922ei
   RBhcqt2s3y01RtD3WuGaypA8owU9SKAtQUL/X83fr4PtsKuuLrs/4GUyy
   v65YfmBRhNlJL2Ex4jFhSvQor/7S/GSlPeKkM6b8OMHitcU7oBUhShj1b
   w==;
X-CSE-ConnectionGUID: ScuXPYX1SX60uLxnkz2i5g==
X-CSE-MsgGUID: nHGImuTzQ6mdIAJS8dgRaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7541810"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7541810"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 10:24:06 -0800
X-CSE-ConnectionGUID: P+wdGn3+TM6I3YH9cuUpMQ==
X-CSE-MsgGUID: 6591EV/7TWKggK3y5kge6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20845321"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 29 Dec 2026 10:24:04 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xibre-000000004Ip-2LsT;
	Tue, 29 Dec 2026 18:24:02 +0000
Date: Tue, 29 Dec 2026 19:23:38 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-main 161/204] WARNING: modpost:
 drivers/clk/mediatek/clk-mt7987-apmixed.ko: missing MODULE_DESCRIPTION()
Message-ID: <20261229191524.jcKN1ZDk-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/frank-w/BPI-R2-4.14 7.4-main
head:   cf4fe46caf95da51aeb8c665d9a845450e0e457c
commit: cd9dd24f7770b4acadcc8bc90a12dcc9e699bdb5 [161/204] clk: mediatek: add clock driver for mt7987 from sdk
config: powerpc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229191524.jcKN1ZDk-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 10.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229191524.jcKN1ZDk-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229191524.jcKN1ZDk-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

>> WARNING: modpost: drivers/clk/mediatek/clk-mt7987-apmixed.ko: missing MODULE_DESCRIPTION()
>> WARNING: modpost: drivers/clk/mediatek/clk-mt7987-topckgen.ko: missing MODULE_DESCRIPTION()
>> WARNING: modpost: drivers/clk/mediatek/clk-mt7987-infracfg.ko: missing MODULE_DESCRIPTION()
>> WARNING: modpost: drivers/clk/mediatek/clk-mt7987-mcusys.ko: missing MODULE_DESCRIPTION()

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
