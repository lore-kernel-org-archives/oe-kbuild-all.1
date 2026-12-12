Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052667;
	b=rvIZMCYVryKupAmhNDQYaIkqMAGZnN7vtPqZjy7FTsS9R95EzX3KQhk78y0mXiU2flpL
	 PJDOcnJkwex8TOXn/dFbw5v5ckOssA+3eUy23G5uGo0n8J1cql/tVf3ZUWhz5Q8THl6tj
	 tKVSTaDh4GJ26Wb5MgvazAiBOxlJybKES2tR9NnN51KcuuEJSujEFaK+7mhCvyEHSjiZl
	 4aMMYeb//+uZqWI8125IyWv9wYv8rTgGDiYXsscsZiHYIIwCQyZDwD0yLWBMWgh0ci7Hk
	 gUn0ufElze5tbvwQlaLLi1A5UpnOAfh84bI7xl4+vzXmG/xPFVrO9EuZo17wXUjRcbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052667;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Ao+DasLl9E4ShJQpCve1X/uFbxLovq5lcM2VYwVChrQ=;
	b=cawNb90wNmgxTApVkRHpWVanISEQP0PmPnqsrUKvP9RP/dHy+oaPBjVAR4uTs3DEfoAL
	 3JOSHfqds3HfTI1vxYG8ukfLg69ceWfzWszNy/+dGoa1kKZjD3FDt9Dub5pyMGpmeb08X
	 e5An/YFtrI+eRj90wUXrvtXnH8+RIQr0R14zFZD7J8hvRAhOlO7lHUPgkCes+0TupJSZf
	 GACnQuhvZcUSR9ocIKe2gGVZvH9xa/eyC9pKaiEfbPuuIUb8cQkxsgXoqHfBavIGswYh4
	 533CEgnb3Qs0Ws1DUxZtMVURvCCd9IwSki11+nDRWYL+xZJlw99Mt+xyxEncagX7oTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B4V3abkR;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6A3606A68F
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 05:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F6A3606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B4V3abkR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797052666; x=1828588666;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Ao+DasLl9E4ShJQpCve1X/uFbxLovq5lcM2VYwVChrQ=;
  b=B4V3abkRr3nVbs3RipjbcjcRGQLAmoQHlc5GFcz6yAUS1lITEdUjOWN9
   4QwbcIICDj1GeyyUkd2Pka7X+Pj/mU41VT8AkruA45Osc4pB5H1S0Vi1H
   uUa+T/SV0alCnc9duImYwY8t58YvM9d7KcVCaDPJz+S8He+aTWvlcG3CG
   wx83RvxF/IgyJBBBxZm6Dy2LySrSKRpp7X3KGFhBUaXOXHXmJGBbsBV3o
   1tkkZBMSLtPlSk2saljks82CNhmatlo/KrPsCc7YPGaSKq1fDgyRV3YFD
   8Q4Dt3MSqJmD3emQtB6XmIUoc+SgiBGyg5bsfP7g6lWKV/T2CPmD8kDdp
   w==;
X-CSE-ConnectionGUID: 6eP4f+B/SpG9B6BnsXBmVg==
X-CSE-MsgGUID: WXhJqOtFQwCSm+3beK9VYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6117424"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="6117424"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 21:17:45 -0800
X-CSE-ConnectionGUID: wZECbX9WThetKy6A0rzr3Q==
X-CSE-MsgGUID: 2qxg/DS2RTqIoZWE2Pvv7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="16012702"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 11 Dec 2026 21:17:43 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcFUL-00000000CBT-0Jv4;
	Sat, 12 Dec 2026 05:17:41 +0000
Date: Sat, 12 Dec 2026 13:17:29 +0800
From: kernel test robot <lkp@intel.com>
To: Forest Huang <foresthhys@163.com>, Jens Axboe <axboe@kernel.dk>
Cc: oe-kbuild-all@lists.linux.dev, Christoph Hellwig <hch@infradead.org>,
	linux-block@vger.kernel.org
Subject: Re: [PATCH v2] block: validate discard_max_bytes in
 blk_validate_limits
Message-ID: <20261212130222.nft5MOTg-lkp@intel.com>
References: <179700275471.1310084.7313570491056635418@163.com>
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
In-Reply-To: <179700275471.1310084.7313570491056635418@163.com>

Hi Forest,

kernel test robot noticed the following build errors:

[auto build test ERROR on axboe/for-next]
[also build test ERROR on linus/master v7.4-rc6 next-20261211]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Forest-Huang/block-validate-discard_max_bytes-in-blk_validate_limits/20261211-232554
base:   https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git for-next
patch link:    https://lore.kernel.org/r/179700275471.1310084.7313570491056635418%40163.com
patch subject: [PATCH v2] block: validate discard_max_bytes in blk_validate_limits
config: microblaze-allnoconfig (https://download.01.org/0day-ci/archive/20261212/20261212130222.nft5MOTg-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212130222.nft5MOTg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212130222.nft5MOTg-lkp@intel.com/

All errors (new ones prefixed by >>):

   microblaze-linux-ld: block/blk-settings.o: in function `blk_validate_limits':
>> (.text+0x1a04): undefined reference to `__umoddi3'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
