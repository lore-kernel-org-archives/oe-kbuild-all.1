Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798178549;
	b=hFe8DaO+WSagiKFXN1tXfvX6tu5b9VXhf9glxeY5lb22eDAXzFb0lzVOj3bG/Hy4vMj2
	 wR5JPvn8qieUitsoEaVuljKFkjPbxhPyTLt75oOhCd7S5wVtdwCn0kwK9LtTIN3EXI7OD
	 zKPOYJdl9SC5EzPeg8658OJ6rOISDprGHyMO6LegsUjG6jHVQQdhwvawI9hGqalWb4h9S
	 daNwibe3z1Pv3M5xZldy+D8EShsNTs5lemgNuegElOX3zyox2UzipDgXeWimE/k+qxiF6
	 kv2JGUAerYVo4byIVaCwmoH7TwY2gyM7PLXLwr3qncEKPElWst2BXtDxcyS+jXBnTdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178549;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=vB5OlIIy/5XF2WiCOCowuuwdUf5W9goqJfEmbEFfxo8=;
	b=ANrYGLxob39/1EyXUyK7ueZoAec0Vppi6OR1tEQdPnDjjBB+aPjWlWCfwnllS1W2hrda
	 iv8czs3eCjjWLcVf5hSTmAJXBLCjEGiS1mMSASZlMexBCfy6qptFDffPaGH2JcClrKgNQ
	 HaTCTEcZFpY2cUjKN+Wq7lwH55QktmopEf1x1ylVRcMJZns+shbJOGDm9lgKPYbIi7oFE
	 E/EiFhWsXjjnuFanTQvBaCLcD6Crn6bBQOo0NeVnnrgLav94GmtpJ6oiP0zhXYPSFEN+q
	 on0HIJzr/jvS/NCmVffxFdDJUdzBogkNi3b6pxljZE1CHNc5Y4uW3IUM2LW7VIAig1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RMf6mzeG;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08DA606A321
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 06:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B08DA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RMf6mzeG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798178549; x=1829714549;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Tr7h8yf0CfXJQJIDRnPl/yDt9Lci2XHyWjSYtBebrKA=;
  b=RMf6mzeGO+MhaEbeRS9RIvmZdV2idIqNgDX14i5I8BzJoLpZ3vPBjtVA
   1Yn2pGQyfyabPvRcZ8qRliYH4R7sA+7IBhpATaWZP++HlyQQHmoRPcBPz
   WrbYCv3wfpJ3LGduOCargosKzX6JRMqi+RssOAUmRpPxjgNJgRf1DZ09B
   hSy89766sHTMrxrWlp7FoEvf8Wsi6vPHCcjS4Uo0BYYy/ThAstcVkRcIZ
   c+ySReN043tBIW43Dmq87QVwE7xj4tGiy2ohRoN5XyUR0gti/6oiJR2Iv
   nmUBEaoDeg6Cf4tWRWKJ2DEiTJbANln4HOYDLEcHmZNP5ytKZdV0J3+cG
   Q==;
X-CSE-ConnectionGUID: oeqzzZxrTtuWHNZGmzatvA==
X-CSE-MsgGUID: m79EGkCLTP2ONEDP5XtpNw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="266904"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="266904"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 22:02:28 -0800
X-CSE-ConnectionGUID: eU8s5SvjRriDmGHlQF6MVw==
X-CSE-MsgGUID: /oK9x42qRLGoEbtiXBMV0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19981614"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 24 Dec 2026 22:02:26 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgyNj-000000002Dd-1T7h;
	Fri, 25 Dec 2026 06:02:23 +0000
Date: Fri, 25 Dec 2026 07:01:48 +0100
From: kernel test robot <lkp@intel.com>
To: Shawn Shao <shawnq1@163.com>, aconole@ovn.org, echaudro@ovn.org,
	netdev@vger.kernel.org, dev@openvswitch.org
Cc: oe-kbuild-all@lists.linux.dev, pabeni@redhat.com, i.maximets@ovn.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	willemb@google.com, horms@kernel.org
Subject: Re: [PATCH net v2 2/2] openvswitch: test IPv6 extension-header limit
Message-ID: <20261225065140.yTxaALlw-lkp@intel.com>
References: <20261223070252.727921-1-shawnq1@163.com>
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
In-Reply-To: <20261223070252.727921-1-shawnq1@163.com>

Hi Shawn,

kernel test robot noticed the following build errors:

[auto build test ERROR on net/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Shawn-Shao/openvswitch-reject-over-limit-IPv6-header-chains/20261223-070240
base:   net/main
patch link:    https://lore.kernel.org/r/20261223070252.727921-1-shawnq1%40163.com
patch subject: [PATCH net v2 2/2] openvswitch: test IPv6 extension-header limit
config: m68k-randconfig-r2109-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225065140.yTxaALlw-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225065140.yTxaALlw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225065140.yTxaALlw-lkp@intel.com/

All errors (new ones prefixed by >>):

   m68k-linux-ld: net/openvswitch/flow_test.o: in function `ovs_ipv6_ext_hdr_limit_test':
>> flow_test.c:(.text.ovs_ipv6_ext_hdr_limit_test+0xec): undefined reference to `kunit_binary_assert_format'
>> m68k-linux-ld: flow_test.c:(.text.ovs_ipv6_ext_hdr_limit_test+0x114): undefined reference to `__kunit_do_failed_assertion'
>> m68k-linux-ld: flow_test.c:(.text.ovs_ipv6_ext_hdr_limit_test+0x128): undefined reference to `kunit_binary_assert_format'
   m68k-linux-ld: flow_test.c:(.text.ovs_ipv6_ext_hdr_limit_test+0x15a): undefined reference to `__kunit_do_failed_assertion'
>> m68k-linux-ld: flow_test.c:(.text.ovs_ipv6_ext_hdr_limit_test+0x182): undefined reference to `kunit_binary_ptr_assert_format'
   m68k-linux-ld: flow_test.c:(.text.ovs_ipv6_ext_hdr_limit_test+0x1a2): undefined reference to `__kunit_do_failed_assertion'
>> m68k-linux-ld: flow_test.c:(.text.ovs_ipv6_ext_hdr_limit_test+0x1aa): undefined reference to `__kunit_abort'
   m68k-linux-ld: flow_test.c:(.text.ovs_ipv6_ext_hdr_limit_test+0x1b8): undefined reference to `kunit_binary_ptr_assert_format'
   m68k-linux-ld: flow_test.c:(.text.ovs_ipv6_ext_hdr_limit_test+0x1d8): undefined reference to `__kunit_do_failed_assertion'
   m68k-linux-ld: flow_test.c:(.text.ovs_ipv6_ext_hdr_limit_test+0x1e0): undefined reference to `__kunit_abort'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
