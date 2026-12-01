Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110499;
	b=bD+EPlJmnQDXck5yPDeWW0CN+ikEhQQXaauDmWw+hlN78BBLKt1temR9sAD6wfhitPVx
	 PIHEyGbg6Fxjluwb7ER6FxDRM1m7eRTfigJGW5idpfYaAzxYcXLeNuxazx2+aKE6u9kXN
	 NIGiGTxBF4+L7q0NtSlFP14B9gwC9qa96F67MuOZZt0xu8R+nOeWt8RcmUXUPnXad+0ky
	 2fIs9rxs9+q3L8BaNgKKeK5KkcKuYZ+iUWqr7J6H6Lh8BFax0aLa7rYTkxdtwY/mW6Yc8
	 zb8LDvSdPfD+YiUBQrRvXi8a2/8FKlOvCPlOhkjXmuaInpESYnjx/MuonH9qJvv0k1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110499;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=2s+aiy13sErwTsiex2cSfDyI2AiSbBzjfmq/yJogFjQ=;
	b=5dGLUWmqr25ZJYFtxVDs2VE1ZvO7GC8lmQ6CXneHtK61yGd2cPjOQ7ih6MRcDKiw7z+L
	 nMT4qSOAJ2zWj4B/COvg64BoiepV8GCcT+LanlTgcIdVIEK92Dzm3pzp425pLVjhDjSFO
	 tSfEEZQ4nc4ZkpJ4PuQgmmZHKTrsgBETssR5GAs/BlmuLIsqp+EBR7aEDWKPiOFy4dIII
	 yBMMZYodrcqhbxMNfOJ4vnwPc7VNtrn+aiAPLGb/4HnUHcvVAuTHZwR3VhgAVsRS7FnqU
	 uk2hd2uJeex5lLWdMctNJwJMaMpkiWV0at1V7cbyc/qA/yVkHSraqai1DhRPoRDbudQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UShOoKOz;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1077D606A692
	for <oe-kbuild-all@lists.linux.dev>; Tue,  1 Dec 2026 07:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1077D606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UShOoKOz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796110498; x=1827646498;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=2s+aiy13sErwTsiex2cSfDyI2AiSbBzjfmq/yJogFjQ=;
  b=UShOoKOziR7keUjFv0YPJbFSUb8UL5DByJ86KJYe1PCNUQXAq6yuX8tJ
   7fBcJop9UAt+yoAF0QdQqxKeQ+CuKhWYP4e/1wUsD1olrIWlKI8cMxZIa
   qwgRzWQIn4fGy6jutUDIUpzwbPoY3FxAVytUQRsPFbzJFv8kiARmU/avW
   KSZw+V29rStm26C423Few3QKnJxpEY+/ewrqJ7PdPHb9kVqX680ualbiN
   H1vI7cNk6yqW+WHdFhz1PlYqwsAdswHV4h4sWLhJG0WtjlP3x+4rHRPtk
   nAMT61OSOhar4JYsRtnVfnOmG9T2KpP/XHVsBVJEr3GHR6dOCkJy19dNg
   A==;
X-CSE-ConnectionGUID: ispnx8LvR7aBdZYsHSQyRw==
X-CSE-MsgGUID: Rlnr5CsETgmYL3UMU6inbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4974491"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4974491"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 23:34:57 -0800
X-CSE-ConnectionGUID: 5msoRRtnTsS/7L5eovC/Mw==
X-CSE-MsgGUID: //hLpuJzQ3SzQFiXaahVvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="15146390"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 30 Nov 2026 23:34:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYIO3-000000001b4-2tuF;
	Tue, 01 Dec 2026 07:34:51 +0000
Date: Tue, 1 Dec 2026 08:34:36 +0100
From: kernel test robot <lkp@intel.com>
To: Fernando Fernandez Mancera <fmancera@suse.de>, netdev@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, davem@davemloft.net, kuba@kernel.org,
	edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	Willem de Bruijn <willemb@google.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Tim Fuechsel <t.fuechsel@gmx.de>
Subject: Re: [PATCH net-next v4 16/16] ipv4: make CONFIG_IPV4 boolean
Message-ID: <20261201082901.sP3TOdfP-lkp@intel.com>
References: <20261127171824.27362-17-fmancera@suse.de>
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
In-Reply-To: <20261127171824.27362-17-fmancera@suse.de>

Hi Fernando,

kernel test robot noticed the following build errors:

[auto build test ERROR on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Fernando-Fernandez-Mancera/ipv4-introduce-CONFIG_IPV4-to-decouple-the-IPv4-stack/20261127-181746
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261127171824.27362-17-fmancera%40suse.de
patch subject: [PATCH net-next v4 16/16] ipv4: make CONFIG_IPV4 boolean
config: um-randconfig-r2303-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201082901.sP3TOdfP-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201082901.sP3TOdfP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201082901.sP3TOdfP-lkp@intel.com/

All errors (new ones prefixed by >>):

   /usr/bin/ld: arch/um/drivers/vector_kern.o: in function `inet_register':
>> arch/um/drivers/vector_kern.c:1762:(.text+0xb0b): undefined reference to `register_inetaddr_notifier'
   collect2: error: ld returned 1 exit status


vim +1762 arch/um/drivers/vector_kern.c

49da7e64f33e80 Anton Ivanov 2017-11-20  1759  
49da7e64f33e80 Anton Ivanov 2017-11-20  1760  static void inet_register(void)
49da7e64f33e80 Anton Ivanov 2017-11-20  1761  {
49da7e64f33e80 Anton Ivanov 2017-11-20 @1762  	register_inetaddr_notifier(&vector_inetaddr_notifier);
49da7e64f33e80 Anton Ivanov 2017-11-20  1763  }
49da7e64f33e80 Anton Ivanov 2017-11-20  1764  #else
49da7e64f33e80 Anton Ivanov 2017-11-20  1765  static inline void inet_register(void)
49da7e64f33e80 Anton Ivanov 2017-11-20  1766  {
49da7e64f33e80 Anton Ivanov 2017-11-20  1767  }
49da7e64f33e80 Anton Ivanov 2017-11-20  1768  #endif
49da7e64f33e80 Anton Ivanov 2017-11-20  1769  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
