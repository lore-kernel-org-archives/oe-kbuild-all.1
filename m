Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351869;
	b=k4Q1g9uKOU8W4oLdGXR2+XzRanJ57/tc0FEpKulK3nhi1IXlJcUO2c9ZT8wJgu8VUdbD
	 niY5XAQqY2PrBl38NtGnIl+IATVNosJa4gRvMyEmQM/FLAIYYNkdJ4Eph4wpkaogL24ga
	 aVvWQ6S7ZAkk7A2JV+j9JNu9NagKH8nztb/GAJWlGRsxthwbj6bBxM1/uX1WucExPQFU+
	 ZGzY+c1GxCgpXCBxFNL5YvanoX4jiOcr9Rq0Co6QJDNiKcKLv4PFogtqLnWuIu/jUCysO
	 3euj5yX+DPa9lRpNlHNmr9IQq9gyakbXwt6hbyOdCO5yklEofawjm8L22RVlKxBdKrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351869;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=nT43EPT3UGqatmhRkyjm5tPELth3rflb/isbCGlhr6E=;
	b=iOgSs/om+kjX0fb7RCvJ7WH/dInCx5/FPeoA8ZbEsIJ7QFARWvt0MkNT91VUu4qtT9sZ
	 Tue3sNoF3PbLif4V2LDgu3OSN/sTAq9Db6v4tJmUI5o2ZE7TznXjkPrNTwDQM4HAgbJS9
	 OMMRc+nR4YqgrFD43wQtRcFZlRW41L9dkQozxkqz0+nQ1Zc+Y0UOiiLOa3P5mQEWNTEFy
	 rmElCl1UXjZMfiTexcG2PJs9j7t3YPJIhV0wz6h4hHd5Mua2WCvISoHqUE/kXmYuRAjHC
	 h9FkhvJe3peW4jdNg+wVkJMu4ZwnNnoHA8qchRroXTlQO5vk89PMMCwwhsoGPofJ/Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YEji5CE9;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD85606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 16:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BD85606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YEji5CE9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797351869; x=1828887869;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=nT43EPT3UGqatmhRkyjm5tPELth3rflb/isbCGlhr6E=;
  b=YEji5CE9ZyFBpnyWnOMwDogSicCb7DwlDnYNhdE4uSzU/G2i8vagfdeP
   AwDX1a+pROQZ78KvqTJL6jX2MMsEjVOxFg60+bkhoeLmrZk+sE6tVWxPP
   f6N0R2ivp/QxAozfTuLvFdtiuCeXJ4U3SHCwbTEoZVGqV2sESd8z3Prb9
   dW5OG2NbvOo97GWdY5jlYojvSyIQk9qCKoANsUnSH2HuT/Xbp/qtNkFS2
   1ohyPgm9dZq8KMQkNx5PA7Riz2Iqlr37Ekbd2bmWaRo7QRZ0+2GE/2Bnm
   P1OfZfUAk0N8gtPzkbPVmemn1kPIzMgTGII8k3kIQUOC/xUzjSRHACKpD
   Q==;
X-CSE-ConnectionGUID: 22gsghsTTtOHYGiW60ou8A==
X-CSE-MsgGUID: qigThd9WRx6nR1yOfwVAiQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6305907"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6305907"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 08:24:29 -0800
X-CSE-ConnectionGUID: JCzBeFd+RkyS6zzKE3iPgA==
X-CSE-MsgGUID: dYyg23tlSiyttWt1md/wog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17541088"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 15 Dec 2026 08:24:25 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdVKA-00000000JNH-3UyX;
	Tue, 15 Dec 2026 16:24:22 +0000
Date: Wed, 16 Dec 2026 00:24:11 +0800
From: kernel test robot <lkp@intel.com>
To: Harshal Dev <harshal.dev@oss.qualcomm.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Matt Fleming <matt@codeblueprint.co.uk>,
	Sylvain Chouleur <sylvain.chouleur@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-efi@vger.kernel.org,
	stable@vger.kernel.org, linux-kernel@vger.kernel.org,
	Dmitry Baryshkov <lumag@kernel.org>,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Harshal Dev <harshal.dev@oss.qualcomm.com>
Subject: Re: [PATCH] efi: efivars: Use uninterruptible down() in
 efivars_unregister()
Message-ID: <20261216001105.R2UEWgPz-lkp@intel.com>
References: <20261215-efi-null-and-lock-fix-v1-1-f53be10a348d@oss.qualcomm.com>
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
In-Reply-To: <20261215-efi-null-and-lock-fix-v1-1-f53be10a348d@oss.qualcomm.com>

Hi Harshal,

kernel test robot noticed the following build errors:

[auto build test ERROR on b9e6e52465c9671bf006314041a9f8fd5277f9b1]

url:    https://github.com/intel-lab-lkp/linux/commits/Harshal-Dev/efi-efivars-Use-uninterruptible-down-in-efivars_unregister/20261215-153405
base:   b9e6e52465c9671bf006314041a9f8fd5277f9b1
patch link:    https://lore.kernel.org/r/20261215-efi-null-and-lock-fix-v1-1-f53be10a348d%40oss.qualcomm.com
patch subject: [PATCH] efi: efivars: Use uninterruptible down() in efivars_unregister()
config: riscv-allnoconfig (https://download.01.org/0day-ci/archive/20261216/20261216001105.R2UEWgPz-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216001105.R2UEWgPz-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216001105.R2UEWgPz-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/firmware/efi/vars.c: In function 'efivars_unregister':
>> drivers/firmware/efi/vars.c:108:13: error: void value not ignored as it ought to be
     108 |         if (down(&efivars_lock))
         |             ^~~~


vim +108 drivers/firmware/efi/vars.c

    96	
    97	/**
    98	 * efivars_unregister - unregister an efivars
    99	 * @efivars: efivars to unregister
   100	 *
   101	 * The caller must have already removed every entry from the list,
   102	 * failure to do so is an error.
   103	 */
   104	int efivars_unregister(struct efivars *efivars)
   105	{
   106		int rv;
   107	
 > 108		if (down(&efivars_lock))
   109			return -EINTR;
   110	
   111		if (!__efivars) {
   112			pr_err("efivars not registered\n");
   113			rv = -EINVAL;
   114			goto out;
   115		}
   116	
   117		if (__efivars != efivars) {
   118			rv = -EINVAL;
   119			goto out;
   120		}
   121	
   122		pr_info("Unregistered efivars operations\n");
   123		__efivars = NULL;
   124	
   125		rv = 0;
   126	out:
   127		up(&efivars_lock);
   128		return rv;
   129	}
   130	EXPORT_SYMBOL_GPL(efivars_unregister);
   131	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
