Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624011;
	b=A7MN//ioOB43ltI/66XVXSEnsAVD3Pb+ejk4TtbMYITbpbW7Nvp+nUeSJMvrzfu0SHTZ
	 u4vDpDv9SiIEiU9IawjDiUJmlMNrfzBA94krOiQI507HJeprFlAkHeUucVVlkHq05XNrw
	 w/D6paw8ERUXtPhengT8G78042diPlmto27+4oEQHmC/eWSrNL3hwtc6nZdcBefw0t9Hj
	 JGYZEhfor9dwIigsSPuylBF85pg/ECSg4/GLifhOHjJW6VK/t3EEEYwMGLDxA1XnzFRxr
	 HpOvxDt2uHD6XcRyyCdBT3L7j/s3DR5Oxev2VDNAeXc/lu7ZVv+GX0uS/vEBu48zgUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624011;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=qB6fNhhUcXRX4VAiBty0zf4ru4ac0GUGDN9JPXQck/U=;
	b=wdp5Yu1v+7bUOknfSc/JVbOO0Qc4Ad23PNXcrcbGfuQ8tC1RhO09hokKl+5wSfTb4Vkl
	 ynF8PwqAW1djk4Y9HUCwAULNSjW8VcAW7h3QW4ityM4EXKNWuPeDRjkp4SFZwU5PlbVac
	 hfwUNj1SgIZQMwktDlGxBtcyXXtuMsxuxcDX+vl8uSR++qHGApbcIHWOsFN/hvkwEQHBt
	 kwcwClLzg1kiTZ+CL9ax3K9DaJuBlO1MEN2PJ1lc3SZScvnwDkvfgLvMG8BwBSNBxM9/k
	 BW7chLbxMOCeVSyz7aRQLbnFQ8eZyOGX0DO4O8ZMcP4BvqZgIk3yQBgPa8ggPsoRmqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OIwvPba6;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7C7606A32F
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 20:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB7C7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OIwvPba6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797624009; x=1829160009;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=qB6fNhhUcXRX4VAiBty0zf4ru4ac0GUGDN9JPXQck/U=;
  b=OIwvPba6xk/hRy7V6+niAEwHmTu+U/E3jC9DZk5X8Q4bZR55xL3Qu1h2
   3ePeRBoCfaeewxZs8uTZiX7jeoVV1Rw2wcW65eSEsQCkueknNcnI54jRl
   6Smdct6F6n8nDHALeb+T5sS929Tr8TIqIlrFSV2hoeXZ0Fh/cABa7G+jh
   4F5VJFqmS2pCQTyiisaUI9tpWwW+y3XmgYocDKyPxUXmmczcE+F5BO3W4
   kb+n2idzH9GFf8Da9GxjLrTEshGtm0A1vVM1X2Z2Q3k5aLx8FDrbaN7Ku
   uIxYWxpYqzqpioDAcgwGywxroMzUP9lMlX50gFf76trUDogF+veX0Ls9z
   A==;
X-CSE-ConnectionGUID: i/RG4VZSQvCIacoSjsjvRA==
X-CSE-MsgGUID: dzzqGZJ4SSWph6kMoUzZtA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6757047"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6757047"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 12:00:08 -0800
X-CSE-ConnectionGUID: kIhVUEtHS8Wx57cSuvOBiw==
X-CSE-MsgGUID: YbvPUzG0S1CgSY/TKA72Ng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="17995792"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 18 Dec 2026 12:00:07 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xee7X-000000004gr-45sd;
	Fri, 18 Dec 2026 20:00:03 +0000
Date: Fri, 18 Dec 2026 20:59:35 +0100
From: kernel test robot <lkp@intel.com>
To: Shawn Shao <shawnq1@163.com>, Lucas Stach <l.stach@pengutronix.de>
Cc: oe-kbuild-all@lists.linux.dev,
	Russell King <linux+etnaviv@armlinux.org.uk>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/etnaviv: validate perfmon result offsets
Message-ID: <20261218205013.YHC23v78-lkp@intel.com>
References: <20261217145646.3923510-1-shawnq1@163.com>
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
In-Reply-To: <20261217145646.3923510-1-shawnq1@163.com>

Hi Shawn,

kernel test robot noticed the following build errors:

[auto build test ERROR on drm-misc/drm-misc-next]
[also build test ERROR on linus/master v7.4-rc7 next-20261218]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Shawn-Shao/drm-etnaviv-validate-perfmon-result-offsets/20261217-145646
base:   https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
patch link:    https://lore.kernel.org/r/20261217145646.3923510-1-shawnq1%40163.com
patch subject: [PATCH] drm/etnaviv: validate perfmon result offsets
config: csky-randconfig-2000-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218205013.YHC23v78-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218205013.YHC23v78-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218205013.YHC23v78-lkp@intel.com/

All error/warnings (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/gpu/drm/etnaviv/etnaviv_perfmon_test.ko: missing MODULE_LICENSE()
>> WARNING: modpost: drivers/gpu/drm/etnaviv/etnaviv_perfmon_test.ko: missing MODULE_DESCRIPTION()
>> ERROR: modpost: drivers/gpu/drm/etnaviv/etnaviv_perfmon_test.ko: symbol 'copy_to_kernel_nofault' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
