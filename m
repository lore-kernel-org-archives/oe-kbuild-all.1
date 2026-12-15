Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349016;
	b=XRBf+myIgmaIrx2CkVn7Q+41faJoJv4Bdc+4n5WDJAZguBXoNgHouLSliwUNL/5V/D81
	 dO8y81sIUByF4YeD/FQG30ZEgPTs0doxiFHSiUTKEgpcTFVKurhkz8Ckk/wpY3eApWqVz
	 9OGWL99QJUeodF2zyMgtPUdNo92CSiG+4mZn297pcs/gLwRVmjSSbHqLXXmXnkwTOvV/s
	 QGFKo+TM08EP67QlQ1ICw5XIMou4H++u9niSl4ABssiP8CcyrftxQBW2kQ4iYnNiT8GBv
	 aIqkI1E+P95MJ14d5c2s45RmNqOxQdfYk8BknXfuA0U7OqccKTXPct0+Ecp35v4FQBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349016;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=pzuQ/dZmInVfCi6BTg/LgtoNQycAEDCY2k5LC6SH92s=;
	b=nnifQ0cxQJlUmBB0MwyDz1gSbwHOvYQUpBKGS6WRo7v6b6zTTVp5i/i+ycxEv64f1My4
	 VLSs/2oZILE+z/5xuQUhkqttfLWYLJ+tFKtRUtlxoAvvXyO7383N25JGRVooAwbGoPhMn
	 kw0l5nzlXNeFCHxcCuiDkCxxhq8iiYLpppiubSAxD+iTCebmrBVJYS+ocTGRUaw+cxSyl
	 zO4ytMj4UOfBMKtLgBb79iaKucXkbkrSvcZFxQn8Zzbn1JLXEcl+7LxXs5oFPu1qfTHPr
	 Fz3fYJTVpIumL4HxbFtwey2m7zJBEc6Ml1hqt0Grvt3p5jYG/IiBOKi8Gd6RzHkYrXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ISZX0VU5;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC29A606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 15:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC29A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ISZX0VU5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797349015; x=1828885015;
  h=date:from:to:cc:subject:message-id;
  bh=pzuQ/dZmInVfCi6BTg/LgtoNQycAEDCY2k5LC6SH92s=;
  b=ISZX0VU52yYEaFzuocBpk17m1AtyuPapUKgmSywow57EuWs5yL12h6VO
   0BdpizwvXk8z9CRFvqpjWRQKhqP8xqRgzsx+pSjW/eCuGBzdT1bMcO5Eu
   yONJ8NTTilV/IcS0D2tI39xUmTXjMZIAHeYSiwxDU234GkLr6rjdF4zha
   LwH1LNwfGKNtv7cVWdrzgXQg/deDtudq8LJ9jniEaI+6qJSDDyksyxSmI
   bRL5pCttBCNLY2J0oQ7ckGKKRTBfXHL5xrdOv6/RO8eQ9L2oIceM6CkuB
   fsNo7kCLsn1frB2PcUw6j702Aof7cg30I3+JoPXXgiCUfa1zcO6tz1y3f
   w==;
X-CSE-ConnectionGUID: LorpjsxUThmU8FRxTlqF5Q==
X-CSE-MsgGUID: usVWXK01TJiEQT6BQpVxtA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6409302"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6409302"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 07:36:55 -0800
X-CSE-ConnectionGUID: bmjddO0bSaKb5N7UZzFj8Q==
X-CSE-MsgGUID: 3YNNATlFTeCJvFIygZwNpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17106712"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 15 Dec 2026 07:36:54 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdUaB-000000003Kf-3brs;
	Tue, 15 Dec 2026 15:36:51 +0000
Date: Tue, 15 Dec 2026 16:35:53 +0100
From: kernel test robot <lkp@intel.com>
To: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [jirislaby:devel 2/44] .clangd: warning: ignored by one of
 the .gitignore files
Message-ID: <20261215163315.vqT2Y4Mx-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/jirislaby/linux.git devel
head:   b2a4f6c2fd15f1f525c53128483ea8d3190c6c7d
commit: 643d4231fcb272bfbef7cccf2f2c5dd2f291f58e [2/44] clangd
config: csky-randconfig-2200-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215163315.vqT2Y4Mx-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 9.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215163315.vqT2Y4Mx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215163315.vqT2Y4Mx-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> .clangd: warning: ignored by one of the .gitignore files

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
