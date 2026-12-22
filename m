Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951268;
	b=dVxa733Kd3DM6B2a7mCdJ5sOgrmXjPJSDqa9SuNa39qTIbiztEigrkbBOKKJyEBvNxbe
	 rysEfYTHG0+BpVhGDVySRpA/clzcvvJlhOZG+iSr1EkeMV/XPXGyxHCIIvU/Oz4paL2ez
	 4sdTSRrjrOv49sTeOXFIlcLaiJlsU35QuoVxccinUtcW5CixNTJmPALbdGW4CMjKCbJyc
	 M9QULbezSOBELbieXlv27y2hznlB+MF92wu5eCerwFlhsZRgy07LXp67gR46kyGmA/4pK
	 nadUn4BSUW6mirdBs20SMyGuBKDdfPjNhayAh6G8lfR77u0siaVfb1nNzqjWqNoXBCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951268;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=1CgBw5MSW5xLlyAu7Q5N39UvBZ0ort84jApd6IT2Yyk=;
	b=Rqc31a1iJAAUICrsom0CNJ5oWgrAxvFUO11MfE5smfUWRealhORLkyMMYWS96CUwooAs
	 dhFlt0nD6PwYEWiAKIL4CFjc2oToa6afVdqOwE7Zmn0doSy8s/2yKJlH6EPqT7OJfCLq3
	 vxXKlVCG6xUb0IB+y0wgIS2Gv6sQKxpfmuJXtHKFQUIGGyQebgpmLq6syv+ofvzS/PZ9g
	 o40teM4q1VfCFNn8gcCZL/W9Tfcp/73BKvEqyySJgGXgp5N44GVZmhm8YLzHe98cPsL3b
	 SKMCA0Ks3JQDASSk0N7nlsJ85dmtDuerDcLdXoHeemkIvoC2iw0obqCK2JTlYf17IDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OeAksYCt;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DC7606A334
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 14:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98DC7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OeAksYCt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797951267; x=1829487267;
  h=date:from:to:cc:subject:message-id;
  bh=DEsQOXMtRfh0TeCgH/eho0O+eb+245c9xER6BN+Kfaw=;
  b=OeAksYCtUYUC7GHTdiXCAft9KEUA3vIOneYROOaC12fbupG8NCRb1w1o
   dtyzuTeSs/ZZmOODNOK9RxxfNi9N0Ko/Xi/ebCu72LobZy2P0gtp9gmT+
   QedGaMPlR8ltjuup0seP3K+vvKGAQROmFPse1FOpFXIGiO8mw38ZUcCC2
   pI1abLF6Kfm4j65sFpyIAEyr/knQ+kmW7dAFb5jZdRmS/6Y3sVYrkq+4q
   clh1fc386kaAkN0mnZU27DxI22SYRDVzNEQNcp8HN3G3jfZUO4jh1ydIA
   yjcsReZfWSvYJ9xrnNjML9Sdm/PYpschox/PrP6wq2+IBh7GPTphsx389
   A==;
X-CSE-ConnectionGUID: Z5Yrg9MASi+QjW0XW8YGLA==
X-CSE-MsgGUID: uh6dwHuDRBGjhqm+ILDOXg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="1019888"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="1019888"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 06:54:26 -0800
X-CSE-ConnectionGUID: qKrzNWwkQjGEy7+/6kTcsQ==
X-CSE-MsgGUID: B8QSPLblRa+DbF5h/DEKwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19233371"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 22 Dec 2026 06:54:24 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xg1Fu-000000000u5-0OY8;
	Tue, 22 Dec 2026 14:54:22 +0000
Date: Tue, 22 Dec 2026 15:53:44 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 1/1] kismet: WARNING: unmet
 direct dependencies detected for HVC_DRIVER when selected by
 GKI_HIDDEN_VIRTUAL_CONFIGS
Message-ID: <20261222154646.Vnh6oQnu-lkp@intel.com>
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
head:   83e61af78a91f6739c14cd2eb99dffe1daeead00
commit: 180e8150bde1627efa62910f16ff32d2e4fa85db [1/1] ANDROID: GKI: build in HVC_DRIVER
config: arm64-kismet-CONFIG_HVC_DRIVER-CONFIG_GKI_HIDDEN_VIRTUAL_CONFIGS-0-0 (https://download.01.org/0day-ci/archive/20261222/20261222154646.Vnh6oQnu-lkp@intel.com/config)
reproduce: (https://download.01.org/0day-ci/archive/20261222/20261222154646.Vnh6oQnu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222154646.Vnh6oQnu-lkp@intel.com/

kismet warnings: (new ones prefixed by >>)
>> kismet: WARNING: unmet direct dependencies detected for HVC_DRIVER when selected by GKI_HIDDEN_VIRTUAL_CONFIGS
   WARNING: unmet direct dependencies detected for HVC_DRIVER
     Depends on [n]: TTY [=n]
     Selected by [y]:
     - GKI_HIDDEN_VIRTUAL_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for QCOM_RPMHPD
     Depends on [n]: QCOM_RPMH [=n] && QCOM_COMMAND_DB [=n]
     Selected by [y]:
     - GKI_QCOM_CLKS_CONFIGS [=y] && ARCH_QCOM [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
