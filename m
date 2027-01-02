Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798879149;
	b=DX5XTT1Ij1jDjGufrl30FjsXMOMvhBEC1fFCz0gxjv7jkmdxat5R3l2IAFmm6y5Z47T1
	 OVryi401/v6pSPINlhm033tsNVxuci0ObMr6z1wT5V15qgX8WvHVvrnHyjFxf+w+5SS4V
	 0xHal1RQRTontfhTnU5iUs28SZV1N7JCGz4Bg0TvBiNU0Dtw3lAyOra1yH4bG91ymVjRr
	 S+flhn+qa8kUGSzIS0fVpbExR46MTs4hIk7FoXfND9Vbt0cloxguYD1uU2dNG19K6/mA8
	 vG++LXz8wVEmIKmWsvxSMlkcwj+6+UyxUGrTVC7D2eZ5+XFSd3L14dGJYClhaj9mVZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879149;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=BdmVzKNLrD+wg6DmRyJvKBYImNHD5D9lPCQlFFH7GUU=;
	b=laichrs/DJUw3JLXGH7y68k7miPreaicphPXeF0cos9I2Txq5wdXclMrgD6mhuVapav4
	 3znIbmYtJmASivD1WmsoCThdWGTxvZIXOy76Q/5OlRtoIB86LVpCmMk5s74Ix9SCY4Jw4
	 xA1NS4egyagGpqkUm58cxwTfBHzd3OMKZCupVxE7Q3ztuqHwmkkR50MRZJReUlZAqHcdO
	 04YxXAYM00wS6+cUIqQ5j3ev0Cci4xLVjRzBnbDpPtlxe/eSVspAOjPhso5HOuKYgB3/M
	 JZ3lPzO6pDSIiuO+nMDEWiUVujOktr1QpE9PNQZwCQmt0uMTR34gYsS4XnHS9UArfzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DwK4PWWe;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C20A606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 08:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C20A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DwK4PWWe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798879148; x=1830415148;
  h=date:from:to:cc:subject:message-id;
  bh=BdmVzKNLrD+wg6DmRyJvKBYImNHD5D9lPCQlFFH7GUU=;
  b=DwK4PWWeRuA+GuPgDIFz4XU/DObLwiF5rGFdFIrP8haloKHwwSszE9aL
   Hh0j2jRJRSEyXeSHAFO0HVuQamTBUrNzpNFoMEbm8N6yMS/c/TFcvOn6i
   dZja6oLQjNhwlG4psk3wAZd3XiSD/d9in/GvqGuSwG5p4yQ3dnuHwZ/BI
   so5LoVt7QY/cTsWVuxSe9kVnpRMCGNI+SbxKviROjWe0VnBFxnJBRU9Vp
   xq/+S5DRja3uSvCIVWLAnKXizZk3ZXDp9/dAJ+2tnA7EkM6YatQ7w+9Vs
   rXh/da5RyB0AGCjewuAY/DUzQ9kl6d0M0wLMxYYAgNKywnvEhlxFpUvEw
   Q==;
X-CSE-ConnectionGUID: HcWf6uuKSr6M1sGy+JJwlA==
X-CSE-MsgGUID: /OJ/5BbvRHiELaV35CdbbA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7722048"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7722048"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 00:39:08 -0800
X-CSE-ConnectionGUID: fWI2AUN1SoKvowp/2uV7nw==
X-CSE-MsgGUID: ChEEPQBOTDC+D+NlvfwagQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="23144836"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 02 Jan 2027 00:39:07 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjudk-000000001Ct-2RDo;
	Sat, 02 Jan 2027 08:39:04 +0000
Date: Sat, 02 Jan 2027 09:38:39 +0100
From: kernel test robot <lkp@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bvanassche:thread-safety 517/612] Warning:
 fs/gfs2/bmap.c:1384 function parameter 'sdp' not described in
 'gfs2_journaled_truncate'
Message-ID: <20270102093411.goyikxGm-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: b23471dff9a80a8f94b453c865b4c326fa5052c2 [517/612] gfs2: Annotate gfs2_trans_begin() and gfs2_trans_end()
config: m68k-randconfig-2200-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102093411.goyikxGm-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102093411.goyikxGm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102093411.goyikxGm-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: fs/gfs2/bmap.c:1384 function parameter 'sdp' not described in 'gfs2_journaled_truncate'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
