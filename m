Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075707;
	b=2kIHWvbwP9EJdk0tXJO20TfUrLxusuhBNaCor6sPeNewo6Kd6Xab2zXCZUECYgY2epKb
	 +t6r6MtX7fjYapHfJDh/uLRauEEWvqQ8rjvN8bo1sHikPr5GscM9T64jWonS6+z7lkIJD
	 lSCueoZtxT7D5Oe9a6WcxGXzSqgaSeMaOC1lSfWG4HDflX030S/rY6idGIXf5OpJ1sfWo
	 XS7I+clt/ZoUoaufgiETqvSF8u6MB1IA3xB+86+z6v0I3WCramKodUc08QIvYjJdTTbqd
	 DVmXynQzQkgrR0hfwb8cOIeHg3tYqjswrQ+ulcvy9TMAZ9dc4Ig1p5cb8sdQxlhWTEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075707;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=svbHurS4obsD26p7LW8Dk1l6iidCE6vzWNXm62v/qIU=;
	b=OktEuVHahV5+81m44jDACmC0IovlV0pRBoYC8//vS5162pt29FUtrBHRYA53wDU3n9R9
	 XUEI+8321W/g+sVYL8LA6AS9BuDqHQv/01CekhndIGpW7ZdvkHREyrwUeSVr2aTprerpa
	 kUzZJEhUdbFJj3p+fmIK6+JIWrBrePOJDOVMdgHsoQkysd3ilKRks/lCX8VoeRXSIosMA
	 vCKepgFdw4ZxWDtTGQ+YCDUOiN/TkiQVnKSAB7ZasmqDkQuw2+DS0teiNjv7w/xYO3MhZ
	 CLQQu+cfnIZy8jdsWQ0FOO/SLGrx0yVpUG0belSAVGN+OdSqNBoD4hzkwzoP3MSNyfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cUHFFpbT;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EEB9606A32E
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 21:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EEB9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cUHFFpbT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796075708; x=1827611708;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=svbHurS4obsD26p7LW8Dk1l6iidCE6vzWNXm62v/qIU=;
  b=cUHFFpbTWlNZFfMOCNkYnUNWxbk0OYiW3pNctLYdvIJmJRG6tAWp+14x
   2v8+/JtdZzgL52MeoP2YfAJcOmpTrvNB8Ws8a8jMWTQ1vpH1Pg9g5ov9Q
   2N2Ptt+JaGOsMmW1Agib0uVLzcTbBO7E+jx8fgqX7UC0MN8UzZWTtapfi
   PsYzysBLNLDbOMeKsCuSA5gYA8BELwrOz3oiz2sPVi+6TDPHqwQV5WmYB
   k90+AB8ThyAb1meoVn1bwuVQ6ByzPDS1r3ONqAyQ+2MVoDB8uNgas+zNG
   tsBtGVu/oVQfTpfup6MpuA4X0dTC2CLJ0tPNpKsLlyT6SU8P/gszjQkA9
   A==;
X-CSE-ConnectionGUID: eOB5ujj9Tpu6deCZ5it2og==
X-CSE-MsgGUID: vwYwoF+uRvqxCtpF03PGLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4833871"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4833871"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 13:55:07 -0800
X-CSE-ConnectionGUID: REtcRksXRwCTqE2ZDlbEkg==
X-CSE-MsgGUID: UkCpGL1SRb+cQBgVl1g1IQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13416896"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa009.jf.intel.com with ESMTP; 30 Nov 2026 13:55:05 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY9Kx-00000001bc5-0WF9;
	Mon, 30 Nov 2026 21:55:03 +0000
Date: Tue, 1 Dec 2026 05:54:26 +0800
From: kernel test robot <lkp@intel.com>
To: Pengpeng Hou <hppiscas@163.com>, linusw@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, andrea.porta@suse.com,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: Re: [PATCH] pinctrl: rp1: select GPIO IRQ and MMIO regmap support
Message-ID: <20261201052231.klYZZ3QS-lkp@intel.com>
References: <20261130125741.77341-1-hppiscas@163.com>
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
In-Reply-To: <20261130125741.77341-1-hppiscas@163.com>

Hi Pengpeng,

kernel test robot noticed the following build errors:

[auto build test ERROR on fe6ff8d5d675c01793b9f051d16055dd4aa75244]

url:    https://github.com/intel-lab-lkp/linux/commits/Pengpeng-Hou/pinctrl-rp1-select-GPIO-IRQ-and-MMIO-regmap-support/20261130-205741
base:   fe6ff8d5d675c01793b9f051d16055dd4aa75244
patch link:    https://lore.kernel.org/r/20261130125741.77341-1-hppiscas%40163.com
patch subject: [PATCH] pinctrl: rp1: select GPIO IRQ and MMIO regmap support
config: x86_64-rhel-9.4 (attached as .config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201052231.klYZZ3QS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201052231.klYZZ3QS-lkp@intel.com/

All errors (new ones prefixed by >>):

>> error: recursive dependency detected!
   symbol GPIOLIB is selected by PINCTRL_RP1
   symbol PINCTRL_RP1 depends on MISC_RP1
   symbol MISC_RP1 depends on OF_IRQ
   symbol OF_IRQ depends on IRQ_DOMAIN
   symbol IRQ_DOMAIN is selected by GENERIC_IRQ_CHIP
   symbol GENERIC_IRQ_CHIP is selected by GPIO_MVEBU
   symbol GPIO_MVEBU depends on GPIOLIB
   For a resolution refer to Documentation/kbuild/kconfig-language.rst
   subsection "Kconfig recursive dependency limitations"

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
