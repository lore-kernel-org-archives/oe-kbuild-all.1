Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556477;
	b=VJJ0h+pNf9wb92Ba7SSTfNLtVWFJVDjlly3tYNptT2ktpOeF8K/RBq2kBdA3kJoYlzXo
	 dQPP5GBCTpaEKgg2l5qOaemJ88m8vPoNqwIFGzMrtHdEHMNTwa1j/DddwKo2OsqZKuRps
	 w8jYHwKtVBQv3MyJCscdupkNDV30UQet4/wwTuWRU0w4ok1yPsboi5/2DnRtcf7oUxCDt
	 Bq9wQz1G9mVRjY+mmxBNGRdI2kk7kFVNvMdzGkwMxmd1nVvAHk2bzPb9pKCyFm62fGsBa
	 xafbk/jaX467CiZJKneU+8BW/DbEHc27+hcZaKajP+5oyDkC9zMIyx+Z2D3/Cicim0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556477;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BwLeYsbY6M0y4xTSaIh1YozbMKsWodqEkcbYpBuyFOA=;
	b=WOhDO74iwiYk8X8R7IHbNnb+e+dv4mh7eX8tglmLRdDpgWiZdVedqtB+7SOy8fm5Bj05
	 fuoi55EkDE3Kn4E7CiCDSlksG9nv9IkgqB6nlIFm1qX5DKlSQtpncysZNwToLXFsvM+7p
	 xkUtdy8IsNEz9O3MJ3HuX3Oqs5O9417LoSQmYC3BVs5g235jy0P6QDmJ0ZBbla1rg2vyT
	 O7u8uULYT22GFLB5p2ji5Y4j4kWmxtE0Q8tbQRwufpyxVad3quiKOFM9EOVi6ROdj2a8l
	 cOPu2pIfXS1pGDCqJkVje2e80zR+ijhrew63g9+Pm4sc3dpaZKYnbRmYsFSqGNLcdlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fBBFGPe9;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F5A606A683
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7F5A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fBBFGPe9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556477; x=1828092477;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=BwLeYsbY6M0y4xTSaIh1YozbMKsWodqEkcbYpBuyFOA=;
  b=fBBFGPe9TdFVVbC3aENw1yV+joRuaab+UwLi84EwAYyL2jr8ULYWGm3u
   8g5h9PQWBSnvtnpU5P+LcE1bae+/4o4r21OhYxPFbis5RUI17/CzHO5jv
   VbnZPM7RJgJPZgNste8l6UahgZlOe7YWZRRTBD5xm8iIMF2cvOfbovfpL
   HQ/1hUKrYC+IbBFG7fcDsFLw2rtxg8+FpscybS7QR2bGnBqTHiEzJtldl
   f9wzAnO2c5QB6iC+sy5AqE/PfL5W3KN7DY1xLugls64hYvT9AHyHJhQfO
   T4GJaDi1FNQAdLT2IOE6hjvgkEEZAb5quB3DvPBerXrzsAeObIjpbeAWF
   Q==;
X-CSE-ConnectionGUID: TcrNsJjEQzyW1fC9vs923A==
X-CSE-MsgGUID: Hk1f61i8QoiEw07j8iLOWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5384243"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5384243"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:54 -0800
X-CSE-ConnectionGUID: oNDoy5UKRlOmUBzwJ4vW9g==
X-CSE-MsgGUID: lPWjZzyuSHaEbFbHq58Eiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14498748"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 03:27:52 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004sp-16sR;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:24 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 0/1] mm/page_alloc.c:1636:25:
 sparse: sparse: incorrect type in argument 3 (different base types)
Message-ID: <20261204100522.ZranZd7G-lkp@intel.com>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   5956063c81a5fd8b28763ca89787c549cfb05db3
commit: 4c8db444737a1b6080b86ed5fd5f57dad633c69e [0/1] ANDROID: page_alloc:=
 add vendor hook to bypass free_pages_prepare
config: x86_64-randconfig-2300-20261203 (https://download.01.org/0day-ci/ar=
chive/20261204/20261204100522.ZranZd7G-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933=
e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261204/20261204100522.ZranZd7G-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204100522.ZranZd7G-lkp=
@intel.com/

sparse warnings: (new ones prefixed by >>)
>> mm/page_alloc.c:1636:25: sparse: sparse: incorrect type in argument 3 (d=
ifferent base types) @@     expected restricted int flags @@     got restri=
cted fpi_t [usertype] fpi_flags @@
   mm/page_alloc.c:1636:25: sparse:     expected restricted int flags
   mm/page_alloc.c:1636:25: sparse:     got restricted fpi_t [usertype] fpi=
_flags
   mm/page_alloc.c:1644:25: sparse: sparse: incorrect type in argument 3 (d=
ifferent base types) @@     expected restricted int flags @@     got restri=
cted fpi_t [usertype] fpi_flags @@
   mm/page_alloc.c:1644:25: sparse:     expected restricted int flags
   mm/page_alloc.c:1644:25: sparse:     got restricted fpi_t [usertype] fpi=
_flags
   mm/page_alloc.c:1007:31: sparse: sparse: cast from restricted fpi_t
   mm/page_alloc.c:1007:31: sparse: sparse: cast from restricted fpi_t
   mm/page_alloc.c:2991:13: sparse: sparse: context imbalance in '__free_fr=
ozen_pages' - different lock contexts for basic block
   mm/page_alloc.c:3103:33: sparse: sparse: context imbalance in 'free_unre=
f_folios' - unexpected unlock
   mm/page_alloc.c:1007:31: sparse: sparse: cast from restricted fpi_t
   mm/page_alloc.c:3398:20: sparse: sparse: context imbalance in 'rmqueue_p=
cplist' - different lock contexts for basic block
   mm/page_alloc.c:5311:9: sparse: sparse: context imbalance in 'alloc_page=
s_bulk_noprof' - different lock contexts for basic block
   mm/page_alloc.c:1007:31: sparse: sparse: cast from restricted fpi_t

vim +1636 mm/page_alloc.c

  1624=09
  1625	static void __free_pages_ok(struct page *page, unsigned int order,
  1626				    fpi_t fpi_flags)
  1627	{
  1628		int migratetype;
  1629		unsigned long pfn =3D page_to_pfn(page);
  1630		struct zone *zone =3D page_zone(page);
  1631		bool skip_free_pages_prepare =3D false;
  1632		bool skip_free_pages_ok =3D false;
  1633		bool skip_free_unref_page =3D false;
  1634=09
  1635		trace_android_vh_free_pages_prepare_bypass(page, order,
> 1636				fpi_flags, &skip_free_pages_prepare);
  1637		if (skip_free_pages_prepare)
  1638			goto skip_prepare;
  1639=09
  1640		if (!free_pages_prepare(page, order))
  1641			return;
  1642	skip_prepare:
  1643		trace_android_vh_free_pages_ok_bypass(page, order,
  1644				fpi_flags, &skip_free_pages_ok);
  1645		if (skip_free_pages_ok)
  1646			return;
  1647		/*
  1648		 * Calling get_pfnblock_migratetype() without spin_lock_irqsave() h=
ere
  1649		 * is used to avoid calling get_pfnblock_migratetype() under the lo=
ck.
  1650		 * This will reduce the lock holding time.
  1651		 * If a page is being freed, its migratetype won=E2=80=99t change, =
so no lock is needed.
  1652		 */
  1653		migratetype =3D get_pfnblock_migratetype(page, pfn);
  1654		trace_android_vh_free_unref_page_bypass(page, order, migratetype,
  1655				&skip_free_unref_page);
  1656		if (skip_free_unref_page)
  1657			return;
  1658=09
  1659		free_one_page(zone, page, pfn, order, fpi_flags);
  1660	}
  1661=09

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
