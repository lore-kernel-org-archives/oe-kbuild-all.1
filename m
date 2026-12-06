Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556660;
	b=1HlBwjD+mLBXLNTf2smMb36YYJaMJMeKT9dKZWDm9Y1bj1cTM8c3OMXv+2amd7aHxbG9
	 dGkuV0m9oHQBZOEwC3i7Ph4SJ3ANJY5gK0mTQU7/+mBDAzScjLk0SzhHecHxxWKmqy6AE
	 bQk6QGQoAzMPmBfdK4RqFrfd8QDKkVrhoi8Xa6ZnJb/NFgT370JmBudGxHLLu0HlpmCUF
	 wW0GOnrcz8O1r8MXIzNoF1Fnfa0rUNx/5XR0NTZy10UCkAT5Jmo7KKqepoF0v5uC/IQB6
	 L/I43UOtuWwC2mxNFcewmBqk4yFZvw3UZtn/krmYqkWu/Zg79RRleKTlcNH1BNn5I0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556660;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=R28AZ2LtImO8xpEvHa5cofwDZ3nFDSXSgNaDeyQ0lhA=;
	b=t/K0FRWZOx/bzu6570/VJdGHsRAMOoXebQOEHX1YZjYQwUdIpBsvxUezwNkL7Ahx17rQ
	 z0OzK5LZHLcfUOzG2Mrj2FH208QVATHeL7nswfhu54yJvRy/dc2sYttApC8EEdRjlORky
	 LbAnB3FjOXJVtpDHW3R+pTEjtVxQyulxOOefox6B4PCTxI78HaSyR7MPlzQovWMUk33Mn
	 lQgpdNCnJ8Sn3Hw1PszGDxUhYY3uA0HtmEZ/6FYFnCo09Ryvf2TfQ/qpAi/dK91EmEZMS
	 paXsxavLOWjqKCYwnmROHRAgN2eL2jcsMQ7HUu3WtKgFp5h+pjT8zIgW/V+ynssaMDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="m/4SZCrj";
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C509606A324
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C509606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m/4SZCrj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556660; x=1828092660;
  h=date:from:to:cc:subject:message-id;
  bh=R28AZ2LtImO8xpEvHa5cofwDZ3nFDSXSgNaDeyQ0lhA=;
  b=m/4SZCrj2Q1nIfZBE+QvzlxhWg8snUIJioZiO91SfbLoBq8xIUQvrxzd
   +ccHgts/nYugGrUM3+KhNL3mi5BV+2eMAZ3VKityyCFbqN3xqwh2pCihI
   8FNavQZjvHIZpMDDRx/m5xWNwbqp5gmin8k+NedOObnh5ShxW9LODKghY
   PfJ3czV6hdlnuV1UZc2/NwfQH4Y9nJnQZMHWoFx4Z6CqvoUfzj9HL5oXO
   qLCu7D4+oaP/fr+YumluueBCk4c1qtKitPwM9o6Rtb8hKFiTwNNXy0lCU
   iVv1EO5qeZYtlMK22fS/ht1GO/m0V78bOpjK+Vhlclynj0Cmr6F3k/k+X
   w==;
X-CSE-ConnectionGUID: KqwJ5+jUTZOLRMJbZppU9g==
X-CSE-MsgGUID: sBURmNkDQbW6mLva/bcYiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5488325"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5488325"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:30:59 -0800
X-CSE-ConnectionGUID: EK1oVAuWS6mo+LEKV3+9xw==
X-CSE-MsgGUID: axrl/zjsSyKWebMxDMKAXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14384237"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 06 Dec 2026 03:30:58 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaASF-00000000512-3AFz;
	Sun, 06 Dec 2026 11:30:55 +0000
Date: Sun, 06 Dec 2026 12:29:59 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.3-main 156/156]
 drivers/mailbox/axiado-mailbox.c:325:39: warning: '-errors' directive output
 may be truncated writing 7 bytes into a region of size between 2 and 11
Message-ID: <20261206112800.F5pTJfko-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Swark,

FYI, the error/warning still remains.

tree:   https://github.com/frank-w/BPI-R2-4.14 7.3-main
head:   b3629409dbaf638e0150d48fc2ede43968853289
commit: 14af7a96afa39f4f3c1972705489b9ba15c01857 [156/156] mailbox: add Axiado AX3005 mailbox driver
config: sparc-randconfig-2200-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206112800.F5pTJfko-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206112800.F5pTJfko-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 14af7a96afa3 ("mailbox: add Axiado AX3005 mailbox driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206112800.F5pTJfko-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/mailbox/axiado-mailbox.c: In function 'axiado_mbox_probe':
>> drivers/mailbox/axiado-mailbox.c:325:39: warning: '-errors' directive output may be truncated writing 7 bytes into a region of size between 2 and 11 [-Wformat-truncation=]
      snprintf(name, sizeof(name), "chan%u-errors", i);
                                          ^~~~~~~
   drivers/mailbox/axiado-mailbox.c:325:3: note: 'snprintf' output between 13 and 22 bytes into a destination of size 16
      snprintf(name, sizeof(name), "chan%u-errors", i);
      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~


vim +325 drivers/mailbox/axiado-mailbox.c

   266	
   267	static int axiado_mbox_probe(struct platform_device *pdev)
   268	{
   269		const struct axiado_mbox_data *drv_data;
   270		struct axiado_channel_data *ch_data;
   271		struct device *dev = &pdev->dev;
   272		struct axiado_mbox *mb;
   273		unsigned int irq_idx = 0;
   274		unsigned int rx_chan;
   275		unsigned int i;
   276		int ret;
   277	
   278		drv_data = device_get_match_data(dev);
   279		if (!drv_data)
   280			return -ENODEV;
   281	
   282		mb = devm_kzalloc(dev, sizeof(*mb), GFP_KERNEL);
   283		if (!mb)
   284			return -ENOMEM;
   285	
   286		mb->mbox.dev = dev;
   287		mb->mbox.num_chans = drv_data->num_chans;
   288	
   289		mb->mbox.chans = devm_kcalloc(&pdev->dev,
   290					      drv_data->num_chans,
   291					      sizeof(*mb->mbox.chans),
   292					      GFP_KERNEL);
   293		if (!mb->mbox.chans)
   294			return -ENOMEM;
   295	
   296		mb->tx_base = devm_platform_ioremap_resource_byname(pdev, "tx");
   297		if (IS_ERR(mb->tx_base))
   298			return PTR_ERR(mb->tx_base);
   299	
   300		mb->rx_base = devm_platform_ioremap_resource_byname(pdev, "rx");
   301		if (IS_ERR(mb->rx_base))
   302			return PTR_ERR(mb->rx_base);
   303	
   304		ch_data = devm_kcalloc(&pdev->dev,
   305				       drv_data->num_chans,
   306				       sizeof(*ch_data),
   307				       GFP_KERNEL);
   308		if (!ch_data)
   309			return -ENOMEM;
   310	
   311		mb->debugfs_dir = debugfs_create_dir(dev_name(dev), NULL);
   312		ret = devm_add_action_or_reset(dev, axiado_mbox_debugfs_remove,
   313					       mb->debugfs_dir);
   314		if (ret)
   315			return ret;
   316	
   317		for (i = 0; i < drv_data->num_chans; i++) {
   318			char name[16];
   319	
   320			ch_data[i].channel_num = i;
   321			ch_data[i].chan = &mb->mbox.chans[i];
   322	
   323			mb->mbox.chans[i].con_priv = &ch_data[i];
   324	
 > 325			snprintf(name, sizeof(name), "chan%u-errors", i);
   326			debugfs_create_atomic_t(name, 0444, mb->debugfs_dir,
   327						&ch_data[i].fifo_errors);
   328	
   329			if (i < AXIADO_MBOX_TX_CHANS) {
   330				ch_data[i].mbox_reg = mb->tx_base + (i * AXIADO_MBOX_CHAN_STRIDE);
   331				ch_data[i].csr_reg = mb->tx_base + AXIADO_MBOX_TX_REG_STRIDE +
   332						       (i * AXIADO_MBOX_CHAN_STRIDE);
   333				ch_data[i].irq = -1;
   334				continue;
   335			}
   336	
   337			ch_data[i].rx_buffer = devm_kzalloc(dev, drv_data->msg_size,
   338							    GFP_KERNEL);
   339			if (!ch_data[i].rx_buffer)
   340				return -ENOMEM;
   341	
   342			rx_chan = i - AXIADO_MBOX_TX_CHANS;
   343			ch_data[i].mbox_reg = mb->rx_base +
   344					       (rx_chan * AXIADO_MBOX_CHAN_STRIDE);
   345			ch_data[i].csr_reg = mb->rx_base + AXIADO_MBOX_RX_REG_STRIDE +
   346					      (rx_chan * AXIADO_MBOX_CHAN_STRIDE);
   347			ch_data[i].irq = platform_get_irq(pdev, irq_idx++);
   348			if (ch_data[i].irq < 0)
   349				return dev_err_probe(dev, ch_data[i].irq,
   350						     "Failed to get IRQ for channel %u\n", i);
   351	
   352			ret = devm_request_threaded_irq(dev, ch_data[i].irq, NULL,
   353							axiado_rx_thread,
   354							IRQF_ONESHOT | IRQF_NO_AUTOEN,
   355							dev_name(dev), &ch_data[i]);
   356			if (ret)
   357				return dev_err_probe(dev, ret,
   358						     "Failed to request IRQ for channel %u\n", i);
   359	
   360			dev_dbg(dev, "RX chan %u -> irq %d\n", i, ch_data[i].irq);
   361		}
   362	
   363		platform_set_drvdata(pdev, mb);
   364		mb->drv_data = drv_data;
   365		mb->mbox.ops = &axiado_mbox_chan_ops;
   366		mb->mbox.txdone_irq = false;
   367		mb->mbox.txdone_poll = true;
   368		mb->mbox.txpoll_period = 5;
   369	
   370		return devm_mbox_controller_register(dev, &mb->mbox);
   371	}
   372	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
