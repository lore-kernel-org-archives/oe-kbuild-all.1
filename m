Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139887;
	b=wuBJRX9cQvWWVXC38vgXpXm5hhmHRyMVvIuI0a3kuwLZ50zCnCLo6hGur3PT7RV28Gus
	 iEOSj6N3yeSOag2P2s90A2b2lLTSJtDvoTGbqaHByaaGEBQEWXwPwEZU1g6Mxysy/2sWI
	 8nmwK+kPrvaiA7VMSN73Vr9QRwBlUtdyF927YOrtLeHLugwNcK7JjQ4SkZZ+LsTGtibhG
	 6moOJEyijk3jx4ov15GY5LXWMWxttcDYMem7983n+jqLNuDo9DSPlcZG/ql1vDVaDst88
	 q1fz4g8XvDlKGhE3zPlWQnLQN/8HVxYvUtRTBIKGhgQylslJz+cztObVY/FVCM/i1Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139887;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=xwextlE/HJ+I54+Mf2dRywuoc8sUtKPRLLIKBheh3l0=;
	b=EZbPHeWIKFuAOegfN4U/kev9gbguJ9vgDttuchAzQiRn2h3hLsdL6PIxaPEy/ZqZT+eK
	 2WvGsfWoIn/0+P1IxW0jX+t8lI1olRF0qGxWeKgppeG23Q0lipp4S3rTlK/sKs98DKFXM
	 8KjpqOeynVpAdBhxsPRp3RCO24INFbwYYllo8EoiNkoyMCd3r7H6qKrzvqyooLoXGBrZZ
	 J5L+6ay5IgmKAYT8DXT1l/NBR49Pzi1C19Qo8MF0ZvGTt1w4HBBN6c1WzV97Q9bOJzpeg
	 Jr94UGgt0lKadC0YfBuusjEANtUtBFr8lbCLRK/lndFVGd5y2Dhyas2gluqzsJ5CKCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NzFlk0WK;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB0A606A31D
	for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 05:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FB0A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NzFlk0WK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797139887; x=1828675887;
  h=date:from:to:cc:subject:message-id;
  bh=xwextlE/HJ+I54+Mf2dRywuoc8sUtKPRLLIKBheh3l0=;
  b=NzFlk0WKqFH9syrxV/7AX8ir1pDjjNR046SdVEAMM8jK0rBcuWOBABxl
   aYjRkoydAzunnGzvJp2BUZxlYEmiVssSVXoNMjMDeUloYQaSGyBQgMmoU
   XAaWdP3xQEdqIqNVhJdCBOhfxt6EIM5hqkv9K2T4zeEFNqtFN3ZBgGOkk
   NLWWhx+tQcUvi+hQm7jDh5d5TUzYX2hh/RWiFVlRGorwyHGduZA58i53Z
   SSw5lV8R3ydp4FxYeLgM4epVgAh6l8NeCFy/5ozHEp30HfbJv8FGdyBds
   msndMFzI8CDndwmkYpvh+ltBnhwQBz/MFgm0syUXs+V70A6Ms/UCf+BFV
   g==;
X-CSE-ConnectionGUID: +6rBpUejTzu+0fQkH4QifA==
X-CSE-MsgGUID: bN0UQV4LTmiIThdcW8xVLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6074652"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6074652"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 21:31:26 -0800
X-CSE-ConnectionGUID: Q5K6TzDdTdCu30RMEPBb5g==
X-CSE-MsgGUID: XcqATu65SzCe23XzlFFCiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16247513"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 12 Dec 2026 21:31:25 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xccB8-000000002Kl-3PRS;
	Sun, 13 Dec 2026 05:31:22 +0000
Date: Sun, 13 Dec 2026 06:30:32 +0100
From: kernel test robot <lkp@intel.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Andrew Lunn <andrew@lunn.ch>
Subject: [linux-next:master 15688/20321]
 arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb:
 /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible:
 ['aspeed,ast2600-lhc']
Message-ID: <20261213062138.TLbAt6nT-lkp@intel.com>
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
head:   b9e6e52465c9671bf006314041a9f8fd5277f9b1
commit: db4239447ba3e9e6a9a3adbfe88fc8dd6821d149 [15688/20321] ARM: dts: aspeed: Add Intel AVCRP BMC
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261213/20261213062138.TLbAt6nT-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213062138.TLbAt6nT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213062138.TLbAt6nT-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/aspeed/aspeed-g6.dtsi:640.36-644.7: Warning (unique_unit_address_if_enabled): /ahb/apb/lpc@1e789000/reset-controller@98: duplicate unit-address (also used in node /ahb/apb/lpc@1e789000/uart-routing@98)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb: /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2600-lhc']
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb: /ahb/apb/bus@1e7a0000/syscon@0: failed to match any schema with compatible: ['aspeed,ast2600-i3c-global', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
