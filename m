Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410681;
	b=5YPFcmkSDIOmrriU7HvsUxhjiY0/J6D6OeKg6F87G9jvcs3AEm8vqMuOGQWJMWF5aCmB
	 O+bagvUboNgeczUp6MXvvs8IEp7gNE30W06JWMOVQNa/V2dBuY7YE/0INpyvRgHIb9Rt2
	 +ZTNDhiLkCL0b2ovX4AerR+EyzJPGhdFv0wspSaavRnGf3MpopffuZbSNH5xLeO8Fj7f/
	 S4lTVo4RB/dTPNWRSDK70bIGsPZqReAZSRokN3zgBCxaaKXruSoxMccVt9FP1i72JhEDK
	 fipza+WMRF/RfKANUHN2kQJ6UKY2dEmxecG0m33XE1hZShBzffgijK755Va3CLm4LBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410681;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=fGcLibh35Sj7op7ddCI9f5K6XWLorO/3lh41M0vCo9c=;
	b=GX70ACG4mLwvAl6cfOF7zX28Co2xQdeqJklFCjrir5av8U4whg8O6hJWA9ln7CTvcexI
	 VgWDg+XF1y4ayAYCd9U2z+YwphxLxtA/siqfT0gYQWGD7meAMWSbA5oQDN0KK1cXinPEA
	 u4RSAkoRpv9h8vD2IO2LMtE8L3mB7fFDz8NZtk14aSiJsewGHAB3qKegr6xSejHnKBcTw
	 4BRxfIBpnRz0ircwkoJgisyrRXLjdCVhy/kWj1fywaHhIKeRM3g5IlOM86KFcmGCuG4l6
	 5P4ZVOEKFKn4oGeuIw4TR85y6EB4q2RzUYJAWdB+DhsEh51K7NPATsV0zSrv/tKTFLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bqerG29g;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F3B606A326
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 08:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F3B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bqerG29g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797410681; x=1828946681;
  h=date:from:to:cc:subject:message-id;
  bh=fGcLibh35Sj7op7ddCI9f5K6XWLorO/3lh41M0vCo9c=;
  b=bqerG29gwAfFffzRUl2KjtT8H68soDnsrHz9GEZmKMH+kthik2Pi7a7L
   lHzZk0U1r6aoUHfsmp/mjZfkRsMFHs/xOwVfjDykZZ9rkxJxSMjgleP1c
   Km/TDME/C0OeVug4hfXPHmiLYyMw0Mfme9LmE55+/w+Nxb6GtWTmRDwSC
   k2pLIunO2vEfqJ8Mb6TGA+1wbNHf7efgE6zvrDYbwYnTjatlGz9tzJOpL
   1CTIDB9HfPwsTFcrHMbV40kUhqkHnQV4kmE5QOdMVnVpCtJVbtyU/uTSv
   kQqb6m94ZAGzfdWGoAScQ0RGE7eMsWAhdakTbbfHroUpeSByhvXZYbI3b
   Q==;
X-CSE-ConnectionGUID: FNXdyrWMSK+HewR+54LVgQ==
X-CSE-MsgGUID: uQR2GBsDQe+a2WWmshyz8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6511588"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6511588"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:44:41 -0800
X-CSE-ConnectionGUID: j4XavXCGSWylJaDgrtQ9dw==
X-CSE-MsgGUID: SS9QNXMZQrCHZveBJsdHAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17497532"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 16 Dec 2026 00:44:39 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdkcm-000000003cz-46zA;
	Wed, 16 Dec 2026 08:44:36 +0000
Date: Wed, 16 Dec 2026 09:43:55 +0100
From: kernel test robot <lkp@intel.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [morimoto:sound-cleanup-2026-12-16-2 158/288]
 sound/soc/sdca/sdca_asoc.c:1933:54: error: dereferencing pointer to
 incomplete type 'struct snd_soc_dai'
Message-ID: <20261216093712.fZvUVdjP-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/morimoto/linux sound-cleanup-2026-12-16-2
head:   c97cbcd0278895db76de46684cfd2dffd15ec506
commit: 54e1072f36ccc3e7b542eabc390c4983e21dd9de [158/288] ASoC: soc-dai: move struct snd_soc_dai to soc-dai.c
config: sparc64-randconfig-2001-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216093712.fZvUVdjP-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216093712.fZvUVdjP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216093712.fZvUVdjP-lkp@intel.com/

All errors (new ones prefixed by >>):

   sound/soc/sdca/sdca_asoc.c: In function 'sdca_asoc_dai_is_pdm':
>> sound/soc/sdca/sdca_asoc.c:1933:54: error: dereferencing pointer to incomplete type 'struct snd_soc_dai'
     struct sdca_entity *entity = &function->entities[dai->id];
                                                         ^~
--
   sound/soc/codecs/cs35l56.c: In function 'cs35l56_sdw_dai_hw_params':
>> sound/soc/codecs/cs35l56.c:701:19: error: dereferencing pointer to incomplete type 'struct snd_soc_dai'
     pconfig.num = dai->driver->base;
                      ^~


vim +1933 sound/soc/sdca/sdca_asoc.c

eaba8a7e396c72 Srinivas Kandagatla 2026-12-08  1921  
eaba8a7e396c72 Srinivas Kandagatla 2026-12-08  1922  /**
eaba8a7e396c72 Srinivas Kandagatla 2026-12-08  1923   * sdca_asoc_dai_is_pdm - True if the DAI is routed to a PDM data-port terminal
eaba8a7e396c72 Srinivas Kandagatla 2026-12-08  1924   * @function: Pointer to the Function information.
eaba8a7e396c72 Srinivas Kandagatla 2026-12-08  1925   * @dai: Pointer to the ASoC DAI.
eaba8a7e396c72 Srinivas Kandagatla 2026-12-08  1926   *
eaba8a7e396c72 Srinivas Kandagatla 2026-12-08  1927   * Return: true for SDCA_TERM_TYPE_RAW_PDM_MIC and
eaba8a7e396c72 Srinivas Kandagatla 2026-12-08  1928   * SDCA_TERM_TYPE_PDM_RENDER_STREAM, false otherwise.
eaba8a7e396c72 Srinivas Kandagatla 2026-12-08  1929   */
eaba8a7e396c72 Srinivas Kandagatla 2026-12-08  1930  bool sdca_asoc_dai_is_pdm(struct sdca_function_data *function,
eaba8a7e396c72 Srinivas Kandagatla 2026-12-08  1931  			  struct snd_soc_dai *dai)
eaba8a7e396c72 Srinivas Kandagatla 2026-12-08  1932  {
eaba8a7e396c72 Srinivas Kandagatla 2026-12-08 @1933  	struct sdca_entity *entity = &function->entities[dai->id];

:::::: The code at line 1933 was first introduced by commit
:::::: eaba8a7e396c72aff5ca4526df87907ce17453d6 ASoC: SDCA: add sdca_asoc_dai_is_pdm() helper

:::::: TO: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
