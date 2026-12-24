Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107182;
	b=jpnKNUDsIK+AJAUAuxiVMK3mFLIefRfDCGQSAErgFslhX6BgqZkcGs2MaAEI7GRG/KLF
	 KFyaOxqTFhjWV1WDzKfXb3XX3UAH0Lfnw5PmpyYx5pwxwp2HCW8HjkL8i7q9kLA3CmtPL
	 a+yngoNs6lcKdaqlJzIuxaLT9J8LXbRZLNiBooUmLJtxiDsEuwrF9mBmw6A2wUJIyMr+l
	 Ilg0RvxglAkx7vhME0RgiB0wKCXFno7zHEz1SyndRJ5eNhx1jZRkKVJXy5+UhSVt/Yz3D
	 t4mUYQA6/8A7/5wjkBU44TAEBZE40OgUIIs5DGoio1ePuS9cVYYYwSngh6Se3Zsw+Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107182;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=YwtWxBKuKYyhL4UM9ID37UWuZp2KwITUmwPEXxZZiEQ=;
	b=256cseKbH6wyFJB5eSNbIV9sZYwikqfBWzoZMJwch3kDmfpyBB2iFRJ2INaq/b7HOlwm
	 krx6gsHDnovoZ6GzFkyyn8dpaxagfQBLv010k1Edejg/+lDFau5LN6eJhc/MAEI9r9o8W
	 Pj9DdTtiqpiPPTLOzJSWFIpSNUD4Vb2iYVHKUsvMO5YYFf8D0xrBb72L9ID1qvWJ0ued0
	 3WNdBIv696IdHXhVPoFtVkvUimQspuoLms/xCjCyCeQNccvnPZ0KZWeEcoo30I0ZdTsuX
	 kjKsQow/FBe5ytS1BMFRyl5sW5zdfK/qapBJUJWcbhgX92uh/KLOJZtfVQcVuPzrPKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y9zM6igR;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2657606A320
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 10:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2657606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y9zM6igR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798107182; x=1829643182;
  h=date:from:to:cc:subject:message-id;
  bh=YwtWxBKuKYyhL4UM9ID37UWuZp2KwITUmwPEXxZZiEQ=;
  b=Y9zM6igRQttebP00YraeDWKJaf55+L+bhq9kvkXYwoobWaIiGaZ6ffo8
   7cHYAr+D/ZqPFf8/QyUzOi9T/crLMLJA/yxIG38eirbx3a5UMRa6Psgf+
   hMjeNWsdIGMxOVxveM8ToSYmtVWpGN8I0SQyHPvIYcaBfMbHY//ep8hFB
   WTX0mXXk8pYNcsSkGlzbXVTlcecsH1SzlbwI9Wy2YF3Xo5rrs+IaJ6uAa
   sIrLRKPkVek7o4+Sp6t8Ka6rtbfbM57LxpFyUA8VwADdseQwH+SdEhQBv
   zOI+3H3oh+2StB530rab62twlDjOteQNdpnB8tlCP/EIVKnYUBJL35hbz
   g==;
X-CSE-ConnectionGUID: ZkXybASiRfKeNK86vmMS7w==
X-CSE-MsgGUID: E96AeEnHQke1qjLTJqZa8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7246511"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7246511"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 02:13:00 -0800
X-CSE-ConnectionGUID: 3oCfiRWFTaWUt16Pdm09jA==
X-CSE-MsgGUID: mEonyCfLQlqotDTpJWFe8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19385325"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 24 Dec 2026 02:12:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgfoe-000000001mx-200X;
	Thu, 24 Dec 2026 10:12:56 +0000
Date: Thu, 24 Dec 2026 11:12:05 +0100
From: kernel test robot <lkp@intel.com>
To: Mark Brown <broonie@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: 
 [himanshujha199640-next:dependabot/pip/Documentation/sphinx/docutils-0.23.1
 6467/6703] s390-linux-ld: fbcon.c:undefined reference to
 `do_unbind_con_driver'
Message-ID: <20261224110217.iVGDRt7h-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/himanshujha199640/linux-next dependabot/pip/Documentation/sphinx/docutils-0.23.1
head:   84e5773cd09bf48a2960f0e8372e9eb8e18a307a
commit: 1d4fd10e50507ab705163e3280055baf34f9d35c [6467/6703] Revert "drm/amdgpu Moving amdgpu asic types to a separate file"
config: s390-randconfig-r2105-20261222 (https://download.01.org/0day-ci/archive/20261224/20261224110217.iVGDRt7h-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 7.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224110217.iVGDRt7h-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224110217.iVGDRt7h-lkp@intel.com/

All errors (new ones prefixed by >>):

   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `fbcon_getxy':
   fbcon.c:(.text+0x934): undefined reference to `fg_console'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `get_color':
   fbcon.c:(.text+0xcbe): undefined reference to `console_blanked'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `fb_flashcursor':
   fbcon.c:(.text+0xe1a): undefined reference to `vc_cons'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `fbcon_deinit':
   fbcon.c:(.text+0x189e): undefined reference to `con_is_bound'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `fbcon_prepare_logo':
   fbcon.c:(.text+0x1b66): undefined reference to `redraw_screen'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `do_fbcon_takeover':
   fbcon.c:(.text+0x1df0): undefined reference to `do_take_over_console'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `fbcon_set_disp':
   fbcon.c:(.text+0x1f08): undefined reference to `vc_cons'
   s390-linux-ld: fbcon.c:(.text+0x2076): undefined reference to `vc_resize'
   s390-linux-ld: fbcon.c:(.text+0x2094): undefined reference to `redraw_screen'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `fbcon_new_modelist':
   fbcon.c:(.text+0x2180): undefined reference to `vc_cons'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `fbcon_screen_pos':
   fbcon.c:(.text+0x21e0): undefined reference to `fg_console'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `fbcon_scrolldelta':
   fbcon.c:(.text+0x2298): undefined reference to `fg_console'
   s390-linux-ld: fbcon.c:(.text+0x22e6): undefined reference to `vc_cons'
   s390-linux-ld: fbcon.c:(.text+0x236e): undefined reference to `update_region'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `fbcon_blank':
   fbcon.c:(.text+0x2b58): undefined reference to `redraw_screen'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `fbcon_do_set_font':
   fbcon.c:(.text+0x2d5a): undefined reference to `vc_resize'
   s390-linux-ld: fbcon.c:(.text+0x2e30): undefined reference to `redraw_screen'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `fbcon_set_def_font':
   fbcon.c:(.text+0x2f12): undefined reference to `get_default_font'
   s390-linux-ld: fbcon.c:(.text+0x2f5e): undefined reference to `find_font'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `fbcon_set_font':
   fbcon.c:(.text+0x30aa): undefined reference to `vc_cons'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `fbcon_modechanged':
   fbcon.c:(.text+0x330e): undefined reference to `vc_cons'
   s390-linux-ld: fbcon.c:(.text+0x33ee): undefined reference to `vc_resize'
   s390-linux-ld: fbcon.c:(.text+0x34ac): undefined reference to `redraw_screen'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `fbcon_startup':
   fbcon.c:(.text+0x356a): undefined reference to `fg_console'
   s390-linux-ld: fbcon.c:(.text+0x3570): undefined reference to `vc_cons'
   s390-linux-ld: fbcon.c:(.text+0x36ca): undefined reference to `get_default_font'
   s390-linux-ld: fbcon.c:(.text+0x3752): undefined reference to `vc_resize'
   s390-linux-ld: fbcon.c:(.text+0x37d4): undefined reference to `find_font'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `fbcon_switch':
   fbcon.c:(.text+0x38e2): undefined reference to `vc_cons'
   s390-linux-ld: fbcon.c:(.text+0x3c6e): undefined reference to `fg_console'
   s390-linux-ld: fbcon.c:(.text+0x3cb4): undefined reference to `update_region'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `fbcon_init':
   fbcon.c:(.text+0x3de4): undefined reference to `fg_console'
   s390-linux-ld: fbcon.c:(.text+0x3e04): undefined reference to `vc_cons'
   s390-linux-ld: fbcon.c:(.text+0x407c): undefined reference to `fg_console'
   s390-linux-ld: fbcon.c:(.text+0x40d4): undefined reference to `get_default_font'
   s390-linux-ld: fbcon.c:(.text+0x4118): undefined reference to `find_font'
   s390-linux-ld: fbcon.c:(.text+0x417a): undefined reference to `vc_resize'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `set_con2fb_map':
   fbcon.c:(.text+0x4844): undefined reference to `vc_cons'
   s390-linux-ld: fbcon.c:(.text+0x485c): undefined reference to `con_is_bound'
   s390-linux-ld: fbcon.c:(.text+0x48a8): undefined reference to `fg_console'
   s390-linux-ld: fbcon.c:(.text+0x48dc): undefined reference to `fg_console'
   s390-linux-ld: fbcon.c:(.text+0x493c): undefined reference to `fg_console'
   s390-linux-ld: fbcon.c:(.text+0x4942): undefined reference to `vc_cons'
   s390-linux-ld: fbcon.c:(.text+0x4998): undefined reference to `fg_console'
   s390-linux-ld: fbcon.c:(.text+0x49b0): undefined reference to `vc_cons'
   s390-linux-ld: fbcon.c:(.text+0x49c2): undefined reference to `redraw_screen'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `fbcon_event_notify':
   fbcon.c:(.text+0x4b14): undefined reference to `vc_cons'
   s390-linux-ld: fbcon.c:(.text+0x4b56): undefined reference to `vc_cons'
   s390-linux-ld: fbcon.c:(.text+0x4b68): undefined reference to `redraw_screen'
   s390-linux-ld: fbcon.c:(.text+0x4bbc): undefined reference to `vc_cons'
   s390-linux-ld: fbcon.c:(.text+0x4c94): undefined reference to `vc_resize'
>> s390-linux-ld: fbcon.c:(.text+0x4d90): undefined reference to `do_unbind_con_driver'
   s390-linux-ld: fbcon.c:(.text+0x4fde): undefined reference to `do_unregister_con_driver'
   s390-linux-ld: fbcon.c:(.text+0x5070): undefined reference to `vc_cons'
   s390-linux-ld: fbcon.c:(.text+0x50da): undefined reference to `do_blank_screen'
   s390-linux-ld: fbcon.c:(.text+0x50e8): undefined reference to `do_unblank_screen'
   s390-linux-ld: fbcon.c:(.text+0x511c): undefined reference to `vc_cons'
   s390-linux-ld: fbcon.c:(.text+0x51d0): undefined reference to `fg_console'
   s390-linux-ld: fbcon.c:(.text+0x51d6): undefined reference to `vc_cons'
   s390-linux-ld: fbcon.c:(.text+0x528a): undefined reference to `con_is_bound'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `store_cursor_blink':
   fbcon.c:(.text+0x5326): undefined reference to `fg_console'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `store_rotate_all.part.20':
   fbcon.c:(.text+0x53ee): undefined reference to `fg_console'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `show_cursor_blink':
   fbcon.c:(.text+0x54d2): undefined reference to `fg_console'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `show_rotate':
   fbcon.c:(.text+0x558a): undefined reference to `fg_console'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o: in function `fbcon_scroll':
   fbcon.c:(.text+0x5800): undefined reference to `fg_console'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o:(.rodata+0x8): undefined reference to `color_table'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o:(.rodata+0x28): undefined reference to `color_table'
   s390-linux-ld: drivers/video/fbdev/core/fbcon.o:(.rodata+0x38): undefined reference to `color_table'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
