Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759758;
	b=yrly1g7efo5/MlgHGLy0JpISyABsbHcdhGFflKYQY8lXnG523LAPNEiGYW92syk7deyv
	 1fZBMZGh94mI84CrqcXbFxe5lMlNYQMJAXMYFU010s6YAvz9fF4ysKvIOoSmVhhbuxO3n
	 BvcnsCOiMdCF6YgqtHHu6icsFsUEtiH7jwIRmu8dC+XXwi0njzjnUpDUNFhY2RDRq6TdL
	 Bc6sEI0IhO3RC6lLcWzNKpQE6rCLq60ypTVI11K7n10dSuQbC1u6ZRQbF+EvOfdbz/9g7
	 trhwdThgiEv9fD0ZsxHJ08opfifpPxK+WISdboh0xdI39/00WL9y6I54raCGoXR5f0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759758;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=YlZE6kKdAJ9kvds5PBM3qTe6jl4kA7AklLzO4HTiQe0=;
	b=wympAtYr/AFJydIR+ZgxbJZpxa2v8bw7d0pbhfHBfu7bvjBJJWgA+3tMOT29PUfu111u
	 U2dseMzQVfJHytrwMoXbKjwLWqSF1UrL5RiIUjxO1I8J/Mh4e+7bJZToIqqT7UsHWng5E
	 sqURUepdmwyNNfkO0bU5mQrXvHUArrpRptw2fohpiOy2vxhXHDbj4Ip+wSA7lq7Ubbzsk
	 k81DZhOHHBKoTs6E0YqLdqcRUckcIQlYLNTfjElCWRYY9Q8NZk5vURtS6yjG0DLuVvBdN
	 3sM0zFqIzIMG992EtY68OctVK8Qnw0mMGD+hTz2mILXdhrbyy5VItfElF6ZueOmEpzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eUTnxgo2;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C7F606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 19:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3C7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eUTnxgo2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796759758; x=1828295758;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=YlZE6kKdAJ9kvds5PBM3qTe6jl4kA7AklLzO4HTiQe0=;
  b=eUTnxgo2AZ05EmFpTywKbWC6xxx6G6Oclnzhy+iDCIpp6v7Oa6uGrQ/r
   cvjvfVHF/O3SMkwRweF7pIOdIEpvU9JdF8GWIbjaCxQyQKkElniHfpkUW
   SalHrIAXd7RnxrI/eeO7rbPSA9KrGBasvQ2rlCuzqcYZ8rx4TkrwhkKuy
   xxg6ly1jFx24i16E5QiMdeozOmbnfxjEpCE3ujHAoO8bsbGvqzisNnbt6
   +8btHsV5VgwiX/LAfKKbji/s2LaL2AGQ3LmOEAIznChyn/L35r8kAp4JL
   s468WX5pb9uFzH+YM7DyCOExUXIDHhAcRYYh1pxuFh+4U1LZOitC5t1UH
   g==;
X-CSE-ConnectionGUID: YV8+l3ZMQoGiAk0h/byMzA==
X-CSE-MsgGUID: TxNKQ0UWROKUK8mx2ikA/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5696844"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5696844"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 11:55:50 -0800
X-CSE-ConnectionGUID: neHie2frRxW+MIm3OxcL7g==
X-CSE-MsgGUID: ZmFemefuTyempdVOV5lKmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15485449"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 08 Dec 2026 11:55:49 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb1Hu-000000000Yb-3ENl;
	Tue, 08 Dec 2026 19:55:46 +0000
Date: Tue, 08 Dec 2026 20:54:54 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh?= (Schneider Electric)" <thomas.weissschuh@linutronix.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 15/39]
 aux_clock_test.c:undefined reference to `tk_aux_capture_mono_conv'
Message-ID: <20261208204426.qFUSfLBY-lkp@intel.com>
User-Agent: s-nail v14.9.25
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/auxclock-nanosleep
head:   589895d109b49cfdbab51f7b43557859bb5ba0d0
commit: 933dd3b92d5ba040a0a1efbea9ce72ce8bb0453b [15/39] timekeeping: Add a test for auxiliary to monotonic clock conversions
config: m68k-randconfig-r2102-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208204426.qFUSfLBY-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 15.3.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208204426.qFUSfLBY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208204426.qFUSfLBY-lkp@intel.com/

All errors (new ones prefixed by >>):

   m68k-linux-ld: kernel/time/aux_clock_test.o: in function `mono_conv':
>> aux_clock_test.c:(.text+0x1ae): undefined reference to `tk_aux_capture_mono_conv'
>> m68k-linux-ld: aux_clock_test.c:(.text+0x302): undefined reference to `ktime_aux_to_mono'
>> m68k-linux-ld: aux_clock_test.c:(.text+0x442): undefined reference to `ktime_mono_to_aux'
   m68k-linux-ld: aux_clock_test.c:(.text+0x548): undefined reference to `ktime_aux_to_mono'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
