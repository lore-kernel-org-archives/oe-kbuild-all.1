Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287617;
	b=yRDi4pBge0EymWuxtkBEiJmUFL9OZ5mM0Sljfe8+ZbAMIyzariGnbRturdc7vrQAtc6X
	 IJZgZEwxjjpocddzUsCBpV1Gl2e+zFxCGZbwYh3U0hnLD9RqoDQziDv1A7KlIMMAJksUv
	 /0wYjN5AqSXDtw5/xeBpBtiBcMi0DAsgXgUOetfjweNJOanvNOUwdH5rIu6TzTpvsRPba
	 LIz471+7e0PdyTWqXp8UwBWX8BMR5kknIv0ofd5HJH7XAjdsYN/o+NT02ZxhvOanuhyNn
	 +NTgDwbv8nouIBOx+zdWWZNMZ6FR2YsTZjK5B+Tlcj/B4TfTCWk9LWA3PYqoZCJTaog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287617;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=z9ZCDzr/L0ElCJFqmYs91/AVLOi/T9ortyjMa6gKpfc=;
	b=itzvrCKoVMKP/Bam4d142hPmN08o80bh7WaThTmhX5nwvwIsOX4M8EzqyIZxApoIwKhK
	 spXinEDE3RhdXm9H20ivpxlni1ZpnUky6SzSSHGb67XR64PvMnt7IZ8q04xYIwKbfs4pS
	 ZDf80VEO9xRVGby412qAVInKVzmJX1NXRvEUi8m5JDq9odWQs53ad/Cb5/79icG44HWIV
	 pGYJxX33kGIpGWRX0YaqkYez24gC1dEWLZDcdcKH1D4o+P7+wDE/PJi6xna4PXeOHlYKR
	 GsF7VZpE8TxqFHUx2/rFVO0YBN92loyHVBLWY9iB++BgTFOtKMM4wQE5aSM24eM04wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z69RV3z5;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED9A1606A32C
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 08:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED9A1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z69RV3z5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796287616; x=1827823616;
  h=date:from:to:cc:subject:message-id;
  bh=z9ZCDzr/L0ElCJFqmYs91/AVLOi/T9ortyjMa6gKpfc=;
  b=Z69RV3z5S9QlChV0kop6PxwWWxcp7dRxGjUUE8NAq2jxX4xDbny/4RsN
   nML6Yxnl/5sQc4qzw3Sep8OSfBrQfrv0h5f63mfBgiezwOhqIPxGKNo/T
   KYvX/jtz6K4tL/J0CQLrhaF96lvkp3moceWmsSWBrV1EyEWjEfBJXVNWN
   +AxJHL1BIPgYUBjOVDGVL0rUHTXMdmn/zrEZMLcUPmPemWmKxAnXsLBTd
   ufWkYKsRNt/DkUjkkbbDm3zhr3t66h6aZvkTb7cPlgq+Pxw6DttOSwcfZ
   spCslsb1BK/cdSc/kXvvvOMpOmeRoW+VmXZ9xBgLZktJcx2RprEGUbOol
   A==;
X-CSE-ConnectionGUID: NlnNxjWBSnKZThvTeysvyg==
X-CSE-MsgGUID: uXZuP0SsTLads7tSn7+sfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5234329"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5234329"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:46:55 -0800
X-CSE-ConnectionGUID: k+HfUhnNTtuij3n8QOP++w==
X-CSE-MsgGUID: Q3WLhH7kRouxlpNuFAmVqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13685634"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 03 Dec 2026 00:46:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ2So-000000003de-1dys;
	Thu, 03 Dec 2026 08:46:50 +0000
Date: Thu, 03 Dec 2026 09:46:09 +0100
From: kernel test robot <lkp@intel.com>
To: Jaroslav Kysela <perex@perex.cz>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Mark Brown <broonie@kernel.org>
Subject: sound/soc/codecs/nau8325.c:880:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203094154.STTnUM1u-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Jaroslav,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: cd41d3420ef658b2ca902d7677536ec8e25b610a ASoC: nau8325: add missing build config
date:   1 year ago
config: sparc-randconfig-r2310-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203094154.STTnUM1u-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203094154.STTnUM1u-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: cd41d3420ef6 ("ASoC: nau8325: add missing build config")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203094154.STTnUM1u-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> sound/soc/codecs/nau8325.c:880:9: sparse: sparse: Initializer entry defined twice
   sound/soc/codecs/nau8325.c:881:9: sparse:   also defined here

vim +880 sound/soc/codecs/nau8325.c

c0a3873b9938bf Seven Lee 2024-03-27  877  
c0a3873b9938bf Seven Lee 2024-03-27  878  #ifdef CONFIG_OF
c0a3873b9938bf Seven Lee 2024-03-27  879  static const struct of_device_id nau8325_of_ids[] = {
c0a3873b9938bf Seven Lee 2024-03-27 @880  	{ .compatible = "nuvoton,nau8325", },
c0a3873b9938bf Seven Lee 2024-03-27  881  	{}
c0a3873b9938bf Seven Lee 2024-03-27  882  };
c0a3873b9938bf Seven Lee 2024-03-27  883  MODULE_DEVICE_TABLE(of, nau8325_of_ids);
c0a3873b9938bf Seven Lee 2024-03-27  884  #endif
c0a3873b9938bf Seven Lee 2024-03-27  885  

:::::: The code at line 880 was first introduced by commit
:::::: c0a3873b9938bfaa77bd337cad33266a50a6583f ASoC: nau8325: new driver

:::::: TO: Seven Lee <wtli@nuvoton.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
