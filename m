Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441612;
	b=FUrdtCAKxUI5XhvA/4/Wi/pSmze9IaUq+ILwtbRnHTwJNgqjVAhpFlYkn8t3j9WYTVRH
	 +PKCkayvhBX7vqtJ+fRkYSG5PClV1JR575UL0Mh2pllr0cduLbbwXMje693iL6WMUsLFS
	 AmT2bTha9rNZyIUvF6Fd2Mqwe3LToeFkEozRiQ6zvSP9eAYYJOfRltJVK0o9pTH6s/dYL
	 ol+214gqhG9YRbYrGQuoOHLa7WcqE94S1+RUd3T1J5rostbI9lHBFQmLTwpx4/m4c3nTP
	 pZMBPVcQBeiZBlhMv5ggjoxq33GFJdOHnMQPngMI5bB7Tjp0ImSU+WNEV30HQns19Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441612;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6RP48mv4inXXh6BBIlMwDxMFaVQI+dm/uE54nuxoKfo=;
	b=i8wOom8eKk/qxqhVIpPoT2bV+vjLHAIU9+3GyNSfRlVG1/+drTVwgsAIpjyOJF8+OpzS
	 fo81kpRWM2I7+mH5MRZxdtwdzb1qHGC1i2ylPTqPgL2G1USFLkD4lD+OV+qaKIuxReMy9
	 gxDwm1u2YqNlJUaQGa5pT9VDx7ksS8WM4/HyaMGAToEJzIonxLKcoIOlngI2qYYValgPU
	 TqkRkY2VupoFZwbbM+ES5IBTx9tmr2MPXwOCo06ajwazNqs6ZwvTy3xeolIG5tPxU9UB/
	 JI3NwetKyDXlqCunkMVIUbJGoluS+/gwRK4/exWyiKRk1kVW+xe0Rl8/oviOl93zP4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G958LIcE;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B4B606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 17:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1B4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G958LIcE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797441611; x=1828977611;
  h=date:from:to:cc:subject:message-id;
  bh=6RP48mv4inXXh6BBIlMwDxMFaVQI+dm/uE54nuxoKfo=;
  b=G958LIcEDG60r8eYwPsR/OWlwJ64M+hv2Hzbozp/N+GRSwBhJoIHczaY
   veaSURpIMaM7299+Qm04EBbvLuFF+EQEgQlgBalFmMPGtVp76sC1Iv/o/
   x2RgygpX+/OT77frrjdmAo3IVuxMqGEdz7gAyYadEnWI45H7SsmwbufRy
   TkxJio5imxIyHeDD1wzPLSYnJD0h45AtNDQdMzyf/H4OaNaHGR5tCceP/
   qeHoopcdIJPSxoYHlhwWPoDH4EgJlSoeXORVE4rdnMuUnR1JMmxKuKPtn
   3GLPhOp+yHt51cnZCbtdwNKCraJ/Y3eFXcKAOKiCZ5rdDVwdeCjuXjK+6
   A==;
X-CSE-ConnectionGUID: 9CQij9pUQkuuApBZIPHt/w==
X-CSE-MsgGUID: 0KB8MZ2SSa6yRB268ZS9ZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6509300"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6509300"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:20:09 -0800
X-CSE-ConnectionGUID: 7nvELFYtSmuzXJkhTu7W5Q==
X-CSE-MsgGUID: THfrMzRBTwuXYts0XZSy8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17491793"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 16 Dec 2026 09:20:07 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdsfd-000000003pJ-34iG;
	Wed, 16 Dec 2026 17:20:05 +0000
Date: Wed, 16 Dec 2026 18:19:38 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-6.1 0/3]
 drivers/gpu/drm/amd/amdgpu/../display/modules/info_packet/info_packet.c:453:
 warning: Excess function parameter 'ALLMEnabled' description in
 'mod_build_hf_vsif_infopacket'
Message-ID: <20261216181031.ebYbxHpg-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android14-6.1
head:   3a602257745fc06ae3eff41a53ebeb08c00cf944
commit: 7cb4e8ba78f96980a23be4414c8f22f417c814fa [0/3] drm/amd/display: Add missing kdoc for ALLM parameters
config: x86_64-randconfig-2006-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216181031.ebYbxHpg-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216181031.ebYbxHpg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216181031.ebYbxHpg-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/gpu/drm/amd/amdgpu/../display/modules/info_packet/info_packet.c:453: warning: Excess function parameter 'ALLMEnabled' description in 'mod_build_hf_vsif_infopacket'
>> drivers/gpu/drm/amd/amdgpu/../display/modules/info_packet/info_packet.c:453: warning: Excess function parameter 'ALLMValue' description in 'mod_build_hf_vsif_infopacket'


vim +453 drivers/gpu/drm/amd/amdgpu/../display/modules/info_packet/info_packet.c

1336926f43ccad Alvin lee            2018-06-04  441  
3c2381b92cba73 Wayne Lin            2019-09-04  442  /**
88d2140f36c049 Lee Jones            2021-01-13  443   *  mod_build_hf_vsif_infopacket - Prepare HDMI Vendor Specific info frame.
3c2381b92cba73 Wayne Lin            2019-09-04  444   *                                 Follows HDMI Spec to build up Vendor Specific info frame
3c2381b92cba73 Wayne Lin            2019-09-04  445   *
88d2140f36c049 Lee Jones            2021-01-13  446   *  @stream:      contains data we may need to construct VSIF (i.e. timing_3d_format, etc.)
88d2140f36c049 Lee Jones            2021-01-13  447   *  @info_packet: output structure where to store VSIF
7cb4e8ba78f969 Srinivasan Shanmugam 2026-06-01  448   *  @ALLMEnabled: indicates whether ALLM HF-VSIF should be generated
7cb4e8ba78f969 Srinivasan Shanmugam 2026-06-01  449   *  @ALLMValue:   ALLM bit value to advertise in HF-VSIF
3c2381b92cba73 Wayne Lin            2019-09-04  450   */
3c2381b92cba73 Wayne Lin            2019-09-04  451  void mod_build_hf_vsif_infopacket(const struct dc_stream_state *stream,
75f77aafe281c5 Wayne Lin            2020-07-15  452  		struct dc_info_packet *info_packet)
3c2381b92cba73 Wayne Lin            2019-09-04 @453  {
3c2381b92cba73 Wayne Lin            2019-09-04  454  		unsigned int length = 5;
3c2381b92cba73 Wayne Lin            2019-09-04  455  		bool hdmi_vic_mode = false;
3c2381b92cba73 Wayne Lin            2019-09-04  456  		uint8_t checksum = 0;
3c2381b92cba73 Wayne Lin            2019-09-04  457  		uint32_t i = 0;
3c2381b92cba73 Wayne Lin            2019-09-04  458  		enum dc_timing_3d_format format;
3c2381b92cba73 Wayne Lin            2019-09-04  459  
3c2381b92cba73 Wayne Lin            2019-09-04  460  		info_packet->valid = false;
3c2381b92cba73 Wayne Lin            2019-09-04  461  		format = stream->timing.timing_3d_format;
3c2381b92cba73 Wayne Lin            2019-09-04  462  		if (stream->view_format == VIEW_3D_FORMAT_NONE)
3c2381b92cba73 Wayne Lin            2019-09-04  463  			format = TIMING_3D_FORMAT_NONE;
3c2381b92cba73 Wayne Lin            2019-09-04  464  
3c2381b92cba73 Wayne Lin            2019-09-04  465  		if (stream->timing.hdmi_vic != 0
3c2381b92cba73 Wayne Lin            2019-09-04  466  				&& stream->timing.h_total >= 3840
3c2381b92cba73 Wayne Lin            2019-09-04  467  				&& stream->timing.v_total >= 2160
3c2381b92cba73 Wayne Lin            2019-09-04  468  				&& format == TIMING_3D_FORMAT_NONE)
3c2381b92cba73 Wayne Lin            2019-09-04  469  			hdmi_vic_mode = true;
3c2381b92cba73 Wayne Lin            2019-09-04  470  
75f77aafe281c5 Wayne Lin            2020-07-15  471  		if ((format == TIMING_3D_FORMAT_NONE) && !hdmi_vic_mode)
3c2381b92cba73 Wayne Lin            2019-09-04  472  			return;
3c2381b92cba73 Wayne Lin            2019-09-04  473  
3c2381b92cba73 Wayne Lin            2019-09-04  474  		info_packet->sb[1] = 0x03;
3c2381b92cba73 Wayne Lin            2019-09-04  475  		info_packet->sb[2] = 0x0C;
3c2381b92cba73 Wayne Lin            2019-09-04  476  		info_packet->sb[3] = 0x00;
3c2381b92cba73 Wayne Lin            2019-09-04  477  
3c2381b92cba73 Wayne Lin            2019-09-04  478  		if (format != TIMING_3D_FORMAT_NONE)
3c2381b92cba73 Wayne Lin            2019-09-04  479  			info_packet->sb[4] = (2 << 5);
3c2381b92cba73 Wayne Lin            2019-09-04  480  
3c2381b92cba73 Wayne Lin            2019-09-04  481  		else if (hdmi_vic_mode)
3c2381b92cba73 Wayne Lin            2019-09-04  482  			info_packet->sb[4] = (1 << 5);
3c2381b92cba73 Wayne Lin            2019-09-04  483  
3c2381b92cba73 Wayne Lin            2019-09-04  484  		switch (format) {
3c2381b92cba73 Wayne Lin            2019-09-04  485  		case TIMING_3D_FORMAT_HW_FRAME_PACKING:
3c2381b92cba73 Wayne Lin            2019-09-04  486  		case TIMING_3D_FORMAT_SW_FRAME_PACKING:
3c2381b92cba73 Wayne Lin            2019-09-04  487  			info_packet->sb[5] = (0x0 << 4);
3c2381b92cba73 Wayne Lin            2019-09-04  488  			break;
3c2381b92cba73 Wayne Lin            2019-09-04  489  
3c2381b92cba73 Wayne Lin            2019-09-04  490  		case TIMING_3D_FORMAT_SIDE_BY_SIDE:
3c2381b92cba73 Wayne Lin            2019-09-04  491  		case TIMING_3D_FORMAT_SBS_SW_PACKED:
3c2381b92cba73 Wayne Lin            2019-09-04  492  			info_packet->sb[5] = (0x8 << 4);
3c2381b92cba73 Wayne Lin            2019-09-04  493  			length = 6;
3c2381b92cba73 Wayne Lin            2019-09-04  494  			break;
3c2381b92cba73 Wayne Lin            2019-09-04  495  
3c2381b92cba73 Wayne Lin            2019-09-04  496  		case TIMING_3D_FORMAT_TOP_AND_BOTTOM:
3c2381b92cba73 Wayne Lin            2019-09-04  497  		case TIMING_3D_FORMAT_TB_SW_PACKED:
3c2381b92cba73 Wayne Lin            2019-09-04  498  			info_packet->sb[5] = (0x6 << 4);
3c2381b92cba73 Wayne Lin            2019-09-04  499  			break;
3c2381b92cba73 Wayne Lin            2019-09-04  500  
3c2381b92cba73 Wayne Lin            2019-09-04  501  		default:
3c2381b92cba73 Wayne Lin            2019-09-04  502  			break;
3c2381b92cba73 Wayne Lin            2019-09-04  503  		}
3c2381b92cba73 Wayne Lin            2019-09-04  504  
3c2381b92cba73 Wayne Lin            2019-09-04  505  		if (hdmi_vic_mode)
3c2381b92cba73 Wayne Lin            2019-09-04  506  			info_packet->sb[5] = stream->timing.hdmi_vic;
3c2381b92cba73 Wayne Lin            2019-09-04  507  
3c2381b92cba73 Wayne Lin            2019-09-04  508  		info_packet->hb0 = HDMI_INFOFRAME_TYPE_VENDOR;
3c2381b92cba73 Wayne Lin            2019-09-04  509  		info_packet->hb1 = 0x01;
3c2381b92cba73 Wayne Lin            2019-09-04  510  		info_packet->hb2 = (uint8_t) (length);
3c2381b92cba73 Wayne Lin            2019-09-04  511  
3c2381b92cba73 Wayne Lin            2019-09-04  512  		checksum += info_packet->hb0;
3c2381b92cba73 Wayne Lin            2019-09-04  513  		checksum += info_packet->hb1;
3c2381b92cba73 Wayne Lin            2019-09-04  514  		checksum += info_packet->hb2;
3c2381b92cba73 Wayne Lin            2019-09-04  515  
3c2381b92cba73 Wayne Lin            2019-09-04  516  		for (i = 1; i <= length; i++)
3c2381b92cba73 Wayne Lin            2019-09-04  517  			checksum += info_packet->sb[i];
3c2381b92cba73 Wayne Lin            2019-09-04  518  
3c2381b92cba73 Wayne Lin            2019-09-04  519  		info_packet->sb[0] = (uint8_t) (0x100 - checksum);
3c2381b92cba73 Wayne Lin            2019-09-04  520  
3c2381b92cba73 Wayne Lin            2019-09-04  521  		info_packet->valid = true;
3c2381b92cba73 Wayne Lin            2019-09-04  522  }
3c2381b92cba73 Wayne Lin            2019-09-04  523  

:::::: The code at line 453 was first introduced by commit
:::::: 3c2381b92cba739b19be9beecdcb49d4730a42f2 drm/amd/display: add support for VSIP info packet

:::::: TO: Wayne Lin <Wayne.Lin@amd.com>
:::::: CC: Alex Deucher <alexander.deucher@amd.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
