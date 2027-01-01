Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790380;
	b=kbnWLjXoBUK0SfwAARukzOUfhMnWYp3EMntXJnZ+1qv/7f82H9HkR7qhPNEhO+VgW93B
	 NnQy7aXc/yLoo6Vy5lUD0/bBH/kxeEzfaAax/BhMl/zVzyL9unHDUPt9hZhmBqtuqCVvf
	 5QGaPbzg2zYhQNYoWn20+ZwePhmSAqsSgflFKiF+/HIo2ZCFySoGtux1eJd/Ta1SAMADD
	 9j+DuIr5doVskq9rIbeDtGsjfbEculjc10DuJHNuLON3gqTurLBFdWGjvyta9XfiknPv0
	 kVyXTl2ocO27nlo+Yfkar45UT/KFZGhdsX+EU0EGdtucbCBCITjC6jUi/k/ShdrZM5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790380;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=r3TMXl2nw37KUoPeKTywyrvGp1espx+dJOneM1oOGOs=;
	b=pqiKlTjK0omnfyDg7hBuiSx3JpnBgcX7+9+rxvsS5CqUEENDi6vWNXmtyFyvgjs1wiWi
	 PjEtQ9HsWJKDDQLs0iW8CTP0Xx7CAYPmuHzICscw+oC8mbpf6lLVhFxWXphM8mjUAhqqu
	 hGFLtLeVbC10yYPXA+gVdqxCM+Uy+bZ0Jbk8p2/T1WfJ+ULRj4va8nTY/RQ/baxOZTc9F
	 97BSi7pUPPd0wqi4Eam9jQ1LekmpZuoQ7k7aqmTG/se0KsS9VPnT2hcywLAG/hfzuJuWJ
	 F//7Qqgd9WZ0l9AqQO1JK/hHRmZpSH8Id7QxQepvqMNARRlt3J9UIBLS8s0LxP8l3WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JvNRd3WW;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D5E606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 07:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91D5E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JvNRd3WW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798790380; x=1830326380;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=r3TMXl2nw37KUoPeKTywyrvGp1espx+dJOneM1oOGOs=;
  b=JvNRd3WW+0W2bXr/CbuWiAcPXOLrBBCpxcQOnTrtdtXvfTu4xzicvscP
   VrxeAt8mBhTrLHzTRpluDFQLLQ1nPIVcwRa1TPf9bpZTuhz1ISaGIBEO+
   IT+kmu82/36kDBdqiMMbs1VSbmVp0KoemFPSFjxqxbeumD6r6jR4ip7aA
   xqMNlGQ0h/ggpWDt9cC7GQYPQofWS+pq59PcZqidrcYGPzWQBMlhaKyIx
   GIStMB1j3mQlpS9Y/eiTPFOIaVEUgCODNGE2ZW84BBHG1IGig6+2L/giE
   RlJaA/xDYjicnJAPAUrY/447eWLmltTSX2PpD2in3W6bh4BPmK/Cwb1eo
   Q==;
X-CSE-ConnectionGUID: ywqmuzrMQKyuhIc7RPOJGg==
X-CSE-MsgGUID: trKcYl0cRyKrLuMbro6nWA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7526041"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7526041"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 23:59:39 -0800
X-CSE-ConnectionGUID: k9bpE+6lStmIwwFhpDgCYA==
X-CSE-MsgGUID: Oxji+DiJQVmYAWj3MJ8JRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="20887269"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 31 Dec 2026 23:59:38 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjXXz-000000000rD-0EXR;
	Fri, 01 Jan 2027 07:59:35 +0000
Date: Fri, 01 Jan 2027 08:58:45 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:pr/239]
 =?us-ascii?Q?drivers/misc/mediatek/connectivity/common/conn=5Fsoc/core/m?=
 =?us-ascii?Q?tk=5Fwcn=5Fstub=5Falps.c:34:5:?= sparse: sparse: symbol
 'gCmbStubLogLevel' was not declared. Should it be static?
Message-ID: <20270101085811.RXup0UvO-lkp@intel.com>
User-Agent: s-nail v14.9.25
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

tree:   https://github.com/frank-w/BPI-R2-4.14 pr/239
head:   c2d16d462690310ee8fe226b4470ece74b5eb8ea
commit: a18fcf2520d284e29a2b87dbe07af3a06c474f91 mt6625l: add ported consys driver
date:   9 days ago
config: arm-randconfig-r2305-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101085811.RXup0UvO-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-508-g28d5bf99
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101085811.RXup0UvO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101085811.RXup0UvO-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_ctrl.c:49:
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/include/stp_dbg.h:61:20: error: 'gStpDbgType' defined but not used [-Werror=unused-const-variable=]
      61 | static char *const gStpDbgType[] = {
         |                    ^~~~~~~~~~~
   cc1: all warnings being treated as errors
--
   drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/wmt_plat_alps.c:256:13: warning: no previous prototype for 'wmt_plat_bgf_irq_isr' [-Wmissing-prototypes]
     256 | irqreturn_t wmt_plat_bgf_irq_isr(INT32 i, VOID *arg)
         |             ^~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/wmt_plat_alps.c:297:8: warning: no previous prototype for 'wmt_plat_soc_co_clock_flag_get' [-Wmissing-prototypes]
     297 | UINT32 wmt_plat_soc_co_clock_flag_get(VOID)
         |        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   In file included from drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/wmt_plat_alps.c:40:
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/include/stp_dbg.h:61:20: error: 'gStpDbgType' defined but not used [-Werror=unused-const-variable=]
      61 | static char *const gStpDbgType[] = {
         |                    ^~~~~~~~~~~
   cc1: all warnings being treated as errors
--
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/bgw_desense.c: In function 'nl_data_handler':
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/bgw_desense.c:105:13: error: variable 'len' set but not used [-Werror=unused-but-set-variable]
     105 |         int len;
         |             ^~~
   cc1: all warnings being treated as errors
--
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c: In function 'osal_strncpy':
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:129:16: error: implicit declaration of function 'strncpy' [-Wimplicit-function-declaration]
     129 |         return strncpy(dst, src, len);
         |                ^~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:37:1: note: include '<string.h>' or provide a declaration of 'strncpy'
      36 | #include "osal.h"
     +++ |+#include <string.h>
      37 | #include <linux/device.h>
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:129:16: error: incompatible implicit declaration of built-in function 'strncpy' [-Werror=builtin-declaration-mismatch]
     129 |         return strncpy(dst, src, len);
         |                ^~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:129:16: note: include '<string.h>' or provide a declaration of 'strncpy'
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c: In function 'osal_snprintf':
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:170:9: error: function 'osal_snprintf' might be a candidate for 'gnu_printf' format attribute [-Werror=suggest-attribute=format]
     170 |         iRet = vsnprintf(buf, len, fmt, args);
         |         ^~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c: In function 'osal_err_print':
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:182:9: error: function 'osal_err_print' might be a candidate for 'gnu_printf' format attribute [-Werror=suggest-attribute=format]
     182 |         vsnprintf(tempString, DBG_LOG_STR_SIZE, str, args);
         |         ^~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c: In function 'osal_dbg_print':
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:196:9: error: function 'osal_dbg_print' might be a candidate for 'gnu_printf' format attribute [-Werror=suggest-attribute=format]
     196 |         vsnprintf(tempString, DBG_LOG_STR_SIZE, str, args);
         |         ^~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c: In function 'osal_warn_print':
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:210:9: error: function 'osal_warn_print' might be a candidate for 'gnu_printf' format attribute [-Werror=suggest-attribute=format]
     210 |         vsnprintf(tempString, DBG_LOG_STR_SIZE, str, args);
         |         ^~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c: In function 'osal_sprintf':
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:253:9: error: function 'osal_sprintf' might be a candidate for 'gnu_printf' format attribute [-Werror=suggest-attribute=format]
     253 |         iRet = vsnprintf(str, DBG_LOG_STR_SIZE, format, args);
         |         ^~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c: At top level:
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:630:7: warning: no previous prototype for '_osal_fifo_init' [-Wmissing-prototypes]
     630 | INT32 _osal_fifo_init(OSAL_FIFO *pFifo, UINT8 *buf, UINT32 size)
         |       ^~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:663:7: warning: no previous prototype for '_osal_fifo_deinit' [-Wmissing-prototypes]
     663 | INT32 _osal_fifo_deinit(OSAL_FIFO *pFifo)
         |       ^~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:680:7: warning: no previous prototype for '_osal_fifo_size' [-Wmissing-prototypes]
     680 | INT32 _osal_fifo_size(OSAL_FIFO *pFifo)
         |       ^~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:699:7: warning: no previous prototype for '_osal_fifo_avail_size' [-Wmissing-prototypes]
     699 | INT32 _osal_fifo_avail_size(OSAL_FIFO *pFifo)
         |       ^~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:718:7: warning: no previous prototype for '_osal_fifo_len' [-Wmissing-prototypes]
     718 | INT32 _osal_fifo_len(OSAL_FIFO *pFifo)
         |       ^~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:736:7: warning: no previous prototype for '_osal_fifo_is_empty' [-Wmissing-prototypes]
     736 | INT32 _osal_fifo_is_empty(OSAL_FIFO *pFifo)
         |       ^~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:754:7: warning: no previous prototype for '_osal_fifo_is_full' [-Wmissing-prototypes]
     754 | INT32 _osal_fifo_is_full(OSAL_FIFO *pFifo)
         |       ^~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:772:7: warning: no previous prototype for '_osal_fifo_data_in' [-Wmissing-prototypes]
     772 | INT32 _osal_fifo_data_in(OSAL_FIFO *pFifo, const VOID *buf, UINT32 len)
         |       ^~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:796:7: warning: no previous prototype for '_osal_fifo_data_out' [-Wmissing-prototypes]
     796 | INT32 _osal_fifo_data_out(OSAL_FIFO *pFifo, void *buf, UINT32 len)
         |       ^~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pub/osal.c:820:7: warning: no previous prototype for '_osal_fifo_reset' [-Wmissing-prototypes]
     820 | INT32 _osal_fifo_reset(OSAL_FIFO *pFifo)
         |       ^~~~~~~~~~~~~~~~
   cc1: all warnings being treated as errors
--
>> cc1: error: drivers/misc/mediatek/mach/mt7623/include/mach: No such file or directory [-Werror=missing-include-dirs]
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_btif.c:191:7: warning: no previous prototype for 'mtk_wcn_consys_stp_btif_rx' [-Wmissing-prototypes]
     191 | INT32 mtk_wcn_consys_stp_btif_rx(UINT8 *pBuf, UINT32 len)
         |       ^~~~~~~~~~~~~~~~~~~~~~~~~~
   cc1: all warnings being treated as errors
--
>> cc1: error: drivers/misc/mediatek/mach/mt7623/include/mach: No such file or directory [-Werror=missing-include-dirs]
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:131:14: warning: no previous prototype for '_mtk_wcn_wmt_func_off' [-Wmissing-prototypes]
     131 | MTK_WCN_BOOL _mtk_wcn_wmt_func_off(ENUM_WMTDRV_TYPE_T type)
         |              ^~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:153:14: warning: no previous prototype for '_mtk_wcn_wmt_func_on' [-Wmissing-prototypes]
     153 | MTK_WCN_BOOL _mtk_wcn_wmt_func_on(ENUM_WMTDRV_TYPE_T type)
         |              ^~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:189:6: warning: no previous prototype for '_mtk_wcn_wmt_therm_ctrl' [-Wmissing-prototypes]
     189 | INT8 _mtk_wcn_wmt_therm_ctrl(ENUM_WMTTHERM_TYPE_T eType)
         |      ^~~~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:254:22: warning: no previous prototype for '_mtk_wcn_wmt_hwver_get' [-Wmissing-prototypes]
     254 | ENUM_WMTHWVER_TYPE_T _mtk_wcn_wmt_hwver_get(VOID)
         |                      ^~~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:269:14: warning: no previous prototype for '_mtk_wcn_wmt_dsns_ctrl' [-Wmissing-prototypes]
     269 | MTK_WCN_BOOL _mtk_wcn_wmt_dsns_ctrl(ENUM_WMTDSNS_TYPE_T eType)
         |              ^~~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:330:7: warning: no previous prototype for '_mtk_wcn_wmt_msgcb_reg' [-Wmissing-prototypes]
     330 | INT32 _mtk_wcn_wmt_msgcb_reg(ENUM_WMTDRV_TYPE_T eType, PF_WMT_CB pCb)
         |       ^~~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:342:7: warning: no previous prototype for '_mtk_wcn_wmt_msgcb_unreg' [-Wmissing-prototypes]
     342 | INT32 _mtk_wcn_wmt_msgcb_unreg(ENUM_WMTDRV_TYPE_T eType)
         |       ^~~~~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:354:7: warning: no previous prototype for '_mtk_wcn_stp_wmt_sdio_op_reg' [-Wmissing-prototypes]
     354 | INT32 _mtk_wcn_stp_wmt_sdio_op_reg(PF_WMT_SDIO_PSOP own_cb)
         |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:367:7: warning: no previous prototype for '_mtk_wcn_stp_wmt_sdio_host_awake' [-Wmissing-prototypes]
     367 | INT32 _mtk_wcn_stp_wmt_sdio_host_awake(VOID)
         |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:380:14: warning: no previous prototype for '_mtk_wcn_wmt_assert' [-Wmissing-prototypes]
     380 | MTK_WCN_BOOL _mtk_wcn_wmt_assert(ENUM_WMTDRV_TYPE_T type, UINT32 reason)
         |              ^~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_exp.c:608:6: warning: no previous prototype for 'mtk_wcn_wmt_set_wifi_ver' [-Wmissing-prototypes]
     608 | VOID mtk_wcn_wmt_set_wifi_ver(UINT32 Value)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~
   cc1: all warnings being treated as errors
--
>> cc1: error: drivers/misc/mediatek/mach/mt7623/include/mach: No such file or directory [-Werror=missing-include-dirs]
   cc1: all warnings being treated as errors
--
>> cc1: error: drivers/misc/mediatek/mach/mt7623/include/mach: No such file or directory [-Werror=missing-include-dirs]
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c: In function 'wcn_wmtd_timeout_collect_ftrace':
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c:457:15: error: variable 'len' set but not used [-Werror=unused-but-set-variable]
     457 |         INT32 len;
         |               ^~~
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c:456:16: error: variable 'pbuf' set but not used [-Werror=unused-but-set-variable]
     456 |         PUINT8 pbuf;
         |                ^~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c: In function 'wcn_psm_flag_trigger_collect_ftrace':
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c:475:15: error: variable 'len' set but not used [-Werror=unused-but-set-variable]
     475 |         INT32 len;
         |               ^~~
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c:474:16: error: variable 'pbuf' set but not used [-Werror=unused-but-set-variable]
     474 |         PUINT8 pbuf;
         |                ^~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c: In function 'wcn_btif_rxd_blocked_collect_ftrace':
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c:502:15: error: variable 'len' set but not used [-Werror=unused-but-set-variable]
     502 |         INT32 len;
         |               ^~~
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c:501:16: error: variable 'pbuf' set but not used [-Werror=unused-but-set-variable]
     501 |         PUINT8 pbuf;
         |                ^~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c: In function 'wcn_core_dump_timeout':
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c:521:15: error: variable 'len' set but not used [-Werror=unused-but-set-variable]
     521 |         INT32 len;
         |               ^~~
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c:520:16: error: variable 'pbuf' set but not used [-Werror=unused-but-set-variable]
     520 |         PUINT8 pbuf;
         |                ^~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c: At top level:
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c:1033:5: warning: no previous prototype for 'stp_gdb_notify_btm_dmp_wq' [-Wmissing-prototypes]
    1033 | int stp_gdb_notify_btm_dmp_wq(MTKSTP_DBG_T *stp_dbg)
         |     ^~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c:1057:5: warning: no previous prototype for 'stp_dbg_dmp_in' [-Wmissing-prototypes]
    1057 | int stp_dbg_dmp_in(MTKSTP_DBG_T *stp_dbg, char *buf, int len)
         |     ^~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c: In function 'stp_dbg_nl_bind':
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c:1255:15: error: variable 'mydata' set but not used [-Werror=unused-but-set-variable]
    1255 |         char *mydata;
         |               ^~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c: At top level:
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c:1347:8: warning: no previous prototype for '_stp_dbg_id_to_task' [-Wmissing-prototypes]
    1347 | UINT8 *_stp_dbg_id_to_task(UINT32 id)
         |        ^~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c:1363:7: warning: no previous prototype for '_stp_dbg_parser_assert_str' [-Wmissing-prototypes]
    1363 | INT32 _stp_dbg_parser_assert_str(PINT8 str, ENUM_ASSERT_INFO_PARSER_TYPE type)
         |       ^~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c:1531:20: warning: no previous prototype for 'stp_dbg_cpupcr_init' [-Wmissing-prototypes]
    1531 | P_STP_DBG_CPUPCR_T stp_dbg_cpupcr_init(VOID)
         |                    ^~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c:1548:21: warning: no previous prototype for 'stp_dbg_dmaregs_init' [-Wmissing-prototypes]
    1548 | P_STP_DBG_DMAREGS_T stp_dbg_dmaregs_init(VOID)
         |                     ^~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c:1565:6: warning: no previous prototype for 'stp_dbg_cpupcr_deinit' [-Wmissing-prototypes]
    1565 | VOID stp_dbg_cpupcr_deinit(P_STP_DBG_CPUPCR_T pCpupcr)
         |      ^~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/stp_dbg.c:1574:6: warning: no previous prototype for 'stp_dbg_dmaregs_deinit' [-Wmissing-prototypes]
    1574 | VOID stp_dbg_dmaregs_deinit(P_STP_DBG_DMAREGS_T pDmaRegs)
         |      ^~~~~~~~~~~~~~~~~~~~~~
   cc1: all warnings being treated as errors
--
>> cc1: error: drivers/misc/mediatek/mach/mt7623/include/mach: No such file or directory [-Werror=missing-include-dirs]
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1289:7: warning: no previous prototype for 'wmt_dev_dbg_setup' [-Wmissing-prototypes]
    1289 | INT32 wmt_dev_dbg_setup(VOID)
         |       ^~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1303:7: warning: no previous prototype for 'wmt_dev_dbg_remove' [-Wmissing-prototypes]
    1303 | INT32 wmt_dev_dbg_remove(VOID)
         |       ^~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1374:7: warning: no previous prototype for 'wmt_dev_proc_for_aee_setup' [-Wmissing-prototypes]
    1374 | INT32 wmt_dev_proc_for_aee_setup(VOID)
         |       ^~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1390:7: warning: no previous prototype for 'wmt_dev_proc_for_aee_remove' [-Wmissing-prototypes]
    1390 | INT32 wmt_dev_proc_for_aee_remove(VOID)
         |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1435:7: warning: no previous prototype for 'wmt_dev_read_file' [-Wmissing-prototypes]
    1435 | INT32 wmt_dev_read_file(PUINT8 pName, const PPUINT8 ppBufPtr, INT32 offset, INT32 padSzBuf)
         |       ^~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1729:14: warning: no previous prototype for 'wmt_dev_is_file_exist' [-Wmissing-prototypes]
    1729 | MTK_WCN_BOOL wmt_dev_is_file_exist(PUINT8 pFileName)
         |              ^~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1777:14: warning: no previous prototype for 'wmt_dev_tra_bitf_update' [-Wmissing-prototypes]
    1777 | extern INT32 wmt_dev_tra_bitf_update(void)
         |              ^~~~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1835:6: warning: no previous prototype for 'wmt_dev_tm_temp_query' [-Wmissing-prototypes]
    1835 | long wmt_dev_tm_temp_query(void)
         |      ^~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1933:9: warning: no previous prototype for 'WMT_write' [-Wmissing-prototypes]
    1933 | ssize_t WMT_write(struct file *filp, const char __user *buf, size_t count, loff_t *f_pos)
         |         ^~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1966:9: warning: no previous prototype for 'WMT_read' [-Wmissing-prototypes]
    1966 | ssize_t WMT_read(struct file *filp, char __user *buf, size_t count, loff_t *f_pos)
         |         ^~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:1997:14: warning: no previous prototype for 'WMT_poll' [-Wmissing-prototypes]
    1997 | unsigned int WMT_poll(struct file *filp, poll_table *wait)
         |              ^~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:2048:7: warning: no previous prototype for 'mtk_wcn_wmt_set_btif_hif' [-Wmissing-prototypes]
    2048 | INT32 mtk_wcn_wmt_set_btif_hif(void)
         |       ^~~~~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:2055:6: warning: no previous prototype for 'WMT_unlocked_ioctl' [-Wmissing-prototypes]
    2055 | long WMT_unlocked_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
         |      ^~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c: In function 'WMT_unlocked_ioctl':
>> drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:2123:32: error: variable 'u4Wait' set but not used [-Werror=unused-but-set-variable]
    2123 |                         UINT32 u4Wait;
         |                                ^~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c: At top level:
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:2457:6: warning: no previous prototype for 'wmt_dev_bgw_desense_init' [-Wmissing-prototypes]
    2457 | void wmt_dev_bgw_desense_init(VOID)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:2462:6: warning: no previous prototype for 'wmt_dev_bgw_desense_deinit' [-Wmissing-prototypes]
    2462 | void wmt_dev_bgw_desense_deinit(VOID)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/misc/mediatek/connectivity/common/conn_soc/linux/pri/wmt_dev.c:2650:6: warning: no previous prototype for 'mtk_wcn_soc_common_drv_exit' [-Wmissing-prototypes]
    2650 | void mtk_wcn_soc_common_drv_exit(void)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~
   cc1: all warnings being treated as errors

sparse warnings: (new ones prefixed by >>)
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/mtk_wcn_stub_alps.c:34:5: sparse: sparse: symbol 'gCmbStubLogLevel' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/mtk_wcn_stub_alps.c:86:20: sparse: sparse: symbol 'g_sdio_1v_autok_wk' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/mtk_wcn_stub_alps.c:88:5: sparse: sparse: symbol 'gConnectivityChipId' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/mtk_wcn_stub_alps.c:475:13: sparse: sparse: symbol 'mtk_wcn_cmb_sdio_eirq_handler_stub' was not declared. Should it be static?
--
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_ic_soc.c:1753:60: sparse: sparse: Using plain integer as NULL pointer
--
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_core.c:52:16: sparse: sparse: symbol 'gpWmtFuncOps' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_core.c:1210:75: sparse: sparse: Using plain integer as NULL pointer
   drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_core.c:1271:75: sparse: sparse: Using plain integer as NULL pointer
   drivers/misc/mediatek/connectivity/common/conn_soc/core/wmt_core.c:1327:75: sparse: sparse: Using plain integer as NULL pointer

vim +/gCmbStubLogLevel +34 drivers/misc/mediatek/connectivity/common/conn_soc/core/mtk_wcn_stub_alps.c

    33	
  > 34	int gCmbStubLogLevel = CMB_STUB_INFO_LOG;
    35	
    36	#define CMB_STUB_LOG_INFO(fmt, arg...) \
    37	do { \
    38		if (gCmbStubLogLevel >= CMB_STUB_INFO_LOG) \
    39			pr_warn(fmt, ##arg); \
    40	} while (0)
    41	#define CMB_STUB_LOG_WARN(fmt, arg...) \
    42	do { \
    43		if (gCmbStubLogLevel >= CMB_STUB_WARN_LOG) \
    44			pr_warn(fmt, ##arg); \
    45	} while (0)
    46	#define CMB_STUB_LOG_DBG(fmt, arg...) \
    47	do { \
    48		if (gCmbStubLogLevel >= CMB_STUB_DBG_LOG) \
    49			pr_debug(fmt, ##arg); \
    50	} while (0)
    51	
    52	/*******************************************************************************
    53	*                    E X T E R N A L   R E F E R E N C E S
    54	********************************************************************************
    55	*/
    56	#include <linux/kernel.h>
    57	#include <linux/module.h>
    58	#include <linux/interrupt.h>
    59	#include <linux/vmalloc.h>
    60	#include <linux/workqueue.h>
    61	#include <linux/of.h>
    62	#include <linux/of_irq.h>
    63	#include <mtk_wcn_cmb_stub.h>
    64	/* #include "wmt_detect.h" */
    65	
    66	
    67	/*******************************************************************************
    68	*                              C O N S T A N T S
    69	********************************************************************************
    70	*/
    71	
    72	/*******************************************************************************
    73	*                             D A T A   T Y P E S
    74	********************************************************************************
    75	*/
    76	
    77	/*******************************************************************************
    78	*                            P U B L I C   D A T A
    79	********************************************************************************
    80	*/
    81	#ifndef MTK_WCN_CMB_FOR_SDIO_1V_AUTOK
    82	#define MTK_WCN_CMB_FOR_SDIO_1V_AUTOK 0
    83	#endif
    84	
    85	#if MTK_WCN_CMB_FOR_SDIO_1V_AUTOK
  > 86	struct work_struct *g_sdio_1v_autok_wk = NULL;
    87	#endif
  > 88	int gConnectivityChipId = -1;
    89	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
