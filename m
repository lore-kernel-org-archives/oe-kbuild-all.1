Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408820;
	b=o9b0XiPCe1qjnzgn79sU/brP9Njx5lTKKCmhRoNZw//+o8UgWUHoZgvXp/qpNOlLLj+H
	 u5w9WY+vonehCElUC2hsuiZPaUH+rq2XpM4vrEZnWZzM5XDUFqkfnO8ErkX+jt+3hEysi
	 NkfYSFltgBGVWeUPsvHQYINRfrc9CalwtSn1D9hb5bWkfNiq0P30hdX8/PlQaJNMUo0uR
	 WmanvjJ0tbsJci7MMoPDZKc6zgcg2ixsu+HpsW3qK+74hcCSgSHKUD+dhX1gtCKfj+CWQ
	 ux27yCz3kQ0RHuPL/vWWBK32cV3rWdktFFb4o5N2RKYZjt1Bnai9MMHc41sIo2DwqSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408820;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=WpgwCRpNQBDtqbeivzoy/Z+xsUfozwGmZgx8+8QW9sw=;
	b=08mn+4Y0jFufh5/cu+RrsOQoi+Upt9wUSje9FIhsNMQCwZbngiM7y/8ZfEUu+vwk9t22
	 /52CheOPJE5IV5eTnkYp/BLOioujLavbwzbMpcihrb1jWy/cXp/VohchTXEx1StNj31y4
	 FLW+H9ThXFik0w4QxvsVLLioHn+JH+crGLwCpKPD6tLvBO+RVuHA/3npQdrIpBepJfEVR
	 QNEE3//Hrl8iiXkPGAkxIUEcRKIQYIRikYj6pzceUy0T1HMw84ayWmpBSsq96F0yM3TnD
	 bClCx1ADJEuZaVDQ9OBxDoRYsgS/0v5h8vOFgvx2KylUyusmtlIPojIaK+J5iv6aBeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZuG4QvY0;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91F1606A31F
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 08:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C91F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZuG4QvY0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797408819; x=1828944819;
  h=date:from:to:cc:subject:message-id;
  bh=lYDIbOddjGOm8BweEZtB5ReKnQYFL8R+DFdg7uYxlAg=;
  b=ZuG4QvY06TqFDCZIgyku82MRXjAk+sIpjqSFAGWeEjpjgH0/9dRnYupJ
   xrcUmZzXadMFssZ34T3/ZRUVa/ylkCd5NzRde80ps/XixMLvYQdHd4V/A
   P6pcCpihWoXbw2CNDyI28K7nvgFI6y69GyC5g5LqPjnjqPxCuGLwXQfGQ
   hmFSvvK9eeYlWtdWBS0d2zhmOnWImQKXd6+w97QcyVGpe5b0VHHMAoIAy
   qiYsdVMoQtQUNy6R2FMGcIodFAB0bmmc9CMr0Ih6SuDQAOEz9nr75tIiU
   orrnxnbfkcZDgE303YiCUL9Y27qdsiB9VksPJnmkOtFY5Dq4+bFbaUZLd
   w==;
X-CSE-ConnectionGUID: +GdykrcBRASW9t6O22r9lw==
X-CSE-MsgGUID: Akw9jepmSHSY62Q+rFgOfg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="150577"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="150577"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:13:39 -0800
X-CSE-ConnectionGUID: /0YBWH34SL61TIk1/mDg/Q==
X-CSE-MsgGUID: RL5/ZfPdSoymg1oFVitR7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="19001704"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 00:13:38 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdk8l-000000003cX-42u0;
	Wed, 16 Dec 2026 08:13:35 +0000
Date: Wed, 16 Dec 2026 09:13:12 +0100
From: kernel test robot <lkp@intel.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [morimoto:sound-cleanup-2026-12-16-2 161/288]
 sound/soc/codecs/lpass-va-macro.c:858:20: error: invalid use of undefined
 type 'struct snd_soc_component'
Message-ID: <20261216091219.ZFeB9EAY-lkp@intel.com>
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
commit: fb11cb1ed1fbf04b5f0c25204048b0922378ba2b [161/288] ASoC: soc-component: capsuling Component
config: microblaze-randconfig-2001-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216091219.ZFeB9EAY-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 10.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216091219.ZFeB9EAY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216091219.ZFeB9EAY-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/device.h:15,
                    from include/linux/platform_device.h:13,
                    from sound/soc/codecs/lpass-va-macro.c:13:
   sound/soc/codecs/lpass-va-macro.c: In function 'va_macro_put_dec_mux':
>> sound/soc/codecs/lpass-va-macro.c:858:20: error: invalid use of undefined type 'struct snd_soc_component'
     858 |   dev_err(component->dev, "%s: e->reg: 0x%x not expected\n",
         |                    ^~
   include/linux/dev_printk.h:110:11: note: in definition of macro 'dev_printk_index_wrap'
     110 |   _p_func(dev, fmt, ##__VA_ARGS__);   \
         |           ^~~
   sound/soc/codecs/lpass-va-macro.c:858:3: note: in expansion of macro 'dev_err'
     858 |   dev_err(component->dev, "%s: e->reg: 0x%x not expected\n",
         |   ^~~~~~~


vim +858 sound/soc/codecs/lpass-va-macro.c

7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  823  
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  824  static int va_macro_put_dec_mux(struct snd_kcontrol *kcontrol,
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  825  				struct snd_ctl_elem_value *ucontrol)
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  826  {
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  827  	struct snd_soc_dapm_widget *widget = snd_soc_dapm_kcontrol_to_widget(kcontrol);
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  828  	struct snd_soc_component *component =
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  829  		snd_soc_dapm_to_component(widget->dapm);
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  830  	struct soc_enum *e = (struct soc_enum *)kcontrol->private_value;
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  831  	unsigned int val;
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  832  	u16 mic_sel_reg;
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  833  	int decimator;
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  834  	int ret;
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  835  
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  836  	val = ucontrol->value.enumerated.item[0];
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  837  	if (val >= e->items)
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  838  		return -EINVAL;
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  839  
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  840  	switch (e->reg) {
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  841  	case CDC_VA_INP_MUX_ADC_MUX0_CFG1:
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  842  		decimator = 0;
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  843  		mic_sel_reg = CDC_VA_TX0_TX_PATH_CFG0;
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  844  		break;
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  845  	case CDC_VA_INP_MUX_ADC_MUX1_CFG1:
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  846  		decimator = 1;
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  847  		mic_sel_reg = CDC_VA_TX1_TX_PATH_CFG0;
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  848  		break;
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  849  	case CDC_VA_INP_MUX_ADC_MUX2_CFG1:
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  850  		decimator = 2;
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  851  		mic_sel_reg = CDC_VA_TX2_TX_PATH_CFG0;
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  852  		break;
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  853  	case CDC_VA_INP_MUX_ADC_MUX3_CFG1:
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  854  		decimator = 3;
58aad93015b9dc Srinivas Kandagatla 2020-11-05  855  		mic_sel_reg = CDC_VA_TX3_TX_PATH_CFG0;
58aad93015b9dc Srinivas Kandagatla 2020-11-05  856  		break;
58aad93015b9dc Srinivas Kandagatla 2020-11-05  857  	default:
58aad93015b9dc Srinivas Kandagatla 2020-11-05 @858  		dev_err(component->dev, "%s: e->reg: 0x%x not expected\n",
58aad93015b9dc Srinivas Kandagatla 2020-11-05  859  			__func__, e->reg);
58aad93015b9dc Srinivas Kandagatla 2020-11-05  860  		return -EINVAL;
58aad93015b9dc Srinivas Kandagatla 2020-11-05  861  	}
58aad93015b9dc Srinivas Kandagatla 2020-11-05  862  
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  863  	ret = snd_soc_dapm_put_enum_double(kcontrol, ucontrol);
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  864  	if (ret < 0)
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  865  		return ret;
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  866  
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  867  	/*
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  868  	 * This mux selects the input domain of the decimator, so ADC_DMIC_SEL
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  869  	 * has to follow it. Resolve it from the mux register once DAPM has
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  870  	 * accepted the write, the same way the decimator power up sequence
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  871  	 * does. When both sub muxes have an input selected the decimator stays
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  872  	 * powered across the switch, so va_macro_enable_dec() does not run and
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  873  	 * would leave ADC_DMIC_SEL on the previous domain.
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  874  	 */
58aad93015b9dc Srinivas Kandagatla 2020-11-05  875  	snd_soc_component_update_bits(component, mic_sel_reg,
58aad93015b9dc Srinivas Kandagatla 2020-11-05  876  				      CDC_VA_TX_PATH_ADC_DMIC_SEL_MASK,
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  877  				      is_amic_enabled(component, decimator) ?
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  878  				      CDC_VA_TX_PATH_ADC_DMIC_SEL_ADC :
58aad93015b9dc Srinivas Kandagatla 2020-11-05  879  				      CDC_VA_TX_PATH_ADC_DMIC_SEL_DMIC);
58aad93015b9dc Srinivas Kandagatla 2020-11-05  880  
7ae4e8bbf3666c Mohammad Rafi Shaik 2026-12-07  881  	return ret;
58aad93015b9dc Srinivas Kandagatla 2020-11-05  882  }
58aad93015b9dc Srinivas Kandagatla 2020-11-05  883  

:::::: The code at line 858 was first introduced by commit
:::::: 58aad93015b9dc7cb8966c1dc775ec69f0280b79 ASoC: codecs: lpass-va-macro: add dapm widgets and routes

:::::: TO: Srinivas Kandagatla <srinivas.kandagatla@linaro.org>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
