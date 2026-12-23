Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053818;
	b=ZZTxzb7AKwBD+jWcHNMT8Gdx3lbL+sY3ILQNoI4x7nmkztRbHiDfH/l432p3p1uUfZMJ
	 RKdfVsfSVYy7BBu+Kl0Z4N+ttKJic9LycrpNCuX3+AIppwVU489q0jT6MuNda5FWystDe
	 WHbNjCxqEfVxli1gXijT879k6CztXYnjvoXOuBIFCd5pV42ufJW16M8C/4yHJphdJJ3Ch
	 IMGZ6S7nxM9s3DaBYAFn3R2huvJEvFA+9XCT1ixrWktu2OEJT8v4Y2eaX7EpCtcOCbufH
	 VqcLYT4QIGjNtvzvyHUFeiYJNkNUjjKvlX1t/pun07zO4uAExy9uOAsLqAW5n6fNN1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053818;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=2DhViEAOxCbdjvEQPN564Z4jbCbMFPhhmOs5N6kaEn0=;
	b=GTPmIrPltDjouPpBEDpilmPaRMOQ98y9qSCKh0LoRjxTc1OEzPzn6pl1uwuNprTE2IB/
	 Q9O9GEStdLLBTC7IZKxLiRNVxOu024loGkOF7q7R+L0SOSGF/Vo4Qg13cyViWZHzPwg/D
	 IxvUZ1x5k0rjpB4wHqF4VQhLKmymfceNGSrJX7UIETbDUhYGBAiPGIHM5CI/IAdNyrZEY
	 oihpTodOS1QZSQ36amhtWtlQ7EUkcNz3O8TljfLHJsK0SFK9l/4fn0f5JxJFVQuj5Kq3G
	 jjFNxGiKNbNxeS7eL3KK8VTaKJ3L4+Mx1m+gBdxEiQfRI7Lzbb3ymTisZIq6hJbzY9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jok83Cmy;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDFB606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 19:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCDFB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jok83Cmy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798053818; x=1829589818;
  h=date:from:to:cc:subject:message-id;
  bh=Qy4nZ4hAiEfLF8ki4FWXdHQa4y8A9zabbxxTatClS6Q=;
  b=jok83CmyDJ+KM///ZBExW/CEkjwk9Tis9g6pJsVgcs+IBbEsO7u8q6nc
   rXMbNXlMkT3g3hnsvrpxRT1JsQlRt2YDoeTO5Y7S7MRXzW6S445aGgjlT
   nRDSKZSVR+guZVt0e/qkDhXGgAdNAftSQMzltHGnK75odSr4RxMqL/UiU
   WUhbMkDKjwc74A5W0sH/OpYloXUF81SKygeEEA2lUfK7uJdz2ZmQ3Wmjt
   f2HDGiDNB448s6p1M3rMcGrn0q7eMXhoSLu39LYw1FB6FFZbtNrCdyvOG
   1JO05NUUKs37Vndn+lGksiR6e6k2tHRpcbepbaxgI5f1mullyHawvKfY5
   Q==;
X-CSE-ConnectionGUID: NUDR7s1pQl6rnOw4XIgYRQ==
X-CSE-MsgGUID: 6C45YFr/R4CjHa57iW4VrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1084967"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="1084967"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 11:23:38 -0800
X-CSE-ConnectionGUID: iQ3Eci9sQ5+vS26n2uXhAw==
X-CSE-MsgGUID: cwqSRqooQY6GSNX4KfxQRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="21083680"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 23 Dec 2026 11:23:37 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgRvy-000000001RN-0SLu;
	Wed, 23 Dec 2026 19:23:34 +0000
Date: Wed, 23 Dec 2026 20:23:10 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12 1/1]
 kernel/trace/bpf_trace.c:602:36: warning: 'bpf_perf_event_read_value_proto'
 defined but not used
Message-ID: <20261223201857.5PhLWDC6-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android16-6.12
head:   414423a66f0e5d71b9867c1bdaf2d78d90d2fd3e
commit: 182d92b1cad2a45cc1957b4d94cf027b260de251 [1/1] bpf: Streamline allowed helpers between tracing and base sets
config: i386-randconfig-2200-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223201857.5PhLWDC6-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223201857.5PhLWDC6-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223201857.5PhLWDC6-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> kernel/trace/bpf_trace.c:602:36: warning: 'bpf_perf_event_read_value_proto' defined but not used [-Wunused-const-variable=]
     602 | static const struct bpf_func_proto bpf_perf_event_read_value_proto = {
         |                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~


vim +/bpf_perf_event_read_value_proto +602 kernel/trace/bpf_trace.c

908432ca84fc229 Yonghong Song 2017-10-05  601  
908432ca84fc229 Yonghong Song 2017-10-05 @602  static const struct bpf_func_proto bpf_perf_event_read_value_proto = {
908432ca84fc229 Yonghong Song 2017-10-05  603  	.func		= bpf_perf_event_read_value,
908432ca84fc229 Yonghong Song 2017-10-05  604  	.gpl_only	= true,
908432ca84fc229 Yonghong Song 2017-10-05  605  	.ret_type	= RET_INTEGER,
908432ca84fc229 Yonghong Song 2017-10-05  606  	.arg1_type	= ARG_CONST_MAP_PTR,
908432ca84fc229 Yonghong Song 2017-10-05  607  	.arg2_type	= ARG_ANYTHING,
908432ca84fc229 Yonghong Song 2017-10-05  608  	.arg3_type	= ARG_PTR_TO_UNINIT_MEM,
908432ca84fc229 Yonghong Song 2017-10-05  609  	.arg4_type	= ARG_CONST_SIZE,
908432ca84fc229 Yonghong Song 2017-10-05  610  };
908432ca84fc229 Yonghong Song 2017-10-05  611  

:::::: The code at line 602 was first introduced by commit
:::::: 908432ca84fc229e906ba164219e9ad0fe56f755 bpf: add helper bpf_perf_event_read_value for perf event array map

:::::: TO: Yonghong Song <yhs@fb.com>
:::::: CC: David S. Miller <davem@davemloft.net>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
