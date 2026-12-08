Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749353;
	b=OlfIb6bF0+OtgwVzBfEorERgfccJpz1uJdUTyZTzbUIwYTfwn3fCgKY67tAr93OFT9S3
	 GFXg67zAkS5JAWC7WfYoMZ/kdj/n5V7fGdt46tpvOO6OqfAkHnOkN+f92eN8qCRE0isuz
	 wodYhy2CMGt23AfGM/KbksH8D0G4dBm9RlkVNB6Yi7h+ZdW3AlCx+q/xYGlaoi46spn0X
	 DN+7modou4wZFF30MLfZvo7yNQmjVC1iWTVssWtTxLEVjvrufnrXOJAA4qd4Fgiuu0oW2
	 xj4Y/BWKskXraUaM6i3FZezcGItFEPsL8F/FCY5NGz7hMK5mojvAnmi2qoFAW0Nx7Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749353;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=trmUH7mJUwt9Ze9dDx9e9zY3RD1OXIqztFXQUXtJNuw=;
	b=JZ9O0cgzkzMJ79Fjlm/WYkP9eEWGMojXDI9jbQ1L/XEl/MeLGwDTu6MJ/GoL1gcLyGsm
	 YQpSOVlhic9rZJDAIFs98OfzHqz8W+BwJIUhLayYTatQNXoezwPuY2ZSIrEPi7+1DQLHY
	 gUtQgT1RiwY9WuPtpJ9r/SrG9UjWBlSu8zA8Dycg1zJoBheuOJzzaUCv2m5oLZxBIUdCv
	 w6hr+WPtwGwkxAgX86x635Gl+hxoTkn8Rw4UJDwZW85qYDblU0dZBRWW+YmAmwX+ujz1b
	 SVeYCZjT2+RJNekBJgfPa+fdjhQxAAH4tPcBX/dbD8CB+7jg27odx2SXQIHnH35HIcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Kx/dFeJy";
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8AE0606A32F
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 17:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8AE0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kx/dFeJy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796749353; x=1828285353;
  h=date:from:to:cc:subject:message-id;
  bh=IGfT7XT5tuf8bObvoCKFmmCPICMetd+KY36eSFdFKz0=;
  b=Kx/dFeJyfp1MJ4izH8QfYZlLMoRsUck6NEH1nvuxTVQYhQVPPE56hDLL
   UjIfVIUizO5lDxCgwTXXOm+zD49BJFDLRAywOYoJ/3Xy62pnuhe/bIBjY
   IUq/IujT3P3pcJ354M9ELM1KCyYZg7vd2FevxG3FLMFNUujrzGx8c1etL
   sVhNIsZalgOEE82zoeU/Uf1NhlBm09qtdqz5251gIxJWgUyP23+Bo6s6z
   LbW3JHVs0c093EDLhdp2sKVfuDdWL6HmRVp9jN0OHpUoM3Hor8iizFyC1
   rHfqjo4ULLJf9lzJVbjBp5gQPM0TyYz3S/Q+La0oaMcugVCQ8AOJboHRV
   A==;
X-CSE-ConnectionGUID: wCG+pWYMT8ezIpbY4nvbiQ==
X-CSE-MsgGUID: +I7seUQ3TvK9epyBwqRqTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="259473"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="259473"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:02:32 -0800
X-CSE-ConnectionGUID: vD32sJbTQE2EgCKkf8l3Dw==
X-CSE-MsgGUID: 1WnZ/1U0Tu6bQqKHQRI0Uw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15068697"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 08 Dec 2026 09:02:31 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xayaD-000000000G3-1NgW;
	Tue, 08 Dec 2026 17:02:29 +0000
Date: Tue, 08 Dec 2026 18:02:00 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:reclaim-ext 282/284] mm/bpf_reclaim.c:1319:45:
 warning: integer overflow in expression of type 'long int' results in
 '1410065408'
Message-ID: <20261208175812.Uw2DvkPX-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/kkdwivedi/linux reclaim-ext
head:   7b3df4b9e6e02b335d7d18fef7920dc36cec2d8a
commit: 7247226acae18fddc886fab13df13394931d3a5d [282/284] mm: Let the join of a scan wait for its executors
config: parisc-randconfig-2001-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208175812.Uw2DvkPX-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208175812.Uw2DvkPX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208175812.Uw2DvkPX-lkp@intel.com/

All warnings (new ones prefixed by >>):

   mm/bpf_reclaim.c: In function 'reclaim_ext_cut_join':
>> mm/bpf_reclaim.c:1319:45: warning: integer overflow in expression of type 'long int' results in '1410065408' [-Woverflow]
    1319 | #define RECLAIM_EXT_PIECE_WAIT_NS       (10 * NSEC_PER_SEC)
         |                                             ^
   mm/bpf_reclaim.c:1675:71: note: in expansion of macro 'RECLAIM_EXT_PIECE_WAIT_NS'
    1675 |         u64 due = READ_ONCE(reclaim_ext_join_waits) ? local_clock() + RECLAIM_EXT_PIECE_WAIT_NS : 0;
         |                                                                       ^~~~~~~~~~~~~~~~~~~~~~~~~


vim +1319 mm/bpf_reclaim.c

  1307	
  1308	/*
  1309	 * How long a scan waits at its join for an executor that has a folio in its hands, before
  1310	 * it sleeps. The executor is writing the folio on another CPU, and a page is compressed in
  1311	 * less time than a task takes to sleep and wake. A start value that is not measured.
  1312	 */
  1313	#define RECLAIM_EXT_JOIN_SPIN_NS	(50 * NSEC_PER_USEC)
  1314	/*
  1315	 * How long the join of a folio's pieces waits for executors, with BPF_RECLAIM_OPS_F_WAIT,
  1316	 * before it takes back what waits: the keep time of the lock that the pieces borrow, see
  1317	 * mm/bpf_reclaim_graph.h.
  1318	 */
> 1319	#define RECLAIM_EXT_PIECE_WAIT_NS	(10 * NSEC_PER_SEC)
  1320	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
