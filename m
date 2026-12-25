Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167324;
	b=knqspOaPgiC0ilT+aGcYyE5gPr6RN6rHgHfNLHx7j9kWEz9tz5Y3zgHEnXEVriNr5DgX
	 qHgFeFefZxMCLAwC1/C5daNf2uvNkNZCAvve+Y+IBIMcg2Zv9ldxOPM1gq0nTUt307/+b
	 kt/lCFaL8zWcOsU4e1ztstDWL7iKUbHGZd4e4lfJiAhpnPSQH52/i7RlldkFr3ZO26wkz
	 RhpWSqxqM0UmwTsNoc6BUP/d0aiA32A0ZY1abJSPXgsTbbQ9QDqgSfH+/7W5Kaiq2ln1t
	 jqz+dnZAsnszw/PJWMQscpqKfIbN0lIwATziR3meiIEPtNYGXWJHLlKVBO0f7kXdIEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167324;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=DdQ4ENnChUsTFBB8HkM+oIp/FvJ+3bUIJDX+ud5MKiw=;
	b=orQ14zfp+X9hlZY1czHOx9Uha4x0UP7GBKs04oEoaDI5qpw8AB7py7NoIm+aSBMiNeJ0
	 VMRvq9tHYF5ejvkwzp7EqiW+MSbihwQ5Ghfhh6SWvafFOtHGGRJJlXfRnhXjQAcieW8od
	 P/pEZPIwaiISBIyiuMJ0zQkf+ImQlKzuJ3jQMXaoxzeOY39tUwOpVQYcigAUkaWxy5O9C
	 Ry3+K9wFUTUw/JluBNbS5kN5rYjfCA9M+SO7Zj4Wd/Uazjyk+M/Ohmm375B0F5GwFj1zX
	 oR0Q/lam0LhGnK14v2UVw6quafnf3qGbd9z3LfRfRnzN/1TAMhd/+qfRr21rhZ/lUsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MD9Ua7zj;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F448606A321
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 02:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F448606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MD9Ua7zj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798167323; x=1829703323;
  h=date:from:to:cc:subject:message-id;
  bh=DdQ4ENnChUsTFBB8HkM+oIp/FvJ+3bUIJDX+ud5MKiw=;
  b=MD9Ua7zjHROYBtmk5JQpANkbzVCL9782wBqbg5hiJhBxN8+WpsH1qpRS
   hoTX3FLQnPex+RpbByKNpjRP3EU32ohuC8uPDDpFCIJ6xUsACQeuHbGFV
   8RCIacjnUvyp4IZJT9LR8TfUg6iWp3Cx9B8Dlo5puIE4cs6sJTpCuvDfT
   cQMb5gOza4lYf/8zotmI5rCRgBkV2ZkI3Htdumz3J3D5it7d3cKuz1560
   4XWvsktejbXd1ik9RoG2I7gAvsIkZoIU6iqx1aQrZmo19NjVq0qKBqxiM
   a5QDbFsmq/lW1lYoVkGuPklcZWqI5VqeX9//An5ph8MB2Vn4JCbIpl/5f
   w==;
X-CSE-ConnectionGUID: AhRcPf+XR/uPvFFQ9daWRw==
X-CSE-MsgGUID: 0pY+JjlXSRayYn2Z7My3LA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7192436"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7192436"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 18:55:22 -0800
X-CSE-ConnectionGUID: 02eK2N9aRZWu7k+RYETlXg==
X-CSE-MsgGUID: lFdROTLoSgmjf3AJ1b0pJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19733051"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 24 Dec 2026 18:55:21 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgvSh-0000000028t-0C9K;
	Fri, 25 Dec 2026 02:55:19 +0000
Date: Fri, 25 Dec 2026 03:54:34 +0100
From: kernel test robot <lkp@intel.com>
To: Thorsten Blum <blum@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Subject: include/linux/decompress/mm.h:undefined reference to
 `__ashldi3'
Message-ID: <20261225034402.UtVcIBZy-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 1fc8ecaa6ac2d93549242abb4685fa9f84caecb3 MIPS: decompress: Mark error() and __stack_chk_fail() as __noreturn
date:   2 weeks ago
config: mips-randconfig-r2107-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225034402.UtVcIBZy-lkp@intel.com/config)
compiler: mips-linux-gcc (GCC) 9.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225034402.UtVcIBZy-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 1fc8ecaa6ac2 ("MIPS: decompress: Mark error() and __stack_chk_fail() as __noreturn")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225034402.UtVcIBZy-lkp@intel.com/

All errors (new ones prefixed by >>):

   mips-linux-ld: arch/mips/boot/compressed/decompress.o: in function `get_bits':
>> include/linux/decompress/mm.h:(.text+0xf8): undefined reference to `__ashldi3'
>> mips-linux-ld: include/linux/decompress/mm.h:(.text+0x16c): undefined reference to `__ashldi3'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
