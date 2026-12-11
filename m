Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965025;
	b=wf87hJ1ZmqxgaY7yrCClUIpIFPQd/Q8P56ZpbNytzTMBTZDbMdRbj8NPAFCpfAj4nkoN
	 PrPHKz6m8dkf4+XzJVcBqyOeLOpWa7LHFMS6WstLdCZt4zFK37TdfujW8sqd6H27LwsrY
	 1x0NKYh1K1dZ345FUnaEekKqkcwE2zV9s73P4039c6aoMa08phNf5fw8x/WebvCFTsP2Y
	 ixQA8luBI8hu2OlnYcDdtc/+ZOuyL8QnJUbnE0fGqubgZtFCoE2aeyYiSDL+TcvW3QUdg
	 TFor+945n+nav5uDn8ZVnzJAujod8JJGmIonky30DlIyJcMSo6+775A2J1sS6Wjs2/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965025;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BxNE0ZNxoH+9IEjNDNGTxtu13QS1jDeiD45jtljSYQM=;
	b=sFt8kxzEgeS5ZjHyFnOvI6nfPLduO2FgFLz2RGrCvEeaPKg3kilSprzGRzDWRZRpiChu
	 m7Yf4elIq9ayE2w95wW9nE9/JDKR3GkNxIWsr0Fb9jPdjkpusOljIcmpOmusnG59m4hgT
	 COj9PxSCGYgEkHY8J/8gf+5wi7RPNNUWDXuqUj/MUf4jwuKEqBa5O/kDliSFcbXAQiLPn
	 2IkemvaRMK5rqAhlsIInVRkdn2VWuaCpHfzY4ybNnujcyeA5Oiyy9b2EWgFzs5PCXZvFa
	 rO9ZACOknwkb2LyJYtd1r/4chyuMJPG7x2yi8yR8F+Iy6t81Ta8LYcnAejEgrBR3kxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M312Vlg+;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED65C606A31D
	for <oe-kbuild-all@lists.linux.dev>; Fri, 11 Dec 2026 04:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED65C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M312Vlg+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796965026; x=1828501026;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BxNE0ZNxoH+9IEjNDNGTxtu13QS1jDeiD45jtljSYQM=;
  b=M312Vlg+og/JGAV1JTYI8viIImELueOxzvVqSdnQSkgw8fC8DBpUD1QT
   7vQCpF4BvV5uaLdCG8oolYzUCyNKe1fMeXEKF8mtUifjIYbrqNO817IYs
   V2QZDfqTHO/TbgG7fE7CT7XVca2y4/xJ6V0882GJJDGX8xmKLGbym/ytM
   qjWQYxiUyrjVlviXhKsXvdG4CzJAdmz3FKmPDQUc2V+h6voFg2MbSXwKZ
   Ue+MT4qL5QTQa1g7XOX6pCiIyd05coYtJ48yzXMpDztt0xqDGFDarfySp
   1veQIf9D2hYSO7ZJ7q51Vs/SlZDj/2dtzQGVn19MntwSw6XAgsWNA7KQJ
   g==;
X-CSE-ConnectionGUID: K4XLwcexQwCSOze7SyMMuw==
X-CSE-MsgGUID: j3yucAMBSRSB7TUPNLojxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5906570"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5906570"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 20:56:37 -0800
X-CSE-ConnectionGUID: M4HGvEDGRTK6Ursn551luw==
X-CSE-MsgGUID: Zc3h1VlcR6+mzEBiN5IO9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15539506"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 10 Dec 2026 20:56:32 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbsgH-000000008Pn-0LQT;
	Fri, 11 Dec 2026 04:56:29 +0000
Date: Fri, 11 Dec 2026 12:56:17 +0800
From: kernel test robot <lkp@intel.com>
To: Xu Kuohai <xukuohai@huaweicloud.com>, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Cc: oe-kbuild-all@lists.linux.dev, Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Puranjay Mohan <puranjay@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Barry Song <baohua@kernel.org>
Subject: Re: [PATCH bpf-next v2 3/3] bpf, arm64: Remove instruction sync when
 invalidating freed image
Message-ID: <20261211124145.UvIgFAdW-lkp@intel.com>
References: <ab1180edf5f7b1292ad730016ad70ad5324e3279.1796919881.git.xukuohai@huaweicloud.com>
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
In-Reply-To: <ab1180edf5f7b1292ad730016ad70ad5324e3279.1796919881.git.xukuohai@huaweicloud.com>

Hi Xu,

kernel test robot noticed the following build warnings:

[auto build test WARNING on bpf-next/master]
[also build test WARNING on arm64/for-next/core bpf/master linus/master v7.4-rc6 next-20261210]
[cannot apply to linux-review/Xu-Kuohai/bpf-Defer-instruction-sync-to-the-end-of-load-time/20261206-092342 bpf-next/net]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Xu-Kuohai/arm64-cacheflush-Avoid-migration-between-ISB-and-sending-IPIs/20261210-162957
base:   https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git master
patch link:    https://lore.kernel.org/r/ab1180edf5f7b1292ad730016ad70ad5324e3279.1796919881.git.xukuohai%40huaweicloud.com
patch subject: [PATCH bpf-next v2 3/3] bpf, arm64: Remove instruction sync when invalidating freed image
config: arm64-defconfig (https://download.01.org/0day-ci/archive/20261211/20261211124145.UvIgFAdW-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211124145.UvIgFAdW-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211124145.UvIgFAdW-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: arch/arm64/kernel/patching.c:193 expecting prototype for aarch64_insn_set(). Prototype was for aarch64_insn_set_nosync() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
