Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861347;
	b=M5DMZlF88cjkEoctMjRLMlhMIMAvzfjou7tBtMi0JlSZOC83BNfSUrZfOMM8ONlHCxAp
	 d75Gn3DimUIuC3BJTpSTslXKTfHmhQaI7BPzUIraJv70TFwGDDYKkk7NV3CHr+iNyP0Op
	 2JcrPyE869dyCfm8jO7SurEhupGjs14JjFOTgV1g/y57ZRS4B9ZtLVe8Bt6+PaOEnEvyG
	 NvZB+2qRiKRCsdJc5AuVlTKO2R1+H6eYIwA8WajSsCm3mqgANb/ON0G4r2BaKUAU/e/bW
	 v1Hu87k9OfbOpv6qQhXwEbfUqo20Gpux9hWbLcEFIsfWEyOzZu7eh32/XfDzE9hzDLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861347;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=awCmCZWuKp+Ts1NtRpZay1/FQT9zE1dooayWqhseEeE=;
	b=gHj0u5VzDD7xXHXO49sUVstHddSQEmcu6jguX5ac2CEFzyOPD/TQxNgwhAe/FNvXoABQ
	 CRgEMw2WYX40lwl+iHtfiaVJDFCIjsdJuAkO6vc0iVwhUQvrX8ifGDD9NUqWv4akHOUzW
	 vCWRutQuThCfOI2mF+dHTj7wUD/yT9GNIIfZhUyUqGwKPQnkjCL3K3wPpyynY4PCa6sjg
	 q9hO9qgsETCD/yEfiaOcau9AmVYBLcFgk81ROL9MV9UMCVKCB8+UsdAWpve9bqQE8ehQ9
	 HLFux1UOhMgGNdcjpTTW79tu6Sgb6U9XlOaXRsYUgfbG0a3zQnAz4ZT2LEMDRBt0R+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ViXItpmb;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0043E606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 10 Dec 2026 00:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0043E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ViXItpmb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796861347; x=1828397347;
  h=date:from:to:cc:subject:message-id;
  bh=awCmCZWuKp+Ts1NtRpZay1/FQT9zE1dooayWqhseEeE=;
  b=ViXItpmb1IcyX1YghKynbXhjaHtEmhe6ptv621sj8PxYh312Hv8G1/hV
   mk1A99nviJ/pROaAc57JxF07i1LtLqggEJUWbp/evGkjcA3HlUwj1qPmJ
   Tyq6LEyj5NNyiWJ/Y1SdyuXvF46SbMGbIIUga08EmCW0lM2k/7/oYVx/I
   Nn180Jl0uGK1Ijm928hE9cTuzE2zrCQqCV+Q4iCK84PJ8E1dOhOiJ/vYW
   lojQq1E9GNKNKRym7/5+o2vqAxIBKYaiSEYNgaDjpXq98THss1RUgkv7G
   bldmYHdaVAOfxAqiXFMBpWPDrD9ymaMFiJtWRX5YqGY3qvv1NN6c1jZpX
   w==;
X-CSE-ConnectionGUID: FcwBFK0bSCWF+uF4WcZsGA==
X-CSE-MsgGUID: mbW0KDX8RRW0bVhV32gItw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5867842"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5867842"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 16:09:07 -0800
X-CSE-ConnectionGUID: mjHoq8/7RQqWm1LfJyxA9A==
X-CSE-MsgGUID: 13P4DxN3Tpymtu+cXFlQZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="16039240"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 09 Dec 2026 16:09:05 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbRiZ-000000001OV-0m1r;
	Thu, 10 Dec 2026 00:09:03 +0000
Date: Thu, 10 Dec 2026 01:08:30 +0100
From: kernel test robot <lkp@intel.com>
To: Mark Brown <broonie@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [broonie-ci:i2c-agi 4/5]
 drivers/i2c/busses/i2c-dwc-adv.c:1299:4: warning: pointer/integer type
 mismatch in conditional expression ('u32' (aka 'unsigned int') and 'void *')
Message-ID: <20261210010358.uFFm9OlT-lkp@intel.com>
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
config: loongarch-allyesconfig (https://download.01.org/0day-ci/archive/20261210/20261210010358.uFFm9OlT-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210010358.uFFm9OlT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210010358.uFFm9OlT-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/i2c/busses/i2c-dwc-adv.c:1299:4: warning: pointer/integer type mismatch in conditional expression ('u32' (aka 'unsigned int') and 'void *') [-Wconditional-type-mismatch]
    1299 |                         dev_warn("Failed to set clock to %ukHz: %d\n",
         |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    1300 |                                  match_data->clk_khz, ret);
         |                                  ~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:156:2: note: expanded from macro 'dev_warn'
     156 |         dev_printk_index_wrap(_dev_warn, KERN_WARNING, dev, dev_fmt(fmt), ##__VA_ARGS__)
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:109:3: note: expanded from macro 'dev_printk_index_wrap'
     109 |                 dev_printk_index_emit(level, fmt);                      \
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:105:2: note: expanded from macro 'dev_printk_index_emit'
     105 |         printk_index_subsys_emit("%s %s: ", level, fmt)
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/printk.h:478:2: note: expanded from macro 'printk_index_subsys_emit'
     478 |         __printk_index_emit(fmt, level, subsys_fmt_prefix)
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/printk.h:444:39: note: expanded from macro '__printk_index_emit'
     444 |                                 .fmt = __builtin_constant_p(_fmt) ? (_fmt) : NULL, \
         |                                                                   ^ ~~~~~~   ~~~~
   drivers/i2c/busses/i2c-dwc-adv.c:1299:13: error: incompatible pointer types passing 'char[34]' to parameter of type 'const struct device *' [-Wincompatible-pointer-types]
    1299 |                         dev_warn("Failed to set clock to %ukHz: %d\n",
         |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:52:37: note: passing argument to parameter 'dev' here
      52 | void _dev_warn(const struct device *dev, const char *fmt, ...);
         |                                     ^
   drivers/i2c/busses/i2c-dwc-adv.c:1300:6: error: incompatible integer to pointer conversion passing 'const u32' (aka 'const unsigned int') to parameter of type 'const char *' [-Wint-conversion]
    1300 |                                  match_data->clk_khz, ret);
         |                                  ^~~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:156:62: note: expanded from macro 'dev_warn'
     156 |         dev_printk_index_wrap(_dev_warn, KERN_WARNING, dev, dev_fmt(fmt), ##__VA_ARGS__)
         |                                                                     ^~~
   include/linux/dev_printk.h:19:22: note: expanded from macro 'dev_fmt'
      19 | #define dev_fmt(fmt) fmt
         |                      ^~~
   include/linux/dev_printk.h:110:16: note: expanded from macro 'dev_printk_index_wrap'
     110 |                 _p_func(dev, fmt, ##__VA_ARGS__);                       \
         |                              ^~~
   include/linux/dev_printk.h:52:54: note: passing argument to parameter 'fmt' here
      52 | void _dev_warn(const struct device *dev, const char *fmt, ...);
         |                                                      ^
   1 warning and 2 errors generated.


vim +1299 drivers/i2c/busses/i2c-dwc-adv.c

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
> 1299				dev_warn("Failed to set clock to %ukHz: %d\n",
  1300					 match_data->clk_khz, ret);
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
