Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014549;
	b=ykiGjQaIqy02eRJBaOe24JYsmzlaVfyBj2+doKQYJXLbEI+VW8WH3Av2YTzeZuOnyrbV
	 nyM3Arwq7Q8QX7DmesxnCXWFMygjQ9Aec+s4i8qaTRiVe2Oubr1GP6RReY8egCZgu7QFj
	 Sk5nmCnG2nvOjSOCk7gaRMQSomIC5ktqQhyrgQVRAMNgx2gfvGekr2s2fHdhVRnDMtCdh
	 kSqlIyyGfl3mnW8GvTBE/f9UQnNLZAR3K9Z5e3wgqudB5GOiSjTljtQHOo/5aBcrJZGmT
	 nzpAndbSNXE6GcTsKUQ2L2vkR5THvnar88FRRavsUWBpeNOOG9qhonmwatVMUnAnm6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014549;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=1s0DfRZbUQt8OXIOOri0rh3hkVgdGN6Pp0i+BDT3Ino=;
	b=DDBkdNIlxPTseOqOwgPUOGnlGNp7a/wRh8aIb9760fp7UX082lipK/3TC4yInE6Zih9J
	 7Q8dRd7X62HuNnf4QDGw0axb2UpsvnfzeZHzw0eTZJ1vfcIZJdqHINmFIlgEXPwBc17s1
	 q40pVu44ezX5TZ/tCEOTUzJ80f1CzFxdlv7A49te5dyUn8/F+bfMAxu8+4Y4CHf59KpUP
	 D5o2cYHfGXme5jiJ5QRSoz00LB2X/KmtLt/Bhdb5In/vf24WuE+HXeXnALo50IrsmA13g
	 l6g+yiu26LUv8EPzQ9EBByeYyb/KLo5+9Aths0xQgGAKOnBUB3Dzxps5ubdwRGQ0BJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="HgH/U1Us";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC980606A31C
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 04:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC980606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HgH/U1Us
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796014548; x=1827550548;
  h=date:from:to:cc:subject:message-id;
  bh=dzFZIpQy1dJi+HNC/ING+gHF9YkSZIyRNn/O7sEUmqQ=;
  b=HgH/U1UsaCF+mhTdIukcGyUs8UlL49wyJAbCFRk59lSB/FZskNWzjG1S
   IdVh1hKYMOEUN1v1K7+YYwfIXLK5Rxhdaq2BbQgNPm6uNevMgDLIaneoZ
   CpVdyByPrCyBuydB+fqbGIJN4Vt2UbIxwAh2xr9SgziJD5rjZfA9ZaA3x
   Oi+wLki7PgkQQNVPUrwT8lXZE+OiLRk/zWh0l70pTx1CxCBY2zVSaqk5Q
   bN+Yj9+lwEMgY1ZukXeAKeFezCPauOZJEvdXTDTPdSCseSgSXwSc+muD9
   9TCQsSn472qXNrMvK5GXIN9itP5pqwfVPGwGcGFsYhsB36dYDY5XJibiW
   g==;
X-CSE-ConnectionGUID: UWfWKNjfRc2/EkhiROUKJA==
X-CSE-MsgGUID: c8cOTG8JRrWdLUq9QyVACw==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4740149"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4740149"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 20:55:48 -0800
X-CSE-ConnectionGUID: /qd+fu3JQM6MnO7cdqtOpQ==
X-CSE-MsgGUID: F/XhgJK0RKSdITTSDXirRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13193593"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 29 Nov 2026 20:55:46 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXtQV-000000001H4-1X02;
	Mon, 30 Nov 2026 04:55:43 +0000
Date: Mon, 30 Nov 2026 05:55:03 +0100
From: kernel test robot <lkp@intel.com>
To: Sofus Forstreuter <sofus.c@icloud.com>
Cc: oe-kbuild-all@lists.linux.dev, Janne Grunau <j@jannau.net>
Subject: [asahilinux:bits/240-isp 104/104]
 drivers/media/platform/apple/msr/piodma.c:142:3: error: call to undeclared
 function 'readq_relaxed'; ISO C99 and later do not support implicit function
 declarations
Message-ID: <20261130055135.K4xuScls-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/AsahiLinux/linux bits/240-isp
head:   a8d695c590dce32e51a585ee96711819849e01be
commit: a8d695c590dce32e51a585ee96711819849e01be [104/104] media: apple: msr: add piodma
config: loongarch-randconfig-r2300-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130055135.K4xuScls-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 765cd7a687f1325e8f7c2b1dc46de9c1facf578e)
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130055135.K4xuScls-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130055135.K4xuScls-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

>> drivers/media/platform/apple/msr/piodma.c:142:3: error: call to undeclared function 'readq_relaxed'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     142 |                 readq_relaxed(ctx->reg + MEM_RD_ADDR));
         |                 ^
>> drivers/media/platform/apple/msr/piodma.c:142:3: warning: format specifies type 'unsigned long long' but the argument has type 'int' [-Wformat]
     141 |         pio_dbg(2, "MEM_RD_ADDR: %#llx\n",
         |                                  ~~~~~
         |                                  %#x
     142 |                 readq_relaxed(ctx->reg + MEM_RD_ADDR));
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:90:29: note: expanded from macro 'pio_dbg'
      90 |                 pr_info("piodma: " fmt, ##args); \
         |                                    ~~~    ^~~~
   include/linux/printk.h:584:34: note: expanded from macro 'pr_info'
     584 |         printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |                                 ~~~     ^~~~~~~~~~~
   include/linux/printk.h:511:60: note: expanded from macro 'printk'
     511 | #define printk(fmt, ...) printk_index_wrap(_printk, fmt, ##__VA_ARGS__)
         |                                                     ~~~    ^~~~~~~~~~~
   include/linux/printk.h:483:19: note: expanded from macro 'printk_index_wrap'
     483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
         |                         ~~~~    ^~~~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:144:3: error: call to undeclared function 'readq_relaxed'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     144 |                 readq_relaxed(ctx->reg + MEM_WR_ADDR));
         |                 ^
   drivers/media/platform/apple/msr/piodma.c:144:3: warning: format specifies type 'unsigned long long' but the argument has type 'int' [-Wformat]
     143 |         pio_dbg(2, "MEM_WR_ADDR: %#llx\n",
         |                                  ~~~~~
         |                                  %#x
     144 |                 readq_relaxed(ctx->reg + MEM_WR_ADDR));
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:90:29: note: expanded from macro 'pio_dbg'
      90 |                 pr_info("piodma: " fmt, ##args); \
         |                                    ~~~    ^~~~
   include/linux/printk.h:584:34: note: expanded from macro 'pr_info'
     584 |         printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |                                 ~~~     ^~~~~~~~~~~
   include/linux/printk.h:511:60: note: expanded from macro 'printk'
     511 | #define printk(fmt, ...) printk_index_wrap(_printk, fmt, ##__VA_ARGS__)
         |                                                     ~~~    ^~~~~~~~~~~
   include/linux/printk.h:483:19: note: expanded from macro 'printk_index_wrap'
     483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
         |                         ~~~~    ^~~~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:147:3: error: call to undeclared function 'readq_relaxed'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     147 |                 readq_relaxed(ctx->reg + PIO_RD_ADDR));
         |                 ^
   drivers/media/platform/apple/msr/piodma.c:147:3: warning: format specifies type 'unsigned long long' but the argument has type 'int' [-Wformat]
     146 |         pio_dbg(2, "PIO_RD_ADDR: %#llx\n",
         |                                  ~~~~~
         |                                  %#x
     147 |                 readq_relaxed(ctx->reg + PIO_RD_ADDR));
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:90:29: note: expanded from macro 'pio_dbg'
      90 |                 pr_info("piodma: " fmt, ##args); \
         |                                    ~~~    ^~~~
   include/linux/printk.h:584:34: note: expanded from macro 'pr_info'
     584 |         printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |                                 ~~~     ^~~~~~~~~~~
   include/linux/printk.h:511:60: note: expanded from macro 'printk'
     511 | #define printk(fmt, ...) printk_index_wrap(_printk, fmt, ##__VA_ARGS__)
         |                                                     ~~~    ^~~~~~~~~~~
   include/linux/printk.h:483:19: note: expanded from macro 'printk_index_wrap'
     483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
         |                         ~~~~    ^~~~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:149:3: error: call to undeclared function 'readq_relaxed'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     149 |                 readq_relaxed(ctx->reg + PIO_WR_ADDR));
         |                 ^
   drivers/media/platform/apple/msr/piodma.c:149:3: warning: format specifies type 'unsigned long long' but the argument has type 'int' [-Wformat]
     148 |         pio_dbg(2, "PIO_WR_ADDR: %#llx\n",
         |                                  ~~~~~
         |                                  %#x
     149 |                 readq_relaxed(ctx->reg + PIO_WR_ADDR));
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:90:29: note: expanded from macro 'pio_dbg'
      90 |                 pr_info("piodma: " fmt, ##args); \
         |                                    ~~~    ^~~~
   include/linux/printk.h:584:34: note: expanded from macro 'pr_info'
     584 |         printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |                                 ~~~     ^~~~~~~~~~~
   include/linux/printk.h:511:60: note: expanded from macro 'printk'
     511 | #define printk(fmt, ...) printk_index_wrap(_printk, fmt, ##__VA_ARGS__)
         |                                                     ~~~    ^~~~~~~~~~~
   include/linux/printk.h:483:19: note: expanded from macro 'printk_index_wrap'
     483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
         |                         ~~~~    ^~~~~~~~~~~
>> drivers/media/platform/apple/msr/piodma.c:247:40: warning: format specifies type 'unsigned long long' but the argument has type 'dma_addr_t' (aka 'unsigned int') [-Wformat]
     247 |         pio_dbg(1, "iova %#12llx size %#6lx", ctx->buf.addr, ctx->buf.size);
         |                          ~~~~~~~              ^~~~~~~~~~~~~
         |                          %#12x
   drivers/media/platform/apple/msr/piodma.c:90:29: note: expanded from macro 'pio_dbg'
      90 |                 pr_info("piodma: " fmt, ##args); \
         |                                    ~~~    ^~~~
   include/linux/printk.h:584:34: note: expanded from macro 'pr_info'
     584 |         printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |                                 ~~~     ^~~~~~~~~~~
   include/linux/printk.h:511:60: note: expanded from macro 'printk'
     511 | #define printk(fmt, ...) printk_index_wrap(_printk, fmt, ##__VA_ARGS__)
         |                                                     ~~~    ^~~~~~~~~~~
   include/linux/printk.h:483:19: note: expanded from macro 'printk_index_wrap'
     483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
         |                         ~~~~    ^~~~~~~~~~~
>> drivers/media/platform/apple/msr/piodma.c:247:55: warning: format specifies type 'unsigned long' but the argument has type 'size_t' (aka 'unsigned int') [-Wformat]
     247 |         pio_dbg(1, "iova %#12llx size %#6lx", ctx->buf.addr, ctx->buf.size);
         |                                       ~~~~~                  ^~~~~~~~~~~~~
         |                                       %#6zx
   drivers/media/platform/apple/msr/piodma.c:90:29: note: expanded from macro 'pio_dbg'
      90 |                 pr_info("piodma: " fmt, ##args); \
         |                                    ~~~    ^~~~
   include/linux/printk.h:584:34: note: expanded from macro 'pr_info'
     584 |         printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |                                 ~~~     ^~~~~~~~~~~
   include/linux/printk.h:511:60: note: expanded from macro 'printk'
     511 | #define printk(fmt, ...) printk_index_wrap(_printk, fmt, ##__VA_ARGS__)
         |                                                     ~~~    ^~~~~~~~~~~
   include/linux/printk.h:483:19: note: expanded from macro 'printk_index_wrap'
     483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
         |                         ~~~~    ^~~~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:293:3: warning: format specifies type 'unsigned long' but the argument has type 'size_t' (aka 'unsigned int') [-Wformat]
     292 |         pio_dbg(3, "PK num %#4lx cnt %#12lx size %#08lx dst %#12lx\n",
         |                            ~~~~~
         |                            %#4zx
     293 |                 ctx->cmd_cnt, ctx->cnt, 1 + count, off);
         |                 ^~~~~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:90:29: note: expanded from macro 'pio_dbg'
      90 |                 pr_info("piodma: " fmt, ##args); \
         |                                    ~~~    ^~~~
   include/linux/printk.h:584:34: note: expanded from macro 'pr_info'
     584 |         printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |                                 ~~~     ^~~~~~~~~~~
   include/linux/printk.h:511:60: note: expanded from macro 'printk'
     511 | #define printk(fmt, ...) printk_index_wrap(_printk, fmt, ##__VA_ARGS__)
         |                                                     ~~~    ^~~~~~~~~~~
   include/linux/printk.h:483:19: note: expanded from macro 'printk_index_wrap'
     483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
         |                         ~~~~    ^~~~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:293:17: warning: format specifies type 'unsigned long' but the argument has type 'size_t' (aka 'unsigned int') [-Wformat]
     292 |         pio_dbg(3, "PK num %#4lx cnt %#12lx size %#08lx dst %#12lx\n",
         |                                      ~~~~~~
         |                                      %#12zx
     293 |                 ctx->cmd_cnt, ctx->cnt, 1 + count, off);
         |                               ^~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:90:29: note: expanded from macro 'pio_dbg'
      90 |                 pr_info("piodma: " fmt, ##args); \
         |                                    ~~~    ^~~~
   include/linux/printk.h:584:34: note: expanded from macro 'pr_info'
     584 |         printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |                                 ~~~     ^~~~~~~~~~~
   include/linux/printk.h:511:60: note: expanded from macro 'printk'
     511 | #define printk(fmt, ...) printk_index_wrap(_printk, fmt, ##__VA_ARGS__)
         |                                                     ~~~    ^~~~~~~~~~~
   include/linux/printk.h:483:19: note: expanded from macro 'printk_index_wrap'
     483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
         |                         ~~~~    ^~~~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:293:27: warning: format specifies type 'unsigned long' but the argument has type 'size_t' (aka 'unsigned int') [-Wformat]
     292 |         pio_dbg(3, "PK num %#4lx cnt %#12lx size %#08lx dst %#12lx\n",
         |                                                  ~~~~~~
         |                                                  %#08zx
     293 |                 ctx->cmd_cnt, ctx->cnt, 1 + count, off);
         |                                         ^~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:90:29: note: expanded from macro 'pio_dbg'
      90 |                 pr_info("piodma: " fmt, ##args); \
         |                                    ~~~    ^~~~
   include/linux/printk.h:584:34: note: expanded from macro 'pr_info'
     584 |         printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |                                 ~~~     ^~~~~~~~~~~
   include/linux/printk.h:511:60: note: expanded from macro 'printk'
     511 | #define printk(fmt, ...) printk_index_wrap(_printk, fmt, ##__VA_ARGS__)
         |                                                     ~~~    ^~~~~~~~~~~
   include/linux/printk.h:483:19: note: expanded from macro 'printk_index_wrap'
     483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
         |                         ~~~~    ^~~~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:293:38: warning: format specifies type 'unsigned long' but the argument has type 'size_t' (aka 'unsigned int') [-Wformat]
     292 |         pio_dbg(3, "PK num %#4lx cnt %#12lx size %#08lx dst %#12lx\n",
         |                                                             ~~~~~~
         |                                                             %#12zx
     293 |                 ctx->cmd_cnt, ctx->cnt, 1 + count, off);
         |                                                    ^~~
   drivers/media/platform/apple/msr/piodma.c:90:29: note: expanded from macro 'pio_dbg'
      90 |                 pr_info("piodma: " fmt, ##args); \
         |                                    ~~~    ^~~~
   include/linux/printk.h:584:34: note: expanded from macro 'pr_info'
     584 |         printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |                                 ~~~     ^~~~~~~~~~~
   include/linux/printk.h:511:60: note: expanded from macro 'printk'
     511 | #define printk(fmt, ...) printk_index_wrap(_printk, fmt, ##__VA_ARGS__)
         |                                                     ~~~    ^~~~~~~~~~~
   include/linux/printk.h:483:19: note: expanded from macro 'printk_index_wrap'
     483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
         |                         ~~~~    ^~~~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:316:4: warning: format specifies type 'unsigned long' but the argument has type 'size_t' (aka 'unsigned int') [-Wformat]
     315 |         pio_dbg(2, "submitting %#04lx pkt %#08lx words @ %#12llx\n",
         |                                ~~~~~~
         |                                %#04zx
     316 |                  ctx->cmd_cnt, ctx->cnt, ctx->buf.addr);
         |                  ^~~~~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:90:29: note: expanded from macro 'pio_dbg'
      90 |                 pr_info("piodma: " fmt, ##args); \
         |                                    ~~~    ^~~~
   include/linux/printk.h:584:34: note: expanded from macro 'pr_info'
     584 |         printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
         |                                 ~~~     ^~~~~~~~~~~
   include/linux/printk.h:511:60: note: expanded from macro 'printk'


vim +/readq_relaxed +142 drivers/media/platform/apple/msr/piodma.c

   112	
   113	static void dbg_registers(struct piodma_ctx *ctx)
   114	{
   115		int status = readl_relaxed(ctx->reg + STATUS);
   116		int irqstatus = readl_relaxed(ctx->reg + IRQ_STS);
   117		int err = readl_relaxed(ctx->reg + ERR);
   118	
   119		pio_dbg(1, "irq: %#x %s%s%s%s%s", irqstatus,
   120			irqstatus & IRQ_DONE ? "OK " : "",
   121			irqstatus & IRQ_CMD_PARSE_ERR ? "CMD_PARSE_ERR " : "",
   122			irqstatus & IRQ_SEQ_FIFO_OVERFLOW ? "FIFO_OVERFLOW " : "",
   123			irqstatus & IRQ_AXI_BUS_ERR ? "AXI_BUS_ERR " : "",
   124			irqstatus & IRQ_BOUNDS_ERR ? "BOUNDS_ERR " : "");
   125	
   126		if (err)
   127			pio_err("err %#x parse cnt %ld\n",
   128			       err, FIELD_GET(ERR_PARSE_CNT, err));
   129	
   130		pio_dbg(2, "status: %#x free %ld completed %ld busy %s\n",
   131			status,
   132			FIELD_GET(STATUS_CMD_FREE, status),
   133			FIELD_GET(STATUS_CMD_COMPLETED, status),
   134			FIELD_GET(STATUS_BUSY, status) ? "YES" : "NO");
   135	
   136		pio_dbg(2, "cfg %#x ctx %#x tag %#x",
   137			readl_relaxed(ctx->reg + CFG),
   138			readl_relaxed(ctx->reg + CMD_CTX),
   139			readl_relaxed(ctx->reg + DONE_CMD_TAG));
   140	
   141		pio_dbg(2, "MEM_RD_ADDR: %#llx\n",
 > 142			readq_relaxed(ctx->reg + MEM_RD_ADDR));
   143		pio_dbg(2, "MEM_WR_ADDR: %#llx\n",
   144			readq_relaxed(ctx->reg + MEM_WR_ADDR));
   145	
   146		pio_dbg(2, "PIO_RD_ADDR: %#llx\n",
   147			readq_relaxed(ctx->reg + PIO_RD_ADDR));
   148		pio_dbg(2, "PIO_WR_ADDR: %#llx\n",
   149			readq_relaxed(ctx->reg + PIO_WR_ADDR));
   150	}
   151	
   152	static irqreturn_t piodma_irq_handler(int irq, void *prv)
   153	{
   154		struct piodma_ctx *ctx = prv;
   155		int status = readl_relaxed(ctx->reg + IRQ_STS);
   156	
   157		writel(0, ctx->reg + IRQ_EN);
   158	
   159		if (piodebug)
   160			dbg_registers(ctx);
   161	
   162		WARN_ON_ONCE(!ctx->cb);
   163		if (cancel_delayed_work(&ctx->err_work) && ctx->cb)
   164			ctx->cb(ctx->cb_prv,
   165				FIELD_GET(IRQ_DONE, status) ? PIODMA_OK : PIODMA_ERR);
   166	
   167		return IRQ_HANDLED;
   168	}
   169	
   170	static void watchdog_func(struct work_struct *work)
   171	{
   172		struct piodma_ctx *ctx;
   173	
   174		ctx = container_of(to_delayed_work(work), struct piodma_ctx,
   175				   err_work);
   176		if (!ctx)
   177			return;
   178	
   179		writel(0, ctx->reg + IRQ_EN);
   180	
   181		pio_err("timed out\n");
   182		dbg_registers(ctx);
   183	
   184		WARN_ON_ONCE(!ctx->cb);
   185		if (ctx->cb)
   186			ctx->cb(ctx->cb_prv, PIODMA_ERR);
   187	}
   188	
   189	static void configure_bases(struct piodma_ctx *ctx)
   190	{
   191		for (int i = 0; i < DMA_CFG_PIO_BASE_CNT; i++) {
   192			writel_relaxed((ctx->res->start + ctx->base[i]) >> 4,
   193				       ctx->reg + DMA_CFG_PIO_BASE_ADDR_LO(i));
   194			writel_relaxed((u64)(ctx->res->start + ctx->base[i]) >> 36,
   195				       ctx->reg + DMA_CFG_PIO_BASE_ADDR_HI(i));
   196		}
   197	}
   198	
   199	struct piodma_ctx *piodma_init(struct platform_device * pdev,
   200				       const struct resource *res,
   201				       void (*cb)(void *prv,
   202						  enum piodma_completion_status status),
   203				       void *prv)
   204	{
   205		int irq, ret, i;
   206		struct piodma_ctx *ctx = devm_kzalloc(&pdev->dev,
   207						      sizeof(struct piodma_ctx),
   208						      GFP_KERNEL);
   209		if (!ctx)
   210			return ERR_PTR(-EINVAL);
   211	
   212		ctx->dev = &pdev->dev;
   213		ctx->cb_prv = prv;
   214		ctx->cb = cb;
   215		ctx->res = res;
   216	
   217		ctx->reg = devm_platform_ioremap_resource_byname(pdev, "piodma");
   218		if (IS_ERR(ctx->reg))
   219			return ctx->reg;
   220	
   221		irq = platform_get_irq_byname(pdev, "piodma");
   222		if (irq < 0)
   223			return ERR_PTR(irq);
   224	
   225		ret = devm_request_irq(ctx->dev, irq, piodma_irq_handler, IRQF_SHARED,
   226				       "piodma-irq", ctx);
   227		if (ret < 0) {
   228			dev_err(ctx->dev, "failed to request piodma irq\n");
   229			return ERR_PTR(ret);
   230		}
   231	
   232		INIT_DELAYED_WORK(&ctx->err_work, watchdog_func);
   233	
   234		ctx->buf.size = res->end - res->start;
   235		ctx->buf.cpu =
   236			dma_alloc_coherent(ctx->dev, ctx->buf.size, &ctx->buf.addr,
   237					   GFP_KERNEL);
   238		if (!ctx->buf.cpu)
   239			return ERR_PTR(-ENOMEM);
   240	
   241		for (i = 0; i < DMA_CFG_PIO_BASE_CNT; i++) {
   242			if (i * PK_MAX_OFF >= ctx->buf.size)
   243				break;
   244			ctx->base[i] = i * PK_MAX_OFF;
   245		}
   246	
 > 247		pio_dbg(1, "iova %#12llx size %#6lx", ctx->buf.addr, ctx->buf.size);
   248		pio_dbg(0, "HW Version %#x", readl(ctx->reg + HW_VERSION));
   249	
   250		return ctx;
   251	}
   252	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
