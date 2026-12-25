Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158620;
	b=3Ie9QmXKWeUN7KhNuw2tuNC3tWDqGKvHSsLH231iI+U/I49fBWoeAqHwfsUdIZAygDeq
	 ljUmpWTJVptcUgTfa0zplqtpOgsgua98QClUMkdg9or4yUEST7yVBasM22CxtG7FwEwo2
	 G4Q9L6qoh3kmUrXatw8Q1gNrTFFjHVp+mca33IORqPwzpZqNhEGJRQ8FC8yYxqoTxXTmC
	 hd2stHmd+lHjpr8sSB/+N4V7gbQBNpM/m2vP0kYvh9LSqw+6eg8G2Ndu4CB5jMPqLwuQc
	 iKkVm64M6GKyxOb3gkmOROP1h32ooHf/var5no+6Bl01i3GAZ/ydEOQv4ngkTru81zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158620;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=AHTzm8BqIsNljUs/rrxagCq06yUFzC9Vj/Ow9JukdLI=;
	b=x9fJOZT+SLW2balEpie+wHHUY2TWYIEGYlwwmIT6eX6Fd0diTtXNDnFRoWLoaFz+GQJ5
	 oQUUH8ci9iEmIQAszPHgWiHXEVagUDD03GjCxWzY8mReDfU4hCDEh5cOHE/0rcJK6ZV+l
	 xKnuA+PJ9Az5X+Gll1187KaAEWQvdT1N3tvAUmYyGG1SuBaJSsY3THQCCe0nEqArq3MQw
	 wbBY/fttPlrboM6v26+aGag58PkXffLXsgZOT5CvkI+BJuuk+C4behEL+1ZkbZV3Cgnt0
	 194+CVxSO1qzliN7O1L4XBUiHChWlzrgt9pNRpjogaBGT4pNC+YHN9lEY8tvId3h5bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eYL2ZY8e;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9595606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 00:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9595606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eYL2ZY8e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798158620; x=1829694620;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=AHTzm8BqIsNljUs/rrxagCq06yUFzC9Vj/Ow9JukdLI=;
  b=eYL2ZY8e9X0fUVNV0QaE8/kooHsqvixfxUFB9r2SkW8aVN+AfHx93QKo
   on31eNvIgfHBNXG/lclENeapGaRMqQH1AExgAqtdr29AdYZYJ5Jp7BeUM
   Vlh/L+f2SwrhYOmAOUq9PrE6PwJ5N1P+RTf+fRwCvVQxpSlH4AbTIqkYj
   gLNMTkcaN6aZHEKdEX1i52ohPuBLv2eEt2Yd+c6BOGUZvWS8dFRfc8oXf
   wjzMPsrcO604bELtuqAs/y+asf5xAsxiYIBoLi9d2i8a7LEoEeLhKEkQ4
   kPXZ4+qwPmf2UG2CO0JB+OrAUQhTPl8DXTeghEYhgshypTW5g5RnSXHhj
   A==;
X-CSE-ConnectionGUID: ex92vErISHeXZYXdpDrQ+A==
X-CSE-MsgGUID: foMDdtAyTJ+0FUkOjCNbxw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7170726"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7170726"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 16:30:20 -0800
X-CSE-ConnectionGUID: sAN56aq7RDKdDI0Pe/Tlqg==
X-CSE-MsgGUID: R9HenCGZREmnxDglCBRS+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19943312"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 24 Dec 2026 16:30:17 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgtCJ-0000000025H-0tt1;
	Fri, 25 Dec 2026 00:30:15 +0000
Date: Fri, 25 Dec 2026 01:30:06 +0100
From: kernel test robot <lkp@intel.com>
To: Vyacheslav Yurkov via B4 Relay <devnull+V.Yurkov.EXT.bruker.com@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vyacheslav Yurkov <uvv.mail@gmail.com>
Subject: Re: [PATCH v4 2/2] bus: Add Altera AXI Timeout Bridge driver
Message-ID: <20261225012709.NGT7veSL-lkp@intel.com>
References: <20261224-feature-timeout-ip-v4-2-aa195b1a6542@bruker.com>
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
In-Reply-To: <20261224-feature-timeout-ip-v4-2-aa195b1a6542@bruker.com>

Hi Vyacheslav,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 19ccdec18fd37b0d8444f1eccf231f2e344450a2]

url:    https://github.com/intel-lab-lkp/linux/commits/Vyacheslav-Yurkov-via-B4-Relay/dt-bindings-bus-Add-Altera-AXI-Timeout-Bridge/20261224-093501
base:   19ccdec18fd37b0d8444f1eccf231f2e344450a2
patch link:    https://lore.kernel.org/r/20261224-feature-timeout-ip-v4-2-aa195b1a6542%40bruker.com
patch subject: [PATCH v4 2/2] bus: Add Altera AXI Timeout Bridge driver
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.2, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261225/20261225012709.NGT7veSL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225012709.NGT7veSL-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Warning: Documentation/translations/zh_CN/filesystems/gfs2.rst references a file that doesn't exist: Documentation/filesystems/gfs2.rst
   Warning: Documentation/translations/zh_CN/how-to.rst references a file that doesn't exist: Documentation/xxx/xxx.rst
   Warning: Documentation/translations/zh_CN/how-to.rst references a file that doesn't exist: Documentation/translations/zh_CN/xxx.rst
   Warning: Documentation/translations/zh_CN/networking/xfrm_proc.rst references a file that doesn't exist: Documentation/networking/xfrm_proc.rst
   Warning: Documentation/translations/zh_CN/scsi/scsi_mid_low_api.rst references a file that doesn't exist: Documentation/Configure.help
>> Warning: MAINTAINERS references a file that doesn't exist: Documentation/devicetree/bindings/bus/altr,axi-timeout-bridge-1.0.yaml
   Warning: MAINTAINERS references a file that doesn't exist: Documentation/devicetree/bindings/display/bridge/megachips-stdpxxxx-ge-b850v3-fw.txt
   Warning: arch/arm/xen/enlighten.c references a file that doesn't exist: Documentation/devicetree/bindings/arm/xen.txt
   Warning: drivers/tty/serial/Kconfig references a file that doesn't exist: file:Documentation/arch/arm/sa1100/serial_uart.rst
   Warning: rust/kernel/sync/atomic/ordering.rs references a file that doesn't exist: srctree/tools/memory-model/Documentation/explanation.txt
   Warning: tools/docs/documentation-file-ref-check references a file that doesn't exist: Documentation/virtual/lguest/lguest.c

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
