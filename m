Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128381;
	b=FSBN7WHWRCBJxaPkIGfwb+kUE19cAsc/h+KjY15uJ2SrNhtdWTX6DLBNKNWI1eBEWMD3
	 s4xJ4TlFFrx1INyZyifqhKmoUpu7NQeW7ExErXZRFBJ64uNRPzeYB2ZOVFY37gWIwFNQC
	 +lvMsh/BK+uFXFi68IHJsnXzl60dwyW8ToeBRUdV2fID5NGpyNO2Eh/Gdg4u+Ol9Gccga
	 jnkVIhxBMxwsgfqopmMwRmzqwCqIiU+KauQJPofskerwSSKXkNgB3mipHD9/YXF1Wp5Dc
	 IJgiPA0CPT2oVBC1/oLlC5CRvw4bDCIVtBdZRbcCQjTX9kMQI5IDl3lcTr7bKHYoSVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128381;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vnjKQda+BirT3adriCvKP8a1J42toDHVlbx7wVZbo3A=;
	b=R1M6CWYlYTLRwVLPE/aX+n9zcT211c84ge5W09z+cx5L1+G9px4w+m/YknmsfJyjcMQa
	 NcgQYGe9h77cXRKK3RmZCCoVF8kSRNXV9hPJ8A0WXMwpauwm4jt1tXJcPCuZL4CYV/vKv
	 PndTjHiQXn2nmspJjf1abTWnHAPLPV77qXRA2/aHdxjGLvDaIMxvtE448AxsEA1fs7gix
	 W6YpOZmCUjl4OuLQxyQs/10wr1P/ytiZ0jF/2m3PGsL7HP7HCSyeg5wvn0GgrofQVqp3/
	 nr9ZzzTFZ1EcGlTIRGsCf+zLe1TRsvUZvbX/lT0z3cp5/WJzGW2taKpxZc7fdm+P16Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F4hMo4aP;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4BB606A31A
	for <oe-kbuild-all@lists.linux.dev>; Tue,  1 Dec 2026 12:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB4BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F4hMo4aP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796128381; x=1827664381;
  h=date:from:to:cc:subject:message-id;
  bh=vnjKQda+BirT3adriCvKP8a1J42toDHVlbx7wVZbo3A=;
  b=F4hMo4aPSpLVa9zlHEyKl1qWj1ZlUogPXvQfljR0WXUtkKR/HncL4DKr
   +Qcw6qXGhd+sYVvKFumsTcGFAMFenjth3ruthgp1syVVdkM3zE2afpkr+
   3+z7dU/7inogaek317rVtvD0Kkv91f4RLaz7XbcjhHJVsKXSbS35AIt8Y
   X8wqe7BPzSlVef4nuh0FEKF/q8dXHq/0Rym55z6olo8fopScwS6+q4Al1
   88rDSMUGeA7FhG14rvMg9UKB0txqEz7NqYF/7FroBa/yFTzHcf2fv/4yS
   C8JItvxUMN7h2lIyBwn9jrvvBfgqaqEl4m7mvsUjyrfF/xdr+gw0Usb0H
   w==;
X-CSE-ConnectionGUID: 01W+kivDQyOuh1QE4+Dufw==
X-CSE-MsgGUID: 5S/3f8XLRNy0qH98eWISyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5020980"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5020980"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 04:33:00 -0800
X-CSE-ConnectionGUID: 7gx+4dDnRJueIY0QM6zhNQ==
X-CSE-MsgGUID: JaJHjsisT0e2M6Dm1ENLvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13800082"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 01 Dec 2026 04:32:58 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYN2W-000000001dy-3V2J;
	Tue, 01 Dec 2026 12:32:56 +0000
Date: Tue, 01 Dec 2026 13:32:01 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 0/5]
 drivers/bluetooth/btusb.c:2708:8: error: call to undeclared function
 'btmtk_usb_subsys_reset'; ISO C99 and later do not support implicit function
 declarations
Message-ID: <20261201132750.FN5qYXKc-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   373fb9f1fde0edfbe47d53bd35c048c9721a1199
commit: ade787f04790654849d20cd0706644ba51589aa5 [0/5] Bluetooth: btmtk: Fix btmtk.c undefined reference build error
config: x86_64-randconfig-2102-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201132750.FN5qYXKc-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201132750.FN5qYXKc-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201132750.FN5qYXKc-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/bluetooth/btusb.c:2708:8: error: call to undeclared function 'btmtk_usb_subsys_reset'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    2708 |         err = btmtk_usb_subsys_reset(hdev, btmtk_data->dev_id);
         |               ^
>> drivers/bluetooth/btusb.c:2730:9: error: call to undeclared function 'btmtk_usb_setup'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    2730 |         return btmtk_usb_setup(hdev);
         |                ^
>> drivers/bluetooth/btusb.c:2735:9: error: call to undeclared function 'btmtk_usb_shutdown'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    2735 |         return btmtk_usb_shutdown(hdev);
         |                ^
   drivers/bluetooth/btusb.c:2735:9: note: did you mean 'btusb_mtk_shutdown'?
   drivers/bluetooth/btusb.c:2733:12: note: 'btusb_mtk_shutdown' declared here
    2733 | static int btusb_mtk_shutdown(struct hci_dev *hdev)
         |            ^
    2734 | {
    2735 |         return btmtk_usb_shutdown(hdev);
         |                ~~~~~~~~~~~~~~~~~~
         |                btusb_mtk_shutdown
   3 errors generated.


vim +/btmtk_usb_subsys_reset +2708 drivers/bluetooth/btusb.c

044014ce85a17c Hilda Wu  2023-04-27  2688  
aa58d8366269e7 Hao Qin   2024-05-15  2689  static int btusb_mtk_reset(struct hci_dev *hdev, void *rst_data)
aa58d8366269e7 Hao Qin   2024-05-15  2690  {
aa58d8366269e7 Hao Qin   2024-05-15  2691  	struct btusb_data *data = hci_get_drvdata(hdev);
73377cf3056ad7 Chris Lu  2024-07-04  2692  	struct btmtk_data *btmtk_data = hci_get_priv(hdev);
aa58d8366269e7 Hao Qin   2024-05-15  2693  	int err;
aa58d8366269e7 Hao Qin   2024-05-15  2694  
aa58d8366269e7 Hao Qin   2024-05-15  2695  	/* It's MediaTek specific bluetooth reset mechanism via USB */
f344a2d77d47e5 Chris Lu  2024-07-04  2696  	if (test_and_set_bit(BTMTK_HW_RESET_ACTIVE, &btmtk_data->flags)) {
aa58d8366269e7 Hao Qin   2024-05-15  2697  		bt_dev_err(hdev, "last reset failed? Not resetting again");
aa58d8366269e7 Hao Qin   2024-05-15  2698  		return -EBUSY;
aa58d8366269e7 Hao Qin   2024-05-15  2699  	}
aa58d8366269e7 Hao Qin   2024-05-15  2700  
aa58d8366269e7 Hao Qin   2024-05-15  2701  	err = usb_autopm_get_interface(data->intf);
aa58d8366269e7 Hao Qin   2024-05-15  2702  	if (err < 0)
aa58d8366269e7 Hao Qin   2024-05-15  2703  		return err;
aa58d8366269e7 Hao Qin   2024-05-15  2704  
aa58d8366269e7 Hao Qin   2024-05-15  2705  	btusb_stop_traffic(data);
aa58d8366269e7 Hao Qin   2024-05-15  2706  	usb_kill_anchored_urbs(&data->tx_anchor);
aa58d8366269e7 Hao Qin   2024-05-15  2707  
f344a2d77d47e5 Chris Lu  2024-07-04 @2708  	err = btmtk_usb_subsys_reset(hdev, btmtk_data->dev_id);
aa58d8366269e7 Hao Qin   2024-05-15  2709  
aa58d8366269e7 Hao Qin   2024-05-15  2710  	usb_queue_reset_device(data->intf);
f344a2d77d47e5 Chris Lu  2024-07-04  2711  	clear_bit(BTMTK_HW_RESET_ACTIVE, &btmtk_data->flags);
25b6d7593a3af7 Jing Cai  2023-06-29  2712  
25b6d7593a3af7 Jing Cai  2023-06-29  2713  	return err;
25b6d7593a3af7 Jing Cai  2023-06-29  2714  }
25b6d7593a3af7 Jing Cai  2023-06-29  2715  
a1c49c434e1505 Sean Wang 2019-06-02  2716  static int btusb_mtk_setup(struct hci_dev *hdev)
a1c49c434e1505 Sean Wang 2019-06-02  2717  {
a1c49c434e1505 Sean Wang 2019-06-02  2718  	struct btusb_data *data = hci_get_drvdata(hdev);
f344a2d77d47e5 Chris Lu  2024-07-04  2719  	struct btmtk_data *btmtk_data = hci_get_priv(hdev);
0b70151328781a Jing Cai  2023-06-29  2720  
f344a2d77d47e5 Chris Lu  2024-07-04  2721  	/* MediaTek WMT vendor cmd requiring below USB resources to
f344a2d77d47e5 Chris Lu  2024-07-04  2722  	 * complete the handshake.
1c770a550df2fb Hao Qin   2024-05-15  2723  	 */
f344a2d77d47e5 Chris Lu  2024-07-04  2724  	btmtk_data->drv_name = btusb_driver.name;
f344a2d77d47e5 Chris Lu  2024-07-04  2725  	btmtk_data->intf = data->intf;
f344a2d77d47e5 Chris Lu  2024-07-04  2726  	btmtk_data->udev = data->udev;
f344a2d77d47e5 Chris Lu  2024-07-04  2727  	btmtk_data->ctrl_anchor = &data->ctrl_anchor;
f344a2d77d47e5 Chris Lu  2024-07-04  2728  	btmtk_data->reset_sync = btusb_mtk_reset;
1c770a550df2fb Hao Qin   2024-05-15  2729  
f344a2d77d47e5 Chris Lu  2024-07-04 @2730  	return btmtk_usb_setup(hdev);
a1c49c434e1505 Sean Wang 2019-06-02  2731  }
a1c49c434e1505 Sean Wang 2019-06-02  2732  
a1c49c434e1505 Sean Wang 2019-06-02  2733  static int btusb_mtk_shutdown(struct hci_dev *hdev)
a1c49c434e1505 Sean Wang 2019-06-02  2734  {
f344a2d77d47e5 Chris Lu  2024-07-04 @2735  	return btmtk_usb_shutdown(hdev);
a1c49c434e1505 Sean Wang 2019-06-02  2736  }
a1c49c434e1505 Sean Wang 2019-06-02  2737  

:::::: The code at line 2708 was first introduced by commit
:::::: f344a2d77d47e5fad74e1b72399380b0a8f11fdc Bluetooth: btmtk: move btusb_mtk_[setup, shutdown] to btmtk.c

:::::: TO: Chris Lu <chris.lu@mediatek.com>
:::::: CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
