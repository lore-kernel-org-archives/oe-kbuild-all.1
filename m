Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441009;
	b=Ad0q02hU4gilDxdUwss4u9OpvtuWaifDFBtJ/3iI/r55YWYqn14cPHG6OnX0HVBwYUcd
	 7yqFJfWWcCgzMGZfbiw9ko8rtdnkE8YFyJp3YLdMnExktnS+mnwzG8uDM2/hRrs8X3H8A
	 4foW1IyUX35ygUWD7/SnGXAOFvWX2SgdjeYkPJ5Q83NuhSo/ynHgEMQ2EQIgb42hrldEU
	 tPdUA4lPCBdRJxhmq190yfgr34VyobXHklYWtvKPiFZo6SsdXsxBOjmUYYToeQgi5XUw0
	 EtbgfUAVums76Lx1XZiAM0eSfupA6lXYOoJRuVNvoakbEZkOUOZYiz7rX6BiC+MUD/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441009;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JY2Ol4452q7YxSH3zqyTHvUZcORlPz87Tr3WxiL6t08=;
	b=wHrOcvOyKNMRvQfdWjvAARNem82iZNtVN0M2rkq2T+KgGkrvQVPJhPeYzMZMWMDjQxuI
	 jnFY+c6tU893fzFPuOC4+zi180XQgU9pD7wdbjWLgX3Jbd5G9ioQMkcbNl+2jLjqohra0
	 YOgmapnhzSZWJfy6IwBT3DjsUas5dcFzi+u+MW2wpHGsb6wS//zMgauBHGYIEzGR8z8KK
	 1527YidGs+/I16oPL+ASXf9YHaayK7QolM0LOH4c+Ria1S8UsyBl7hut9GwP9GrvqbkHf
	 FnVx5MQ1hIYdNzijr5/Q+TP3Gj5Edh+tZw/U052oYMdMpiLiVZaZDO/U+SDFWpxM2Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cQOQ2Stw;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 299D6606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 17:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 299D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cQOQ2Stw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797441009; x=1828977009;
  h=date:from:to:cc:subject:message-id;
  bh=JY2Ol4452q7YxSH3zqyTHvUZcORlPz87Tr3WxiL6t08=;
  b=cQOQ2StwoVT7jPzTlcI7b+WqxOVpkTaWPzF0Px6rKTcJbWGCdSlP5Kpu
   NkEIcZD7bMJMPaxvu/uSHWvW3Q0kFMwor6Oi8QWXy3yupgoz8ceKHT+1A
   DF3poWvAW/39QLSgWjFtg/pSim0RP9XGfx1OzO9TlKdPT/GvTRYl1dfcf
   m11ryfh0nEgZVTDzAL/jbg8ZZGCckA2Hl/wCRhYQzbI58ck84fgQiINvq
   jKkVChjy24LHzLLe/W1Dq2GozIZPmZlP5MaOAUEVITqLEvc5S72F2C51j
   Nr372HA161e9VfI3Gg6M8NlatuogtoGNUE0PaHHdl3i1TlaxbWpVbWQMF
   A==;
X-CSE-ConnectionGUID: f/YQX/6qQPa0obRWsnDF3Q==
X-CSE-MsgGUID: P0eEo5tgQaKITpABU127hQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6581141"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6581141"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:10:09 -0800
X-CSE-ConnectionGUID: RNztPtCvQL2is8JeaPcNGw==
X-CSE-MsgGUID: 2DIuMb4ORayYZrCKb179+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19384217"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 16 Dec 2026 09:10:08 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdsVx-000000003pD-2oaC;
	Wed, 16 Dec 2026 17:10:05 +0000
Date: Wed, 16 Dec 2026 18:09:05 +0100
From: kernel test robot <lkp@intel.com>
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [vireshk:virtio/msg-dnu 3/24] Warning: Duplicate compatible
 "restricted-dma-pool" found in schemas matching "$id":
Message-ID: <20261216180525.eQchBkCH-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vireshk/linux.git virtio/msg-dnu
head:   9faf9aea0107f1e4a36383055801aa9717fd40dd
commit: e10b379a8c8f07e2f47ce34dd6e85cdf6cf18d1b [3/24] dt-bindings: reserved-memory: Add virtio-msg DMA pool
config: arc-allnoconfig (https://download.01.org/0day-ci/archive/20261216/20261216180525.eQchBkCH-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216180525.eQchBkCH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216180525.eQchBkCH-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: Duplicate compatible "restricted-dma-pool" found in schemas matching "$id":
   	http://devicetree.org/schemas/reserved-memory/virtio,msg-ffa.yaml
   	http://devicetree.org/schemas/reserved-memory/shared-dma-pool.yaml#

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
