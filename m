Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296443;
	b=AnjTOn9aob+z0nWY19W6/ZBjbcRdDpVWZ9nlWACpQsk19MJQqOjDGzht2a2vBNJxy45n
	 Xgh3rCjmGxkE0sJsybI0bnisYfS/xEc5TJ0HWr3cAWmiatcfsreoOP5h9nkclblX1wLeS
	 M5yVHTh57VROPykhB61t43Y/o+Wrtmq5nVgZ7ocewaZzNLvjftQma68mMoV+alpn9ThOp
	 zEgLyvPQCANLTdG11omWCX3r4wzPEfoAM5sgtd3Rq4io62+9z5kD9Xw9Qxlo5YbtNBJmG
	 Ss9tJj0MVhZUiRKQKRamwoN1bEgwhRD3p62FxyDAt9wSSqNEq+x7Rq/0nMv8+jqfRZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296443;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=SRIXu9apwwd0IWLrX+4liVNMsujXCpo4ZS4amDZlNEw=;
	b=5naFAk7tVXESdiiewjk9+iwTvKGmHH6xEs++1UCaAoDCwTGD/GC4qpEdHJK1tvhi+K9W
	 2cK28WwVKezgsaD2AlevFdgeNipg8NSbouBx3+C5hN62UyejFNC2z5qvV23fEGNBJx2q1
	 K8dXeHT3kApRQodORYXTzvJ0iXGFN8Hc94RIZSKUnHUo0nGpqnAD5rccbpvJuJhF+UOXE
	 i4MBiwnAS418DlWDJ3Dm8yO0dbI99fKxYHePs8E56BAgwXk2nnxlFopo5iQQiSZryA0Eo
	 U15+ny04O5iCZK9gKr/iyeqSS51fGz0KaK8OZBRLcIMFhkUJz5+M2Fqx53RGV5JzPQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mOSeCQGf;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91027606A332
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 11:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91027606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mOSeCQGf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796296443; x=1827832443;
  h=date:from:to:cc:subject:message-id;
  bh=SRIXu9apwwd0IWLrX+4liVNMsujXCpo4ZS4amDZlNEw=;
  b=mOSeCQGfpAd5y0GseaNmC85AxDHPSnoZEA2NkqNPfxcAvxHq7/39Rkmn
   ikP2YlTWWX5rWvvcL56FVthmj5pZOYdqTXXoT+4CHxEFea2VWcGSyTWgD
   0QgyBZ2mPgCrxcK5KIZ9Dh+Z0/W+L/4nFDQ3fJZTpMDhKcOmtOJ0RfMc+
   3QAHQDM7zoB8GVbQK6dAcaS6x2kuFWQuE0mBapp+yZ8Ho/XTDEqNduXVl
   TKzSfhFtJylHIu4eWQgd6HZp7fj2g/y2mPS+lJUfp/Lyxb8qf858DxGfj
   7dnrRkHagOt7dMUP1nMBm5Rpj7UKEgWQn6bix2Dn6vae99uBIgjHoDfTt
   w==;
X-CSE-ConnectionGUID: YVEyP5EYQYuvLyvtRgZo8A==
X-CSE-MsgGUID: dZwfKWvzRIWbign2fpbtdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5262870"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5262870"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:14:01 -0800
X-CSE-ConnectionGUID: FbzGV/MHSjmM0BskAhpVaA==
X-CSE-MsgGUID: UqNfLrBaQjiMnzH0b4zrbA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13717745"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 03 Dec 2026 03:13:59 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ4lB-000000003ha-2LwJ;
	Thu, 03 Dec 2026 11:13:57 +0000
Date: Thu, 03 Dec 2026 12:13:51 +0100
From: kernel test robot <lkp@intel.com>
To: Sean Rhodes <sean@starlabs.systems>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Tzung-Bi Shih" <tzungbi@kernel.org>
Subject: drivers/firmware/coreboot/memconsole-x86-legacy.c:122:9:
 sparse: sparse: Initializer entry defined twice
Message-ID: <20261203120330.hcMl12QF-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Sean,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 44e33a5aaa2de3f5cf2701d6f4b0a7c63d4fe602 firmware: Rename google firmware directory to coreboot
date:   3 months ago
config: x86_64-randconfig-2302-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203120330.hcMl12QF-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203120330.hcMl12QF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 44e33a5aaa2d ("firmware: Rename google firmware directory to coreboot")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203120330.hcMl12QF-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/firmware/coreboot/memconsole-x86-legacy.c:122:9: sparse: sparse: Initializer entry defined twice
   drivers/firmware/coreboot/memconsole-x86-legacy.c:128:9: sparse:   also defined here

vim +122 drivers/firmware/coreboot/memconsole-x86-legacy.c

afe9dba4f9aedae drivers/firmware/google/memconsole-x86-legacy.c Thierry Escande   2017-03-28  120  
6faadbbb7f9da70 drivers/firmware/google/memconsole-x86-legacy.c Christoph Hellwig 2017-09-14  121  static const struct dmi_system_id memconsole_dmi_table[] __initconst = {
afe9dba4f9aedae drivers/firmware/google/memconsole-x86-legacy.c Thierry Escande   2017-03-28 @122  	{
afe9dba4f9aedae drivers/firmware/google/memconsole-x86-legacy.c Thierry Escande   2017-03-28  123  		.ident = "Google Board",
afe9dba4f9aedae drivers/firmware/google/memconsole-x86-legacy.c Thierry Escande   2017-03-28  124  		.matches = {
afe9dba4f9aedae drivers/firmware/google/memconsole-x86-legacy.c Thierry Escande   2017-03-28  125  			DMI_MATCH(DMI_BOARD_VENDOR, "Google, Inc."),
afe9dba4f9aedae drivers/firmware/google/memconsole-x86-legacy.c Thierry Escande   2017-03-28  126  		},
afe9dba4f9aedae drivers/firmware/google/memconsole-x86-legacy.c Thierry Escande   2017-03-28  127  	},
afe9dba4f9aedae drivers/firmware/google/memconsole-x86-legacy.c Thierry Escande   2017-03-28  128  	{}
afe9dba4f9aedae drivers/firmware/google/memconsole-x86-legacy.c Thierry Escande   2017-03-28  129  };
afe9dba4f9aedae drivers/firmware/google/memconsole-x86-legacy.c Thierry Escande   2017-03-28  130  MODULE_DEVICE_TABLE(dmi, memconsole_dmi_table);
afe9dba4f9aedae drivers/firmware/google/memconsole-x86-legacy.c Thierry Escande   2017-03-28  131  

:::::: The code at line 122 was first introduced by commit
:::::: afe9dba4f9aedae417243a1782d085ff23e97b77 firmware: google memconsole: Move specific EBDA parts

:::::: TO: Thierry Escande <thierry.escande@collabora.com>
:::::: CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
