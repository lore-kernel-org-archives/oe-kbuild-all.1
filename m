Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802749;
	b=JlIk/xAZ9mG82LvKLE86gz1ZCedObiQx9EqtXtduvAi8jRAEaWNU7uKtKbaddfTYzRJ6
	 IyrVpXIdfe9SZIlpQ0jfBCcUSQxtin2q3xr4a/dx4gl6NAOU6mNdIGRFl92DTd4kNV5Kz
	 TQ9KEEpf8JJd2FMNaR68OtUvHydxOFZWsAbIyptjDHrQipBsCd47dtH1TOdskmn7rXink
	 mc0MDlbc5cDmNn/L7ONXe7CKkeX0d27+cxAFCoM1FJgmvHa829mOmh9SbYpiyiZAeJAu8
	 +thYXD33w7Hil7LHv2CZP8S1uZPBmU94mOuJHKW7SjNW0nFjFUcNx5Oo9VQtPkUyy1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802749;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=FRvY3rp67uSoz8gcINrYWI9JWHjEgsKjr81azZtRbJk=;
	b=s4/fGdWceeml+FLLtbMNM/l8qNoKlxKeCesxIplk2ui2Vz8ebOE/FuQAu675+IYhEm/N
	 cPPX6fGD3wAgKctEqTNBCqwoJr4R+5fX0e5yiEGLETUfRigjR8fSrQwy5/JQSh8wJUecK
	 L7c5Edwy6+EmC/e52NxPCU2yBZ4geJ1OGndPRxVyMvWVZNxeF2VSCgdqmyOWt/iBs8QL4
	 gXoztFc9Buuginz2aw+rzOcoyauc9Atqzp9jUDkRmFavXUFY7sfnMFhJPMA5dPCps3Gr/
	 TJUZ+BCqpDrOajWJVufxEKSPVwbcFgSVnc7685i5EESfKFZ32Hx9cfVbBNqsLsx1eXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=leuKe8Pa;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C75606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 11:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01C75606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=leuKe8Pa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798802749; x=1830338749;
  h=date:from:to:cc:subject:message-id;
  bh=FRvY3rp67uSoz8gcINrYWI9JWHjEgsKjr81azZtRbJk=;
  b=leuKe8PaB5qvXDJwDsmVT4Lmva/qoszX8bKXZDBtiV9dd6xdI/N+Tz9A
   TWHFKU49x0fOaGMdcUKxpf/ArnQBqJUzYIoT11KWNutz4NqNw22mnF++e
   jtwks1A4/WTmKYD+lap/+vcy0RfPn4098j5TWI99NlDrVMB5beKH2bCi7
   lfwnkj5d4eAqFahcbOXtYlGScVBbpSCl8FQvgVhaeEFIBmTAT6mHgKW25
   QGCnNSMFJB3+x+pw5u2IgwYePCKtr3sl/j0VKnjMMATvuOX4a5w0uAJm0
   XUvGg4UG0c38QqyYBlDVm7CWN36nqik3iwvsbkMKxgDTOQ25FQmnVVo6Y
   w==;
X-CSE-ConnectionGUID: ZVt0vwMAT/WEMbVqF7uzUQ==
X-CSE-MsgGUID: 2BP7BSYeTO2CP5HbDe5MeQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7642275"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7642275"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 03:25:48 -0800
X-CSE-ConnectionGUID: SRBieiWxR8moJvGAsD8nIA==
X-CSE-MsgGUID: a7T+ESlzQ7ypIwNz9VsYOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21388491"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 01 Jan 2027 03:25:47 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjalV-000000000vL-0WFX;
	Fri, 01 Jan 2027 11:25:45 +0000
Date: Fri, 01 Jan 2027 12:24:55 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:pr/239] kismet: WARNING: unmet direct
 dependencies detected for SND_SOC_TAS2783_SDW when selected by
 SND_SOC_AMD_LEGACY_SDW_MACH
Message-ID: <20270101121811.OdVYFXEB-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/frank-w/BPI-R2-4.14 pr/239
head:   c2d16d462690310ee8fe226b4470ece74b5eb8ea
commit: 28114992dd2f03724eb3d024839b3f9f299656d3 ASoC: amd: acp: enable TAS2783 and add RT712-VB SoundWire machine
date:   4 months ago
config: i386-kismet-CONFIG_SND_SOC_TAS2783_SDW-CONFIG_SND_SOC_AMD_LEGACY_SDW_MACH-0-0 (https://download.01.org/0day-ci/archive/20270101/20270101121811.OdVYFXEB-lkp@intel.com/config)
reproduce: (https://download.01.org/0day-ci/archive/20270101/20270101121811.OdVYFXEB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 28114992dd2f ("ASoC: amd: acp: enable TAS2783 and add RT712-VB SoundWire machine")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101121811.OdVYFXEB-lkp@intel.com/

kismet warnings: (new ones prefixed by >>)
>> kismet: WARNING: unmet direct dependencies detected for SND_SOC_TAS2783_SDW when selected by SND_SOC_AMD_LEGACY_SDW_MACH
   WARNING: unmet direct dependencies detected for SND_SOC_TAS2783_SDW
     Depends on [n]: SOUND [=y] && SND [=y] && SND_SOC [=y] && SOUNDWIRE [=y] && SND_SOC_SDCA [=n] && EFI [=n]
     Selected by [y]:
     - SND_SOC_AMD_LEGACY_SDW_MACH [=y] && SOUND [=y] && SND [=y] && SND_SOC [=y] && SND_SOC_AMD_ACP_COMMON [=y] && X86 [=y] && PCI [=y] && ACPI [=y] && SOUNDWIRE [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
