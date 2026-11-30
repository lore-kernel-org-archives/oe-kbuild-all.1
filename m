Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075767;
	b=wzE/dTHHq8IaJfYPpCWrn8qRLj0vQQR0+Zhl+zZTcGk1/hFgxkIEF5Lqi5KK5yXj4SAL
	 CRiPPOBzAoHnZrIkLvvZ9wrmn0k5gNiU13KsqATFc9SNwHi0bLs40BYXIKw++Gg6qfwNC
	 uxxZcWjQduJtFI7PV1JjZO9o9MKQ6icFSrZhir99btvfL++Zt8EvJphO0XjngzXEBSe7T
	 zDP8d1o9zUT/I2EM0KYA7qZ6AVCuG6pR+x4QPlHnoZMCNnt2BgsBz9fFP3M8Fz9e1Mjqz
	 oqkcomSJ7dYGyJ4YOQ3gP/EBEZ3sDts0c3vyZuSZEc/EqiNKT1eArYc+KSAeceap1Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075767;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6T5L2LYXAh7ZX+jIYcvy2w80tm1VklZ2oMAlOzE5JKE=;
	b=tKmpwHOo75ENLjQAdjEAzPY7KUXwXV9Ff/Y9gm6twU6ByQVJEgiMhTeg9UlwJCVfAZ0Z
	 yEzLCQ9rGrzTbUu1Yd+ZW9cbnEuiBJfWaqn0TmuEhg1sA2OJv/fNPJ8oTetnlq8nfVQG/
	 xqRcbc9RUJC91IC4+C+VHCd7eO0e/Rrm2WuYd1o6bQ0fTOMwVnpaEpEdvvuUvhC2kxliN
	 qFYFceuFDixX/jsth7b1hipHKSxpdgoiKBFo4vcLQ1fVHhCh1SYHhQ2evl5hUymRhfNlw
	 ExrabEE9l6/4JPVYsQvCdpoRtxEVSKD9aKvhO8yUKzKGDF9kzao7pOeqnWnq1Ps8Pkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UgGZIy9P;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6E0606A31A
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 21:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UgGZIy9P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796075767; x=1827611767;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=6T5L2LYXAh7ZX+jIYcvy2w80tm1VklZ2oMAlOzE5JKE=;
  b=UgGZIy9P7i1obFQjyOUoU4LaVp0fXmaxL39NqOqfndDvpNH5I0vfV5Wo
   50jwEEtEWMILBTZ/F2fSoBypYfOnb9UfvgqLSPvtYQhrBoj5JM/wYNArV
   zP6Tra56u6TCYD4FjKPWjIM3P7oIMeTFikfdqpz5IwYtNoqJ3XEQFBk/R
   nO8pCfUZp0StYgPOauYkxAXditDmvfZ5JIK7/s2mNjkOCf3WuHEIpFYbG
   zxj9D/r1cv4mKu4ygT2y83eia8tCS7l1C1XW6FuWPGPz2mYTvuWKS/78G
   4E7FsGGt8BrBqHHSa9AzvePfUtbaI/oq/bc21vtkOe9vinuY9HLhm0MvG
   Q==;
X-CSE-ConnectionGUID: jHs6/ZlkSTaPElR2oiG4wQ==
X-CSE-MsgGUID: X4YsE+ylRO6XXnTxgvXuWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4992643"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4992643"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 13:56:07 -0800
X-CSE-ConnectionGUID: 8Jlv/kd0S4esclVcQLDTnw==
X-CSE-MsgGUID: VDyKwu9/S9eN+AxuHVbi2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13053429"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 30 Nov 2026 13:56:06 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY9Lv-00000001bc9-0bUt;
	Mon, 30 Nov 2026 21:56:03 +0000
Date: Tue, 1 Dec 2026 05:55:13 +0800
From: kernel test robot <lkp@intel.com>
To: Pengpeng Hou <hppiscas@163.com>, linusw@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, andrea.porta@suse.com,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: Re: [PATCH] pinctrl: rp1: select GPIO IRQ and MMIO regmap support
Message-ID: <20261201055259.DmcqG333-lkp@intel.com>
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
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201055259.DmcqG333-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201055259.DmcqG333-lkp@intel.com/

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
