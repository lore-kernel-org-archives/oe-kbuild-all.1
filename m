Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580675;
	b=pHYw93GNGVf1JU3yOxZll0Ve/+VCZMIDiZjoH5/D4CjG2euRDz7DKUt1IHHPcoMEKgWO
	 WFEEffp4igZ/z2/6bzxm9PnbfcpPASNzzxxhvvgz1devcuLH5SoKQohRTQ3C0fO2Wxi7X
	 EWK+MNt+zygKkJwztVYsTvy0/dT/9aYv2gx0GdWhR1ENgiU0ySku9iqBESdP5eiH9FQTW
	 5MJLJplsTmY1Bo9DvDBGf9Rz7DSkBbKLPS+uvoPPP/0OkyA/UvRJqUxwFwXPT41lgLHEt
	 yW5gJBOJhB5SwrK1+E7cEcB2laSEgxN4vPivP0RaEd9wqJgrYGo+DzdCtHPvOFp7Mnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580675;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=k17Bmst7HJGhXnrV3JEEslAyjvf209xWopJQS6yUazE=;
	b=unZIy97gnByzATSAfAhN7DXw43QVLJzx/7hVDQ9+UdLIDq3WaDitszFxHHwqIvZy9nf+
	 E35OCkng2wLVzihDpmd9oUiaQS/kdbFcFYdQvko9ge/neOGJg9ZXy4WUMXRuLxCWrsK2O
	 cOtmAw7VqzenXWUw7UZdvg3OdDybIVJkpPRcvxuL2ygZsJs0ee76d3u4F5nEUvZM4FiEM
	 MWltZBe3gj7zBO403BvgwQ36BzbhIAg91nQjptpT+8ppcbAXj6T/GZ/PaH2DxRj+h1wY8
	 thKbtL15qrLRysWS9d7sqE+eefrWVsPHA0LMTGqtgRhLG+qS5TsAw6onoQNgn5k/YnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=afirINmv;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98720606A32D
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 07:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98720606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=afirINmv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797580675; x=1829116675;
  h=date:from:to:cc:subject:message-id;
  bh=k17Bmst7HJGhXnrV3JEEslAyjvf209xWopJQS6yUazE=;
  b=afirINmvGPUrUkWxIZBMVONbrzHrhxxm+84TQb1knWunFvoTeU2/jMdd
   YKHhhfGGfmp+55s3upSV1BvYu9wNYD00XWrumgta4mlF89tauiZRKxHd2
   eELLfV8H/FsSP9k93pBiryT0v85R263utyRZQUjuZ8HxP58vxJYk9aAdI
   KHd5kVyZ6QfaEtgSKYUDlRrHJCi+AJK+9WSxT3KRQpVDQhrKB+sSUlu+e
   oC/d1ULmXHOsAQWbumMLC2A6xumWn8pVectCMQOdleAZU4EPscNtxBRSG
   6OcZni4AQdD/tsf+53Fuve6XnFt7Il4jUogKk/Cb5+8Xt5Kb1uGNoIk75
   g==;
X-CSE-ConnectionGUID: OYOQKMK2QjunYojPLHHL1g==
X-CSE-MsgGUID: 95gpPQlMRJen7JOAXdnfYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6739041"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6739041"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 23:57:55 -0800
X-CSE-ConnectionGUID: fW3AGshSSVayHeC1Y2N0HQ==
X-CSE-MsgGUID: vVJiCKh4SIGx9Nn7l92D9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17944905"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 17 Dec 2026 23:57:53 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeSqc-000000004V3-3K2V;
	Fri, 18 Dec 2026 07:57:50 +0000
Date: Fri, 18 Dec 2026 08:57:38 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 1/1] drivers/tty/n_gsm.c:4171:
 warning: Function parameter or member 'dlci' not described in
 'gsm_modem_send_initial_msc'
Message-ID: <20261218085003.N7rU3Gof-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Seppo,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   68a8c127e312f55f187c78494afdb6f8b3d92c67
commit: c36785f9de03df56ff9b8eca30fa681a12b2310d [1/1] tty: n_gsm: Don't block input queue by waiting MSC
config: i386-randconfig-2004-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218085003.N7rU3Gof-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218085003.N7rU3Gof-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218085003.N7rU3Gof-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/tty/n_gsm.c:4171: warning: Function parameter or member 'dlci' not described in 'gsm_modem_send_initial_msc'


vim +4171 drivers/tty/n_gsm.c

  4159	
  4160	/**
  4161	 * gsm_modem_send_initial_msc - Send initial modem status message
  4162	 *
  4163	 * @dlci channel
  4164	 *
  4165	 * Send an initial MSC message after DLCI open to set the initial
  4166	 * modem status lines. This is only done for basic mode.
  4167	 * Does not wait for a response as we cannot block the input queue
  4168	 * processing.
  4169	 */
  4170	static int gsm_modem_send_initial_msc(struct gsm_dlci *dlci)
> 4171	{
  4172		u8 modembits[2];
  4173	
  4174		if (dlci->adaption != 1 || dlci->gsm->encoding != GSM_BASIC_OPT)
  4175			return 0;
  4176	
  4177		modembits[0] = (dlci->addr << 2) | 2 | EA; /* DLCI, Valid, EA */
  4178		modembits[1] = (gsm_encode_modem(dlci) << 1) | EA;
  4179		return gsm_control_command(dlci->gsm, CMD_MSC, (const u8 *)&modembits, 2);
  4180	}
  4181	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
