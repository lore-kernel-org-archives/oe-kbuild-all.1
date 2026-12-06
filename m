Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556540;
	b=XN5S2rVcuovT96guBSgf/Ym6B9tpqkyPA1OwM8hj4c8WTvm3ebph4+H4Z7tzc+qzGWXm
	 eTmBFEZ/rvoiNYgVx7DpN1FDwTMjQvAGu0Fd2pIeG2FBXzbtDxrZmZhc4Z85+w9p11JqX
	 wnxH0FX/q8woIxqPoqKSQdjhmJGG7KZlEPQNErk1C8IEnzDyyPwWsbZH+bwSwbgJBMaRE
	 giLi2AjpJ4QACwuYGdlwyM0pLp1USAAZwQWT9cyJUha4KBUvYiGwfcobWPAzXoYx5cyXR
	 ashsk7pe/6WnkfwWigBeMF7DQX+EukTA6h/ul+bbepj+xrSI1PHwD8CDCi3K16PqkVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556540;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wFzF9ZmEMggwFYLDMjZ4jyqmARDVPQ38vUEFFvSwR8M=;
	b=pQATeWHgbXfsOe3TpN49WWaLrPbC3pJ94Cj76oe/NKmWR+EvpEg6Q4mhJ7vDzLN0tEXr
	 ggIPyJHYW2pjaCZ4OBmnjpK2ODHukl7j/yE9bYEKMJLZRWB4smvZ/s36n5++xVopk3vJT
	 xTXLJk7C8FtNGSugI0rrEQ2304Dbn1IyfnHzXclPJnwbG9wQoSv1j4Gne73p1RtVKRBy9
	 +Te7uWdDWZiBlJX52zkDyVZsKr5F7scAj3UEU7jKqb+78j+QquTotYKMsZeWI8bp11RMZ
	 YbBkdUK3ylE4h6nU5bany1meClY0P/REGGWEx7LBd3Hut5Nk7mXRgGgD50I2q6PrZEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DVsUP787;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B3BD606A6A2
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B3BD606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DVsUP787
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556540; x=1828092540;
  h=date:from:to:cc:subject:message-id;
  bh=wFzF9ZmEMggwFYLDMjZ4jyqmARDVPQ38vUEFFvSwR8M=;
  b=DVsUP787ItHUe+Z6LpN3sABW7zzLakoaU3USMN+HDoUQHk0VpouPQAsA
   WNgXgRoByJIRdDzk/N9jyY8HwmhTmUihrlkGooGBfOiwC5+ASm8xZQajC
   Jy+rmOvDEivWL4JRaQxIEIv4PpyVc2fRXq6GDw/GDY/9Vfb4hd4wV1SSa
   HvX0hpgwc+PcLxhrWg/R5NY78e4a/crCgeXryB8m6pX0x62SiKnfepQwF
   +5jh+lSoVF9HFs/Az0mU8PUhbodnbd36UFSLt2JTjvc5owpRGvcebTgxS
   vkjWdBESLVbItdY5loPYNlzI9ZDfLQHLKUSd2JyCw6NYMZJqGAT8bmzFl
   A==;
X-CSE-ConnectionGUID: 80DC7QY+RkOxhJ0y0UzOmQ==
X-CSE-MsgGUID: ToyuYD4jSmqv/2THmvnq7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393312"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393312"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:56 -0800
X-CSE-ConnectionGUID: OAh0cGFGST+198TuSYPeRQ==
X-CSE-MsgGUID: 1m/0v6u/S4Kit0GURiQMiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930820"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004wF-3Heq;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:28:25 +0100
From: kernel test robot <lkp@intel.com>
To: Orgad Shaneh <orgads@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [mtd:mtd/next 49/49]
 drivers/mtd/chips/cfi_cmdset_0002.c:1290:15: sparse: sparse: incorrect type
 in assignment (different address spaces)
Message-ID: <20261205041615.AeQIjiTP-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
head:   4e5457fcbc14d21e7c004c3159e78fc63838029e
commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e [49/49] mtd: cfi_cmdset_0002: implement point() for simple linear maps
config: x86_64-randconfig-r2303-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205041615.AeQIjiTP-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205041615.AeQIjiTP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205041615.AeQIjiTP-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/mtd/chips/cfi_cmdset_0002.c:1290:15: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected void * @@     got void [noderef] __iomem * @@
   drivers/mtd/chips/cfi_cmdset_0002.c:1290:15: sparse:     expected void *
   drivers/mtd/chips/cfi_cmdset_0002.c:1290:15: sparse:     got void [noderef] __iomem *
   drivers/mtd/chips/cfi_cmdset_0002.c: note: in included file:
   include/linux/mtd/cfi.h:314:24: sparse: sparse: cast to restricted __le16
   include/linux/mtd/cfi.h:314:24: sparse: sparse: cast to restricted __be16
   include/linux/mtd/cfi.h:320:16: sparse: sparse: cast to restricted __le32
   include/linux/mtd/cfi.h:320:16: sparse: sparse: cast to restricted __be32
   include/linux/mtd/cfi.h:314:24: sparse: sparse: cast to restricted __le16
   include/linux/mtd/cfi.h:314:24: sparse: sparse: cast to restricted __be16
   include/linux/mtd/cfi.h:320:16: sparse: sparse: cast to restricted __le32
   include/linux/mtd/cfi.h:320:16: sparse: sparse: cast to restricted __be32
   include/linux/mtd/cfi.h:314:24: sparse: sparse: cast to restricted __le16
   include/linux/mtd/cfi.h:314:24: sparse: sparse: cast to restricted __be16
   include/linux/mtd/cfi.h:320:16: sparse: sparse: cast to restricted __le32
   include/linux/mtd/cfi.h:320:16: sparse: sparse: cast to restricted __be32
   include/linux/mtd/cfi.h:314:24: sparse: sparse: cast to restricted __le16
   include/linux/mtd/cfi.h:314:24: sparse: sparse: cast to restricted __be16
   include/linux/mtd/cfi.h:320:16: sparse: sparse: cast to restricted __le32
   include/linux/mtd/cfi.h:320:16: sparse: sparse: cast to restricted __be32

vim +1290 drivers/mtd/chips/cfi_cmdset_0002.c

  1273	
  1274	static int cfi_amdstd_point(struct mtd_info *mtd, loff_t from, size_t len,
  1275				    size_t *retlen, void **virt, resource_size_t *phys)
  1276	{
  1277		struct map_info *map = mtd->priv;
  1278		struct cfi_private *cfi = map->fldrv_priv;
  1279		unsigned long ofs, last_end = 0;
  1280		int chipnum;
  1281		int ret = -EINVAL;
  1282	
  1283		if (!map->virt)
  1284			return -EINVAL;
  1285	
  1286		/* ofs: offset within the first chip that the first read should start */
  1287		chipnum = (from >> cfi->chipshift);
  1288		ofs = from - (chipnum << cfi->chipshift);
  1289	
> 1290		*virt = map->virt + cfi->chips[chipnum].start + ofs;
  1291		if (phys)
  1292			*phys = map->phys + cfi->chips[chipnum].start + ofs;
  1293	
  1294		while (len) {
  1295			unsigned long thislen;
  1296	
  1297			if (chipnum >= cfi->numchips)
  1298				break;
  1299	
  1300			/* We cannot point across chips that are virtually disjoint */
  1301			if (!last_end)
  1302				last_end = cfi->chips[chipnum].start;
  1303			else if (cfi->chips[chipnum].start != last_end)
  1304				break;
  1305	
  1306			if ((len + ofs - 1) >> cfi->chipshift)
  1307				thislen = (1 << cfi->chipshift) - ofs;
  1308			else
  1309				thislen = len;
  1310	
  1311			ret = do_point_onechip(map, &cfi->chips[chipnum], ofs, thislen);
  1312			if (ret)
  1313				break;
  1314	
  1315			*retlen += thislen;
  1316			len -= thislen;
  1317	
  1318			ofs = 0;
  1319			last_end += 1 << cfi->chipshift;
  1320			chipnum++;
  1321		}
  1322		if (*retlen)
  1323			return 0;
  1324	
  1325		/* Nothing pointed: leave no pointer for a caller to read through */
  1326		*virt = NULL;
  1327		if (phys)
  1328			*phys = 0;
  1329		return ret;
  1330	}
  1331	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
