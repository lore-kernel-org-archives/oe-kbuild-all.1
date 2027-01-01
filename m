Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798772796;
	b=FfNgwus7fVdKitgdhL6wlSZ4rUP4AH1UJXLUsGGVF98nb2gNMpzXad72KBd87klO72+X
	 87Y8ZCEts4r64Ww+Vpl5G0FYH224V3Kffo6YVQd2a4/f2VgskMijDDJGDIm4HubljKEuu
	 msPACEjkVE+1/ABCUhdYcipUr8To6oAn4aMj89kW+EboZs0yFOtokwY7mpIwrO/YA/lJ6
	 ACaCOj3SBrZYoMTs/pKLq9O1cpkmXzBgYcc8lM5jPi8VoR7zNdluLaoESXpBtY3Nep8Ul
	 4Uw4qhKJD6LhifIgCxZan92mumx77TtKPDwmE3jAK8bH8RSNMxX9fD41kGgT/4f1KkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798772796;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=UUX3gJJKVR+bQldZeFX4MK1yv1VV4lQG+obhaypGLx8=;
	b=a3/uA4ndch+Occ9S0pnjsZ+n+4OrJGoEzb70uKzFEpynF7yww6Q+1T38FDkiOOtFXAb0
	 YB9n5PQkdc7SpfZ08xo2sRne8Z7x4PpI3LO0czXtpcsq/RQa4pFzfpfhwiB9/yrJYF/Pf
	 oxlS2D0YKNCdrIaRMiqqlIk8fVDA17vw52dTONGu8bEs0VljP58jO5YnDvbvjbANLiE3y
	 VCNja8Fzgst+n7NPLoHrdQNLysG9XmJHUH2ez6O+YuGVd8gk3ipPHN4bxIrS4/rcq9OYC
	 DXnYfwLlBzQ43xM6Z6wgA3RzTbaffgfUpaP2olRCnHAG7I1Wlbb6ygrS2BvWnHxPAxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oEZSM6+2;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23FDB606A683
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 03:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23FDB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oEZSM6+2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798772795; x=1830308795;
  h=date:from:to:cc:subject:message-id;
  bh=UUX3gJJKVR+bQldZeFX4MK1yv1VV4lQG+obhaypGLx8=;
  b=oEZSM6+2r2zKAWCDHq+bggAwgivNv7GgS9f1PcPUslYmMkggDHWgH01s
   BXWrdvIUeOqbIDxB3UYAIU38qnVAoxuKIx16FguAwKSQvAv6LA/ktFgjw
   tuufKOGC+863L5vuYdAoeU1fw9J4VlrYWpCu3cwLjQ9jG2Y9HwwtIKJE8
   64KVL+qz3o3yB44UFV7jNRj9NcUFaXW7364zft4Tg8qLHLqVpD8vKbvV9
   E1lfwqzYB4023JFNYTpUXqaNi5jGci2JOTQ43DksLzYbNQjKgJkLP/blE
   OEC/W47s/63h1jgu3lx6jOxxPRQb2/mxV+qaiYaMgkcC33OWZVes3Myge
   A==;
X-CSE-ConnectionGUID: JSLkEAGpRpynfwLMnbEHEg==
X-CSE-MsgGUID: O2ZcT/MNQQWEEeSEPILsxg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7577557"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7577557"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 19:06:34 -0800
X-CSE-ConnectionGUID: RAH/9tmRQMenWAW87dmmuA==
X-CSE-MsgGUID: 82NtYvlqQCWbbmgJ0fAGIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="17685054"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 31 Dec 2026 19:06:33 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjSyM-000000000mJ-3aht;
	Fri, 01 Jan 2027 03:06:30 +0000
Date: Fri, 01 Jan 2027 04:05:49 +0100
From: kernel test robot <lkp@intel.com>
To: Hermes Wu <Hermes.wu@ite.com.tw>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Hans Verkuil <hverkuil@kernel.org>
Subject: drivers/media/i2c/it6625.c:674:1-20:
 it6625_read_audio_info() asserts &it6625->it6625_lock is held but lacks
 __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)
Message-ID: <20270101040453.LdsyQz2Q-lkp@intel.com>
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
commit: 76d9281c6e20b48e4f442e1b3d5a267768ae819f media: i2c: it6625: decode audio status fields with FIELD_GET()
date:   4 weeks ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101040453.LdsyQz2Q-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 76d9281c6e20 ("media: i2c: it6625: decode audio status fields with FIELD_GET()")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101040453.LdsyQz2Q-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/media/i2c/it6625.c:674:1-20: it6625_read_audio_info() asserts &it6625->it6625_lock is held but lacks __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)
   drivers/media/i2c/it6625.c:1006:1-20: it6625_enable_stream_locked() asserts &it6625->it6625_lock is held but lacks __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)
   drivers/media/i2c/it6625.c:1024:1-20: it6625_set_mipi_config_locked() asserts &it6625->it6625_lock is held but lacks __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)

vim +674 drivers/media/i2c/it6625.c

   662	
   663	/*
   664	 * Sample the audio status. REG_RX_STATUS is always read; the stream
   665	 * description in 0x6B-0x6E is only read while audio is present, otherwise
   666	 * info->stream is left untouched. read_ok is false if any read failed.
   667	 */
   668	static void it6625_read_audio_info(struct it6625 *it6625,
   669					   struct it6625_audio_info *info)
   670	{
   671		u8 buf[AUDIO_INFO_LEN];
   672		int val;
   673	
 > 674		lockdep_assert_held(&it6625->it6625_lock);
   675	
   676		val = it6625_read_byte(it6625, REG_RX_STATUS);
   677		if (val < 0) {
   678			info->read_ok = false;
   679			info->vid_stable = false;
   680			info->present = false;
   681			info->avmute = false;
   682			return;
   683		}
   684	
   685		info->read_ok = true;
   686		info->vid_stable = val & B_RX_STABLE;
   687		info->present = val & B_RX_AUD_ON;
   688		info->avmute = val & B_RX_AVMUTE;
   689	
   690		if (!info->present)
   691			return;
   692	
   693		if (it6625_read_bytes(it6625, REG_HDMI_AUDIO_INFO1, buf, sizeof(buf))) {
   694			info->read_ok = false;
   695			return;
   696		}
   697	
   698		info->stream.fs_code = FIELD_GET(M_AUD_FS, buf[0]);
   699		info->stream.channels = FIELD_GET(M_AUD_CH, buf[1]);
   700		info->stream.type = FIELD_GET(M_AUD_TYPE, buf[2]);
   701		info->stream.multi_stream = buf[2] & B_AUD_MS;
   702		info->stream.is_3d = buf[2] & B_AUD_3D;
   703		info->stream.i2s_wl = FIELD_GET(M_I2S_WL, buf[3]);
   704		info->stream.out_if = FIELD_GET(M_AUD_OUT_IF, buf[3]);
   705	}
   706	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
