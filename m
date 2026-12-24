Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798151173;
	b=gBjg/AsLpxkHyaJ6vTCcoIRLmDnViaFwzalauWTQjR048jG8o+3uTw4no1adOwcd+kiw
	 FmHuJ4kxp+uO7t727/r9XWtvns+72hF6X9SRb/peHmknu3P+Ew80nPkozJc41yLqqyA6h
	 QoYQ4v+85MAkjzduEmrsKlQO65Y2rI3yA5Bim3/FBZ1mPB4PU8je4JiekepANhcD2iqIO
	 VVuq1A4kZwXyim39h8tKcpFKVq/okCkUcLBHCR8HMENRaARy+ijXAV4djr7KttJGCn18q
	 O35rFNflEvV6vxfTgibJObQzCi6Y2Z6y+Fuftar7Z2U1CB8Eyv+dGZgfivyEMgV/fBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798151173;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=w+9SmUvo4lAMF+Ttqw6efw6lgUIoM4lYz0rwH6tnUh0=;
	b=FQghNBxgQR7ENqBuX7gO/lMJXmmrqaz8g4V6nLhM90izW7cI/AkeTnfdpL3xGi0WXpe8
	 h00ckqo0t1wh4yrqOu7EtUx6iOUxkh8I/hXxrKm0L7WMCWxhXkWNeGg3FyI2GTlvEzBvG
	 oBGaF/Ie6TX7IR4ZLfyu3RYLWPkxospPDvQxjOomyuNJHZ/hJxvej5GTqBcf2Q0svd+eZ
	 vd81J5PN2KeXqh2FAPtUiGbSr+reIlMKxQ2mutqIPJQWwJKR0Q67x/tP86U+CyiSCECl1
	 cnQ0qQOaL4UkP3m7SVls5SO5RxdnAzG93vqNtyZ5jgJxyZInQwW9mGbAR0neD98SjaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DOYC+Okf;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2A7606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 22:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D2A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DOYC+Okf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798151173; x=1829687173;
  h=date:from:to:cc:subject:message-id;
  bh=w+9SmUvo4lAMF+Ttqw6efw6lgUIoM4lYz0rwH6tnUh0=;
  b=DOYC+Okfx550Jj9cjC/SiHiWpob5R2GOIyA3DJxLUKaHN2e4b/Rtxn15
   cx2M6XW3DuoxzfgP+gYi1o0aCsKXurxJcVMrH+1VbEGtMW7pLn8ebfP20
   ujD5YIV7AA0PCtpKkX+tU1MnVz3QBh9ChpMwGJFGck6D592FULaRLqG8i
   OLS7F281OfUv9QfpSNRjoXa08GOaqLgf6h+9PPFqjFBxubMqobwyJ/4Vw
   mGeq/k01uLLde1i6rh1pd7WkdpbmqrYBnny+di+/gm+aAiU+e45dj71+O
   oRTcS7XjPP9rgOh7gA/JbMjduf6CSWaOua14fMpluPGd3Ah4s9hQZlDO/
   Q==;
X-CSE-ConnectionGUID: /hugP7fQQBuhv927BPp9PA==
X-CSE-MsgGUID: hqUxGObnSIKAsiPra7j/ow==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7274232"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7274232"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 14:26:12 -0800
X-CSE-ConnectionGUID: //4DkYLbTpmwSU8sWHK1Aw==
X-CSE-MsgGUID: 4eFdhiqfTEidObtKh8IwyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19925554"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 24 Dec 2026 14:26:10 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgrGC-000000001zv-3Dgq;
	Thu, 24 Dec 2026 22:26:08 +0000
Date: Thu, 24 Dec 2026 23:25:36 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 1/1] kismet: WARNING: unmet
 direct dependencies detected for USB_PHY when selected by
 GKI_HIDDEN_USB_CONFIGS
Message-ID: <20261224231758.OsocWGqi-lkp@intel.com>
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
head:   c0a5051a72853684b8d1badb447b68bed00a3f92
commit: adb016dd5328f53cccfabd3af74fd1be9ca02fad [1/1] ANDROID: GKI: Enable CONFIG_USB_PHY for usb drivers like dwc3
config: arm64-kismet-CONFIG_USB_PHY-CONFIG_GKI_HIDDEN_USB_CONFIGS-0-0 (https://download.01.org/0day-ci/archive/20261224/20261224231758.OsocWGqi-lkp@intel.com/config)
reproduce: (https://download.01.org/0day-ci/archive/20261224/20261224231758.OsocWGqi-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224231758.OsocWGqi-lkp@intel.com/

kismet warnings: (new ones prefixed by >>)
>> kismet: WARNING: unmet direct dependencies detected for USB_PHY when selected by GKI_HIDDEN_USB_CONFIGS
   WARNING: unmet direct dependencies detected for USB_PHY
     Depends on [n]: USB_SUPPORT [=n]
     Selected by [y]:
     - GKI_HIDDEN_USB_CONFIGS [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
