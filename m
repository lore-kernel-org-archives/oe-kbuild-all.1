Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859429;
	b=U0VyCIngf4r/4BBqihJ+mKXl3WfV1WKK1bPv8sTKra+JldJjIjGcbrkVEkoF1xFFhr95
	 BUQu39l5TXqA2VhCFFiD5UP31E1gMwUvuHpETMeRPC5wsDxwpVKXTryYiOJnx6zwgXbv3
	 tQj7zfbiu0TuqXEA51saUOW6woHbs6auN4q0Hm8IqOa9IkJv1WezGNJssC/h0r15VfE4u
	 VogHI9uu25MWkHFUm+bADVexLG+6cc5cQQDhJAlIFH6qJcp7UtIlaT5vbOKk8FQdDfkTU
	 HuqUSxjF8OXxH/vBZ0ZJpyZG1j+tmfWbTIZ1XCPKXu3Rs6SQGEod5PoVoPeZTClcsWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859429;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=M8V2QnAC1P7ot7UGCScyG29UaDuFiI7AHrii+RBN81s=;
	b=pIzjrA7mCVAaVrKsjt4yCXlfpkr8y6IQEE/lBKitLulDfT0yrhFiRz1IJqXyZOl2WgRF
	 XLXZfQ/je1dvHf55nYXeUfvbKwyeZDIWhZAbfAxqMJWNZ8gPLWjiq84tSEY+fANQ9Fyqt
	 N5sNWxO0k5j252wbwHN93/b+3D8yJkKXXGM3mVQulxlfXq+1Hprlej0amdCr2/U4znksj
	 SjpHhdfcgLU/TkydPS5do0JvGWBn3cOlwKUaCoH17t5br349kI3v2uYtJkxKE0IynNGG9
	 PXro+Jxp9WrOavx4Bs51r0m2zL30ao1hXfoUIwOhURF/JPSTb4mPbPugOtM+e1bo8iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P+dgg1Pc;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA1B606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed,  9 Dec 2026 23:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P+dgg1Pc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796859428; x=1828395428;
  h=date:from:to:cc:subject:message-id;
  bh=M8V2QnAC1P7ot7UGCScyG29UaDuFiI7AHrii+RBN81s=;
  b=P+dgg1PcfBhbfPUueNfrxmIljeqRSIFk44pvTmIsEb8GyFYCEeelCfK0
   tJMTJf+DFndjXyd3uVJkGRmXFH23c8WxOwkFVipK01AyOgeBhp2GfR4r4
   wVTqraoQm+Y2Yh7B5yk93XgWc5bQ1wi7GZUROt40ZwMIfAeqObdyqybNB
   ek35tY2qX6zH7PnIThpjDO6kxNqJwu+BzXNu2xJJRzrolNQ6/gKaWYBD0
   hwSED4LN3dMhuClxw6YrOBvDVURtJvH4LD9DYD9h/esvimN+F0uy9cIGG
   3O0hyS5BfjD+2yQj64gl+hOrSPBpDppcFKgDxPKXCkEoz+21K1Q+XIsaf
   Q==;
X-CSE-ConnectionGUID: vspyS4SkQeWJNBWwPWYRPg==
X-CSE-MsgGUID: XvjIjZHwQsCZ4LC0fBlA2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5861526"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5861526"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 15:37:06 -0800
X-CSE-ConnectionGUID: mGH09i4eRJScZ5TkqvsGPA==
X-CSE-MsgGUID: BwUQ3pFxQ56NLJk2/C/95A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15227230"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 09 Dec 2026 15:37:04 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbRDa-000000001NZ-1q62;
	Wed, 09 Dec 2026 23:37:02 +0000
Date: Thu, 10 Dec 2026 00:37:00 +0100
From: kernel test robot <lkp@intel.com>
To: Mark Brown <broonie@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [broonie-ci:i2c-agi 4/5]
 drivers/i2c/busses/i2c-dwc-adv.c:1300:44: warning: passing argument 2 of
 '_dev_warn' makes pointer from integer without a cast
Message-ID: <20261210002944.0jQ7l87M-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/ci.git i2c-agi
head:   5e999178f7b09d07e75499bef82be65c7c4a74c9
commit: b600d117e9c288b5b0e4bac318179bcf7165d586 [4/5] i2c: dwc-adv: Allow clock rate to be specified in match data
config: microblaze-randconfig-r2107-20261209 (https://download.01.org/0day-ci/archive/20261210/20261210002944.0jQ7l87M-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210002944.0jQ7l87M-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210002944.0jQ7l87M-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from include/linux/device.h:15,
                    from include/linux/acpi.h:15,
                    from include/linux/i2c.h:13,
                    from drivers/i2c/busses/i2c-dwc-adv.c:22:
   drivers/i2c/busses/i2c-dwc-adv.c: In function 'dwc_adv_i2c_probe':
   drivers/i2c/busses/i2c-dwc-adv.c:1299:34: error: passing argument 1 of '_dev_warn' from incompatible pointer type [-Werror=incompatible-pointer-types]
    1299 |                         dev_warn("Failed to set clock to %ukHz: %d\n",
         |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                                  |
         |                                  char *
   include/linux/dev_printk.h:110:25: note: in definition of macro 'dev_printk_index_wrap'
     110 |                 _p_func(dev, fmt, ##__VA_ARGS__);                       \
         |                         ^~~
   drivers/i2c/busses/i2c-dwc-adv.c:1299:25: note: in expansion of macro 'dev_warn'
    1299 |                         dev_warn("Failed to set clock to %ukHz: %d\n",
         |                         ^~~~~~~~
   include/linux/dev_printk.h:52:37: note: expected 'const struct device *' but argument is of type 'char *'
      52 | void _dev_warn(const struct device *dev, const char *fmt, ...);
         |                ~~~~~~~~~~~~~~~~~~~~~^~~
>> drivers/i2c/busses/i2c-dwc-adv.c:1300:44: warning: passing argument 2 of '_dev_warn' makes pointer from integer without a cast [-Wint-conversion]
    1300 |                                  match_data->clk_khz, ret);
         |                                  ~~~~~~~~~~^~~~~~~~~
         |                                            |
         |                                            u32 {aka unsigned int}
   include/linux/dev_printk.h:110:30: note: in definition of macro 'dev_printk_index_wrap'
     110 |                 _p_func(dev, fmt, ##__VA_ARGS__);                       \
         |                              ^~~
   include/linux/dev_printk.h:156:61: note: in expansion of macro 'dev_fmt'
     156 |         dev_printk_index_wrap(_dev_warn, KERN_WARNING, dev, dev_fmt(fmt), ##__VA_ARGS__)
         |                                                             ^~~~~~~
   drivers/i2c/busses/i2c-dwc-adv.c:1299:25: note: in expansion of macro 'dev_warn'
    1299 |                         dev_warn("Failed to set clock to %ukHz: %d\n",
         |                         ^~~~~~~~
   include/linux/dev_printk.h:52:54: note: expected 'const char *' but argument is of type 'u32' {aka 'unsigned int'}
      52 | void _dev_warn(const struct device *dev, const char *fmt, ...);
         |                                          ~~~~~~~~~~~~^~~
   cc1: some warnings being treated as errors


vim +/_dev_warn +1300 drivers/i2c/busses/i2c-dwc-adv.c

  1242	
  1243	static int dwc_adv_i2c_probe(struct platform_device *pdev)
  1244	{
  1245		struct device *device = &pdev->dev;
  1246		const struct dwc_adv_i2c_match_data *match_data;
  1247		struct dwc_adv_i2c_dev *dev;
  1248		int irq, ret;
  1249	
  1250		match_data = device_get_match_data(device);
  1251		if (!match_data)
  1252			return -ENODEV;
  1253	
  1254		dev = devm_kzalloc(device, sizeof(*dev), GFP_KERNEL);
  1255		if (!dev)
  1256			return -ENOMEM;
  1257	
  1258		dev->dev = device;
  1259		dev->tx_fifo_depth = match_data->tx_fifo_depth;
  1260		dev->rx_fifo_depth = match_data->rx_fifo_depth;
  1261	
  1262		dev->base = devm_platform_ioremap_resource(pdev, 0);
  1263		if (IS_ERR(dev->base))
  1264			return PTR_ERR(dev->base);
  1265	
  1266		irq = platform_get_irq(pdev, 0);
  1267		if (irq < 0)
  1268			return irq;
  1269	
  1270		dev->rst = devm_reset_control_get_optional_exclusive_deasserted(device, NULL);
  1271		if (IS_ERR(dev->rst))
  1272			return dev_err_probe(device, PTR_ERR(dev->rst), "failed to get reset\n");
  1273	
  1274		ret = dwc_adv_i2c_parse_fw(dev);
  1275		if (ret)
  1276			return ret;
  1277	
  1278		dwc_adv_i2c_configure_controller(dev);
  1279	
  1280		dev->pclk = devm_clk_get_optional_enabled(device, "pclk");
  1281		if (IS_ERR(dev->pclk))
  1282			return dev_err_probe(device, PTR_ERR(dev->pclk), "failed to get pclk\n");
  1283	
  1284		dev->clk = devm_clk_get_optional_enabled(device, "ref");
  1285		if (IS_ERR(dev->clk))
  1286			return dev_err_probe(device, PTR_ERR(dev->clk), "failed to get ref clock\n");
  1287	
  1288		ret = dwc_adv_i2c_discover_regs(dev);
  1289		if (ret)
  1290			return ret;
  1291	
  1292		/*
  1293		 * If we have match data and a controllable clock assuem
  1294		 * there's a reason for that and try to set the rate.
  1295		 */
  1296		if (dev->clk && match_data->clk_khz) {
  1297			ret = clk_set_rate(dev->clk, match_data->clk_khz * 1000);
  1298			if (ret != 0)
  1299				dev_warn("Failed to set clock to %ukHz: %d\n",
> 1300					 match_data->clk_khz, ret);
  1301		}
  1302	
  1303		if (dev->clk)
  1304			dev->clk_khz = clk_get_rate(dev->clk) / 1000;
  1305		else
  1306			dev->clk_khz = match_data->clk_khz;
  1307		if (!dev->clk_khz)
  1308			return dev_err_probe(device, -EINVAL, "unknown reference clock rate\n");
  1309	
  1310		if (dev->timings.sda_hold_ns) {
  1311			dev->sda_hold_time =
  1312				DIV_S64_ROUND_CLOSEST((s64)dev->clk_khz *
  1313						      dev->timings.sda_hold_ns, MICRO);
  1314		}
  1315	
  1316		dwc_adv_i2c_set_timings(dev);
  1317	
  1318		init_completion(&dev->cmd_complete);
  1319	
  1320		platform_set_drvdata(pdev, dev);
  1321	
  1322		dwc_adv_i2c_init(dev);
  1323	
  1324		ret = devm_request_irq(device, irq, dwc_adv_i2c_isr, 0, dev_name(device), dev);
  1325		if (ret)
  1326			return dev_err_probe(device, ret, "failed to request irq %d\n", irq);
  1327	
  1328		ret = dwc_adv_i2c_init_recovery_info(dev);
  1329		if (ret)
  1330			return dev_err_probe(device, ret, "failed to init bus recovery\n");
  1331	
  1332		i2c_set_adapdata(&dev->adap, dev);
  1333		dev->adap.owner = THIS_MODULE;
  1334		strscpy(dev->adap.name, "Synopsys Advanced I2C adapter",
  1335			sizeof(dev->adap.name));
  1336		dev->adap.algo = &dwc_adv_i2c_algo;
  1337		dev->adap.quirks = &dwc_adv_i2c_quirks;
  1338		dev->adap.dev.parent = device;
  1339		dev->adap.timeout = msecs_to_jiffies(DWC_ADV_I2C_XFER_TIMEOUT_MS);
  1340		dev->adap.retries = 3;
  1341		device_set_node(&dev->adap.dev, dev_fwnode(device));
  1342	
  1343		pm_runtime_set_autosuspend_delay(device, DWC_ADV_I2C_AUTOSUSPEND_DELAY_MS);
  1344		pm_runtime_use_autosuspend(device);
  1345		ret = pm_runtime_set_active(device);
  1346		if (ret)
  1347			return dev_err_probe(device, ret, "failed to set runtime PM active\n");
  1348	
  1349		pm_runtime_enable(device);
  1350	
  1351		ret = devm_add_action_or_reset(device, dwc_adv_i2c_pm_teardown, dev);
  1352		if (ret)
  1353			return ret;
  1354	
  1355		return devm_i2c_add_adapter(device, &dev->adap);
  1356	}
  1357	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
