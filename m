Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085532;
	b=XyzD+mxBNR/r9Uvfbbj3G8nhJIEGdBzvsG2Cz/g1SyTsEuBBSkH19/3w3eJ7qp5MYk8E
	 kCXMsqvTaSYV8yhK4PY/tZGelsX6oW/Z2nSfjZuqOFNuMLt3TNUrJJe7RRCna3COjW4BF
	 cxjeoVVmK+STU5EKDuV9wtZFcpFcvmGltPWDBZHHvbIsaX/3xeMpAiS01weHJ7o0xPQ16
	 LGgsGuEjeJ3F7t3nZzeLV7bNDAv2C3e034fZcQW2KAeUCQNdpls1lcbVcbBntU3XSa9+x
	 6Y21U6K8g/SrEkhvRKRAPG2n2xqAXv0laUv370+CiX2dZHfe+wQg5M7AEL4jx1QGw7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085532;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zAGA6mzQGqlmkLU5dEQhVMEPOzE3FVV/ww1Nx9GLDjU=;
	b=CYl9n9Cm8JypP2nJ/5T3j+FArkPhTGCTPs2jCtw/IltOlU3dPjQbFFaRC7CJ9y40TeG5
	 wix1PC9tqWsjjruZgRcYvl2l2aUHIfrfHvRA8qSQjTNeGmB+4cRUKKyr8/gP2YUW59iAX
	 Z3jQlD4xk8/PxLha6o3HJNsaUljsral3LqewHV0TXCvzYI4UJX3bXXtPkS0QVCSsVXYtR
	 UGtBf9xG3b4VEylvhB9gpBIU2PM8oBsPkSJt7yADQW3nwfTvQ8htwzZEcHL+/xvSnNhnQ
	 DqOmLZD1JuxYIUWJBjiSFiD7uJDlp56zTrFlfHWV9QaBfJwX2JG/tVhDp4rVRjARQ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AhtJqvVq;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23322606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 04:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23322606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AhtJqvVq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798085532; x=1829621532;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=zAGA6mzQGqlmkLU5dEQhVMEPOzE3FVV/ww1Nx9GLDjU=;
  b=AhtJqvVqerSKwZZ0XTNWz1MUKT4f3ouS2XYctI5I7H+VTuOEdf/mwVm2
   UJWRfa05/Z/esjKRNMi2NAgmdG55uWwO2u3ZkaQuHIMJENbqm+Xf31/BX
   HlwHTA3OgYwxaxhnwgO4ei96TwziR/GHESh3ah1OUpMOm1EEevbQ6n03k
   /J2RzZJAJQmQhB5sCpJmxW9vf9/vuACtEeDlg433NgY+OCH5kQJlR74TC
   shy2u2W8PfYkG7rOiN1cOO2HrT+HAvJz5lcBjMm36FyugwXhmdoqJ0w33
   cmVoPM9rlClxbyMiYikFKuIK4jEb8MBxLrUhE+vsrnT8HDSZ7ejWe8Weo
   Q==;
X-CSE-ConnectionGUID: WpDdaRHpThCvXCO+5FrGfg==
X-CSE-MsgGUID: Al2j47uiS/KIUmLni8F4iA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7172403"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7172403"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 20:11:56 -0800
X-CSE-ConnectionGUID: +OCFkRZYTU2Mji2ebkfR5g==
X-CSE-MsgGUID: Tnv5Cf92RLaF6bavuQFJQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19595901"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 23 Dec 2026 20:11:53 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgaBC-000000001gB-0sfx;
	Thu, 24 Dec 2026 04:11:50 +0000
Date: Thu, 24 Dec 2026 05:11:15 +0100
From: kernel test robot <lkp@intel.com>
To: "William A. Kennington III" <william@wkennington.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Jonathan =?iso-8859-1?Q?Neusch=E4fer?= <j.neuschaefer@gmx.net>
Cc: oe-kbuild-all@lists.linux.dev,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Stanley Chu <yschu@nuvoton.com>, Jim Liu <JJLIU0@nuvoton.com>,
	devicetree@vger.kernel.org, openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: soc: nuvoton: npcm-gcr: Add
 nuvoton,disable-gfx
Message-ID: <20261224050052.EFsg17Qr-lkp@intel.com>
References: <20261222101842.848164-1-william@wkennington.com>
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
In-Reply-To: <20261222101842.848164-1-william@wkennington.com>

Hi William,

kernel test robot noticed the following build errors:

[auto build test ERROR on robh/for-next]
[also build test ERROR on krzk-dt/for-next linus/master v7.4 next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/William-A-Kennington-III/dt-bindings-soc-nuvoton-npcm-gcr-Add-nuvoton-disable-gfx/20261222-101842
base:   https://git.kernel.org/pub/scm/linux/kernel/git/robh/linux.git for-next
patch link:    https://lore.kernel.org/r/20261222101842.848164-1-william%40wkennington.com
patch subject: [PATCH] dt-bindings: soc: nuvoton: npcm-gcr: Add nuvoton,disable-gfx
config: powerpc-allnoconfig (https://download.01.org/0day-ci/archive/20261224/20261224050052.EFsg17Qr-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224050052.EFsg17Qr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224050052.EFsg17Qr-lkp@intel.com/

All errors (new ones prefixed by >>):

   Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.example.dts:46.41-50.11: ERROR (duplicate_label): /example-1/system-controller@f0800000: Duplicate label 'gcr' on /example-1/system-controller@f0800000 and /example-0/syscon@800000
>> ERROR: Input tree has errors, aborting (use -f to force output)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
