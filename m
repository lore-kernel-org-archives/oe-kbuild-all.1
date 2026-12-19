Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722391;
	b=l0W/83K5fnCqvJwwlN4mWa5Ao0hBFyMwhCy85OOU4otKObNvQ8KwZP6AFVqEaOyjKxJ5
	 RpHcgYZE+I6XoKMKdCKPzlIso4/Fd75TU29OKbkHm6tJEz2mrWFE6NJugIVSpY/Bh/Ckp
	 zyaHPCDhptlTl3ov1PdzLVrNfs0ER58tLmjkhUbd+jLJ8knr3RbyMQXAwt8VvaCbhubuf
	 mF93zw0fQ07FkcI/GfGg4AS3rtNYcmu8Bb6nR0gDUuFe0ssj6QHSjqsP4TYJeAl705LRL
	 dPD9XYG9mVbPY7KBXOY8DB+dQh1qxvs4Jb6PZUf9GwRuttxzW8dD1DAR1RzM9S7Ld2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722391;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qLCdwWiePlCEt3lWKdjC6HjsWLPKu+9kSvDUQEIJDUU=;
	b=ST/SAn01dyRfINmkPgCkrR4Iz3j/PRtbLMc8mH3e810CG7Ab39o6nAznCM0PvmfIgtVq
	 TPjGHH+URMKsN5MLGVQXvZNyiAeWQMNWOxe+Kjwf3snUh2UCG373fY69jLRNnxvuvsAWb
	 0UvJmlWhIrq2BxH/OMH9iboKd1hUbzvdhaP0oUXRhFN/FxfW7CZUb7FBpj50/VpknUwqR
	 vhNoP2AjMo/Ck2JwpUhUmQIGAiNJ8iuN2MXp8KV6gigi0OK3665pTOv0zs7mnarF32v7g
	 W61ZOLwb9hRrGqlwGh/+fv2upq8sWqSX2NHaf99Y88uqJHN1ShKr3wRWnmQ6GK/N2lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RNZGDKXq;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E46606A6A4
	for <oe-kbuild-all@lists.linux.dev>; Sat, 19 Dec 2026 23:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52E46606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RNZGDKXq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797722387; x=1829258387;
  h=date:from:to:cc:subject:message-id;
  bh=qLCdwWiePlCEt3lWKdjC6HjsWLPKu+9kSvDUQEIJDUU=;
  b=RNZGDKXqO5LEHLWeYn8s71o8M07ImzufhocBypOI0rvMZHZ8QHCT7Lni
   KjTOCGDAIE43IGOO0Fop0GdhEPRELH4hvMK5yisp23FAXolcWa1abdS5D
   j6QkvVRRvmzKamijDfRmSkfRiVhkIbbyBuMIoY94ORIsy19wP/z6AO7+T
   PpZf4mB5hsvoChgKUh+uwi2VQyPtX9dmK7EwtYTMssU/4B/Ph4/eezgGf
   FPHEbbiVyu3yJpof+JygNX8j5Pk2GElft1Uwzebv0u0r3gF9Rt04Qtz+d
   wsvVT+6UQTj+2b8w4v46JzHgyLE0XjnfSzV8tZ9m59F2xdGuh/3+X8TKZ
   g==;
X-CSE-ConnectionGUID: MIpPT4oOQ2yQifACjYkmzA==
X-CSE-MsgGUID: vh0YfJqZTACo2iqeysFr5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6732088"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6732088"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 15:19:46 -0800
X-CSE-ConnectionGUID: IeAc4n5tTO6llUyyDqqDsQ==
X-CSE-MsgGUID: EJOeZoOZS5GCuaz7fNPh4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18125286"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 19 Dec 2026 15:19:45 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xf3iI-00000000573-2KTN;
	Sat, 19 Dec 2026 23:19:42 +0000
Date: Sun, 20 Dec 2026 00:19:18 +0100
From: kernel test robot <lkp@intel.com>
To: Rosen Penev <rosenp@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Florian Fainelli <florian.fainelli@broadcom.com>
Subject: [linux-next:master 3463/23168]
 arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dtb: switch@0
 (brcm,bcm53125): Unevaluated properties are not allowed ('#address-cells',
 '#size-cells', 'reset-gpios' were unexpected)
Message-ID: <20261220001600.Pt9NCurE-lkp@intel.com>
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
head:   1c7085b7b1c1af7a491a7c8275f02acb853e4045
commit: cf8e23f0a28b5a3ad53838135e1cad41e45189d1 [3463/23168] ARM: dts: BCM5301X: panamera: remove reset-names
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261220/20261220001600.Pt9NCurE-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220001600.Pt9NCurE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261220001600.Pt9NCurE-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts:144.13-195.6: Warning (avoid_unnecessary_addr_size): /mdio-mux@18003000/mdio@200/switch@0: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm/boot/dts/broadcom/bcm5301x-nand-cs0.dtsi:10.18-19.5: Warning (avoid_unnecessary_addr_size): /nand-controller@18028000/nand@0: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm/boot/dts/broadcom/bcm-ns.dtsi:24.28-47.4: Warning (unique_unit_address_if_enabled): /chipcommon-a-bus@18000000: duplicate unit-address (also used in node /axi@18000000)
   arch/arm/boot/dts/broadcom/bcm-ns.dtsi:377.22-382.4: Warning (unique_unit_address_if_enabled): /mdio@18003000: duplicate unit-address (also used in node /mdio-mux@18003000)
   arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dtb: /axi@18000000: failed to match any schema with compatible: ['brcm,bus-axi']
>> arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dtb: switch@0 (brcm,bcm53125): Unevaluated properties are not allowed ('#address-cells', '#size-cells', 'reset-gpios' were unexpected)
   	from schema $id: http://devicetree.org/schemas/net/dsa/brcm,b53.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
