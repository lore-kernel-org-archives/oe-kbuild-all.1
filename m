Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872066;
	b=YAGRHPPEvXQVoUhDQGkS2M6vM1ZQc/CHAkv0CqLeIxOGpAJgIwbbw5VqC0Zf3iOqBvl8
	 cvEpD2VfeECtQIT8AQbTM+ujiqtVpLGli84Ru+xn3PPVCR6s4ikLYUW1CAICpwiUvGiiS
	 WrcbI7W1kI9rKMVdiF4ghglgwftffWUEx1cyFXDDmNWuYkfgvIS/ZANx5ZSF32eqFS/t/
	 O+BsrwUw4If8UMNC+NJt0xjVetuvKXvp+HOcmvgncWmF3x8eP+jWxj5e/husuY4Cdu5T1
	 +zujsENZanSf5fzXnKzehj1WfM/79IT+/yzMXnaeSfBGHQdNUj46uljQUyg1rOu0AMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872066;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=XImjrNTGBbOrK+8jKThaQfmO8HmCEQmL/x/FXx6fxPA=;
	b=xGyx6Yg/8anbr6YGX/uUrGcoYTsm3CvaCrABAf9sCkT6CS9NGUTrjYZimCx6ZwtukcC4
	 YJF20a/wnanG0GDFXkML0nUmzOQz6ar/B3H0MYfQeNZt7V3gofFpTPh9rZHRmrgFHgMCV
	 Znv33iTZNqtGRrv1XyBinslKKkGpLKSTT1M+sDcXPIpnPfVU9eS8zU2RZ1tX2PAR9SunH
	 oAjP1ZAKF3UzX2ZocIoJ1wufw1bZmeBc8aGxncrhTwtTOAlvd1eHpdzE0OGH2SIU19QWY
	 y4/P/mfBXROZ42UkScwyDBxSneeUf8ZTpsek+H9g3LftwzFFsz5Ocx3A/NAw0zLAAyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SofheXtG;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37A5606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 06:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E37A5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SofheXtG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798872066; x=1830408066;
  h=date:from:to:cc:subject:message-id;
  bh=XImjrNTGBbOrK+8jKThaQfmO8HmCEQmL/x/FXx6fxPA=;
  b=SofheXtG5v6kz/VvaNss3PPjR74c1gJjDjMI28sD6MsrIu5IauloIktu
   hbnU70P0ecS/MplSqzqMb0B2HlMFzmJgtsueyRJtuFoSacOoShNYqk1fV
   TJ+73FPD1c1mofpLqawuVBvrNSgm5lSSeJ932AjxichkbqFQO7RytvkZM
   vCy7JAMERRXhlV8GW+HYQtI8I4089rVOdiIsaTB8VoAuqKZBJwR25B6u0
   XHHQWwt9tRu24cC8kpg7KzRO68tokx7cP1TOlYOx1mpUDSxt3+rQDlotg
   8xUU/PFC5YSJ6D3HtO6VEnhaUUgldpp3uh/UHy1pJCerRRbTVbfc1Ci3t
   Q==;
X-CSE-ConnectionGUID: nqT4FMQNSrWbLRSTkSAbyw==
X-CSE-MsgGUID: V9I3LKWpR6WqBfe5VCFLkg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7645597"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7645597"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 22:41:06 -0800
X-CSE-ConnectionGUID: vLvXefAeRoaYyXMYLZ9oVA==
X-CSE-MsgGUID: FgpT8GGLRpOHVPWJ39kx4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="22929861"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 01 Jan 2027 22:41:04 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjsnV-000000001AF-3C3V;
	Sat, 02 Jan 2027 06:41:01 +0000
Date: Sat, 02 Jan 2027 07:40:47 +0100
From: kernel test robot <lkp@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bvanassche:thread-safety 128/612] Warning: fs/super.c:158
 expecting prototype for super_wait_ready(). Prototype was for super_lock()
 instead
Message-ID: <20270102073623.5kHFsMuC-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: 38565c16a42657494bcad36b855358e5e65b8f28 [128/612] fs: Call down_write/up_write/up_read in super_lock_excl/unlock helpers
config: m68k-randconfig-2200-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102073623.5kHFsMuC-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102073623.5kHFsMuC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102073623.5kHFsMuC-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: fs/super.c:158 expecting prototype for super_wait_ready(). Prototype was for super_lock() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
