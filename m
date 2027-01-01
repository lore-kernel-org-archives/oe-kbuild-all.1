Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782818;
	b=saX07MT1IrodMPkgyxGZ+3iVbwcr2I3r8DCQLeZzwKZAs3X5oByR1zsjAuQx1LFsaKyc
	 3MUvm4qlAESKMvhFSyUrxELobeAZR+fKNnYkneiM44MNWydpXeU7y71SuYqA70+B0Q4o5
	 hUWj2yT/Qzesu5yFnOWPuZVJkiKYBjt3oWrkYaCv+O2VIzvMMtou9HC0sgqo5TSBJSnuG
	 JYPJOW+F/ECnj1i4ouNGOzUDIFwr4swSB3h8rjqPowVJGErgOR/itSYZ9xVwL9KIvply2
	 ILm+z4JEN6O5qTu0E3lNe3friusUh+73+n00tdKIh5dI9mreo9WyJ1v31vkv0eIgdNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782818;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JTeaOjH7nOIM0wFchnDtnEy/twN9lApft2NpeRqaj0E=;
	b=Bfo58X/Q7Tba1paHa3v2SrHBjaYFIXf3HW8vaCd6Ry8AXWvG0/p4STGbhcNzKKx8fP2j
	 GdpxvscT0/Vp7FuXZRuWcXEKOfDVT9oJ4LQm3tpe8im3H1GkHe2kgLIQU5aftlbFE0fAG
	 bYeVbmn6DI+Hj+Vc1oesZJhPVfQlJvPGXEoJv023yDqBxbMXbG4gEq/2g5zaSs0F9TDxv
	 aBFgNIHoMrEPg+WssksC+CeeJ9+Lyud289cJWUoXco3gpG51vpYfo9x00cV21vQC6jEFq
	 poVgJlGtjRrBOZX2p3g23gbUIVpFMlUd28JpzuhVPNQVZN4QsM67O2oKnE75jomwbOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="bV/lizAf";
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953E7606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 05:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 953E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bV/lizAf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798782818; x=1830318818;
  h=date:from:to:cc:subject:message-id;
  bh=JTeaOjH7nOIM0wFchnDtnEy/twN9lApft2NpeRqaj0E=;
  b=bV/lizAfiWOL9GB5pTiWW3nRxPtVYhxINGhQ/3VXHSHgv1j9eGy9Q8a3
   si1nQ/Gp5TjvtwCp2TfGAE8ZOfOBr72lvvQLyWAZV9SW7ujutjdXpmv39
   erbCnwZ0cpJGcvlu3w/LNCVqwRzXqJmd+BTVcVIbcTCKQHFGXAyYLBhFD
   sWb55ByiF6+rHVBkInSpjGmsbhDY7MlfHJpojkRGqtIR1FbkmgwxuzcRq
   kgwG2Hg1BFJbOiqKOC9EbCIEtLhJAkgbG5av38vVcj78ruypuvj6OhVop
   tbIoXIk9givxsgzR0Vb3VtaWD+eig2LF6bOOtkNVWZEfpy1+bUD4wOh5y
   A==;
X-CSE-ConnectionGUID: GaXrgnvdTR6zzKnUMMsXpg==
X-CSE-MsgGUID: ieiMSDyyT8OZ42vvxAse8w==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7708655"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7708655"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 21:53:37 -0800
X-CSE-ConnectionGUID: fV77YkurTzmQdC5chohcuQ==
X-CSE-MsgGUID: 9Dx3ZRjwQdSaUQ0+m2Fcxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="12579367"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 31 Dec 2026 21:53:35 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjVa1-000000000pH-1wdN;
	Fri, 01 Jan 2027 05:53:33 +0000
Date: Fri, 01 Jan 2027 06:53:11 +0100
From: kernel test robot <lkp@intel.com>
To: Hermes Wu <Hermes.wu@ite.com.tw>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Hans Verkuil <hverkuil@kernel.org>
Subject: drivers/media/i2c/it6625.c:1107:1-20:
 it6625_audio_settling() asserts &it6625->audio_lock is held but lacks
 __must_hold(&it6625->audio_lock) or __must_hold_shared(&it6625->audio_lock)
Message-ID: <20270101064928.sUWkAxNq-lkp@intel.com>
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
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 7d4bce293a8ffbb0903b98c0ad0de169afa9ac2f media: i2c: it6625: add I2S audio capture DAI
date:   4 weeks ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101064928.sUWkAxNq-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 7d4bce293a8f ("media: i2c: it6625: add I2S audio capture DAI")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101064928.sUWkAxNq-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/media/i2c/it6625.c:1107:1-20: it6625_audio_settling() asserts &it6625->audio_lock is held but lacks __must_hold(&it6625->audio_lock) or __must_hold_shared(&it6625->audio_lock)
>> drivers/media/i2c/it6625.c:2227:1-20: it6625_audio_validate_locked() asserts &it6625->audio_lock is held but lacks __must_hold(&it6625->audio_lock) or __must_hold_shared(&it6625->audio_lock)
   drivers/media/i2c/it6625.c:715:1-20: it6625_read_audio_info() asserts &it6625->it6625_lock is held but lacks __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)
   drivers/media/i2c/it6625.c:1158:1-20: it6625_enable_stream_locked() asserts &it6625->it6625_lock is held but lacks __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)
   drivers/media/i2c/it6625.c:1176:1-20: it6625_set_mipi_config_locked() asserts &it6625->it6625_lock is held but lacks __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)

vim +1107 drivers/media/i2c/it6625.c

  1103	
  1104	/* audio is present but its rate is not valid yet. Caller holds audio_lock. */
  1105	static bool it6625_audio_settling(struct it6625 *it6625)
  1106	{
> 1107		lockdep_assert_held(&it6625->audio_lock);
  1108	
  1109		return it6625->audio.read_ok && it6625->audio.present &&
  1110		       !it6625_audio_info_rate(&it6625->audio);
  1111	}
  1112	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
