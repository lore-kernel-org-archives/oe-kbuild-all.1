Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924451;
	b=1ycW+Xu6uypeQhpHiAOwaoxnhoIh8u783i5YWtjQgbTk+CveY4eyHZsH+BZ+Pny3RQRn
	 yu3WXMO+BUO5weCIzjsGQ2d/LL+TRzkLsHQ8NBncUlyMZnbLYyEeDinKoNPE4bf93+XYb
	 AZ+HVzxBgb2D/QDMQM8s0Qs3PLN/f8PxRRHCf6AI0tLccXKLr0NKohmNroHMmiAoc5QrI
	 tcU0K6Zpcg4s4YeOhkdR0+4iNZynhpjmeZStcaW1ejBFJMM7YEAn6PnXjaWZySe2rFahx
	 5mkCbhuYDP95bsZK69S2BlZlC8Fl+TqDpUZQazn/ijawOsZ1ee2h3L6awZ/IqqE6uvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924451;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=UrZoMhhdAitcmTd2wbT+Xsg3NTf5JXqBcDrHLzD/glo=;
	b=GiRKI7AHVqjw/ZNOzkZpvRToEPgkATpm+dDwwcfMf0SLkVEZHQxfvKVjecoVp8qn3Y1e
	 Q3Ya96Ef+dN7Nm9p/PTS80cnLf6B2nNam+QbXd1T2mmPCWZtVfGn8v2IVP01XHoMD9QOS
	 eDvrFck3tZFnMYDZPAtSqjUEHjhoGv7KFkt6D1Kw0wkJo1IqXohkLVIysOW3cEUGLia5V
	 naRip537YCn/XBJfLXneGW99mI7YgQ2ZIl+5C56E8C+FT4HT05+Qt1F6l/GxEx2nppKhi
	 yJQiUVnUezP2IwjvHwxSkAH0iaOxeUZHI4fmJbQzt3V2TZD19JQpd8VbBXJqgN8gXSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K+wnJBMn;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DECF606A324
	for <oe-kbuild-all@lists.linux.dev>; Sun, 29 Nov 2026 03:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DECF606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K+wnJBMn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795924449; x=1827460449;
  h=date:from:to:cc:subject:message-id;
  bh=B0aaAue82zFzOimH5VYwZRoLfTlXmYIMy7ZypC88PLw=;
  b=K+wnJBMnbkbeH0Z8ggINDphxO6wXYa4QpQvAFqV+AOBVlMMdw1wPai++
   wNORGRqQTRzA8wC6Q2T/WX0BWogO/FgDngsuQ6Jh8a2Ul8IHLA/pCX3DB
   MiN2esqOXRG8G47W8uqieXv2BIwNSdNI2WvuGwe/WKCp6toJgRGOSTXe5
   l4VHl13S5stVZGGuYor8s2U3q+FtCIcElgsPflqg3boqKLn/8HV8yQXDz
   sN1g1MWig15cgAcUMv2WXlPdr80WOqcV9+yO07cJS9syXTqXz3Z08+vHH
   PXCq5ajwWjvyuJQYPl3Zpt7jKQHyRdVDtahml5OZ0BTEw7fGiHb/IHP3n
   A==;
X-CSE-ConnectionGUID: t5LjguH0TRKmyHxZR9y3EQ==
X-CSE-MsgGUID: bUqJYihRSra9rxdWD7Jziw==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4687283"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4687283"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 19:54:09 -0800
X-CSE-ConnectionGUID: 80hN2hwLS8KofHEMV923ag==
X-CSE-MsgGUID: FWGUor/4T56VPA857NyhzQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="12650445"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 28 Nov 2026 19:54:07 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXVzI-000000000vq-25OS;
	Sun, 29 Nov 2026 03:54:04 +0000
Date: Sun, 29 Nov 2026 04:53:31 +0100
From: kernel test robot <lkp@intel.com>
To: Finn Thain <fthain@linux-m68k.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 Arnd Bergmann <arnd@arndb.de>
Subject: {standard input}:62623: Error: operands mismatch --
 statement `move.l %d1,' ignored
Message-ID: <20261129045221.UwiLNasG-lkp@intel.com>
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
head:   3dbdc13bd4b313b3d94c0f719378a4641a39db46
commit: e428b013d9dff30f7a65509e33047ba975cce8ba atomic: specify alignment for atomic_t and atomic64_t
date:   10 months ago
config: m68k-randconfig-2001-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129045221.UwiLNasG-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 15.3.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129045221.UwiLNasG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: e428b013d9df ("atomic: specify alignment for atomic_t and atomic64_t")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129045221.UwiLNasG-lkp@intel.com/

All errors (new ones prefixed by >>):

   during RTL pass: final
   drivers/net/ethernet/intel/ixgbe/ixgbe_main.c: In function 'ixgbe_update_stats':
   drivers/net/ethernet/intel/ixgbe/ixgbe_main.c:7920:1: internal compiler error: in print_operand_address, at config/m68k/m68k.cc:5259
    7920 | }
         | ^
   0x7fccc274bd64 __libc_start_main
   	???:0
   Please submit a full bug report, with preprocessed source (by using -freport-bug).
   Please include the complete backtrace with any bug report.
   See <https://gcc.gnu.org/bugs/> for instructions.
   Assembler messages:
   {standard input}:62622: Warning: end of file not at end of a line; newline inserted
   {standard input}:62623: Error: Missing operand
>> {standard input}:62623: Error: operands mismatch -- statement `move.l %d1,' ignored
   {standard input}: Error: open CFI at the end of file; missing .cfi_endproc directive

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
