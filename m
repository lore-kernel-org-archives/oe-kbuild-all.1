Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232026;
	b=EzGywN/VFJH7jDhCg2xCIdRG+/UWiXkRQM6LgYHTjSfhf5GiAQYssStZb9RcNrVPZh9h
	 4ipZq9i77nkE9xi28/nOFL/J1mNySb0zKverg1NJwSs9KJA2SC56/8+YFjzsGaL/c/6U/
	 RtQgp8QmfSBJZa48wNBCFDWUfEchK/w3NlB17nJzNDW+Q9xzsM8pX3IXiX4yN+kQLvNue
	 cueuHM1tYka6Ysl1MhwiQ1k0pKFpsYEtVLFQ9prXC0HmH93itiERw72CKcCCHmftZ0Bf4
	 v1r7WY2K4QWsgv3Fi4atNkWvLqUpyd/xc2TtaicJjtwXL6YJr92ZTGIxrWeJD2Qiwuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232026;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rcXkcQEivX9zKxjbkCK+LjPPLtFbj12iJgZ5Go8gbCM=;
	b=3SmX0BnxBTcQJi9xHF5pY+rbhjZszW6940+Z03JSdlotdZNJ3atX37yKYPxDGPjNaUOj
	 Xdl59E/PLHewtz06XBHuAiwqbFQdLsIzTDhJP6CWro4NmfW3mbB3mvEu+w9ChU2V95E2K
	 WU/gQwFKPdfXXsTCxU+Wak9xAu3P7sU3KEHq7WwsFkdTRfPTigPxOsnKunEjwDKsC5B4p
	 OphJxSwxgLe/tpN8P2CgjxJSdWyR7NmQk2zKoIMB/PwH2rLEwrrGGqmuyxxx4KxkEqOHp
	 2KRRvT+0lwAi1xIOdkY63Svm4kU0q+QrJ3mQMmu8C5ScO/N8TeZJLjFtqlKytTHwL6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R+rJgEIw;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E83606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 07:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3E83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R+rJgEIw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797232025; x=1828768025;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=rcXkcQEivX9zKxjbkCK+LjPPLtFbj12iJgZ5Go8gbCM=;
  b=R+rJgEIwH9VT/vdzgKM+y7VnMpUOIt4tBdKreY0mbTIe+OoA7fZko11p
   CzRSx3pQuMLXxLnIuGPKWsogvLMdK0Hk5ujN5ApXJeHqzJMlM+eTlOS4h
   wQp814GH84vsB9DiAhT4Vl2aZbsn6DwcCs8gCIZy3GnRHRgyHWKhgxojs
   KU1SWsp99ab2/qLoGbu/vPpDKUgkBT3CCY+ZC4Y7hGcp0iR68MQj2w5gm
   VTHWEvAD1WyzJYkIBw4SuKTit2p2xdF6zEmOt62OwlkKyENAnp9M9szTg
   WihCfYIOrUxRBV7++n27+fme0iGAqXcEVsJT8Aj38YgEJVfDLKlwqWBO4
   A==;
X-CSE-ConnectionGUID: cyzwDiSdR1GiSbRqwZCEow==
X-CSE-MsgGUID: kMZund7pSiOjsUqKXrQfTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6256832"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6256832"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:07:04 -0800
X-CSE-ConnectionGUID: hNsZRBr9S36pqp5Tseoa1g==
X-CSE-MsgGUID: qgjGSJ7oTmOFfbbu55I1Aw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18530149"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 13 Dec 2026 23:07:02 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd09D-00000000GCV-1SkX;
	Mon, 14 Dec 2026 07:06:59 +0000
Date: Mon, 14 Dec 2026 15:06:35 +0800
From: kernel test robot <lkp@intel.com>
To: Kamal Dasu <kamal.dasu@broadcom.com>, linux-mmc@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Kamal Dasu <kamal.dasu@broadcom.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 4/4] mmc: core: Add MMC pstore backend driver
Message-ID: <20261214145602.QBgNgbvw-lkp@intel.com>
References: <fd67a93e58b61e8e3129d5e7d743e7b471918290.1796941054.git.kamal.dasu@broadcom.com>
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
Content-Disposition: inline
In-Reply-To: <fd67a93e58b61e8e3129d5e7d743e7b471918290.1796941054.git.kamal.dasu@broadcom.com>

Hi Kamal,

kernel test robot noticed the following build errors:

[auto build test ERROR on linus/master]
[also build test ERROR on v7.4-rc7 next-20261211]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Kamal-Dasu/mmc-core-Add-panic-context-host-operations-for-pstore-backends/20261210-180454
base:   linus/master
patch link:    https://lore.kernel.org/r/fd67a93e58b61e8e3129d5e7d743e7b471918290.1796941054.git.kamal.dasu%40broadcom.com
patch subject: [PATCH v6 4/4] mmc: core: Add MMC pstore backend driver
config: sh-allyesconfig (https://download.01.org/0day-ci/archive/20261214/20261214145602.QBgNgbvw-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214145602.QBgNgbvw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214145602.QBgNgbvw-lkp@intel.com/

All errors (new ones prefixed by >>):

   sh4-linux-ld: drivers/media/i2c/tc358746.o: in function `tc358746_probe':
   tc358746.c:(.text+0x1d2c): undefined reference to `devm_clk_hw_register'
   sh4-linux-ld: tc358746.c:(.text+0x1d38): undefined reference to `devm_of_clk_add_hw_provider'
   sh4-linux-ld: tc358746.c:(.text+0x1d3c): undefined reference to `of_clk_hw_simple_get'
   sh4-linux-ld: drivers/mmc/core/mmcpstore.o: in function `mmcpstore_rw.constprop.0':
>> mmcpstore.c:(.text+0xa94): undefined reference to `__moddi3'
   sh4-linux-ld: drivers/mmc/core/mmcpstore.o: in function `mmcpstore_register.isra.0':
>> mmcpstore.c:(.text+0x1038): undefined reference to `__umoddi3'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
