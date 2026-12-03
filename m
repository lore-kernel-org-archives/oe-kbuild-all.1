Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290796;
	b=nzGlT10o/maSsTNkRAvZK1MCYNvPEDK8mX+jfEeGfvx5kF1sCpDTyCPKcXqoNhvHs3oJ
	 t+gE/EZo8opd7LgKWvRGzLDIGtL1WLkeAl0avVqvuMs0MX7QXKIiYb211fwPT5GuP9Z7V
	 9WEmlYU2f7aHCg+ZuvNEZ5GkZLJO8MbrgdmLnZxIX6LYWRKEFnO3Td+/UjOtjM9pM16yh
	 ScJNgiZTvQjY2aRZ8oLpKEyj7xwd6dK9VRbvucqvpkyw0+uTkySywtBOedxJAHyfMGq4u
	 bMwFqZ9pcxad9TdWf5jD6E+szUcDK7W/IJhUqQrYGGB96gmyxZF6yNgROuJP81Fu4ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290796;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Y8WSid9nllLfU45VhZPb24C61aBMeOwP+nLBrBtyG98=;
	b=GFBdcz98i57Usg6A3QtpafQpMsiJPlrjTH3Ab2UAoTjTU3drg7lPLHMR8cOn+y9PzI1b
	 JfhLUbfExl7lCwXoe9V3I5cq+RsBQr45K5jmjuw37eksrOZiGNzJd6anTfb12mo8NLRoa
	 bmTaBBdSv77PmYdu9shLpizulyTUPCIJgJGs4j7En9CdUiAtkI/5u3pLNNw3skcnpTWi/
	 uOMiwnr1BjDM+YeDOncYluEZNxR4Td1bZkcrlNc4T9uJZ+H5djZ4t/Mry/ObhJsHuFrA/
	 ajUhgNoElRQYmwCwVT3RfJHUOXI+IoJYANcnuRorbXUf2+6cTGnZ/90DKlXzIAuxziw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QwFENM63;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BA1606A32F
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 09:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BA1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QwFENM63
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796290795; x=1827826795;
  h=date:from:to:cc:subject:message-id;
  bh=Y8WSid9nllLfU45VhZPb24C61aBMeOwP+nLBrBtyG98=;
  b=QwFENM63aibdym77eg0hx3CVZSX7Ucne6dfKNDSSE44N0dPeAjpAueWa
   JXxP/617STP1zBvdO5sfUh1K2NSGDU5O/MBsOXCPWTUi/yjSyJTvA7SC6
   fVTuFyM9pz4z0uvQNdVievMDcATWoaIVJxga8oTHS2HKgpDVqGx/1ikX2
   qOEY7dF1+7wro6QSAWXKMNc0k5O67LUQjp9lXKKxEKPD3SN4AqU+wTNeq
   TAe76C8vZDs5JRZpxa/quCZCc7a3oFMhFeGfQuZKdBZOBo2X4KGGe7Rma
   FdehdQ5noQpgXUmZYEewIuIO5yAaHitCG42z4k12jgVwGENCNC9938XuI
   A==;
X-CSE-ConnectionGUID: SFZlsp4JTxO3TXXZzLgYKA==
X-CSE-MsgGUID: Qc0uLBnFQBegv89I9oj2CQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5132650"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5132650"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 01:39:55 -0800
X-CSE-ConnectionGUID: fj+5oCO8QwKAnufcI+ZYOQ==
X-CSE-MsgGUID: 9jXQP9MYT8GYhKwq8c8LWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13796174"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 03 Dec 2026 01:39:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ3I7-000000003es-2luj;
	Thu, 03 Dec 2026 09:39:51 +0000
Date: Thu, 03 Dec 2026 10:39:19 +0100
From: kernel test robot <lkp@intel.com>
To: Tejas Upadhyay <tejas.upadhyay@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, intel-xe@lists.freedesktop.org,
 Arvind Yadav <arvind.yadav@intel.com>
Subject: [drm-xe:drm-xe-next 1/3]
 drivers/gpu/drm/xe/xe_configfs.c:1223:10: warning: result of comparison of
 constant 18446744073709551 with expression of type 'u32' (aka 'unsigned int')
 is always false
Message-ID: <20261203103339.QKWQS3oC-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next
head:   96d7abd7a07b233caffc7f341786985b5318393e
commit: 13c06626da71b9c87587ca4af60aba9937832241 [1/3] drm/xe/vram: add decay-based reinstatement of soft-offlined VRAM pages
config: s390-randconfig-2200-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203103339.QKWQS3oC-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203103339.QKWQS3oC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203103339.QKWQS3oC-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/gpu/drm/xe/xe_configfs.c:1223:10: warning: result of comparison of constant 18446744073709551 with expression of type 'u32' (aka 'unsigned int') is always false [-Wtautological-constant-out-of-range-compare]
    1223 |         if (val > MAX_JIFFY_OFFSET / HZ)
         |             ~~~ ^ ~~~~~~~~~~~~~~~~~~~~~
   1 warning generated.


vim +1223 drivers/gpu/drm/xe/xe_configfs.c

  1211	
  1212	static ssize_t bad_page_decay_secs_store(struct config_item *item,
  1213						 const char *page, size_t len)
  1214	{
  1215		struct xe_config_group_device *dev = to_xe_config_group_device(item);
  1216		u32 val;
  1217		int ret;
  1218	
  1219		ret = kstrtou32(page, 0, &val);
  1220		if (ret)
  1221			return ret;
  1222	
> 1223		if (val > MAX_JIFFY_OFFSET / HZ)
  1224			return -EINVAL;
  1225	
  1226		guard(mutex)(&dev->lock);
  1227		if (is_bound(dev))
  1228			return -EBUSY;
  1229	
  1230		dev->config.bad_page_decay_secs = val;
  1231	
  1232		return len;
  1233	}
  1234	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
