Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299624;
	b=BA8MBpzewcFN1CT3gfUtuYHEyxuu5Eu9MPATWtm0Qqo1jlp2iRedcrWPNz95wNvIQIe3
	 rdNznmSSaFQMyreJqpS8ls7M8DhPhMRind4AjIqBAz5I+1ESKN3kaoFi4L10AR/obAH+N
	 Fe2Mbqu4w4kk/8vdZr1YIO+VCEs3X8aoMRxLPiPxeRoxAob31D0d+UtZ2GNVYhvIq5ffI
	 jWbnI6U3/NWDQxtcsLyXsauc3i+UcEEmR3LN4BB4E7bNzCvGSWZiq80+laD3ifTa/Kem1
	 H3o4XWd40uuITCjoRow38H7Uc9ANzADevDOPBiXRxFgM/N7FVYQx/yLODztNIHzzzKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299624;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=85Ru3s+kUF4/ppJNQ/LYfrWEmYs8BaO0OLHZYzalMqA=;
	b=zSTyWzsdJRQiw2NjwSzzoc44q4yMnJ5phMggrG/pDe7xdzg09u6d5sxAXqhkPMEfgbmy
	 Dg4JZ1//vqUHKHf0E+/hSxlKOvgFG+EMmiDNprJIfzBvzOzRnqFwfol20gY3YHTrxbWjC
	 i9deQI21nRTcR5Cce2ked/UXlNXXjUahbUkF8GvzgFp/BxCm1irXow4lzTJsyhpJOsEnL
	 ZwwR6LzhVLY01LWcYhUip2GPaVP6ew9UszEbKnI9kTQ++h33KcixQvS3EtDP/GWDk21Fn
	 jsA2s8xP+lYoKoamCi9gmSZTtR6BX5R2xX7X6QYhcDdX1juoRZ+XeUWdZU1UKXYOgcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BThUnkuV;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A043606A33D
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 12:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A043606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BThUnkuV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796299624; x=1827835624;
  h=date:from:to:cc:subject:message-id;
  bh=rZuYbJNf20vZE7nih9M+dODdAVXvxjK8dsFcV9RkRds=;
  b=BThUnkuVbQHFVfxWr+lifzk2VZ5yWOQirCNMrLp+a3KckQwOcGlG/W4J
   Vss3wOWLzJMa65negEKNq/tW1uMUYN8sdq4zVEMjdhVB5VY/wpEZDCWMh
   9Qg8WsgkGgquFrgrjaMgRYULaqbYoA6X7nj0dB5tDfBSuz8d/Hf/W2CQ+
   0RzAh9f8TBTJjqu30H5sM2lEyHwB9vFWdQtBHvKBXMpn4T38l56EGDzoh
   tFcIGg2zDH6X+wEBaAMeAP18o+DGSaM2v9bXLA26I47RIsMhHIsXEMBnO
   0MAbPdXXT6VzIMNNZGnNMnxFc/mMhpmfl79QuD7yL28qSQpI48U6KZ2pd
   Q==;
X-CSE-ConnectionGUID: GzAvTbczSKyJffjV4xVcAA==
X-CSE-MsgGUID: CyJx0ODvStu0DrkmlkCi9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5993"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5993"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:07:03 -0800
X-CSE-ConnectionGUID: fE+Y4FkQQ1OkKg14BvlHwg==
X-CSE-MsgGUID: d8QJnKgWQ/2lpE3s7AjCrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14303498"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 03 Dec 2026 04:07:01 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ5aV-000000003j0-0Ep6;
	Thu, 03 Dec 2026 12:06:59 +0000
Date: Thu, 03 Dec 2026 13:06:56 +0100
From: kernel test robot <lkp@intel.com>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>
Subject: drivers/gpu/drm/panel/panel-sharp-lq079l1sx01.c:208:9:
 sparse: sparse: Initializer entry defined twice
Message-ID: <20261203125746.nkWhLhNg-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 306e6407ed96ca3dcae5e3dbec8cf207ea33fbee gpu/drm: panel: Add Sharp LQ079L1SX01 panel support
date:   1 year, 2 months ago
config: hexagon-randconfig-r2305-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203125746.nkWhLhNg-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project c81a35549c5c976f799dc394e6eaf41da1ff2f64)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203125746.nkWhLhNg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 306e6407ed96 ("gpu/drm: panel: Add Sharp LQ079L1SX01 panel support")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203125746.nkWhLhNg-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/panel/panel-sharp-lq079l1sx01.c:208:9: sparse: sparse: Initializer entry defined twice
   drivers/gpu/drm/panel/panel-sharp-lq079l1sx01.c:209:9: sparse:   also defined here

vim +208 drivers/gpu/drm/panel/panel-sharp-lq079l1sx01.c

   206	
   207	static const struct of_device_id sharp_of_match[] = {
 > 208		{ .compatible = "sharp,lq079l1sx01" },
   209		{ }
   210	};
   211	MODULE_DEVICE_TABLE(of, sharp_of_match);
   212	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
