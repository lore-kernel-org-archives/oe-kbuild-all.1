Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237184;
	b=f6M/irm/PL0Roj0uy/MNa+084wEgPONI+QyInJKQ2THA57YTQgg2Pi5LZnjS03h/1Dd0
	 8fkFwKX8OLkbA2ciIIH4aLU8EEGRqzd7zR8mgKdbo3/u6f0y5nX22JbqOJqfJWFnAw35P
	 ANOterzcaYubfy5FNi+Q5FwFCrTe/9eeFDpIKB6pCNjlpD77dO89LnG2q8ny/NaU74ZuE
	 yP+H+6s4vgMyyE2o6Zr7nNVWMen0gDKdhVwfKOX4U7fdeS9opcEq4t1Pqyewys9J7q8D5
	 SfizifkzxPdPx5GsMQTZi8AIVwJwozkrJS1cMCtVAmO9CMayfRHxhSJaFbuc2DbepxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237184;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=N1kvxITVYEQu5jpIUkFduLmeg5j7vC9g8RLr68CWKCE=;
	b=wZYK8NQGeTeb7AN1mNalUdFMdP8dq6GRB/15po/00my88TF+LkNDnHt0yc8tZwr7Lg18
	 gOchtVqCbbbVHSTZWPIqte4cGEu50WX5hjgMFcC5vzs7XounbwwkuiGnNRTUWdNYNa63l
	 1wzoH1wuwQkIBogSUN+J7NZS6bFb43WGJdhPkHGcLFfj5WyuxFV5JOkjDuj1AIZbGtVVP
	 ICAQCKaNPb8ym1SzUbulaXuI6NGU0yuuflw8DZ2Pi2dk6/h15veH4cjytJBV/pazEtRwo
	 lMb2nQ4SucbkIjStkofgZRJdPPCWfjGGp6cAr+f5gz7zjcWa8wTkMC9GxmJlE6KFUXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GXBQkvhH;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F23F606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 08:33:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F23F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GXBQkvhH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797237183; x=1828773183;
  h=date:from:to:cc:subject:message-id;
  bh=zVtk0r0VPwh9JEhBFmXpH+V3PwjZLVLljkgD6ztDYiw=;
  b=GXBQkvhH7N6U/wkTHvbzK3iH40NUqUN+60NrzIatkUu1JWzb9XagHZXH
   lhyC+poCFzpSK48qf6En6QtKj0y9p77RbuweX3R4/9GjT6lJh9X6DRfFz
   +uLxKEX2qM2el8oSOmZ5FdSgEogmxHBhP6Qn3Jv81RBILwIYTzLIbJCIh
   dxyMMed/E9obcAKws/64DJMuZHoy1m8oLv/7iHN00K6y9vI0M/45xc1SK
   fcNArv9UC/NBq3dqcRrpd647+S4vOq9vSf7BbibOfsoBTlEbACOjyz33I
   ksLljD70+XmeSsyBZcPAfxdnOuGbmnaIcbtA9aOgeSuwHcIZiqfiykcIn
   A==;
X-CSE-ConnectionGUID: rkga77jyQCSh+CbzN0arEA==
X-CSE-MsgGUID: 6RYszFWoSx2rWscrQu/4BA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="1003894"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="1003894"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 00:33:03 -0800
X-CSE-ConnectionGUID: R+ebIMFvS+2yEz18/N2lTg==
X-CSE-MsgGUID: 0YxmyfUmSY6SRsgakXMJuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17168279"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 14 Dec 2026 00:33:01 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd1UR-000000002p3-0Tnh;
	Mon, 14 Dec 2026 08:32:59 +0000
Date: Mon, 14 Dec 2026 09:32:00 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:mirror-chromeos-5.10-arcvm 25/25]
 Documentation/devicetree/bindings/arm/ete.yaml:44:60: mapping values are not
 allowed here
Message-ID: <20261214092642.MqRTqKLd-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common mirror-chromeos-5.10-arcvm
head:   3feddb3494a9fdc8d327d6ffd8eb7ea069c42ab4
commit: 4198bdb2cff86af72de536067e11d8783928c881 [25/25] ANDROID: coresight: Update ETE DT yaml file
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261214/20261214092642.MqRTqKLd-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214092642.MqRTqKLd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214092642.MqRTqKLd-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> Documentation/devicetree/bindings/arm/ete.yaml:44:60: mapping values are not allowed here

vim +44 Documentation/devicetree/bindings/arm/ete.yaml

     9	
    10	maintainers:
    11	  - Suzuki K Poulose <suzuki.poulose@arm.com>
    12	  - Mathieu Poirier <mathieu.poirier@linaro.org>
    13	
    14	description: |
    15	  Arm Embedded Trace Extension(ETE) is a per CPU trace component that
    16	  allows tracing the CPU execution. It overlaps with the CoreSight ETMv4
    17	  architecture and has extended support for future architecture changes.
    18	  The trace generated by the ETE could be stored via legacy CoreSight
    19	  components (e.g, TMC-ETR) or other means (e.g, using a per CPU buffer
    20	  Arm Trace Buffer Extension (TRBE)). Since the ETE can be connected to
    21	  legacy CoreSight components, a node must be listed per instance, along
    22	  with any optional connection graph as per the coresight bindings.
    23	  See bindings/arm/coresight.txt.
    24	
    25	properties:
    26	  $nodename:
    27	    pattern: "^ete([0-9a-f]+)$"
    28	  compatible:
    29	    items:
    30	      - const: arm,embedded-trace-extension
    31	
    32	  cpu:
    33	    description: |
    34	      Handle to the cpu this ETE is bound to.
    35	    $ref: /schemas/types.yaml#/definitions/phandle
    36	
    37	  out-ports:
    38	    description: |
    39	      Output connections from the ETE to legacy CoreSight trace bus.
    40	    $ref: /schemas/graph.yaml#/properties/ports
    41	    properties:
    42	      port:
    43	        description: Output connection from the ETE to legacy CoreSight Trace bus.
  > 44	        $ref: /schemas/graph.yaml#/properties/port required:
    45	
    46	required:
    47	  - compatible
    48	  - cpu
    49	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
