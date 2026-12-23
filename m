Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034011;
	b=CCDFx+1su9Uw0+xNqnbKMzXdnVMpInKrrBC9NAqSok59ehD15GFnxROXios9n3lTUiMe
	 LnWXkRM+BxErz+FWmUAfb7ut4I67V5q8Ty8ZYPWvfRETQ+A+38fTshCNw2nHRMe+x9yQq
	 K4wKADiA9RezSpzkRtY7sSFi1Bsj8FPVKYlACrtvEFaXm8NoXL23Vq2R2K30u/rEEJyux
	 qS5NQPpGyQ5bVjA1IPrzkS5fWnz/cKZ/aJAnUTSUV+9OLQU02y+3o2qUVtcYRtxDN3Uyy
	 haLwkAsEHdyPayojGZwehM0k1JF08zW7X7JKrx111oihrI76GB6sjovbnLKf4eytlQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034011;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=L9bsd0/8dLeNJtTXhYf6IKBtCLssxWb6TsdW3+IIjhw=;
	b=HiPl94haHnKjiQOjdLIicql/Lk9mIhoyXOKeDk416+i1LlXb0ucOuY57+DcCeP+V7dLf
	 Bdr11AM2+byCudzMBTpd85Vcj9VSBs2OiMz6ZjqFWRTtY67ylSSdEx/fybdyUaLJfS7qO
	 3Ql0jIbTLhzAn9ZP0fOcCXNbiYm+gPq2tS8VpsbXPmyzBtUeMikYjK+6JrJMN/v/DoEVs
	 /srQeOcHKnCXYc4z313pfwtCzd7rI7TnQjlT/bIlqWJ53x/5o2PgZpXlW/5Co0ckTzb/R
	 RlJBTKWNaMSIWh98dIWmq7UrMYM0oIlk1CzZxynhYziTjhp3FNdMpsaxWTZjCQyOXqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hn12VutX;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4425606A333
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 13:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4425606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hn12VutX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798034011; x=1829570011;
  h=date:from:to:cc:subject:message-id;
  bh=L9bsd0/8dLeNJtTXhYf6IKBtCLssxWb6TsdW3+IIjhw=;
  b=hn12VutXIRn/eEJD6Ckl5oTeCxpYRT7joqYii6tcr+5bFVZplTXmx0hC
   oEKNFwPxnnbuOW0tmPeeDNw7Jk4fZs5HObK2OmCLvsiDX4RACxgqJPdQa
   +tpOS9xYcFLVAfxu9yxXunkJcOz32rld5vzXpFs+epIMwrrJJczvFUvwM
   KxzNRgvoOg6/8zDUVRcXThmlqdkUe4ZU782mpVQqdbPwmTRkrM9+E+W8c
   Ec7vZq8K4PCzE1O3cE1UO4ed4GGn2WySttqqto6DnK73qrzE6aOR20SwL
   RPuGmnIqQi0nDOC20xwMG3ZobNiMlpYiPf2YT9Q4fI2Ice2/yoYTe2tPB
   g==;
X-CSE-ConnectionGUID: Lc+qPNnhR822jAzwt3Vmvg==
X-CSE-MsgGUID: vHo3tobASsKHGq8VPXCJrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7152643"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7152643"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 05:53:31 -0800
X-CSE-ConnectionGUID: YIS2lNKHQ3GbGMZK2Qqhbw==
X-CSE-MsgGUID: 5qgYYPrSSm+ZcjVza+FZEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19601126"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 23 Dec 2026 05:53:29 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgMmV-000000001KJ-0MZU;
	Wed, 23 Dec 2026 13:53:27 +0000
Date: Wed, 23 Dec 2026 14:53:26 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 1/1] kismet: WARNING: unmet
 direct dependencies detected for ASYNC_TX_ENABLE_CHANNEL_SWITCH when selected
 by GKI_HIDDEN_DMA_CONFIGS
Message-ID: <20261223145016.hgxgsqU1-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   24ed9ed6cd5a870ca1d9053c5df39830c31aa767
commit: 194fc9ea8a50fa11e9b03bf04449614fc79be59a [1/1] ANDROID: GKI: enable hidden configs for DMA
config: arm64-kismet-CONFIG_ASYNC_TX_ENABLE_CHANNEL_SWITCH-CONFIG_GKI_HIDDEN_DMA_CONFIGS-0-0 (https://download.01.org/0day-ci/archive/20261223/20261223145016.hgxgsqU1-lkp@intel.com/config)
reproduce: (https://download.01.org/0day-ci/archive/20261223/20261223145016.hgxgsqU1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223145016.hgxgsqU1-lkp@intel.com/

kismet warnings: (new ones prefixed by >>)
>> kismet: WARNING: unmet direct dependencies detected for ASYNC_TX_ENABLE_CHANNEL_SWITCH when selected by GKI_HIDDEN_DMA_CONFIGS
   WARNING: unmet direct dependencies detected for ASYNC_TX_ENABLE_CHANNEL_SWITCH
     Depends on [n]: DMADEVICES [=n]
     Selected by [y]:
     - GKI_HIDDEN_DMA_CONFIGS [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
