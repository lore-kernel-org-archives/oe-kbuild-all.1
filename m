Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115163;
	b=YZvLGLilJXvnDS8kN2N7jY7n0rhhvLK5NglQxesODx/WL42NexDyoZZPypahK9rPm815
	 k5ikbJgLK5noqK4QA4xcgW+Ywp1sNtLCZaEA3MG1vNBcOiB4VNt2LHBCr06BCJgQmHlmh
	 6wIQ0CAicSX6mmOYixZ33lHBm+019LhamtEcMKDxi4MHmwJsLdOJMTdUy+qy3ZjQ8jCWd
	 YLKDszC5+DEnsSfGqEeoFD51k7Qwyo3KRLnfRwy3zMYZxBRLZ9XJe0OVCRDgb9tpClQoI
	 XxPTyQ0r0LKzo2SXHPhQRHW1+c6FwxyCg63diGfFDjDyXOoxlUBWXO8sFVP9WbZ/sTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115163;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=tZKQc4KmnH/Br+ILFE7FyVBdNGUG/IqFnhwv9ZrqxJM=;
	b=qrPEqvDSjyuejVRH/jX/b2sgUwSST2Rx1OSyUXrmaj6TlrAuRX6JGhLDQlhNS9Nc9PlX
	 HBIJWsQVtXRXOq+9mbknCwXFwsv9Y1qF7pWv9eHYIUM8EAAarap+ftv2vBkf2Jej6M+ig
	 VIwSLt5+cNRLRJbCeyUWRv/+ijYKp6RS/Ou5tEpSlOcXXQT00St1Ne2D28rDhI9BGAOG9
	 00d+tZn2zxw668Ry4Nx6bMj1NfR1l269HK+PRodnWIclTrx7lZIqruzrlFctM/af7BC+4
	 iovBa1Ww/4AnONosNjrze/mVLtjJJ6HFw1ZBVlhucBocHO8MyqV/y5Zp7rrfdvijbLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Exd0cxaP;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DA5606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 12:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63DA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Exd0cxaP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798115164; x=1829651164;
  h=date:from:to:cc:subject:message-id;
  bh=tZKQc4KmnH/Br+ILFE7FyVBdNGUG/IqFnhwv9ZrqxJM=;
  b=Exd0cxaPY9+IL0HaMYuNOzvlWwrlFUkz85cOVectw2G4HMUaG0yGkq7C
   L0zV5Fo6bCri+V+A2fn+4KPh2qHcXtKDYguBwLxXbQaUltcqYDCNbBzHz
   P96YYl5yMk4gfZ+B2oE1wjQ9tPvv8kxomBZv6fIbTMzscDQyQOVrojLV8
   kA3g43oX9eDG5gXP89tQmn42PEsQuCj0rDIR7zHhItzboYmcxCO5Tvmya
   TAMdnfUtv5Oe/EuB/38HMQfedHIz+VJBZaTKMNn+jfoaLqX9QHHF3OAim
   0eofX/Vw2VavjwX9Ng8rHwlcjOZP8og8jsEK3E7eOHM4C5WjuvTfujA2S
   w==;
X-CSE-ConnectionGUID: FEcmp+++RKOWFIX9V/Lglg==
X-CSE-MsgGUID: Dqq84LtmRHyQcR3ZwgrGcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7140483"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7140483"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 04:26:03 -0800
X-CSE-ConnectionGUID: eikiYkVsRV6u20UbCXghqg==
X-CSE-MsgGUID: SAJRWrSUS4WXmj7J0vFlXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19608769"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 24 Dec 2026 04:26:01 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xghtP-000000001pf-13R7;
	Thu, 24 Dec 2026 12:25:59 +0000
Date: Thu, 24 Dec 2026 13:25:04 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 1/1]
 arch/arm64/boot/dts/freescale/imx8mp-kontron-bl-osm-s.dtb: rtc@52
 (microcrystal,rv3028): Unevaluated properties are not allowed ('vdd-supply'
 was unexpected)
Message-ID: <20261224132018.OCTWEsAF-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   ed4eb7cd878201429937953707f7c1aa637a8fbc
commit: 7fedcbedec65ee5d9157403c0fceeba508c49f77 [1/1] arm64: dts: imx8mp-kontron: Fix boot order for PMIC and RTC
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261224/20261224132018.OCTWEsAF-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224132018.OCTWEsAF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224132018.OCTWEsAF-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/freescale/imx8mp-kontron-bl-osm-s.dtb: rtc@52 (microcrystal,rv3028): Unevaluated properties are not allowed ('vdd-supply' was unexpected)
   	from schema $id: http://devicetree.org/schemas/rtc/microcrystal,rv3028.yaml
--
>> arch/arm64/boot/dts/freescale/imx8mp-kontron-smarc-eval-carrier.dtb: rtc@52 (microcrystal,rv3028): Unevaluated properties are not allowed ('vdd-supply' was unexpected)
   	from schema $id: http://devicetree.org/schemas/rtc/microcrystal,rv3028.yaml
--
>> arch/arm64/boot/dts/freescale/imx8mp-kontron-dl.dtb: rtc@52 (microcrystal,rv3028): Unevaluated properties are not allowed ('vdd-supply' was unexpected)
   	from schema $id: http://devicetree.org/schemas/rtc/microcrystal,rv3028.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
