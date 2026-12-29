Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569909;
	b=4ZP1DTOr4LF4QIoyrkZ2FDWjACbSB1r3//67MXhw839n7AY8BEVesMel1Rn4YJlDn8AN
	 BDrABpYwsZFIzaDUuf5qBh0wTFzhTwgoMi89I7oQ1IlfOnxwtb6I2LS2j3j/uQj3TXhG8
	 YbSktwlv9EsScQmw2tZsnpksLeI9beApW3FtGt1KOEj9Hi7zN7BPvlF2+4oBepPgSoVjj
	 ElGYxtFweKn1qwFets14p0UOFDmARXFqHB368uM1Jo+rVf/TEcGph+merMQAmXzVlYwzT
	 cEvpRZ00I5dn2/WB02EsKnCyUKLKFV722H8AKhvgQ/iywDLamyKyAXpYNiJRnCtZ9VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569909;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=HE6tsTybL87fBCKJYPgD9C+19xI+FamXTeQiy+BJwj4=;
	b=0zUmpJpQvboQ+JIUPiRrVrXgcF8sep00zBn1DxXNVPZ5NW5+GF6mPm/gPNGJ0rJDOZqo
	 EPyVWJ1ZFKdC3hCY8HSCjqhbtNRJEW2zoyYXfiYEFI5ZglMbdALjJ0nj2o4Z3WVeVm4oo
	 qmz9AnQhm0KZkUcKo+OTnVctuE/nweIzgxqAPuea+IVYgGe9MCkskAwLOR3fJUgt1eXJn
	 FikG38kx0Gu4GqK5MkIYfXamqky+AMbGJGnvX0MNs/kHrUBAAdbpBU9CMwJTgNbJStPhQ
	 YVQKmNx09h0l4J1jLZabKAeFIcj+Xd0mBLrDOZGFO4KftI87ojB4g2K1SgmJV/n6XJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="S2aOqf3/";
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BABF606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 18:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BABF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S2aOqf3/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798569908; x=1830105908;
  h=date:from:to:cc:subject:message-id;
  bh=HE6tsTybL87fBCKJYPgD9C+19xI+FamXTeQiy+BJwj4=;
  b=S2aOqf3/4gBDaoVXekWnhNX3jKDi6B+VaHlqObBSDoNbef86wpRDl9Ce
   +x7bgFnU/21RSfcCSf8NomMthL0lQMiGsGHDoyo7VfiDXTOp8c8gVYjOs
   AKNvkG2oXTzux6XKkl5gEpikOrmbDCVUbjtvlv0Of4RNSoM8KPpfXOJk0
   qN6qEk8nTQDQjDXEVldQS2qhD05lCPU6jplW2p5YbIj61+WSSLtqGAbya
   n5oxMWlF6lKUbG00nWUyp6I1bva1u5hXjQqqES99qIQCJYdug2OsA7VLt
   MrFbBZlUO1jTYdpdOUhhuVCL/JxWTx0p/vhkU3pVRcuWoT50R0pGY7YO/
   A==;
X-CSE-ConnectionGUID: 0fSV5URHSeqgNA3T76KYxg==
X-CSE-MsgGUID: I9Es0WO6Q2CLJQwUF6fTeQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7447463"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7447463"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 10:45:07 -0800
X-CSE-ConnectionGUID: p+HImfbMT9iswkZz0U1xCA==
X-CSE-MsgGUID: 5x7zmFfIRJ+apxyY6sPHuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="18320449"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 29 Dec 2026 10:45:05 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xicBy-000000004JL-3wfq;
	Tue, 29 Dec 2026 18:45:02 +0000
Date: Tue, 29 Dec 2026 19:44:40 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-main 193/204]
 drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_ctrl.c:422:35:
 error: cast from 'INT32 (*)(PUINT8, UINT32)' (aka 'int (*)(unsigned char *,
 unsigned int)') to 'MTK_WCN_BTIF_RX_CB' (aka 'int (*)(const unsigned char *,
 unsigned int)') converts to...
Message-ID: <20261229193759.vzvht7rI-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/frank-w/BPI-R2-4.14 7.4-main
head:   cf4fe46caf95da51aeb8c665d9a845450e0e457c
commit: 77a8445e2c3cc936f98ea17add14f8a97075d878 [193/204] mt6625l: add ported consys driver
config: arm-randconfig-r2307-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229193759.vzvht7rI-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229193759.vzvht7rI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229193759.vzvht7rI-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

>> drivers/misc/mediatek/btif/common/btif_plat.c:1365:17: warning: variable 'flag' set but not used [-Wunused-but-set-variable]
    1365 |                         unsigned int flag = 0;
         |                                      ^
   1 warning generated.
--
>> drivers/misc/mediatek/btif/common/btif_dma_plat.c:1317:17: warning: variable 'flag' set but not used [-Wunused-but-set-variable]
    1317 |                         unsigned int flag = 0;
         |                                      ^
   1 warning generated.
--
>> drivers/misc/mediatek/btif/common/mtk_btif.c:396:6: warning: variable 'i_ret' set but not used [-Wunused-but-set-variable]
     396 |         int i_ret = 0;
         |             ^
>> drivers/misc/mediatek/btif/common/mtk_btif.c:790:6: warning: variable 'result' set but not used [-Wunused-but-set-variable]
     790 |         int result = 0;
         |             ^
>> drivers/misc/mediatek/btif/common/mtk_btif.c:1324:11: warning: cast from 'unsigned int (*)(P_MTK_DMA_INFO_STR, unsigned char *, unsigned int)' (aka 'unsigned int (*)(struct _MTK_DMA_INFO_STR_ *, unsigned char *, unsigned int)') to 'dma_rx_buf_write' (aka 'unsigned int (*)(void *, unsigned char *, unsigned int)') converts to incompatible function type [-Wcast-function-type-strict]
    1324 |                                (dma_rx_buf_write) btif_dma_rx_data_receiver);
         |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/misc/mediatek/btif/common/mtk_btif.c:1492:7: warning: cast from 'unsigned int (*)(P_MTK_BTIF_INFO_STR, unsigned char *, unsigned int)' (aka 'unsigned int (*)(struct _MTK_BTIF_INFO_STR_ *, unsigned char *, unsigned int)') to 'btif_rx_buf_write' (aka 'unsigned int (*)(void *, unsigned char *, unsigned int)') converts to incompatible function type [-Wcast-function-type-strict]
    1492 |                            (btif_rx_buf_write) btif_pio_rx_data_receiver);
         |                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/misc/mediatek/btif/common/mtk_btif.c:3056:17: warning: variable 'p_buf' set but not used [-Wunused-but-set-variable]
    3056 |         unsigned char *p_buf = NULL;
         |                        ^
   5 warnings generated.
--
   In file included from drivers/misc/mediatek/connectivity/common/common_detect/wmt_detect_pwr.c:23:
>> drivers/misc/mediatek/connectivity/common/common_detect/wmt_gpio.h:19:10: fatal error: 'linux/of_gpio.h' file not found
      19 | #include <linux/of_gpio.h>
         |          ^~~~~~~~~~~~~~~~~
   1 error generated.
--
   drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:209:6: warning: no previous prototype for function 'mtk_wcn_consys_power_on' [-Wmissing-prototypes]
     209 | VOID mtk_wcn_consys_power_on(VOID)
         |      ^
   drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:209:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     209 | VOID mtk_wcn_consys_power_on(VOID)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:225:6: warning: no previous prototype for function 'mtk_wcn_consys_power_off' [-Wmissing-prototypes]
     225 | VOID mtk_wcn_consys_power_off(VOID)
         |      ^
   drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:225:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     225 | VOID mtk_wcn_consys_power_off(VOID)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:242:7: warning: no previous prototype for function 'mtk_wcn_consys_hw_reg_ctrl' [-Wmissing-prototypes]
     242 | INT32 mtk_wcn_consys_hw_reg_ctrl(UINT32 on, UINT32 co_clock_type)
         |       ^
   drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:242:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     242 | INT32 mtk_wcn_consys_hw_reg_ctrl(UINT32 on, UINT32 co_clock_type)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:366:7: warning: no previous prototype for function 'mtk_wcn_consys_hw_gpio_ctrl' [-Wmissing-prototypes]
     366 | INT32 mtk_wcn_consys_hw_gpio_ctrl(UINT32 on)
         |       ^
   drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:366:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     366 | INT32 mtk_wcn_consys_hw_gpio_ctrl(UINT32 on)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:570:7: warning: no previous prototype for function 'mtk_wcn_consys_hw_restore' [-Wmissing-prototypes]
     570 | INT32 mtk_wcn_consys_hw_restore(struct device *device)
         |       ^
   drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:570:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     570 | INT32 mtk_wcn_consys_hw_restore(struct device *device)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:623:5: warning: no previous prototype for function 'reserve_memory_consys_fn' [-Wmissing-prototypes]
     623 | int reserve_memory_consys_fn(struct reserved_mem *rmem)
         |     ^
   drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:623:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     623 | int reserve_memory_consys_fn(struct reserved_mem *rmem)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:631:1: error: comparison of distinct pointer types ('int (*)(struct reserved_mem *)' and 'struct reserved_mem_ops *') [-Werror,-Wcompare-distinct-pointer-types]
     631 | RESERVEDMEM_OF_DECLARE(reserve_memory_test, "mediatek,consys-reserve-memory", reserve_memory_consys_fn);
         | ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/of_reserved_mem.h:34:2: note: expanded from macro 'RESERVEDMEM_OF_DECLARE'
      34 |         _OF_DECLARE(reservedmem, name, compat, ops, struct reserved_mem_ops *)
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/of.h:1623:20: note: expanded from macro '_OF_DECLARE'
    1623 |                      .data = (fn == (fn_type)NULL) ? fn : fn  }
         |                               ~~ ^  ~~~~~~~~~~~~~
>> drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:750:43: error: a function declaration without a prototype is deprecated in all versions of C [-Werror,-Wstrict-prototypes]
     750 | struct pinctrl *mtk_wcn_consys_get_pinctrl()
         |                                           ^
         |                                            void
   6 warnings and 2 errors generated.
--
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_ic_soc.c:472:14: error: variable 'WMT_GET_SOC_ADIE_CHIPID_EVT' is not needed and will not be emitted [-Werror,-Wunneeded-internal-declaration]
     472 | static UINT8 WMT_GET_SOC_ADIE_CHIPID_EVT[] = {
         |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_ic_soc.c:477:14: error: variable 'WMT_GET_SOC_6625_L_EVT' is not needed and will not be emitted [-Werror,-Wunneeded-internal-declaration]
     477 | static UINT8 WMT_GET_SOC_6625_L_EVT[] = {
         |              ^~~~~~~~~~~~~~~~~~~~~~
   2 errors generated.
--
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/mtk_wcn_stub_alps.c:105:3: error: a randomized struct can only be initialized with a designated initializer
     105 |         {NULL, NULL, NULL, NULL},
         |          ^
   include/linux/stddef.h:8:14: note: expanded from macro 'NULL'
       8 | #define NULL ((void *)0)
         |              ^
   drivers/misc/mediatek/connectivity/common/conn_soc/core/mtk_wcn_stub_alps.c:106:3: error: a randomized struct can only be initialized with a designated initializer
     106 |         {NULL, NULL, NULL, NULL},
         |          ^
   include/linux/stddef.h:8:14: note: expanded from macro 'NULL'
       8 | #define NULL ((void *)0)
         |              ^
   drivers/misc/mediatek/connectivity/common/conn_soc/core/mtk_wcn_stub_alps.c:107:3: error: a randomized struct can only be initialized with a designated initializer
     107 |         {mtk_wcn_cmb_sdio_request_eirq, mtk_wcn_cmb_sdio_enable_eirq,
         |          ^
   drivers/misc/mediatek/connectivity/common/conn_soc/core/mtk_wcn_stub_alps.c:109:3: error: a randomized struct can only be initialized with a designated initializer
     109 |         {mtk_wcn_cmb_sdio_request_eirq, mtk_wcn_cmb_sdio_enable_eirq,
         |          ^
   drivers/misc/mediatek/connectivity/common/conn_soc/core/mtk_wcn_stub_alps.c:440:5: warning: no previous prototype for function 'mtk_wcn_cmb_stub_do_reset' [-Wmissing-prototypes]
     440 | int mtk_wcn_cmb_stub_do_reset(unsigned int type)
         |     ^
   drivers/misc/mediatek/connectivity/common/conn_soc/core/mtk_wcn_stub_alps.c:440:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     440 | int mtk_wcn_cmb_stub_do_reset(unsigned int type)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/core/mtk_wcn_stub_alps.c:475:13: warning: no previous prototype for function 'mtk_wcn_cmb_sdio_eirq_handler_stub' [-Wmissing-prototypes]
     475 | irqreturn_t mtk_wcn_cmb_sdio_eirq_handler_stub(int irq, void *data)
         |             ^
   drivers/misc/mediatek/connectivity/common/conn_soc/core/mtk_wcn_stub_alps.c:475:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     475 | irqreturn_t mtk_wcn_cmb_sdio_eirq_handler_stub(int irq, void *data)
         | ^
         | static 
   2 warnings and 4 errors generated.
--
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_ctrl.c:422:35: error: cast from 'INT32 (*)(PUINT8, UINT32)' (aka 'int (*)(unsigned char *, unsigned int)') to 'MTK_WCN_BTIF_RX_CB' (aka 'int (*)(const unsigned char *, unsigned int)') converts to incompatible function type [-Werror,-Wcast-function-type-strict]
     422 |         iRet = mtk_wcn_stp_rxcb_register((MTK_WCN_BTIF_RX_CB) mtk_wcn_stp_parser_data);
         |                                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   1 error generated.
--
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_core.c:172:14: error: variable 'WMT_EFUSE_EVT' is not needed and will not be emitted [-Werror,-Wunneeded-internal-declaration]
     172 | static UINT8 WMT_EFUSE_EVT[] = { 0x02, 0x0D, 0x08, 0x00,
         |              ^~~~~~~~~~~~~
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_core.c:195:14: error: variable 'WMT_SET_REG_WR_EVT' is not needed and will not be emitted [-Werror,-Wunneeded-internal-declaration]
     195 | static UINT8 WMT_SET_REG_WR_EVT[] = { 0x02, 0x08, 0x04, 0x00    /*length */
         |              ^~~~~~~~~~~~~~~~~~
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_core.c:204:14: error: variable 'WMT_SET_REG_RD_EVT' is not needed and will not be emitted [-Werror,-Wunneeded-internal-declaration]
     204 | static UINT8 WMT_SET_REG_RD_EVT[] = { 0x02, 0x08, 0x04, 0x00    /*length */
         |              ^~~~~~~~~~~~~~~~~~
   3 errors generated.
--
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/bgw_desense.c:105:6: error: variable 'len' set but not used [-Werror,-Wunused-but-set-variable]
     105 |         int len;
         |             ^
   1 error generated.
--
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1289:7: warning: no previous prototype for function 'wmt_dev_dbg_setup' [-Wmissing-prototypes]
    1289 | INT32 wmt_dev_dbg_setup(VOID)
         |       ^
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1289:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    1289 | INT32 wmt_dev_dbg_setup(VOID)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1303:7: warning: no previous prototype for function 'wmt_dev_dbg_remove' [-Wmissing-prototypes]
    1303 | INT32 wmt_dev_dbg_remove(VOID)
         |       ^
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1303:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    1303 | INT32 wmt_dev_dbg_remove(VOID)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1374:7: warning: no previous prototype for function 'wmt_dev_proc_for_aee_setup' [-Wmissing-prototypes]
    1374 | INT32 wmt_dev_proc_for_aee_setup(VOID)
         |       ^
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1374:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    1374 | INT32 wmt_dev_proc_for_aee_setup(VOID)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1390:7: warning: no previous prototype for function 'wmt_dev_proc_for_aee_remove' [-Wmissing-prototypes]
    1390 | INT32 wmt_dev_proc_for_aee_remove(VOID)
         |       ^
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1390:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    1390 | INT32 wmt_dev_proc_for_aee_remove(VOID)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1435:7: warning: no previous prototype for function 'wmt_dev_read_file' [-Wmissing-prototypes]
    1435 | INT32 wmt_dev_read_file(PUINT8 pName, const PPUINT8 ppBufPtr, INT32 offset, INT32 padSzBuf)
         |       ^
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1435:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    1435 | INT32 wmt_dev_read_file(PUINT8 pName, const PPUINT8 ppBufPtr, INT32 offset, INT32 padSzBuf)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1729:14: warning: no previous prototype for function 'wmt_dev_is_file_exist' [-Wmissing-prototypes]
    1729 | MTK_WCN_BOOL wmt_dev_is_file_exist(PUINT8 pFileName)
         |              ^
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1729:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    1729 | MTK_WCN_BOOL wmt_dev_is_file_exist(PUINT8 pFileName)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1777:14: warning: no previous prototype for function 'wmt_dev_tra_bitf_update' [-Wmissing-prototypes]
    1777 | extern INT32 wmt_dev_tra_bitf_update(void)
         |              ^
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1777:8: note: declare 'static' if the function is not intended to be used outside of this translation unit
    1777 | extern INT32 wmt_dev_tra_bitf_update(void)
         |        ^
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1835:6: warning: no previous prototype for function 'wmt_dev_tm_temp_query' [-Wmissing-prototypes]
    1835 | long wmt_dev_tm_temp_query(void)
         |      ^
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1835:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    1835 | long wmt_dev_tm_temp_query(void)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1933:9: warning: no previous prototype for function 'WMT_write' [-Wmissing-prototypes]
    1933 | ssize_t WMT_write(struct file *filp, const char __user *buf, size_t count, loff_t *f_pos)
         |         ^
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1933:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    1933 | ssize_t WMT_write(struct file *filp, const char __user *buf, size_t count, loff_t *f_pos)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1966:9: warning: no previous prototype for function 'WMT_read' [-Wmissing-prototypes]
    1966 | ssize_t WMT_read(struct file *filp, char __user *buf, size_t count, loff_t *f_pos)
         |         ^
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1966:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    1966 | ssize_t WMT_read(struct file *filp, char __user *buf, size_t count, loff_t *f_pos)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1997:14: warning: no previous prototype for function 'WMT_poll' [-Wmissing-prototypes]
    1997 | unsigned int WMT_poll(struct file *filp, poll_table *wait)
         |              ^
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1997:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    1997 | unsigned int WMT_poll(struct file *filp, poll_table *wait)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:2048:7: warning: no previous prototype for function 'mtk_wcn_wmt_set_btif_hif' [-Wmissing-prototypes]
    2048 | INT32 mtk_wcn_wmt_set_btif_hif(void)
         |       ^
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:2048:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    2048 | INT32 mtk_wcn_wmt_set_btif_hif(void)
         | ^
         | static 
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:2123:11: error: variable 'u4Wait' set but not used [-Werror,-Wunused-but-set-variable]
    2123 |                         UINT32 u4Wait;
         |                                ^
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:2055:6: warning: no previous prototype for function 'WMT_unlocked_ioctl' [-Wmissing-prototypes]
    2055 | long WMT_unlocked_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
         |      ^
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:2055:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    2055 | long WMT_unlocked_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:2457:6: warning: no previous prototype for function 'wmt_dev_bgw_desense_init' [-Wmissing-prototypes]
    2457 | void wmt_dev_bgw_desense_init(VOID)
         |      ^
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:2457:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    2457 | void wmt_dev_bgw_desense_init(VOID)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:2462:6: warning: no previous prototype for function 'wmt_dev_bgw_desense_deinit' [-Wmissing-prototypes]
    2462 | void wmt_dev_bgw_desense_deinit(VOID)
         |      ^
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:2462:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    2462 | void wmt_dev_bgw_desense_deinit(VOID)
         | ^
         | static 
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:2650:6: warning: no previous prototype for function 'mtk_wcn_soc_common_drv_exit' [-Wmissing-prototypes]
    2650 | void mtk_wcn_soc_common_drv_exit(void)
         |      ^
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:2650:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    2650 | void mtk_wcn_soc_common_drv_exit(void)
         | ^
         | static 
   16 warnings and 1 error generated.
..

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for MTK_GPS
   Depends on [n]: ARM [=y] && GPS [=n]
   Selected by [y]:
   - MTK_GPS_SUPPORT [=y] && ARM [=y]

sparse warnings: (new ones prefixed by >>)
>> drivers/misc/mediatek/btif/common/btif_dma_plat.c:1293:35: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1293:35: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1293:35: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1274:29: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1274:29: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1274:29: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:559:31: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:559:31: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:559:31: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:561:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:561:17: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:561:17: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:561:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:561:17: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:561:17: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:527:31: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:527:31: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:527:31: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:529:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:529:17: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:529:17: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:529:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:529:17: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:529:17: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1195:20: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1195:20: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1195:20: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1196:18: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1196:18: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1196:18: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1197:16: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1197:16: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1197:16: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1198:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1198:17: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1198:17: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1199:15: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1199:15: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1199:15: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1200:15: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1200:15: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1200:15: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1201:19: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1201:19: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1201:19: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1202:22: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1202:22: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1202:22: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1217:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1217:17: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1217:17: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1219:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1219:17: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1219:17: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1220:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1220:17: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1220:17: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1222:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1222:17: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1222:17: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1224:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1224:17: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1224:17: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1226:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1226:17: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1226:17: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1228:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1228:17: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1228:17: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1230:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1230:17: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1230:17: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1119:20: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1119:20: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1119:20: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1120:18: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1120:18: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1120:18: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1121:16: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1121:16: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1121:16: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1122:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1122:17: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1122:17: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1123:15: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1123:15: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1123:15: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1124:15: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1124:15: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1124:15: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1125:19: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1125:19: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1125:19: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1126:22: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1126:22: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1126:22: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1141:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1141:17: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1141:17: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1143:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_dma_plat.c:1143:17: sparse:     expected void const volatile [noderef] __iomem *addr
--
   drivers/misc/mediatek/btif/common/btif_plat.c: note: in included file:
   drivers/misc/mediatek/btif/common/plat_inc/btif_priv.h:28:12: sparse: sparse: symbol 'clk_btif_apdma' was not declared. Should it be static?
   drivers/misc/mediatek/btif/common/plat_inc/btif_priv.h:29:12: sparse: sparse: symbol 'clk_btif' was not declared. Should it be static?
>> drivers/misc/mediatek/btif/common/btif_plat.c:40:18: sparse: sparse: symbol 'mtk_btif_irq' was not declared. Should it be static?
>> drivers/misc/mediatek/btif/common/btif_plat.c:59:19: sparse: sparse: symbol 'mtk_btif' was not declared. Should it be static?
>> drivers/misc/mediatek/btif/common/btif_plat.c:857:15: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_plat.c:857:15: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_plat.c:857:15: sparse:     got unsigned int *
>> drivers/misc/mediatek/btif/common/btif_plat.c:860:34: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned char * @@
   drivers/misc/mediatek/btif/common/btif_plat.c:860:34: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_plat.c:860:34: sparse:     got unsigned char *
   drivers/misc/mediatek/btif/common/btif_plat.c:877:23: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_plat.c:877:23: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_plat.c:877:23: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_plat.c:920:15: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_plat.c:920:15: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_plat.c:920:15: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_plat.c:793:15: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_plat.c:793:15: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_plat.c:793:15: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_plat.c:811:23: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_plat.c:811:23: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_plat.c:811:23: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_plat.c:1175:15: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_plat.c:1175:15: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_plat.c:1175:15: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_plat.c:1176:18: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_plat.c:1176:18: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_plat.c:1176:18: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_plat.c:1182:32: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned char * @@
   drivers/misc/mediatek/btif/common/btif_plat.c:1182:32: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_plat.c:1182:32: sparse:     got unsigned char *
   drivers/misc/mediatek/btif/common/btif_plat.c:1253:15: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_plat.c:1253:15: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_plat.c:1253:15: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_plat.c:1256:26: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_plat.c:1256:26: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_plat.c:1256:26: sparse:     got unsigned int *
   drivers/misc/mediatek/btif/common/btif_plat.c:1410:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got unsigned int * @@
   drivers/misc/mediatek/btif/common/btif_plat.c:1410:9: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/misc/mediatek/btif/common/btif_plat.c:1410:9: sparse:     got unsigned int *
--
>> drivers/misc/mediatek/btif/common/mtk_btif.c:155:18: sparse: sparse: symbol 'g_btif_setting' was not declared. Should it be static?
>> drivers/misc/mediatek/btif/common/mtk_btif.c:207:27: sparse: sparse: symbol 'apbtif_of_ids' was not declared. Should it be static?
>> drivers/misc/mediatek/btif/common/mtk_btif.c:213:25: sparse: sparse: symbol 'mtk_btif_drv_pm_ops' was not declared. Should it be static?
>> drivers/misc/mediatek/btif/common/mtk_btif.c:219:24: sparse: sparse: symbol 'mtk_btif_dev_drv' was not declared. Should it be static?
>> drivers/misc/mediatek/btif/common/mtk_btif.c:451:7: sparse: sparse: symbol 'btif_dev' was not declared. Should it be static?
>> drivers/misc/mediatek/btif/common/mtk_btif.c:452:14: sparse: sparse: symbol 'p_btif_class' was not declared. Should it be static?
>> drivers/misc/mediatek/btif/common/mtk_btif.c:453:15: sparse: sparse: symbol 'p_btif_dev' was not declared. Should it be static?
>> drivers/misc/mediatek/btif/common/mtk_btif.c:454:12: sparse: sparse: symbol 'p_btif_dev_name' was not declared. Should it be static?
>> drivers/misc/mediatek/btif/common/mtk_btif.c:486:17: sparse: sparse: incorrect type in initializer (different base types) @@     expected restricted __poll_t ( *poll )( ... ) @@     got unsigned int ( * )( ... ) @@
   drivers/misc/mediatek/btif/common/mtk_btif.c:486:17: sparse:     expected restricted __poll_t ( *poll )( ... )
   drivers/misc/mediatek/btif/common/mtk_btif.c:486:17: sparse:     got unsigned int ( * )( ... )
>> drivers/misc/mediatek/btif/common/mtk_btif.c:476:30: sparse: sparse: symbol 'mtk_btif_fops' was not declared. Should it be static?
>> drivers/misc/mediatek/btif/common/mtk_btif.c:525:52: sparse: sparse: Using plain integer as NULL pointer
--
>> drivers/misc/mediatek/connectivity/common/common_detect/sdio_detect.c:26:14: sparse: sparse: symbol 'gComboChipId' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/common_detect/sdio_detect.c:27:18: sparse: sparse: symbol 'g_func' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/common_detect/sdio_detect.c:29:28: sparse: sparse: symbol 'gChipInfoArray' was not declared. Should it be static?
--
>> drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/wmt_plat_alps.c:64:23: sparse: sparse: symbol 'mtk_wcn_emi_state_off' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/wmt_plat_alps.c:80:22: sparse: sparse: symbol 'mtk_wcn_emi_addr_info' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/wmt_plat_alps.c:112:8: sparse: sparse: symbol 'gCoClockFlag' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/wmt_plat_alps.c:113:17: sparse: sparse: symbol 'gbgfIrqBle' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/wmt_plat_alps.c:128:8: sparse: sparse: symbol 'wmt_plat_bgf_irq_cb' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/wmt_plat_alps.c:129:20: sparse: sparse: symbol 'wmt_plat_audio_if_cb' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/wmt_plat_alps.c:130:14: sparse: sparse: symbol 'wmt_plat_func_ctrl_cb' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/wmt_plat_alps.c:131:23: sparse: sparse: symbol 'wmt_plat_thermal_query_ctrl_cb' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/wmt_plat_alps.c:132:19: sparse: sparse: symbol 'wmt_plat_deep_idle_ctrl_cb' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/wmt_plat_alps.c:256:13: sparse: sparse: symbol 'wmt_plat_bgf_irq_isr' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/wmt_plat_alps.c:297:8: sparse: sparse: symbol 'wmt_plat_soc_co_clock_flag_get' was not declared. Should it be static?
--
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_lib.c:1861:16: sparse: sparse: Using plain integer as NULL pointer
--
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/btm_core.c:30:7: sparse: sparse: symbol 'gBtmDbgLevel' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/btm_core.c:65:14: sparse: sparse: symbol 'stp_btm_i' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/btm_core.c:68:12: sparse: sparse: symbol 'g_btm_op_name' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/btm_core.c:369:7: sparse: sparse: symbol 'g_paged_dump_buffer' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/btm_core.c:372:7: sparse: sparse: symbol 'g_paged_trace_buffer' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/btm_core.c:374:8: sparse: sparse: symbol 'g_paged_dump_len' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/btm_core.c:375:8: sparse: sparse: symbol 'g_paged_trace_len' was not declared. Should it be static?
--
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/psm_core.c:21:7: sparse: sparse: symbol 'gPsmDbgLevel' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/psm_core.c:22:14: sparse: sparse: symbol 'stp_psm_i' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/psm_core.c:25:18: sparse: sparse: symbol 'g_stp_psm_dbg' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/psm_core.c:28:23: sparse: sparse: symbol 'g_stp_psm_opid_dbg' was not declared. Should it be static?
--
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/stp_core.c:1393:14: sparse: sparse: function 'mtk_wcn_stp_psm_disable' with external linkage has definition
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/stp_core.c:1424:14: sparse: sparse: function 'mtk_wcn_stp_psm_reset' with external linkage has definition
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/stp_core.c:1429:14: sparse: sparse: function 'mtk_wcn_stp_dbg_disable' with external linkage has definition
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/stp_core.c:1442:14: sparse: sparse: function 'mtk_wcn_stp_dbg_enable' with external linkage has definition
--
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_func.c:118:18: sparse: sparse: symbol 'eediPinOhRegs' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_func.c:146:18: sparse: sparse: symbol 'eediPinOlRegs' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_func.c:169:18: sparse: sparse: symbol 'eedoPinOhRegs' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_func.c:192:18: sparse: sparse: symbol 'eedoPinOlRegs' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_func.c:216:18: sparse: sparse: symbol 'gsyncPinOnRegs' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_func.c:225:18: sparse: sparse: symbol 'gsyncPinOffRegs' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_func.c:234:14: sparse: sparse: symbol 'gCmbPinCtrl' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_func.c:263:21: sparse: sparse: symbol 'wmt_func_bt_ctrl' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_func.c:348:21: sparse: sparse: symbol 'wmt_func_gps_ctrl' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_func.c:561:21: sparse: sparse: symbol 'wmt_func_fm_ctrl' was not declared. Should it be static?
--
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:36:23: sparse: sparse: symbol 'mtk_wcn_stp_send_data_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:37:23: sparse: sparse: symbol 'mtk_wcn_stp_send_data_raw_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:38:25: sparse: sparse: symbol 'mtk_wcn_stp_parser_data_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:39:23: sparse: sparse: symbol 'mtk_wcn_stp_receive_data_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:40:26: sparse: sparse: symbol 'mtk_wcn_stp_is_rxqueue_empty_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:41:20: sparse: sparse: symbol 'mtk_wcn_stp_is_ready_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:42:23: sparse: sparse: symbol 'mtk_wcn_stp_set_bluez_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:43:23: sparse: sparse: symbol 'mtk_wcn_stp_if_tx_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:44:23: sparse: sparse: symbol 'mtk_wcn_stp_if_rx_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:45:26: sparse: sparse: symbol 'mtk_wcn_stp_reg_event_cb_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:46:29: sparse: sparse: symbol 'mtk_wcn_stp_reg_tx_event_cb_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:47:32: sparse: sparse: symbol 'mtk_wcn_stp_coredump_start_get_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:50:23: sparse: sparse: symbol 'mtk_wcn_wmt_func_on_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:51:23: sparse: sparse: symbol 'mtk_wcn_wmt_func_off_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:52:24: sparse: sparse: symbol 'mtk_wcn_wmt_therm_ctrl_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:53:23: sparse: sparse: symbol 'mtk_wcn_wmt_hwver_get_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:54:23: sparse: sparse: symbol 'mtk_wcn_wmt_dsns_ctrl_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:55:23: sparse: sparse: symbol 'mtk_wcn_wmt_msgcb_reg_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:56:25: sparse: sparse: symbol 'mtk_wcn_wmt_msgcb_unreg_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:57:25: sparse: sparse: symbol 'mtk_wcn_wmt_sdio_op_reg_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:58:29: sparse: sparse: symbol 'mtk_wcn_wmt_sdio_host_awake_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:59:20: sparse: sparse: symbol 'mtk_wcn_wmt_assert_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:60:28: sparse: sparse: symbol 'mtk_wcn_wmt_assert_timeout_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:61:25: sparse: sparse: symbol 'mtk_wcn_wmt_ic_info_get_f' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_stp_exp.c:62:22: sparse: sparse: symbol 'mtk_wcn_wmt_psm_ctrl_f' was not declared. Should it be static?
--
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/stp_chrdev_bt.c:97:14: sparse: sparse: symbol 'stpbt_class' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/stp_chrdev_bt.c:98:15: sparse: sparse: symbol 'stpbt_dev' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/stp_chrdev_bt.c:272:5: sparse: sparse: symbol 'hci_recv_fragment' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/stp_chrdev_bt.c:457:5: sparse: sparse: symbol 'mtk_bt_hci_init' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/stp_chrdev_bt.c:529:6: sparse: sparse: symbol 'BT_event_cb' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/stp_chrdev_bt.c:542:14: sparse: sparse: symbol 'BT_poll' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/stp_chrdev_bt.c:568:9: sparse: sparse: symbol 'BT_write' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/stp_chrdev_bt.c:622:9: sparse: sparse: symbol 'BT_read' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/stp_chrdev_bt.c:683:6: sparse: sparse: symbol 'BT_unlocked_ioctl' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/stp_chrdev_bt.c:728:6: sparse: sparse: symbol 'BT_compat_ioctl' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/stp_chrdev_bt.c:798:17: sparse: sparse: incorrect type in initializer (different base types) @@     expected restricted __poll_t ( *poll )( ... ) @@     got unsigned int ( * )( ... ) @@
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/stp_chrdev_bt.c:798:17: sparse:     expected restricted __poll_t ( *poll )( ... )
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/stp_chrdev_bt.c:798:17: sparse:     got unsigned int ( * )( ... )
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/stp_chrdev_bt.c:790:30: sparse: sparse: symbol 'BT_fops' was not declared. Should it be static?
--
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:131:14: sparse: sparse: symbol '_mtk_wcn_wmt_func_off' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:153:14: sparse: sparse: symbol '_mtk_wcn_wmt_func_on' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:189:6: sparse: sparse: symbol '_mtk_wcn_wmt_therm_ctrl' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:254:22: sparse: sparse: symbol '_mtk_wcn_wmt_hwver_get' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:269:14: sparse: sparse: symbol '_mtk_wcn_wmt_dsns_ctrl' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:330:7: sparse: sparse: symbol '_mtk_wcn_wmt_msgcb_reg' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:342:7: sparse: sparse: symbol '_mtk_wcn_wmt_msgcb_unreg' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:354:7: sparse: sparse: symbol '_mtk_wcn_stp_wmt_sdio_op_reg' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:367:7: sparse: sparse: symbol '_mtk_wcn_stp_wmt_sdio_host_awake' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:380:14: sparse: sparse: symbol '_mtk_wcn_wmt_assert' was not declared. Should it be static?
--
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_exp.c:72:73: sparse: sparse: Using plain integer as NULL pointer
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_exp.c:73:76: sparse: sparse: Using plain integer as NULL pointer
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_exp.c:87:26: sparse: sparse: Using plain integer as NULL pointer
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_exp.c:109:92: sparse: sparse: Using plain integer as NULL pointer
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_exp.c:139:49: sparse: sparse: Using plain integer as NULL pointer

vim +422 drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_ctrl.c

   409	
   410	INT32 wmt_ctrl_stp_open(P_WMT_CTRL_DATA pWmtCtrlData)
   411	{
   412		P_DEV_WMT pDev = &gDevWmt;	/* single instance */
   413		INT32 iRet;
   414	
   415		iRet = mtk_wcn_stp_open_btif();
   416		if (iRet) {
   417			WMT_WARN_FUNC("mtk_wcn_stp_open_btif fail(%d)\n", iRet);
   418			return -1;
   419		}
   420	
   421		/*register stp rx call back to btif */
 > 422		iRet = mtk_wcn_stp_rxcb_register((MTK_WCN_BTIF_RX_CB) mtk_wcn_stp_parser_data);
   423		if (iRet) {
   424			WMT_WARN_FUNC("mtk_wcn_stp_rxcb_register fail(%d)\n", iRet);
   425			return -2;
   426		}
   427		/* register to STP-core for rx */
   428		iRet = mtk_wcn_stp_register_event_cb(WMT_TASK_INDX, wmt_dev_rx_event_cb);
   429		if (iRet) {
   430			WMT_WARN_FUNC("stp_reg cb fail(%d)\n", iRet);
   431			return -3;
   432		}
   433	
   434		osal_set_bit(WMT_STAT_STP_OPEN, &pDev->state);
   435	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
