Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048357;
	b=VHpjWa/MEJLF3xTsWzL09lt8kvwIieHWAiNQFPTSwPcVv1eMKtju8Sm8STpolXTzEh72
	 1mqNWnrE4cb9aQxAe1qv4vG5MnnSa9pvbhD14IEeg0oK+zXgwJB4InKF9Vb3PDJveB+7n
	 qGtJ9zUfeuk0QvfSdVs8bbcHDN4wBbR2IF41uUulJMW/L8jwtfe7DHCPPulYpqKSjIL/L
	 hjA3io9AewGXHY08ySsL4gOo/8Z3Vd75Lflhtr03jVce+KDxYrcCTAmLtG2V5XTHBWNS/
	 aiN8MuQ7vLu5OATjYUONaq+IJ/wwjVjHCrSMmj7x7zV47TDHucKlZY9R0YmgyFIfAww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048357;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jgyKNXG1x6ypEse6D/oCeSfTaUA6QJu5ZRj6FTqNkss=;
	b=kRllsStyW0jvQjbtCw0nkTjNhh4fiPR5QUBPna2e/h+syR0EwWB5sywDdxTvc2XFt3IR
	 kTqpYbOu778k8RYjaxLWV9ZD88imuESv0IEXX8pbFadYhwWkGboONq+7Z0Hp6oDJXDikD
	 SrdJDLrsyy8v8wJbJtFgIvfsU+GfZLHCeNPtrQFnBphsR8AxDB9imzwIVCKDrTn+QJz3Y
	 c3J35ifmB3z/gTbbSUVqljjVAYcPldcTyhBBtJ/J0srYqlB8U0Azu8bbMgMyYDWvfYumC
	 XYnXFyUEfIhJIR4A49XiygBCLzvgK/IvPCj1pt0RZ8/7QyyXqBzPq7G2OIsEE0fWdUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cWz+W7p4;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F8BE606A31C
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 14:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F8BE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cWz+W7p4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796048357; x=1827584357;
  h=date:from:to:cc:subject:message-id;
  bh=jgyKNXG1x6ypEse6D/oCeSfTaUA6QJu5ZRj6FTqNkss=;
  b=cWz+W7p48tBaISsW5qiY2rPJthrqmAYNKEHy/CwcNlB0SErKRmR9fJye
   8s01ZEWjUuI+0JE9TuHD0Qa0LxlpimM/wfXz/SwkbSu1FNC5NA0YrNGzt
   LWxtT6mnnoKzdAuYcfMGag6W143fArFTgbAc5YlzIsLGRSX5Sho9cZF6M
   W96/iyAAwpuvncHDARHshbOmW1FRHJFF3B+e5i60S9Rc6JT88ef0xtfsv
   Fo1hUHNJWVX4rbVTsutdVGxtrPqr1+RrXlyyUvww2llr3/e1QWM2ykNt5
   +g9WzJjL2fA1VM4AEi1V4YmLnDDKn/rOj9d7veyyWYxyoh5ECpAnIYSzz
   A==;
X-CSE-ConnectionGUID: mvSb5uvvTF2A7PaDP5K53Q==
X-CSE-MsgGUID: Cryo6v7nQSWfAue/4P+Z6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4885406"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4885406"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 06:19:17 -0800
X-CSE-ConnectionGUID: d+tK9TrhQ1ivLxmm2cufsA==
X-CSE-MsgGUID: OjY0wZgvT9uACJq1pL2oDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13251671"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 30 Nov 2026 06:19:15 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY2Do-000000001O2-14tO;
	Mon, 30 Nov 2026 14:19:12 +0000
Date: Mon, 30 Nov 2026 15:18:23 +0100
From: kernel test robot <lkp@intel.com>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>,
 David Disseldorp <ddiss@suse.de>, SeongJae Park <sj@kernel.org>
Subject: WARNING: modpost: vmlinux: section mismatch in reference:
 ssleep+0x14 (section: .text.unlikely) -> initcall_level_names (section:
 .init.data)
Message-ID: <20261130151700.81w2WJFn-lkp@intel.com>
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
head:   fe6ff8d5d675c01793b9f051d16055dd4aa75244
commit: 3fb2d124b64716f16355b9b722b2f062c0702f24 init: do_mounts: use kmalloc() for allocations of temporary buffers
date:   6 months ago
config: xtensa-randconfig-r2105-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130151700.81w2WJFn-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130151700.81w2WJFn-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3fb2d124b647 ("init: do_mounts: use kmalloc() for allocations of temporary buffers")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130151700.81w2WJFn-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

>> WARNING: modpost: vmlinux: section mismatch in reference: ssleep+0x14 (section: .text.unlikely) -> initcall_level_names (section: .init.data)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
