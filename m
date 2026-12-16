Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405098;
	b=X2uB2ZytVlo0toNZfroDypfRjKXlr584ehoAhgB+TqYRUHTi08RtWFIx1YiaazNgyXRv
	 IV35V05LA6q3rMKUFF0uFYgpktOha1V6E43QQcETLqxhCg0rVAfHswYn9jamzu5Z1zIEN
	 FD8XZtyuKQWAJPPdkZh7sZkrIBL6m6obMqGiJ+9lJElmXdYDvGv1RDwwsbOPbCXGKysfk
	 o1nV/mgLLKxQnf3XN//wu7Z17O0k9Atx1xTEEJ75p4jPijdQj9dhhyhO7L2k80Vjq8OqK
	 skXoNpLriXnCxCbr+wvRM54YOOfR3TuF/RNFKtokfSF6TtjlK34zhIexYjm2JPY21mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405098;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4D3Kn+qpibOHIYPClY5AnkGNYccODwDXAS5a63/sxHQ=;
	b=3il5vvo7LOFRRIQzcoZV89rBJdiAGdUsN0ezW2wopGkvYjGLNvxrrb66bhAe8jf+b5YX
	 rfnik9DmtEjVZ93EUh7zmt42WUuXicbVQdvpXVrt8MUal2yS5m9FtHNCDYhyEheVKgy0O
	 b0fWuxdyYKeKz32B+pGVebe+JsKnTdsjcUpIK82sw8FIDlLxeNZAl9XM+RlNmGxhQ0aLl
	 aMvBPHo+bekqrVNUiLJR3NXlCQNsSfQgzguz+Zz2hPODYQuPPp1OcZrYESAeRkk7C+afi
	 clK+pmSiUmSRyLWxh3xwcrbqARTO66zIH/0IMIOo2SHPCxzUSJrMgCZBhIEWgo5UEyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=geKyJM8r;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FF8606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 07:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50FF8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=geKyJM8r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797405098; x=1828941098;
  h=date:from:to:cc:subject:message-id;
  bh=4D3Kn+qpibOHIYPClY5AnkGNYccODwDXAS5a63/sxHQ=;
  b=geKyJM8rx156p3BNO+X2vAK1o+Nj7OAj1GBdjtuUPXwk3UM2JIsLuV2M
   iatfkhScCYRegOIkb2X+I/hWqk8/0sTEaVCV9XtU5EqXg2ZZpxMQb7vcB
   FGj679IJUDoyoM4GqgLuL+dAKfJ76RYBGdHKY+7dZMRLbXAppUR4y1nFm
   Y3H172lIl+3jj0nTUQnFQ/DaKmWYq0ZFx6knrIhmLD504+LsZDvvt2GFO
   w8ZSbX+3y6mOWVWmRqhJq+1j9eG2jp89PDwdGiaHaW2lKXILwE9SF7zdB
   QhuEa0yN/cu89p6b3MFYjoSwjlu5QKjah/VdCw89K9lhYg0LbJ1udja2z
   g==;
X-CSE-ConnectionGUID: uHC4FQkxT2OHw0bpPlwAxg==
X-CSE-MsgGUID: LOLnrDhvRheA6dRKqdGLqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6554007"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6554007"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 23:11:36 -0800
X-CSE-ConnectionGUID: o0iMWQfzQ3qp82HW5T1ztg==
X-CSE-MsgGUID: 9OjP3M/uTcKH/EF+Z5QFRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17495087"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 23:11:34 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdjAi-000000003bG-0oea;
	Wed, 16 Dec 2026 07:11:32 +0000
Date: Wed, 16 Dec 2026 08:10:49 +0100
From: kernel test robot <lkp@intel.com>
To: Jacky Huang <jackyhuang@nvidia.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Andrew Jeffery <andrew@codeconstruct.com.au>
Subject: [linux-next:master 14869/21353]
 arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-c2-bmc.dtb:
 /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible:
 ['aspeed,ast2600-lhc']
Message-ID: <20261216080623.o3uRnHNe-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
commit: 5c1bd2210d9b1f1f736fe7a5aa3d0dc408a78883 [14869/21353] ARM: dts: aspeed: Add NVIDIA MGX Vera C2 BMC
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261216/20261216080623.o3uRnHNe-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216080623.o3uRnHNe-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216080623.o3uRnHNe-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/aspeed/aspeed-g6.dtsi:640.36-644.7: Warning (unique_unit_address_if_enabled): /ahb/apb/lpc@1e789000/reset-controller@98: duplicate unit-address (also used in node /ahb/apb/lpc@1e789000/uart-routing@98)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-c2-bmc.dtb: /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2600-lhc']
>> arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-c2-bmc.dtb: /ahb/apb/bus@1e7a0000/syscon@0: failed to match any schema with compatible: ['aspeed,ast2600-i3c-global', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
