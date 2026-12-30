Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798665874;
	b=KMHKbSp6qln97A1KRA1iDXvNYPaEb0wfmVwK8+A2YkrYNIQ0KszXYoYzvITA4sZDoboD
	 Pna81m+eEAmvFYdFZwxUfstwo3sh14rYSTTImRFQpHGLr0uvKAXw5xvAwpZ2eneAfbIZs
	 HQjh48Kybq6CrgNy/uMRoA3Ww+al9vbtJ0gGOVJwnSUSpxNN2HuESsPmCgtnUfMUsJ6PB
	 glbL1+aO7maD4iGZlwS8SLVhPfGKNrIItK8ZIxQOSOTmuJmk/NamipZgV4PcJrE0hLoiU
	 7pzgu5Ld4ngp9isW3cxyO2HPJdBfWdVv6idqc6Dt+yh5jxjWgTXhCX708x+L7wRvsuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665874;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=tvOnAZdu02n4N40jT7vwgtpraPgGuB64Wpqu+TBqs2M=;
	b=ZjIzDCw3DP1cewVNYMt4s+jD0/zkhyTGvN9gl2F2ci5kV8XzNr4rPFQUxmI/cdSi8KqF
	 Aqynmf8c1g+PLYhLWtfMW4HxgwqxS5HydCKXdsOm8xjWYKwAhD8D3//JsB+zWjOfyoX8f
	 40GiPSZTURmcn4KQMUyJCk/FuNTgcweXpGNbvx93Wddc5ILSICG6If7+d2ITo/0xyPx8x
	 IRcrZaSV6ROmHtcsfMnhDrK9c5k3b66d17Gvf3p0hEsf8AJUNugyki5AkHnp3Vqdq2hFA
	 SMHd68eKLmmMqc3ivNla5mzYGylb9H/kbAiMa3yMYWjH77p/bfdZ/1QTqi+pbnlH+UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lqqwgogr;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D8B606A31F
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 21:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1D8B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lqqwgogr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798665874; x=1830201874;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=tvOnAZdu02n4N40jT7vwgtpraPgGuB64Wpqu+TBqs2M=;
  b=Lqqwgogr8UdXbnqgZyIK/oTM1aUwcVBc/wrh7YZDnJjkSsWxmPCvIDcl
   c2VR82f2/0IoDb64i3GVzVDARXZXgfrlUx9W/3cm6y13maKbQAJhlA/vF
   R+aGtq5LOH8xYfEyjnat7Xny1fvDMeo4qDbHvGKwiDHaHYiIazTarJlYe
   jn3Y4HvzB4k+3yYKsASvNw1UMy2Y8Dr3g5MO2TUOj0BdJ6y68igYupji+
   L0BUnJYdALMMuRN3W09gYnwPDx8H0hzHmheESGPJ0CP48SYhbatwHx1v3
   k2vEXrszwjHG68ROZswbz4OpA4sWwc7AN/dfz9719Ayzb8lrK6zxkOu1k
   A==;
X-CSE-ConnectionGUID: sdrnef3vSn6vpiBE3qc98Q==
X-CSE-MsgGUID: TqGRT2Y+TY+m0F+NjZxvOA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7613433"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7613433"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 13:24:33 -0800
X-CSE-ConnectionGUID: SAs2KZxXSVSZn6c1Uz3fcg==
X-CSE-MsgGUID: qDk6rG4HTeq7pQdwCNDlEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22728762"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 30 Dec 2026 13:24:31 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj19o-0000000003T-1WO3;
	Wed, 30 Dec 2026 21:24:28 +0000
Date: Wed, 30 Dec 2026 22:23:53 +0100
From: kernel test robot <lkp@intel.com>
To: Hui Zhu <hui.zhu@linux.dev>, David Hildenbrand <david@kernel.org>,
	Xu Xin <xu.xin@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Stefan Roesch <shr@devkernel.io>
Cc: oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	Hui Zhu <zhuhui@kylinos.cn>
Subject: Re: [PATCH] mm/ksm: use u64 for CPU time accounting in
 scan_time_advisor()
Message-ID: <20261230222203.vHAaFQOE-lkp@intel.com>
References: <20261230085430.101682-1-hui.zhu@linux.dev>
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
In-Reply-To: <20261230085430.101682-1-hui.zhu@linux.dev>

Hi Hui,

kernel test robot noticed the following build errors:

[auto build test ERROR on akpm-mm/mm-everything]

url:    https://github.com/intel-lab-lkp/linux/commits/Hui-Zhu/mm-ksm-use-u64-for-CPU-time-accounting-in-scan_time_advisor/20261230-165430
base:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-everything
patch link:    https://lore.kernel.org/r/20261230085430.101682-1-hui.zhu%40linux.dev
patch subject: [PATCH] mm/ksm: use u64 for CPU time accounting in scan_time_advisor()
config: openrisc-randconfig-2200-20261230 (https://download.01.org/0day-ci/archive/20261230/20261230222203.vHAaFQOE-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 15.3.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230222203.vHAaFQOE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230222203.vHAaFQOE-lkp@intel.com/

All errors (new ones prefixed by >>):

   or1k-linux-ld: mm/ksm.o: in function `scan_time_advisor':
>> ksm.c:(.text+0x131c): undefined reference to `__udivdi3'
>> ksm.c:(.text+0x131c): relocation truncated to fit: R_OR1K_INSN_REL_26 against undefined symbol `__udivdi3'
>> or1k-linux-ld: ksm.c:(.text+0x13ac): undefined reference to `__udivdi3'
>> ksm.c:(.text+0x13ac): relocation truncated to fit: R_OR1K_INSN_REL_26 against undefined symbol `__udivdi3'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
