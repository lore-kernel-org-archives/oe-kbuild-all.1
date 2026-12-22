Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933952;
	b=xNmsC6EKJov5f/i/TPujhprWtg/F2v4Oxb6dIFr+lzMqnkq/XAtq3Wd8ttSUzHTvn4Q/
	 gPTUJOEfn9q1fTJ+4yLDnTWHD4u6/WICSbOwDJpJvsG2iTaFi+L8GABS9OhQR1yKQJcKn
	 Bw4Qdzw0XBCtrYE9i5293NMym8k2+cGKL6JnNOybJPpwLlGLk2nqYNiVGQHZhXtNomB2k
	 BZp0ijb4ihgkjwYXLsKSgv5clWm28I73DxNXD5XoFPrXM217Z2SDbgISYSrYkvd/WRIgH
	 zXxq7NH5aMw0SgfRqyO3IPc47eAV2lAcF0eEJKxAW5C8esgWgiI3htBBAaAQQ7aRd8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933952;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ytBNQkJnZdTuPtMuK7hHnGjR3NIsaaXu+yPAwRI+rOc=;
	b=HOrLHoV0ePJhJ8hYYPuL1V5tR7Wt7trOdl4k0V026x9xXKL088OYeyckiQEHunUgdc6N
	 UeNgtOKVT37cxZm4V/f/lc6F46bB05DbM+wrgVj+OLaqdfHG0bXywc74BgKch4xcHfB0c
	 +Iq2Pj56G9R4vPv4JJHfmhr5qjHl0ayIN7MhjFp/qJy7o+btQ6jU7dK+zel6yi24gX5Ru
	 +gAcCqDyR3rY+q3VvwIUqCZNljuvoeMs8cRmWkNvfPZodTBkimhKVDCKmacUk9H9dfTos
	 HlIjlHM0k/6mQqzS8BnxjeQlkZTlRQxYetiVvD4xNp2FSvgFdI0+QNAKrr5u0Gx3N+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E1S4s116;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BA0606A31A
	for <oe-kbuild-all@lists.linux.dev>; Tue, 22 Dec 2026 10:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BA0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E1S4s116
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797933953; x=1829469953;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ytBNQkJnZdTuPtMuK7hHnGjR3NIsaaXu+yPAwRI+rOc=;
  b=E1S4s11657luQIN1XAv1r5EUcvTYRUfXeCCxz7e1nplwvt4kwbLRDgFS
   OhSCbVy43qgnFT2V11zKWkd9Ne2AsQ3SsrivUNsq2wU49STmYzTAKkz80
   w03KkaAGAb6SiSD4IBYnHbhSArK+tiSjfPXkzm7ZFJI6exg1etkoxIfYQ
   gqn11fSS3px90GrPKm1JPS8Tr0BCe+85nuUp9uDn3sXXhRUeq8kRzwwH3
   R7hxTxuylKskpugFc3d7TOm2Q/EWH4ytElfgH06mc5RSWUUBPLHvbtVXJ
   M7E6f9uTmgvmYzfr11IoDMAgf0PYoHeuHl//SOc/YQdJFv+Vv8C4fDLlg
   w==;
X-CSE-ConnectionGUID: QzgwpbZMQ1GbFg5CZlahzg==
X-CSE-MsgGUID: Me0xH4o3Ska7KrMdSQveDA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7173557"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7173557"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 02:05:52 -0800
X-CSE-ConnectionGUID: IagEvpT6RbKnd5v0rqBrIA==
X-CSE-MsgGUID: xF35yVkwRUyYLNZpz5NkzQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="20961831"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 22 Dec 2026 02:05:48 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfwkb-000000000lb-3o4A;
	Tue, 22 Dec 2026 10:05:45 +0000
Date: Tue, 22 Dec 2026 11:05:30 +0100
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
Message-ID: <20261222110116.ATQ1cGrx-lkp@intel.com>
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
config: powerpc64-randconfig-2001-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222110116.ATQ1cGrx-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222110116.ATQ1cGrx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222110116.ATQ1cGrx-lkp@intel.com/

All errors (new ones prefixed by >>):

   powerpc64-linux-ld: kernel/bpf/dispatcher.o: in function `.bpf_dispatcher_change_prog':
   dispatcher.c:(.text+0xcbc): undefined reference to `.synchronize_net'
>> powerpc64-linux-ld: dispatcher.c:(.text+0xf94): undefined reference to `.synchronize_net'
   powerpc64-linux-ld: dispatcher.c:(.text+0x11a8): undefined reference to `.synchronize_net'

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for HOTPLUG_CPU
   Depends on [n]: SMP [=y] && (PPC_PSERIES [=n] || PPC_PMAC [=n] || PPC_POWERNV [=n] || FSL_SOC_BOOKE [=n])
   Selected by [y]:
   - PM_SLEEP_SMP [=y] && SMP [=y] && (ARCH_SUSPEND_POSSIBLE [=n] || ARCH_HIBERNATION_POSSIBLE [=y]) && PM_SLEEP [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
