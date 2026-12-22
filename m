Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938401;
	b=C79qzAwuMUWxaXxQtv8nYzLQjn3Mva6uzTjU6tJsp8lHBTJ/rt1xpHo0VcTybtu8lpst
	 0q9Stix83pj7j2zOh5enVeABzWtE0Qx0EXg5oDqhu2AQxZ4DyQG11AN3mxOrh5jPwJlMV
	 /IYkbSI51aXjII8xViZbBjstqIxeMc7L4MNS4yNE0k1V+onQ419b1Cqv7YFP+rToUVe+L
	 +xkmjTvmBKMhwK+i0Cfknu2pZe9cUmO2h8ABYR6KayPC/DbAuDEVRXMhF6dUjZf5QT2zI
	 4NLFODTKMKB6WuzuYPYJcNON0LreoJWBL8+nkweTr64x+BqyZlyn1FpgS3QxtmiEZyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938401;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=gWGBXI2aCjOQQaDdb0zsp0m574OpzD8L0ksYV67Gr/o=;
	b=xMOKZvpIcE9fNbjsHFiMZesGZj/g06SjRtSu5Z3lafQRzIfSKRFTTGDSRrZoSARjwAga
	 ktbZ/z3SCta5i1iukjEak6ceykCvbtF1mX3fGBL3proqbQt/FYpN4nkht7I1UrhJLqyLH
	 Dg1qhxK0Vk1m9ezJdF75WAFgpIHd3cqJpQ/vEnDwbVj1Gzp2i95HcS34OPltwUz25zGKy
	 soyZRSd5nU1zOdPjJYyVx6mxuxvVliE79T0e3N5V5A9S6KnzYNBsQH/n1p1hzcJqHuHDB
	 2OG94kKndMMPTM/vxBWlE8gzWmXCMeQ097K3Vry6je3Zf3HL2UctUGRenfrVvqpKLew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c6kJCTrE;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA7D606A31A
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 11:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EA7D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c6kJCTrE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797938401; x=1829474401;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=gWGBXI2aCjOQQaDdb0zsp0m574OpzD8L0ksYV67Gr/o=;
  b=c6kJCTrE6Tab/H6XFal/SPV0dnB2gr8Dor46mqP6YjPnIsRFt6PBPPEk
   i/AViY4gQ+zA1EP/cdNaCsmyWS0XeOBoayoJfiFNPGLXkDh5lTdyFiHdI
   B3Z8fnm7WKUrss+gOvwgzSK7j0aC5QlAWcpWVCfBg4edMGy+wftRHL/70
   hQEBR494RR/c30hls0jXhOlaOXLuHr8XrXUmsjLfSldyMRTyDKiseMR7H
   nQqfjQ0BM/4vt3Qp2SaxC6cs0bEsiTIVtPaE0NHfukNhQ1WFRvq+AO3A8
   xRyloCMQO7bZOo5BobtO9BokPSAp/XZ/1DSvVmPk9YuSnq1WyCQNrgmnf
   g==;
X-CSE-ConnectionGUID: SWN4sYCXTnCy6rI7DLjb5Q==
X-CSE-MsgGUID: zoG1oAewRaGM9FFgRLF+tw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7067384"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7067384"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 03:20:01 -0800
X-CSE-ConnectionGUID: /az+qi34QgW7TyWDqfHQ9g==
X-CSE-MsgGUID: Q213ZF9KRv6WAshPfozpdA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18955829"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 22 Dec 2026 03:19:56 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfxuM-000000000np-3NPC;
	Tue, 22 Dec 2026 11:19:54 +0000
Date: Tue, 22 Dec 2026 12:18:59 +0100
From: kernel test robot <lkp@intel.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>
Cc: oe-kbuild-all@lists.linux.dev, netdev@vger.kernel.org,
	bpf@vger.kernel.org, Nikolay Aleksandrov <razor@blackwall.org>,
	Qiliang Yuan <qiliang.yuan@linux.dev>
Subject: Re: [PATCH bpf-next] bpf: Use synchronize_net() for XDP dispatcher
 updates
Message-ID: <20261222121621.g0l2jJgZ-lkp@intel.com>
References: <20261221-feat-xdp-dispatcher-sync-net-v1-1-e0ba1265669f@linux.dev>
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
In-Reply-To: <20261221-feat-xdp-dispatcher-sync-net-v1-1-e0ba1265669f@linux.dev>

Hi Qiliang,

kernel test robot noticed the following build errors:

[auto build test ERROR on 6eb627effe3d01088c29ad34b9d9434141efd8a3]

url:    https://github.com/intel-lab-lkp/linux/commits/Qiliang-Yuan/bpf-Use-synchronize_net-for-XDP-dispatcher-updates/20261221-045725
base:   6eb627effe3d01088c29ad34b9d9434141efd8a3
patch link:    https://lore.kernel.org/r/20261221-feat-xdp-dispatcher-sync-net-v1-1-e0ba1265669f%40linux.dev
patch subject: [PATCH bpf-next] bpf: Use synchronize_net() for XDP dispatcher updates
config: sparc64-randconfig-r2308-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222121621.g0l2jJgZ-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222121621.g0l2jJgZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222121621.g0l2jJgZ-lkp@intel.com/

All errors (new ones prefixed by >>):

   sparc64-linux-ld: sparc64-linux-ld: DWARF error: could not find abbrev number 99
   kernel/bpf/dispatcher.o: in function `bpf_dispatcher_change_prog':
   dispatcher.c:(.text+0x3e4): undefined reference to `synchronize_net'
>> sparc64-linux-ld: dispatcher.c:(.text+0x3f4): undefined reference to `synchronize_net'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
