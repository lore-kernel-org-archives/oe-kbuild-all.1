Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795953139;
	b=0wMNvjiX3r40/BQcD7QSBt1ABtJxC94+5a9IT3UrZXsQN6+5ZCVM5OSjX+YU8SgMfvAQ
	 PV72v3WdwqBAe0VIzdpLfF9ttaYhrW5dZW+Ihhy7DdZkVUXrHwMdpnG8H7qgioajhYcmU
	 g5qeryLK325T2JL5LlHccDSoejYiZBBI3Fg3MJhWGUm7chLuh4bslff0OAuuv/XiF2LDh
	 4iiehCu967p7ud13YQqPlcXGXL1RFnNie8ZCvUn78pJDh7kLmLUL2yrr3ynlDcDxHG+8r
	 4Ct6+0oDjEB4VnMLYYesK/oUUlZVjRT1L1DKdrFlYfGazq4ufEy1lhkAJVpaQFUMdWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953139;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=x4g1n+YQ3vySWMkKMppUCDngjfVWaIu2QkeCWM6E3Ys=;
	b=ltY9UUQbFLYiiIxucBkXifmjbxTw93P0+b5tFwl9QwxpjgFnHfDj4EYIXsOum28ZQsSQ
	 SDXf1Gq0KmfDG/yxqIyEeyjlOZCBiuGXwcPV+KFJAD/fb4qhQtvkisaFjWRAxdQsf+YhC
	 Gb2WSR6ZIPDHsroQtFcDyy0yy7MGOR677K4CN/Y0qK3UdnXfwQos23bYGmL/gPE+XNG79
	 hCPSSLzK2H7S8fmnhyuu3Umrx4hsVKGFSg8gG56I+Mt0EhblxE7nu25L624sLQSxxUDYW
	 GsWs5QbwhRtXuM9BGcWLIH+XRyy9L5+/z9b3IqJJRAUL+KpP0u9mtscB/rono4whmyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Fjed8/xN";
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF1A606A6A2
	for <oe-kbuild-all@lists.linux.dev>; Sun, 29 Nov 2026 11:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF1A606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fjed8/xN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795953138; x=1827489138;
  h=date:from:to:cc:subject:message-id;
  bh=KKhXn/e98v8zYmTR82OpcHuxTWVaeBMvUS55AuLEeQ8=;
  b=Fjed8/xN7AXuZMqgjscNMGHt9J/vO4Kx9luVk/K98UaoZt7HUQ5Ob7nL
   QLZ48PRc5p8EaFTJNJJlzgjWZ2S24jkW2r0OuOgqEzOwa0YzdHpIZsWcH
   LgjMuavEOgzS3zrhkIiXf7IU2USuUjnx9EtYiAEt2JC/tGfdpl+V6qDLY
   fk2knr5zEc8GzNT7abozNiSjxLfZUbsYGo5NeujmvoJAe6P7EeQixF+CB
   a4sNQvxCz55NxQMIFF/vkTp6ICKqOMtLHc8PrCKS4kf12Cq1St2f1ioDu
   bR1rLVh3d4ymGKP06xOO4OVdjiqegU5Ljk+PwhCKeAkDhJ1Fld6gZ6wPy
   A==;
X-CSE-ConnectionGUID: YZ/gUMz9TA6kw2wxYuFrzw==
X-CSE-MsgGUID: U12OrqoCQt6/i0HcAaXO2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4698559"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4698559"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 03:52:18 -0800
X-CSE-ConnectionGUID: IrSqZ00TQfy99TtEroYRTA==
X-CSE-MsgGUID: Rm9u969RR56NOCRiSlsNYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="13023895"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 29 Nov 2026 03:52:16 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXdS1-0000000013C-393P;
	Sun, 29 Nov 2026 11:52:13 +0000
Date: Sun, 29 Nov 2026 12:51:15 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:xrp-ext 117/185] ERROR: modpost:
 drivers/nvme/host/nvme.ko: symbol 'bpf_stats_enabled_key' undefined!
Message-ID: <20261129124538.qCVkiHHK-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/kkdwivedi/linux xrp-ext
head:   8f4a18d558eae3d5fb4828eb8f85d1e7b4fa53e2
commit: f6f83905a287ba9fc1dbfb1ff529a6b6ea15afd2 [117/185] nvme-pci: Resubmit an XRP read from its completion
config: openrisc-randconfig-2000-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129124538.qCVkiHHK-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129124538.qCVkiHHK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129124538.qCVkiHHK-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/nvme/host/nvme.ko: symbol 'bpf_stats_enabled_key' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
