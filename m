Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214017;
	b=RLslnAbGMXV6izaZ6Y24vD6ArxDDuyQ681a1b5S67+t3DNagyAX1DBCG0C76hLhb11w9
	 cFVPREjaCIEw5EJk3omV0RfRGsYyZR4/B7I/O9L+pZidYdQnB64ZA21ryrpLqzhhBPiT6
	 MQ87f6F6p+4TTrf+hxWK+qevjCCqeOwu6Gwu7YsD53fz4UWrBEdU3teLg05yaD7n21G+b
	 ijiSug13fA/u8B+9J+vkvSiRNTbST37ncQmQEIVl5uLCmaUSbPeNca/b3yZMh5/gFXQ/C
	 /BKpT7uBKVWG9mLyyvRxT/9PvECptzs3MY4fzaqxnyZHveSlxCCxFziDg2QVUIxUtvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214017;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=WXPKlRkqKPwVucBOOZY5wTaj0oczrIZO8QabwUZ0AE4=;
	b=LVZWalNwASH5HHoKgf3fzztMPdB2Z9+hecmLimshXaFqEXHS80mJy5EesQcz6JFHAFYd
	 zGtMilXeYdMGgWtkN3aUTqEB6iMXrNebU9dn6MLy8cXEm/LJ2AhvF47PKO/MMGciuQmy/
	 74Oqq5OhQ+EwcNPphNFLPuXT1KQ5RcTkNOSQZ5DrmNud7xDRyOnMu0/T9Jh+F9khoXzpW
	 YZQ9RgC+2fyqC9QyLLdhLZj0rIW1JfXkUexkqwV2b1VIYslhKlcjp86eey7IJteRlFKvV
	 +TNGqgykAhosTPoS43JEnLETZ0ppnFnxrc2AK1BzAVvhAcCHUibVQvgp/1Cc7ZX+1wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R94USdGc;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A05606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 02:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R94USdGc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797214017; x=1828750017;
  h=date:from:to:cc:subject:message-id;
  bh=OsntbDzSk0DOaTKqkdQE93H/1h9T5MG7JlPCP2WCFsQ=;
  b=R94USdGcgGfnhQ/9vV7wBIC4xJyLxsVkiYiaJKQf+J1CFn0rO+Df/7d+
   twu6wCdK7ekRD9zwzcAHXMycKr7apX9hF1Yk2WIcMW4Ks2kZtmh4Xepui
   bCtYZruGoIs/qhPj6jRGNkG5bUbIly4KVctdygF5B/1KwaEOU6zHaTVMW
   Wj/iokR+yxsWAWbS2r7cjCozXu9tqaPC/ehnGL3ScMf5P9x08B7syDnSH
   SztVz9AImyU461gwabB7ee+IxcxHXfMOc/7OuuAfef1d3tUMx5iOUGJms
   cqOe2tKUHGy/StCTwF1vG2GT0ampD2l8e8PuBMEhBkW93rxizE5hHJ8eV
   w==;
X-CSE-ConnectionGUID: hxiMKmnvTVerQmNCn5I7nw==
X-CSE-MsgGUID: kxn1sT3FRGmsrrrKZmeFkg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="556666"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="556666"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 18:06:53 -0800
X-CSE-ConnectionGUID: ilD7NxVrQ5izM9i1LicmGA==
X-CSE-MsgGUID: JI1QsopzTzKcrHk6kCSjZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16505107"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 13 Dec 2026 18:06:51 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcvSj-000000002kF-19KY;
	Mon, 14 Dec 2026 02:06:49 +0000
Date: Mon, 14 Dec 2026 03:06:13 +0100
From: kernel test robot <lkp@intel.com>
To: Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: oe-kbuild-all@lists.linux.dev,
 "Kevin Hilman (TI)" <khilman@baylibre.com>,
 Ettore Chimenti <ettore.chimenti@linaro.org>,
 Andreas Kemnade <andreas@kemnade.info>
Subject: [linux-next:master 12382/20321]
 arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/target-module@48060000/mmc@0:
 failed to match any schema with compatible: ['ti,omap4-hsmmc']
Message-ID: <20261214025724.aYpxqqSz-lkp@intel.com>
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
commit: d71b088dc1d3d5cff0c80a3f1a6f4b02040f0713 [12382/20321] ARM: dts: omap: dm816x: refactor and align MMC node
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261214/20261214025724.aYpxqqSz-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214025724.aYpxqqSz-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214025724.aYpxqqSz-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/ethernet@4a120000: failed to match any schema with compatible: ['ti,dm816-emac']
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: ethernet@4a120000 (ti,dm816-emac): ti,davinci-ctrl-reg-offset: b'\x00\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: ethernet@4a120000 (ti,dm816-emac): ti,davinci-ctrl-mod-reg-offset: b'\x00\x00\t\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: ethernet@4a120000 (ti,dm816-emac): ti,davinci-ctrl-ram-offset: b'\x00\x00 \x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: ethernet@4a120000 (ti,dm816-emac): ti,davinci-ctrl-ram-size: b'\x00\x00 \x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/spi@48030000/flash@0: failed to match any schema with compatible: ['w25x32']
>> arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/target-module@48060000/mmc@0: failed to match any schema with compatible: ['ti,omap4-hsmmc']
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: serial@48020000 (ti,am3352-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['ti,am3352-uart', 'ti,omap3-uart'] is too long
   	'ti,am3352-uart' is not one of ['ti,am64-uart', 'ti,j721e-uart']
   	'ti,am654-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/8250_omap.yaml
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: serial@48022000 (ti,am3352-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['ti,am3352-uart', 'ti,omap3-uart'] is too long
   	'ti,am3352-uart' is not one of ['ti,am64-uart', 'ti,j721e-uart']
   	'ti,am654-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/8250_omap.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
