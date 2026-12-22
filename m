Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939001;
	b=NNnynY5hR0JIiwqjCi7VsfQNQQjI261yhGf9aBSlRsgYuN/7Lf3ACko04KRDlv6o1rri
	 0Bh4IhBzk+886vnuVM0chTAVz761Naku143LlcsnaW281BHl/3nz9YgdapNWquuz29GwR
	 b5CrN+TFY0CWM3YZADAEQav3wVpoARCgntHTL95CC+/ZY6r61BHvl/oJDPFJuP7f+JXLA
	 HLiirxnj5PkX44KBT96TSzuj1FV1CMHx9RP9L0ASG+ou8zp0sM1ZN4MUdueD+x1+PKJBK
	 RH3P3+6hfwrbBL0oxt3OrSaLBT/z0t2ZexQQFwn1BeUifc/UOKE1ohgi8hpEfSLLVyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939001;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=1ofXn2orpSB90Nt4KjoiIcnkU7AJghqtV7jVWWAHSnE=;
	b=ddjUbX75LSnPwrmstHA6bLdqJ8saRyRH8SY0vLrB6mBLq/6n1uvgyHzMfIgwBL9Inq0i
	 gZmGkTFQIczn6raHrxlWqtEIkJImhdryRElm45YRYmuM64BUzd4+7mRh2wqvu3ug0KuV+
	 j3waLl7wAX5F5/RRH1jkRihaDLlIy7JmxsQZLncgX6uds9jLd0n4DiN3e/FyAnBRIWhmO
	 h1L7eR0bFrp0rWZYc83OSqZtSDkDBc52NGNFx7JPLl2PGx08TU+9BK39+3awXXSeNINZU
	 pcRvOD3rCDLSutTrpsqgn0XGdlVP5SpvRXuSQSRsTgphiCqR8qlPfQGxBfBxeWMTpkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dYiHJgJf;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D806E606A338
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 11:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D806E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dYiHJgJf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797939001; x=1829475001;
  h=date:from:to:cc:subject:message-id;
  bh=1ofXn2orpSB90Nt4KjoiIcnkU7AJghqtV7jVWWAHSnE=;
  b=dYiHJgJfzSyI11cvOd5eQD7v0lIHiQKe8wjz0W2/ircWfFfPx+bbKY80
   CNvI79Ta/c7jVqQ58qFynB9VJgCUwIekBOeQ53YKCzYtCtvE6s7b92qSp
   iTpUob3D90nj+AKsocXKo8PHFQ9N9O08zVLd/vV1Fon+tawELlnWadTGb
   NTxCqTqo9gfcP3lm8/SnxS/E6jERstMHT25x935RLxkwc+S5xrRpjLwb3
   vk+kkBgTOD/qEm/F7BzQ2qgjV0rmrr319P3XaEf/B/3OdvVfZyi9zhyJU
   xeBkRh7hx3EfquUJGwTdlnFoOsooF9dKeQezvHfe3y0B4Y1V1S9EsE9Aq
   w==;
X-CSE-ConnectionGUID: DFf5TNk2TpiZ7dUCeGxpdw==
X-CSE-MsgGUID: nD3pe2LnRZSXA/aijs7CLw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6644727"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6644727"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 03:30:01 -0800
X-CSE-ConnectionGUID: HatF8DiKTBy9uh2+/YcsrQ==
X-CSE-MsgGUID: 5f0sxIGXQiaEXM286mpeww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18737223"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 22 Dec 2026 03:29:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfy44-000000000oH-0ieh;
	Tue, 22 Dec 2026 11:29:56 +0000
Date: Tue, 22 Dec 2026 12:29:54 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 1/1] kismet: WARNING: unmet
 direct dependencies detected for DRM_MIPI_DSI when selected by
 GKI_HIDDEN_DRM_CONFIGS
Message-ID: <20261222122901.nwv2Gwnq-lkp@intel.com>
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
head:   83e61af78a91f6739c14cd2eb99dffe1daeead00
commit: f7fba40921f00bc7b43021aee0efa8c7cef35601 [1/1] ANDROID: init: GKI: enable hidden configs for DRM
config: arm64-kismet-CONFIG_DRM_MIPI_DSI-CONFIG_GKI_HIDDEN_DRM_CONFIGS-0-0 (https://download.01.org/0day-ci/archive/20261222/20261222122901.nwv2Gwnq-lkp@intel.com/config)
reproduce: (https://download.01.org/0day-ci/archive/20261222/20261222122901.nwv2Gwnq-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222122901.nwv2Gwnq-lkp@intel.com/

kismet warnings: (new ones prefixed by >>)
>> kismet: WARNING: unmet direct dependencies detected for DRM_MIPI_DSI when selected by GKI_HIDDEN_DRM_CONFIGS
   WARNING: unmet direct dependencies detected for DRM_MIPI_DSI
     Depends on [n]: HAS_IOMEM [=y] && DRM [=n]
     Selected by [y]:
     - GKI_HIDDEN_DRM_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for PINCTRL_EXYNOS
     Depends on [n]: PINCTRL [=y] && OF [=y] && GPIOLIB [=n] && (ARCH_EXYNOS [=y] || ARCH_S5PV210)
     Selected by [y]:
     - ARCH_EXYNOS [=y]
   
   WARNING: unmet direct dependencies detected for DRM_KMS_CMA_HELPER
     Depends on [n]: HAS_IOMEM [=y] && DRM [=n]
     Selected by [y]:
     - GKI_HIDDEN_DRM_CONFIGS [=y]
   
   WARNING: unmet direct dependencies detected for DRM_GEM_CMA_HELPER
     Depends on [n]: HAS_IOMEM [=y] && DRM [=n]
     Selected by [y]:
     - GKI_HIDDEN_DRM_CONFIGS [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
