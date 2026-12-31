Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746681;
	b=pbm9Z+hrEP3GvSAA4B3UoMAW1i5dtZSRz32QlX88ebaulWdGrbPF/A2ctuBJqBVcPOwI
	 Ua7oYCm/iIblKXojJWn1ggjLR4j7L8cXB7bJS8GAVC1AFGRwwXcNDOQIfZ3SG1PeRchqI
	 pfK4Jj5OuP6e5oFWkGGXnU86OWGsvvQBsH8RHI2eSclUXqXxy17Zdl8BQlvdoo+kE+Hne
	 HrTTYUJrGAZnxnyLUufx+meH1XrrHPXxmNfOgrCf8gfrCUKOJvNEk7g2G4pfouZyW1Vqe
	 2ATuiLRc0+1AzA3a8fB05IapfbyWyQjg8N4hutJrxh7NuRL9y+IaK2+bw8X3qgbC9WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746681;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/J7pmY0TODqTF8POiWGDlYnwXQuuu9WtXacdUdaJVtw=;
	b=F8E4Akuvmgrd70ER3FYq047tz3/TFeKxifkkAA0q+B9cJPv6C55D6TItu/lqptakE6Zk
	 HTRnZSRYIIfBFBhvdTVRv/qJISPArebD0xSEsAKYfxBAC76plUgHKhDEnvc9HsY6hwxyw
	 vF5tM77dYdp3taCFj9Ea1JMY0w20LvssusW3fkXZpmhhrKCpYsPYTLq9cudC4h9wzAOh4
	 TiM+ER3XhfCqx8hxYrIUKKGOkLGHSmx4Wsh+5U8ZOJ+k92+9ICnqh9petxKMsge5ha2zd
	 fdov9iNRIS/HBCNOz86ix2V+ha3G4pKo8m+YfKzA0nSfpJRYWE+TQ5gFenX1FSQ3DMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ADGHq8gt;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4418606A31F
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 19:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4418606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ADGHq8gt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798746681; x=1830282681;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=/J7pmY0TODqTF8POiWGDlYnwXQuuu9WtXacdUdaJVtw=;
  b=ADGHq8gtSED1LGQKxsz7FC9CeNDrxzhfimWaDUsjoTYd2ACUnGj1eGu/
   rFHaMwlrTsU+SB9cD7O5rDF6IXTkXeKUrui6aehWFUpMYYO4pzDNlKtRJ
   BA2VN3Rufu2+amA5CSq6dvm8/SJOND44koaXUWCAHPRa08Fl9+GvvtSiU
   hW0ZEKtt8F/tJ4PFiEzMQNJH9+c0Ec+uukw3Nt0xNyjj/gDAYDoHctGrC
   Yu0L7WoFdtLMrpg2DsiguMXw/4ofdD1zHL97RM9OCG9oZamX2wHwvoU0j
   ZxGuf+7NBi/ag0B6+2/D1U7wle4AB7m+K58ZVj7rxoFGZhDnXTVsCMR+j
   A==;
X-CSE-ConnectionGUID: c4vge+PoQiKhZVy7bvTXhg==
X-CSE-MsgGUID: xx9QTSy7RNiH3JhktITiwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7585101"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7585101"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 11:51:20 -0800
X-CSE-ConnectionGUID: P0TsOoVpQzi6OPhnq7XRaQ==
X-CSE-MsgGUID: 4JcB9gcYTYO6+mQ+hk/mRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="21455551"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 31 Dec 2026 11:51:19 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjMBB-000000000aF-0KD4;
	Thu, 31 Dec 2026 19:51:17 +0000
Date: Thu, 31 Dec 2026 20:50:17 +0100
From: kernel test robot <lkp@intel.com>
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: Re: [RFC net-next  4/4] net: phy: Add driver for Motorcomm Quad
 2.5GbE phy
Message-ID: <20261231204902.OpnagHhV-lkp@intel.com>
References: <20261231091050.539312-5-kyle.switch@motor-comm.com>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231091050.539312-5-kyle.switch@motor-comm.com>

Hi Kyle,

[This is a private test report for your RFC patch.]
kernel test robot noticed the following build warnings:

[auto build test WARNING on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Kyle-Switch/dt-bindings-net-Document-Motorcomm-YT8824-PHY-package/20261231-171047
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261231091050.539312-5-kyle.switch%40motor-comm.com
patch subject: [RFC net-next  4/4] net: phy: Add driver for Motorcomm Quad 2.5GbE phy
config: arc-randconfig-2006-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231204902.OpnagHhV-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231204902.OpnagHhV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231204902.OpnagHhV-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/net/phy/motorcomm.c: In function 'yt8824_config_utp_init_paged':
>> drivers/net/phy/motorcomm.c:4735:6: warning: unused variable 'val' [-Wunused-variable]
     int val = 0;
         ^~~
   during RTL pass: mach
   drivers/net/phy/motorcomm.c: In function 'yt8821_read_status':
   drivers/net/phy/motorcomm.c:3942:1: internal compiler error: in arc_ifcvt, at config/arc/arc.c:9110
    }
    ^
   Please submit a full bug report,
   with preprocessed source if appropriate.
   See <https://gcc.gnu.org/bugs/> for instructions.


vim +/val +4735 drivers/net/phy/motorcomm.c

  4718	
  4719	/**
  4720	 * yt8824_config_utp_init_paged() - config phy8824 utp init
  4721	 * @phydev: target phy_device struct
  4722	 *
  4723	 * UTP ext register space starts at 0x0 and is private to each UTP.
  4724	 * UTP top ext register space starts at 0xa000 and is shared by
  4725	 * adjacent UTP pairs: UTP0/UTP1 share one address space, and
  4726	 * UTP2/UTP3 share another.
  4727	 *
  4728	 * Returns: 0 or negative errno code
  4729	 */
  4730	static int yt8824_config_utp_init_paged(struct phy_device *phydev)
  4731	{
  4732		int ctrl = 0;
  4733		int mask = 0;
  4734		int ret = 0;
> 4735		int val = 0;
  4736		int r;
  4737	
  4738		/*
  4739		 * No SerDes isolate workaround here: this runs only from
  4740		 * yt8824_config_init(), before the shared lane is active, and
  4741		 * yt8824_soft_reset() at the end of config_init applies the full
  4742		 * isolate/softreset sequence. Do not call this outside the
  4743		 * config_init path without adding the workaround.
  4744		 */
  4745		ret = yt8824_power_down(phydev);
  4746		if (ret < 0)
  4747			goto err_restore;
  4748	
  4749		ret = phy8824_page_write_with_lock(phydev, YT8824_RSSR_UTP_SPACE);
  4750		if (ret < 0)
  4751			return ret;
  4752	
  4753		/* write protecting */
  4754		mask = YT8824_WRITE_PROTECT;
  4755		ctrl = YT8824_WRITE_PROTECT;
  4756		ret = ytphy_modify_ext_with_lock(phydev,
  4757						 YT8824_WRITE_PROTECT_CAL_REG,
  4758						 mask, ctrl);
  4759		if (ret < 0)
  4760			goto err_restore;
  4761	
  4762		/* idle err detect enable */
  4763		ctrl = YT8824_IDLE_DETECT;
  4764		mask = YT8824_IDLE_DETECT;
  4765		ret = ytphy_modify_ext_with_lock(phydev,
  4766						 YT8824_IDLE_CTRL_REG,
  4767						 mask, ctrl);
  4768		if (ret < 0)
  4769			goto err_restore;
  4770	
  4771		/* optimized 2.5G long cable performance */
  4772		ctrl = FIELD_PREP(YT8824_TRACE_LNG_GAIN_THR_2500, 0x50);
  4773		ctrl |= FIELD_PREP(YT8824_TRACE_MED_GAIN_THR_2500, 0x38);
  4774		mask = YT8824_TRACE_LNG_GAIN_THR_2500 |
  4775		       YT8824_TRACE_MED_GAIN_THR_2500;
  4776		ret = ytphy_modify_ext_with_lock(phydev,
  4777						 YT8824_TRACE_GAIN_THR_REG,
  4778						 mask, ctrl);
  4779		if (ret < 0)
  4780			goto err_restore;
  4781	
  4782		ctrl = FIELD_PREP(YT8824_PRM_LARGE_SLAVE_2500, 0x68);
  4783		mask = YT8824_PRM_LARGE_SLAVE_2500;
  4784		ret = ytphy_modify_ext_with_lock(phydev,
  4785						 YT8824_PRM_LONG_REG,
  4786						 mask, ctrl);
  4787		if (ret < 0)
  4788			goto err_restore;
  4789	
  4790		ctrl = FIELD_PREP(YT8824_PRM_SMALL_LNG_2500, 0xa0);
  4791		mask = YT8824_PRM_SMALL_LNG_2500;
  4792		ret = ytphy_modify_ext_with_lock(phydev,
  4793						 YT8824_PRM_SMALL_REG,
  4794						 mask, ctrl);
  4795		if (ret < 0)
  4796			goto err_restore;
  4797	
  4798		/* optimized fast retrain */
  4799		ctrl = FIELD_PREP(YT8824_LINK_FAIL_SIG, 0x21);
  4800		mask = YT8824_LINK_FAIL_SIG;
  4801		ret = ytphy_modify_ext_with_lock(phydev,
  4802						 YT8824_FAST_RETRAIN_REG,
  4803						 mask, ctrl);
  4804		if (ret < 0)
  4805			goto err_restore;
  4806	
  4807		ctrl = FIELD_PREP(YT8824_EN_GATE_GMII_CLK, 0);
  4808		mask = YT8824_EN_GATE_GMII_CLK;
  4809		ret = ytphy_modify_ext_with_lock(phydev,
  4810						 YT8824_EN_GATE_CTRL_REG,
  4811						 mask, ctrl);
  4812		if (ret < 0)
  4813			goto err_restore;
  4814	
  4815		/* 2.5G PMA tone */
  4816		ctrl = FIELD_PREP(YT8824_DAC_BIAS_CFG_2500, 0xa);
  4817		mask = YT8824_DAC_BIAS_CFG_2500;
  4818		ret = ytphy_modify_ext_with_lock(phydev,
  4819						 YT8824_DAC_BIAS_CFG_REG,
  4820						 mask, ctrl);
  4821		if (ret < 0)
  4822			goto err_restore;
  4823	
  4824		/* optimized 2.5G PMA */
  4825		ctrl = FIELD_PREP(YT8824_DAC_IMID_CH2, 0x39);
  4826		ctrl |= FIELD_PREP(YT8824_DAC_IMID_CH3, 0x39);
  4827		mask = YT8824_DAC_IMID_CH2 | YT8824_DAC_IMID_CH3;
  4828		ret = ytphy_modify_ext_with_lock(phydev,
  4829						 YT8824_DAC_IMID_CFG_REG,
  4830						 mask, ctrl);
  4831		if (ret < 0)
  4832			goto err_restore;
  4833	
  4834		ctrl = FIELD_PREP(YT8824_DAC_IMID_CH0, 0x39);
  4835		ctrl |= FIELD_PREP(YT8824_DAC_IMID_CH1, 0x39);
  4836		mask = YT8824_DAC_IMID_CH0 | YT8824_DAC_IMID_CH1;
  4837		ret = ytphy_modify_ext_with_lock(phydev,
  4838						 YT8824_DAC_IMID_CFG1_REG,
  4839						 mask, ctrl);
  4840		if (ret < 0)
  4841			goto err_restore;
  4842	
  4843		ctrl = FIELD_PREP(YT8824_DAC_IMSB_CH2, 0x39);
  4844		ctrl |= FIELD_PREP(YT8824_DAC_IMSB_CH3, 0x39);
  4845		mask = YT8824_DAC_IMSB_CH2 | YT8824_DAC_IMSB_CH3;
  4846		ret = ytphy_modify_ext_with_lock(phydev,
  4847						 YT8824_DAC_IMSB_CFG_REG,
  4848						 mask, ctrl);
  4849		if (ret < 0)
  4850			goto err_restore;
  4851	
  4852		ctrl = FIELD_PREP(YT8824_DAC_IMSB_CH0, 0x39);
  4853		ctrl |= FIELD_PREP(YT8824_DAC_IMSB_CH1, 0x39);
  4854		mask = YT8824_DAC_IMSB_CH0 | YT8824_DAC_IMSB_CH1;
  4855		ret = ytphy_modify_ext_with_lock(phydev,
  4856						 YT8824_DAC_IMSB_CFG1_REG,
  4857						 mask, ctrl);
  4858		if (ret < 0)
  4859			goto err_restore;
  4860	
  4861		/* optimized 1000M cable length threshold */
  4862		ctrl = FIELD_PREP(YT8824_TRACE_LNG_GAIN_THR, 0x2b);
  4863		mask = YT8824_TRACE_LNG_GAIN_THR;
  4864		ret = ytphy_modify_ext_with_lock(phydev,
  4865						 YT8824_TRACE_LNG_GAIN_REG,
  4866						 mask, ctrl);
  4867		if (ret < 0)
  4868			goto err_restore;
  4869	
  4870		ctrl = FIELD_PREP(YT8824_TRACE_MED_GAIN_THR, 0x1d);
  4871		mask = YT8824_TRACE_MED_GAIN_THR;
  4872		ret = ytphy_modify_ext_with_lock(phydev,
  4873						 YT8824_TRACE_MED_GAIN_REG,
  4874						 mask, ctrl);
  4875		if (ret < 0)
  4876			goto err_restore;
  4877	
  4878		/* 100M PMA amplitude */
  4879		ctrl = FIELD_PREP(YT8824_DAC_IMID_CH3_ORG, 0x45);
  4880		ctrl |= FIELD_PREP(YT8824_DAC_IMID_CH2_ORG, 0x45);
  4881		mask = YT8824_DAC_IMID_CH3_ORG | YT8824_DAC_IMID_CH2_ORG;
  4882		ret = ytphy_modify_ext_with_lock(phydev,
  4883						 YT8824_DAC_IMID_CH2_CH3_CFG_ORG_REG,
  4884						 mask, ctrl);
  4885		if (ret < 0)
  4886			goto err_restore;
  4887	
  4888		ctrl = FIELD_PREP(YT8824_DAC_IMID_CH1_ORG, 0x45);
  4889		ctrl |= FIELD_PREP(YT8824_DAC_IMID_CH0_ORG, 0x45);
  4890		mask = YT8824_DAC_IMID_CH1_ORG | YT8824_DAC_IMID_CH0_ORG;
  4891		ret = ytphy_modify_ext_with_lock(phydev,
  4892						 YT8824_DAC_IMID_CH0_CH1_CFG_ORG_REG,
  4893						 mask, ctrl);
  4894		if (ret < 0)
  4895			goto err_restore;
  4896	
  4897		ctrl = FIELD_PREP(YT8824_DAC_IMSB_CH3_ORG, 0x45);
  4898		ctrl |= FIELD_PREP(YT8824_DAC_IMSB_CH2_ORG, 0x45);
  4899		mask = YT8824_DAC_IMSB_CH2_ORG | YT8824_DAC_IMSB_CH3_ORG;
  4900		ret = ytphy_modify_ext_with_lock(phydev,
  4901						 YT8824_DAC_IMSB_CH2_CH3_CFG_ORG_REG,
  4902						 mask, ctrl);
  4903		if (ret < 0)
  4904			goto err_restore;
  4905	
  4906		ctrl = FIELD_PREP(YT8824_DAC_IMSB_CH1_ORG, 0x45);
  4907		ctrl |= FIELD_PREP(YT8824_DAC_IMSB_CH0_ORG, 0x45);
  4908		mask = YT8824_DAC_IMSB_CH1_ORG | YT8824_DAC_IMSB_CH0_ORG;
  4909		ret = ytphy_modify_ext_with_lock(phydev,
  4910						 YT8824_DAC_IMSB_CH0_CH1_CFG_ORG_REG,
  4911						 mask, ctrl);
  4912		if (ret < 0)
  4913			goto err_restore;
  4914	
  4915		/* optimized 100M cable length threshold */
  4916		ctrl = FIELD_PREP(YT8824_TRACE_LNG_GAIN_THR_100, 0x2A);
  4917		ctrl |= FIELD_PREP(YT8824_TRACE_MED_GAIN_THR_100, 0x1D);
  4918		mask = YT8824_TRACE_LNG_GAIN_THR_100 | YT8824_TRACE_MED_GAIN_THR_100;
  4919		ret = ytphy_modify_ext_with_lock(phydev,
  4920						 YT8824_TRACE_LNG_GAIN_100_REG,
  4921						 mask, ctrl);
  4922		if (ret < 0)
  4923			goto err_restore;
  4924	
  4925		ctrl = FIELD_PREP(YT8824_CABLE_VSHT_THR_S, 0x36);
  4926		mask = YT8824_CABLE_VSHT_THR_S;
  4927		ret = ytphy_modify_ext_with_lock(phydev, YT8824_CABLE_VSHT_REG,
  4928						 mask, ctrl);
  4929		if (ret < 0)
  4930			goto err_restore;
  4931	
  4932		/* 10M PMA amplitude */
  4933		ctrl = FIELD_PREP(YT8824_DAC_LPFIL_ADJ_CH3_10, 0x18);
  4934		ctrl |= FIELD_PREP(YT8824_DAC_LPFIL_ADJ_CH2_10, 0x18);
  4935		mask = YT8824_DAC_LPFIL_ADJ_CH3_10 | YT8824_DAC_LPFIL_ADJ_CH2_10;
  4936		ret = ytphy_modify_ext_with_lock(phydev,
  4937						 YT8824_DAC_LPFIL_CH2_CH3_ADJ_REG,
  4938						 mask, ctrl);
  4939		if (ret < 0)
  4940			goto err_restore;
  4941	
  4942		ctrl = FIELD_PREP(YT8824_DAC_LPFIL_ADJ_CH1_10, 0x18);
  4943		ctrl |= FIELD_PREP(YT8824_DAC_LPFIL_ADJ_CH0_10, 0x18);
  4944		mask = YT8824_DAC_LPFIL_ADJ_CH1_10 | YT8824_DAC_LPFIL_ADJ_CH0_10;
  4945		ret = ytphy_modify_ext_with_lock(phydev,
  4946						 YT8824_DAC_LPFIL_CH0_CH1_ADJ_REG,
  4947						 mask, ctrl);
  4948		if (ret < 0)
  4949			goto err_restore;
  4950	
  4951		/* optimized 10M cable length threshold */
  4952		ctrl = FIELD_PREP(YT8824_DAC_IMID_CFG_CH3_10_ORG, 0x6C);
  4953		ctrl |= FIELD_PREP(YT8824_DAC_IMID_CFG_CH2_10_ORG, 0x6C);
  4954		mask = YT8824_DAC_IMID_CFG_CH3_10_ORG | YT8824_DAC_IMID_CFG_CH2_10_ORG;
  4955		ret = ytphy_modify_ext_with_lock(phydev,
  4956						 YT8824_DAC_IMID_CFG_CH2_CH3_10_ORG,
  4957						 mask, ctrl);
  4958		if (ret < 0)
  4959			goto err_restore;
  4960	
  4961		ctrl = FIELD_PREP(YT8824_DAC_IMID_CFG_CH1_10_ORG, 0x6C);
  4962		ctrl |= FIELD_PREP(YT8824_DAC_IMID_CFG_CH0_10_ORG, 0x6C);
  4963		mask = YT8824_DAC_IMID_CFG_CH1_10_ORG | YT8824_DAC_IMID_CFG_CH0_10_ORG;
  4964		ret = ytphy_modify_ext_with_lock(phydev,
  4965						 YT8824_DAC_IMID_CFG_CH0_CH1_10_ORG,
  4966						 mask, ctrl);
  4967		if (ret < 0)
  4968			goto err_restore;
  4969	
  4970		/* optimized DAC IMSB config for CH2/CH3 */
  4971		ctrl = FIELD_PREP(YT8824_DAC_IMSB_CFG_CH3_10_ORG, 0x6C);
  4972		ctrl |= FIELD_PREP(YT8824_DAC_IMSB_CFG_CH2_10_ORG, 0x6C);
  4973		mask = YT8824_DAC_IMSB_CFG_CH3_10_ORG | YT8824_DAC_IMSB_CFG_CH2_10_ORG;
  4974		ret = ytphy_modify_ext_with_lock(phydev,
  4975						 YT8824_DAC_IMSB_CFG_CH2_CH3_10_ORG,
  4976						 mask, ctrl);
  4977		if (ret < 0)
  4978			goto err_restore;
  4979	
  4980		/* optimized DAC IMSB config for CH0/CH1 */
  4981		ctrl = FIELD_PREP(YT8824_DAC_IMSB_CFG_CH1_10_ORG, 0x6C);
  4982		ctrl |= FIELD_PREP(YT8824_DAC_IMSB_CFG_CH0_10_ORG, 0x6C);
  4983		mask = YT8824_DAC_IMSB_CFG_CH1_10_ORG | YT8824_DAC_IMSB_CFG_CH0_10_ORG;
  4984		ret = ytphy_modify_ext_with_lock(phydev,
  4985						 YT8824_DAC_IMSB_CFG_CH0_CH1_10_ORG,
  4986						 mask, ctrl);
  4987		if (ret < 0)
  4988			goto err_restore;
  4989	
  4990		/* optimize utp 1000M performance */
  4991		ctrl = FIELD_PREP(YT8824_WAIT_TO_1000, 0xFF);
  4992		mask = YT8824_WAIT_TO_1000;
  4993		ret = ytphy_modify_ext_with_lock(phydev, YT8824_FFE_REG, mask, ctrl);
  4994		if (ret < 0)
  4995			goto err_restore;
  4996	
  4997		ctrl = FIELD_PREP(YT8824_EN_GATE_PHYDBG, 0);
  4998		ctrl |= FIELD_PREP(YT8824_EN_GATE_BT1000, 0);
  4999		mask = YT8824_EN_GATE_PHYDBG | YT8824_EN_GATE_BT1000;
  5000		ret = ytphy_modify_ext_with_lock(phydev, YT8824_EN_GATE_REG,
  5001						 mask, ctrl);
  5002		if (ret < 0)
  5003			goto err_restore;
  5004	
  5005		ctrl = FIELD_PREP(YT8824_CNT_ERR_AUTO, 1);
  5006		mask = YT8824_CNT_ERR_AUTO;
  5007		ret = ytphy_modify_ext_with_lock(phydev, YT8824_CNT_REG, mask, ctrl);
  5008		if (ret < 0)
  5009			goto err_restore;
  5010	
  5011		ctrl = FIELD_PREP(YT8824_PRM_LARGE_MASTER_1000, 0x94);
  5012		mask = YT8824_PRM_LARGE_MASTER_1000;
  5013		ret = ytphy_modify_ext_with_lock(phydev, YT8824_PRM_LARGE_MASTER_REG,
  5014						 mask, ctrl);
  5015		if (ret < 0)
  5016			goto err_restore;
  5017	
  5018		ctrl = FIELD_PREP(YT8824_PRM_LARGE_SLAVE_1000, 0x094);
  5019		mask = YT8824_PRM_LARGE_SLAVE_1000;
  5020		ret = ytphy_modify_ext_with_lock(phydev, YT8824_PRM_LARGE_SLAVE_REG,
  5021						 mask, ctrl);
  5022		if (ret < 0)
  5023			goto err_restore;
  5024	
  5025		ctrl = FIELD_PREP(YT8824_SIG_GONE_THR_1000, 0x08);
  5026		mask = YT8824_SIG_GONE_THR_1000;
  5027		ret = ytphy_modify_ext_with_lock(phydev, YT8824_SIG_GONE_REG,
  5028						 mask, ctrl);
  5029		if (ret < 0)
  5030			goto err_restore;
  5031	
  5032		ctrl = FIELD_PREP(YT8824_EC_NX_TRAIN_COARSE_TO_1000, 0x40);
  5033		mask = YT8824_EC_NX_TRAIN_COARSE_TO_1000;
  5034		ret = ytphy_modify_ext_with_lock(phydev, YT8824_EC_NX_TRAIN_COARSE_REG,
  5035						 mask, ctrl);
  5036		if (ret < 0)
  5037			goto err_restore;
  5038	
  5039		ctrl = FIELD_PREP(YT8824_VGA_IN_LPF2_CAP_OTHER, 0x2);
  5040		mask = YT8824_VGA_IN_LPF2_CAP_OTHER;
  5041		ret = ytphy_modify_ext_with_lock(phydev, YT8824_VGA_IN_LPF2_CAP_REG,
  5042						 mask, ctrl);
  5043		if (ret < 0)
  5044			goto err_restore;
  5045	
  5046		ctrl = FIELD_PREP(YT8824_VGA_IN_LPF1_CAP_OTHER, 0x2);
  5047		mask = YT8824_VGA_IN_LPF1_CAP_OTHER;
  5048		ret = ytphy_modify_ext_with_lock(phydev, YT8824_VGA_IN_LPF1_CAP_REG,
  5049						 mask, ctrl);
  5050		if (ret < 0)
  5051			goto err_restore;
  5052	
  5053		/* optimized EMC CS */
  5054		ctrl = FIELD_PREP(YT8824_LDPC_FAIL_THR, 0xFF);
  5055		ctrl |= FIELD_PREP(YT8824_LFER_FAIL_THR, 0xFF);
  5056		mask = YT8824_LDPC_FAIL_THR | YT8824_LFER_FAIL_THR;
  5057		ret = ytphy_modify_ext_with_lock(phydev, YT8824_LDPC_LFER_FAIL_REG,
  5058						 mask, ctrl);
  5059		if (ret < 0)
  5060			goto err_restore;
  5061	
  5062		ctrl = FIELD_PREP(YT8824_FR_REQ_THR, 0x06);
  5063		mask = YT8824_FR_REQ_THR;
  5064		ret = ytphy_modify_ext_with_lock(phydev, YT8824_FR_REQ_REG, mask, ctrl);
  5065		if (ret < 0)
  5066			goto err_restore;
  5067	
  5068		ctrl = FIELD_PREP(YT8824_PRM_SMALL_SHT_2500, 0x0FF);
  5069		mask = YT8824_PRM_SMALL_SHT_2500;
  5070		ret = ytphy_modify_ext_with_lock(phydev, YT8824_GN_MU_COARSE_REG,
  5071						 mask, ctrl);
  5072		if (ret < 0)
  5073			goto err_restore;
  5074	
  5075		/* optimized EMC RE */
  5076		ctrl = FIELD_PREP(YT8824_DAC_AMP_ADJ_CH3_PBO0_2500, 0xF);
  5077		ctrl |= FIELD_PREP(YT8824_DAC_AMP_ADJ_CH2_PBO0_2500, 0xF);
  5078		ctrl |= FIELD_PREP(YT8824_DAC_AMP_ADJ_CH1_PBO0_2500, 0xF);
  5079		ctrl |= FIELD_PREP(YT8824_DAC_AMP_ADJ_CH0_PBO0_2500, 0xF);
  5080		mask = YT8824_DAC_AMP_ADJ_CH3_PBO0_2500 |
  5081		       YT8824_DAC_AMP_ADJ_CH2_PBO0_2500 |
  5082		       YT8824_DAC_AMP_ADJ_CH1_PBO0_2500 |
  5083		       YT8824_DAC_AMP_ADJ_CH0_PBO0_2500;
  5084		ret = ytphy_modify_ext_with_lock(phydev,
  5085						 YT8824_DAC_AMP_ADJ_REG,
  5086						 mask, ctrl);
  5087		if (ret < 0)
  5088			goto err_restore;
  5089	
  5090		ret = yt8824_power_on(phydev);
  5091		if (ret < 0)
  5092			goto err_restore;
  5093	
  5094		return 0;
  5095	
  5096	err_restore:
  5097		r = yt8824_power_on(phydev);
  5098		if (ret >= 0 && r < 0)
  5099			ret = r;
  5100		return ret;
  5101	}
  5102	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
