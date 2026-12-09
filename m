Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797179;
	b=NI+8Fw0Q8QzybGw9Idl1G5yI4GSA1N8k5/sVU46KlZeJBg5WQ0JPaBKyTrOLC1dM/SVR
	 +8RiWWnPlhBcTCaypbUk3mhYyBtMG3XKwxP5OJ1CyFMGub2IGcZrS8AXe7mH3BCHaAFXZ
	 xzd5G42aBKCEOwhRjMVlnRgsyQY4MqyBjB53/u8NEM4TRHJjhxfDYfIh8ODd5xGWNcfen
	 T22id9Qyslwp7/paA9vZfYfk//AAMefTpAY8P34UB/Xytdmx2Ye271lwdDWJczoen6x0e
	 hQVLj0E+Kfgf3cwNyb5JDTRUN1DxHdRH8CThp8zWil641nMl8EYcG+FN92H3wtG5OGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797179;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6W5RkIFqqPd5v2sCwxddHZddbwaZZLxewsM+qIwLmM8=;
	b=M2R26niHNcMGTbdTfbXZrwyZE/yIqJgDFtVR1fmoWKperWTGPK5cVUhhv40VKGBDG9j4
	 7RjVoPV2b+ZrEO8WRA8ZWGWyjB5s4sieNsuCN9YfUBt9pIRcGXFALUVaOENTQJxlz7x+A
	 MJujlC5pYjgtxnIbcLvJ6exmnyuX05ebU4uzim3p62qyb70Upd6sM1VByZl41LO5u/Byq
	 o3OdAEWEYX+SnICZrpQW3IKlgE8QHbXJn7wtMNUdTHAxPyQ4NqdVnU7/KH0oSoG8UedIM
	 2SxiZCnCkSOo54B4VPspNJ1gGJKrNJX2FD1eJfGMOfAf/tp7CoZE+ePWS5sx9BzQ/Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="bclmlf/q";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87710606A31D
	for <oe-kbuild-all@lists.linux.dev>; Wed,  9 Dec 2026 06:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87710606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bclmlf/q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796797178; x=1828333178;
  h=date:from:to:cc:subject:message-id;
  bh=6W5RkIFqqPd5v2sCwxddHZddbwaZZLxewsM+qIwLmM8=;
  b=bclmlf/qX0QqaSk3lEaAdTiAYWygrUJo7wPPfvABPARLkVXwSjjBBaV7
   Ll1BqU8beoVAUa6O6Qq/5yWtq/aMbiJljZRnI/E8QH2qsdoAOw2/hdDM+
   H/QZa4yNYHSL9ypREsdppQBshlQckqGta7fR+Z9xpFwlFbnjvyw9KC99K
   yJEJeQrZhYZ7xHcXS9LBQu5S6wYnH3Z160BFSGYMmgHSyPAkgjI+CbR9+
   lrdo80E4HLqABuJbHMYSKpC71n5HR0DqbMkfEUnrNWIetBS3+RDGtrsaB
   /xDZuThuALY2A20oy2jltrDjf5TI1LsjugN+k6h70jvG4U3Mf3/IAzPUL
   Q==;
X-CSE-ConnectionGUID: hDl/pOt7SJuT86ja6TtwUQ==
X-CSE-MsgGUID: WAjsjokhQfioKto5z17E8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5658454"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5658454"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:19:38 -0800
X-CSE-ConnectionGUID: Ue7dUJ1NTZGWyMd5EyuAWQ==
X-CSE-MsgGUID: N6Nsb79pSX+jWDoqNZ47YQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15589941"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 08 Dec 2026 22:19:36 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbB1a-000000001CR-1Ejn;
	Wed, 09 Dec 2026 06:19:34 +0000
Date: Wed, 09 Dec 2026 07:18:42 +0100
From: kernel test robot <lkp@intel.com>
To: Sven Peter <sven@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Janne Grunau <j@jannau.net>
Subject: [asahilinux:bits/270-thunderbolt 17/18]
 drivers/thunderbolt/apple.c:811:34: error: implicit declaration of function
 'typec_thunderbolt_switch_get_drvdata'; did you mean
 'typec_switch_get_drvdata'?
Message-ID: <20261209071521.Cu4zguc6-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/AsahiLinux/linux bits/270-thunderbolt
head:   ca075c627e0fa830154fa90215f561cb783a165d
commit: d02d44ad183351c9c8fea9f10e98bfa870b48787 [17/18] thunderbolt: Add Apple Silicon support
config: sparc-allyesconfig (https://download.01.org/0day-ci/archive/20261209/20261209071521.Cu4zguc6-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209071521.Cu4zguc6-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261209071521.Cu4zguc6-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/thunderbolt/apple.c:809:50: warning: 'struct typec_thunderbolt_switch_data' declared inside parameter list will not be visible outside of this definition or declaration
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c: In function 'apple_cio_tbt_switch_set':
>> drivers/thunderbolt/apple.c:811:34: error: implicit declaration of function 'typec_thunderbolt_switch_get_drvdata'; did you mean 'typec_switch_get_drvdata'? [-Wimplicit-function-declaration]
     811 |         struct apple_cio *acio = typec_thunderbolt_switch_get_drvdata(sw);
         |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                                  typec_switch_get_drvdata
>> drivers/thunderbolt/apple.c:811:34: error: initialization of 'struct apple_cio *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
   In file included from include/linux/printk.h:620,
                    from include/asm-generic/bug.h:31,
                    from arch/sparc/include/asm/bug.h:25,
                    from include/linux/bug.h:5,
                    from include/linux/thread_info.h:13,
                    from include/asm-generic/preempt.h:5,
                    from ./arch/sparc/include/generated/asm/preempt.h:1,
                    from include/linux/preempt.h:107,
                    from include/linux/spinlock.h:56,
                    from include/linux/swait.h:7,
                    from include/linux/completion.h:12,
                    from drivers/thunderbolt/apple.c:81:
>> drivers/thunderbolt/apple.c:815:57: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     815 |         dev_dbg(acio->dev, "set cable state: %d\n", data->state);
         |                                                         ^~
   include/linux/dynamic_debug.h:231:29: note: in definition of macro '__dynamic_func_call_cls'
     231 |                 func(&id, ##__VA_ARGS__);                       \
         |                             ^~~~~~~~~~~
   include/linux/dynamic_debug.h:261:9: note: in expansion of macro '_dynamic_func_call_cls'
     261 |         _dynamic_func_call_cls(_DPRINTK_CLASS_DFLT, fmt, func, ##__VA_ARGS__)
         |         ^~~~~~~~~~~~~~~~~~~~~~
   include/linux/dynamic_debug.h:284:9: note: in expansion of macro '_dynamic_func_call'
     284 |         _dynamic_func_call(fmt, __dynamic_dev_dbg,              \
         |         ^~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:165:9: note: in expansion of macro 'dynamic_dev_dbg'
     165 |         dynamic_dev_dbg(dev, dev_fmt(fmt), ##__VA_ARGS__)
         |         ^~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:815:9: note: in expansion of macro 'dev_dbg'
     815 |         dev_dbg(acio->dev, "set cable state: %d\n", data->state);
         |         ^~~~~~~
   drivers/thunderbolt/apple.c:817:21: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     817 |         switch (data->state) {
         |                     ^~
>> drivers/thunderbolt/apple.c:818:14: error: 'TYPEC_THUNDERBOLT_SWITCH_OFF' undeclared (first use in this function)
     818 |         case TYPEC_THUNDERBOLT_SWITCH_OFF:
         |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:818:14: note: each undeclared identifier is reported only once for each function it appears in
>> drivers/thunderbolt/apple.c:821:14: error: 'TYPEC_THUNDERBOLT_SWITCH_TBT' undeclared (first use in this function)
     821 |         case TYPEC_THUNDERBOLT_SWITCH_TBT:
         |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:824:25: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     824 |                 if (data->tbt.cable_mode & TBT_CABLE_ACTIVE_PASSIVE) {
         |                         ^~
   drivers/thunderbolt/apple.c:826:35: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     826 |                         if (!(data->tbt.cable_mode & TBT_CABLE_LINK_TRAINING))
         |                                   ^~
   In file included from <command-line>:
   drivers/thunderbolt/apple.c:830:37: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     830 |                 if (TBT_ADAPTER(data->tbt.device_mode))
         |                                     ^~
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
         |                                     ^~~~~~~~~~~~~~~~~~
   include/linux/bitfield.h:79:9: note: in expansion of macro 'BUILD_BUG_ON_MSG'
      79 |         BUILD_BUG_ON_MSG(__bf_cast_unsigned(mask, mask) >               \
         |         ^~~~~~~~~~~~~~~~
   include/linux/bitfield.h:63:43: note: in expansion of macro '__unsigned_scalar_typeof'
      63 | #define __bf_cast_unsigned(type, x)     ((__unsigned_scalar_typeof(type))(x))
         |                                           ^~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/bitfield.h:80:26: note: in expansion of macro '__bf_cast_unsigned'
      80 |                          __bf_cast_unsigned(reg, ~0ull),                \
         |                          ^~~~~~~~~~~~~~~~~~
   include/linux/bitfield.h:177:17: note: in expansion of macro '__BF_FIELD_CHECK_REG'
     177 |                 __BF_FIELD_CHECK_REG(_mask, _reg, "FIELD_GET: ");       \
         |                 ^~~~~~~~~~~~~~~~~~~~
   include/linux/usb/typec_tbt.h:29:41: note: in expansion of macro 'FIELD_GET'
      29 | #define TBT_ADAPTER(_vdo_)              FIELD_GET(BIT(16), _vdo_)
         |                                         ^~~~~~~~~
   drivers/thunderbolt/apple.c:830:21: note: in expansion of macro 'TBT_ADAPTER'
     830 |                 if (TBT_ADAPTER(data->tbt.device_mode))
         |                     ^~~~~~~~~~~
   In file included from drivers/thunderbolt/apple.c:80:
   drivers/thunderbolt/apple.c:830:37: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     830 |                 if (TBT_ADAPTER(data->tbt.device_mode))
         |                                     ^~
   include/linux/bitfield.h:98:34: note: in definition of macro '__FIELD_GET'
      98 |                 (typeof(mask))(((reg) & (mask)) >> __bf_shf(mask));     \
         |                                  ^~~
   include/linux/usb/typec_tbt.h:29:41: note: in expansion of macro 'FIELD_GET'
      29 | #define TBT_ADAPTER(_vdo_)              FIELD_GET(BIT(16), _vdo_)
         |                                         ^~~~~~~~~
   drivers/thunderbolt/apple.c:830:21: note: in expansion of macro 'TBT_ADAPTER'
     830 |                 if (TBT_ADAPTER(data->tbt.device_mode))
         |                     ^~~~~~~~~~~
   drivers/thunderbolt/apple.c:832:41: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     832 |                 if (TBT_CABLE_SPEED(data->tbt.cable_mode) == TBT_CABLE_10_AND_20GBPS)
         |                                         ^~
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
         |                                     ^~~~~~~~~~~~~~~~~~
   include/linux/bitfield.h:79:9: note: in expansion of macro 'BUILD_BUG_ON_MSG'
      79 |         BUILD_BUG_ON_MSG(__bf_cast_unsigned(mask, mask) >               \
         |         ^~~~~~~~~~~~~~~~
   include/linux/bitfield.h:63:43: note: in expansion of macro '__unsigned_scalar_typeof'
      63 | #define __bf_cast_unsigned(type, x)     ((__unsigned_scalar_typeof(type))(x))
         |                                           ^~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/bitfield.h:80:26: note: in expansion of macro '__bf_cast_unsigned'
      80 |                          __bf_cast_unsigned(reg, ~0ull),                \
         |                          ^~~~~~~~~~~~~~~~~~
   include/linux/bitfield.h:177:17: note: in expansion of macro '__BF_FIELD_CHECK_REG'
     177 |                 __BF_FIELD_CHECK_REG(_mask, _reg, "FIELD_GET: ");       \
         |                 ^~~~~~~~~~~~~~~~~~~~
   include/linux/usb/typec_tbt.h:39:41: note: in expansion of macro 'FIELD_GET'
      39 | #define TBT_CABLE_SPEED(_vdo_)          FIELD_GET(GENMASK(18, 16), _vdo_)
         |                                         ^~~~~~~~~
   drivers/thunderbolt/apple.c:832:21: note: in expansion of macro 'TBT_CABLE_SPEED'
     832 |                 if (TBT_CABLE_SPEED(data->tbt.cable_mode) == TBT_CABLE_10_AND_20GBPS)
         |                     ^~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:832:41: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     832 |                 if (TBT_CABLE_SPEED(data->tbt.cable_mode) == TBT_CABLE_10_AND_20GBPS)
         |                                         ^~
   include/linux/bitfield.h:98:34: note: in definition of macro '__FIELD_GET'
      98 |                 (typeof(mask))(((reg) & (mask)) >> __bf_shf(mask));     \
         |                                  ^~~
   include/linux/usb/typec_tbt.h:39:41: note: in expansion of macro 'FIELD_GET'
      39 | #define TBT_CABLE_SPEED(_vdo_)          FIELD_GET(GENMASK(18, 16), _vdo_)
         |                                         ^~~~~~~~~
   drivers/thunderbolt/apple.c:832:21: note: in expansion of macro 'TBT_CABLE_SPEED'
     832 |                 if (TBT_CABLE_SPEED(data->tbt.cable_mode) == TBT_CABLE_10_AND_20GBPS)
         |                     ^~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:834:25: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     834 |                 if (data->orientation == TYPEC_ORIENTATION_REVERSE)
         |                         ^~
   drivers/thunderbolt/apple.c:838:29: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     838 |                         data->tbt.cable_mode, data->tbt.device_mode,
         |                             ^~
   include/linux/dynamic_debug.h:231:29: note: in definition of macro '__dynamic_func_call_cls'
     231 |                 func(&id, ##__VA_ARGS__);                       \
         |                             ^~~~~~~~~~~
   include/linux/dynamic_debug.h:261:9: note: in expansion of macro '_dynamic_func_call_cls'
     261 |         _dynamic_func_call_cls(_DPRINTK_CLASS_DFLT, fmt, func, ##__VA_ARGS__)
         |         ^~~~~~~~~~~~~~~~~~~~~~
   include/linux/dynamic_debug.h:284:9: note: in expansion of macro '_dynamic_func_call'
     284 |         _dynamic_func_call(fmt, __dynamic_dev_dbg,              \
         |         ^~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:165:9: note: in expansion of macro 'dynamic_dev_dbg'
     165 |         dynamic_dev_dbg(dev, dev_fmt(fmt), ##__VA_ARGS__)
         |         ^~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:836:17: note: in expansion of macro 'dev_dbg'
     836 |                 dev_dbg(acio->dev,
         |                 ^~~~~~~
   drivers/thunderbolt/apple.c:838:51: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     838 |                         data->tbt.cable_mode, data->tbt.device_mode,
         |                                                   ^~
   include/linux/dynamic_debug.h:231:29: note: in definition of macro '__dynamic_func_call_cls'
     231 |                 func(&id, ##__VA_ARGS__);                       \
         |                             ^~~~~~~~~~~
   include/linux/dynamic_debug.h:261:9: note: in expansion of macro '_dynamic_func_call_cls'
     261 |         _dynamic_func_call_cls(_DPRINTK_CLASS_DFLT, fmt, func, ##__VA_ARGS__)
         |         ^~~~~~~~~~~~~~~~~~~~~~
   include/linux/dynamic_debug.h:284:9: note: in expansion of macro '_dynamic_func_call'
     284 |         _dynamic_func_call(fmt, __dynamic_dev_dbg,              \
         |         ^~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:165:9: note: in expansion of macro 'dynamic_dev_dbg'
     165 |         dynamic_dev_dbg(dev, dev_fmt(fmt), ##__VA_ARGS__)
         |         ^~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:836:17: note: in expansion of macro 'dev_dbg'
     836 |                 dev_dbg(acio->dev,
         |                 ^~~~~~~
   drivers/thunderbolt/apple.c:839:29: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     839 |                         data->tbt.enter_vdo, data->orientation,
         |                             ^~
   include/linux/dynamic_debug.h:231:29: note: in definition of macro '__dynamic_func_call_cls'
     231 |                 func(&id, ##__VA_ARGS__);                       \
         |                             ^~~~~~~~~~~
   include/linux/dynamic_debug.h:261:9: note: in expansion of macro '_dynamic_func_call_cls'
     261 |         _dynamic_func_call_cls(_DPRINTK_CLASS_DFLT, fmt, func, ##__VA_ARGS__)
         |         ^~~~~~~~~~~~~~~~~~~~~~
   include/linux/dynamic_debug.h:284:9: note: in expansion of macro '_dynamic_func_call'
     284 |         _dynamic_func_call(fmt, __dynamic_dev_dbg,              \
         |         ^~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:165:9: note: in expansion of macro 'dynamic_dev_dbg'
     165 |         dynamic_dev_dbg(dev, dev_fmt(fmt), ##__VA_ARGS__)
         |         ^~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:836:17: note: in expansion of macro 'dev_dbg'
     836 |                 dev_dbg(acio->dev,
         |                 ^~~~~~~
   drivers/thunderbolt/apple.c:839:50: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     839 |                         data->tbt.enter_vdo, data->orientation,
         |                                                  ^~
   include/linux/dynamic_debug.h:231:29: note: in definition of macro '__dynamic_func_call_cls'
     231 |                 func(&id, ##__VA_ARGS__);                       \
         |                             ^~~~~~~~~~~
   include/linux/dynamic_debug.h:261:9: note: in expansion of macro '_dynamic_func_call_cls'
     261 |         _dynamic_func_call_cls(_DPRINTK_CLASS_DFLT, fmt, func, ##__VA_ARGS__)
         |         ^~~~~~~~~~~~~~~~~~~~~~
   include/linux/dynamic_debug.h:284:9: note: in expansion of macro '_dynamic_func_call'
     284 |         _dynamic_func_call(fmt, __dynamic_dev_dbg,              \
         |         ^~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:165:9: note: in expansion of macro 'dynamic_dev_dbg'
     165 |         dynamic_dev_dbg(dev, dev_fmt(fmt), ##__VA_ARGS__)
         |         ^~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:836:17: note: in expansion of macro 'dev_dbg'
     836 |                 dev_dbg(acio->dev,
         |                 ^~~~~~~
>> drivers/thunderbolt/apple.c:842:14: error: 'TYPEC_THUNDERBOLT_SWITCH_USB4' undeclared (first use in this function)
     842 |         case TYPEC_THUNDERBOLT_SWITCH_USB4:
         |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:844:57: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     844 |                 if (FIELD_GET(EUDO_CABLE_TYPE_MASK, data->usb4.eudo) != EUDO_CABLE_TYPE_PASSIVE)
         |                                                         ^~
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
         |                                     ^~~~~~~~~~~~~~~~~~
   include/linux/bitfield.h:79:9: note: in expansion of macro 'BUILD_BUG_ON_MSG'
      79 |         BUILD_BUG_ON_MSG(__bf_cast_unsigned(mask, mask) >               \
         |         ^~~~~~~~~~~~~~~~
   include/linux/bitfield.h:63:43: note: in expansion of macro '__unsigned_scalar_typeof'
      63 | #define __bf_cast_unsigned(type, x)     ((__unsigned_scalar_typeof(type))(x))
         |                                           ^~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/bitfield.h:80:26: note: in expansion of macro '__bf_cast_unsigned'
      80 |                          __bf_cast_unsigned(reg, ~0ull),                \
         |                          ^~~~~~~~~~~~~~~~~~
   include/linux/bitfield.h:177:17: note: in expansion of macro '__BF_FIELD_CHECK_REG'
     177 |                 __BF_FIELD_CHECK_REG(_mask, _reg, "FIELD_GET: ");       \
         |                 ^~~~~~~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:844:21: note: in expansion of macro 'FIELD_GET'
     844 |                 if (FIELD_GET(EUDO_CABLE_TYPE_MASK, data->usb4.eudo) != EUDO_CABLE_TYPE_PASSIVE)
         |                     ^~~~~~~~~
   drivers/thunderbolt/apple.c:844:57: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     844 |                 if (FIELD_GET(EUDO_CABLE_TYPE_MASK, data->usb4.eudo) != EUDO_CABLE_TYPE_PASSIVE)
         |                                                         ^~
   include/linux/bitfield.h:98:34: note: in definition of macro '__FIELD_GET'
      98 |                 (typeof(mask))(((reg) & (mask)) >> __bf_shf(mask));     \
         |                                  ^~~
   drivers/thunderbolt/apple.c:844:21: note: in expansion of macro 'FIELD_GET'
     844 |                 if (FIELD_GET(EUDO_CABLE_TYPE_MASK, data->usb4.eudo) != EUDO_CABLE_TYPE_PASSIVE)
         |                     ^~~~~~~~~
   drivers/thunderbolt/apple.c:846:58: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     846 |                 if (FIELD_GET(EUDO_CABLE_SPEED_MASK, data->usb4.eudo) == EUDO_CABLE_SPEED_USB4_GEN3)
         |                                                          ^~
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
         |                                     ^~~~~~~~~~~~~~~~~~
   include/linux/bitfield.h:79:9: note: in expansion of macro 'BUILD_BUG_ON_MSG'
      79 |         BUILD_BUG_ON_MSG(__bf_cast_unsigned(mask, mask) >               \
         |         ^~~~~~~~~~~~~~~~
   include/linux/bitfield.h:63:43: note: in expansion of macro '__unsigned_scalar_typeof'
      63 | #define __bf_cast_unsigned(type, x)     ((__unsigned_scalar_typeof(type))(x))
         |                                           ^~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/bitfield.h:80:26: note: in expansion of macro '__bf_cast_unsigned'
      80 |                          __bf_cast_unsigned(reg, ~0ull),                \
         |                          ^~~~~~~~~~~~~~~~~~
   include/linux/bitfield.h:177:17: note: in expansion of macro '__BF_FIELD_CHECK_REG'
     177 |                 __BF_FIELD_CHECK_REG(_mask, _reg, "FIELD_GET: ");       \
         |                 ^~~~~~~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:846:21: note: in expansion of macro 'FIELD_GET'
     846 |                 if (FIELD_GET(EUDO_CABLE_SPEED_MASK, data->usb4.eudo) == EUDO_CABLE_SPEED_USB4_GEN3)
         |                     ^~~~~~~~~
   drivers/thunderbolt/apple.c:846:58: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     846 |                 if (FIELD_GET(EUDO_CABLE_SPEED_MASK, data->usb4.eudo) == EUDO_CABLE_SPEED_USB4_GEN3)
         |                                                          ^~
   include/linux/bitfield.h:98:34: note: in definition of macro '__FIELD_GET'
      98 |                 (typeof(mask))(((reg) & (mask)) >> __bf_shf(mask));     \
         |                                  ^~~
   drivers/thunderbolt/apple.c:846:21: note: in expansion of macro 'FIELD_GET'
     846 |                 if (FIELD_GET(EUDO_CABLE_SPEED_MASK, data->usb4.eudo) == EUDO_CABLE_SPEED_USB4_GEN3)
         |                     ^~~~~~~~~
   drivers/thunderbolt/apple.c:848:25: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     848 |                 if (data->orientation == TYPEC_ORIENTATION_REVERSE)
         |                         ^~
   drivers/thunderbolt/apple.c:851:29: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     851 |                         data->usb4.eudo, data->orientation, acio->target_cable_info);
         |                             ^~
   include/linux/dynamic_debug.h:231:29: note: in definition of macro '__dynamic_func_call_cls'
     231 |                 func(&id, ##__VA_ARGS__);                       \
         |                             ^~~~~~~~~~~
   include/linux/dynamic_debug.h:261:9: note: in expansion of macro '_dynamic_func_call_cls'
     261 |         _dynamic_func_call_cls(_DPRINTK_CLASS_DFLT, fmt, func, ##__VA_ARGS__)
         |         ^~~~~~~~~~~~~~~~~~~~~~
   include/linux/dynamic_debug.h:284:9: note: in expansion of macro '_dynamic_func_call'
     284 |         _dynamic_func_call(fmt, __dynamic_dev_dbg,              \
         |         ^~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:165:9: note: in expansion of macro 'dynamic_dev_dbg'
     165 |         dynamic_dev_dbg(dev, dev_fmt(fmt), ##__VA_ARGS__)
         |         ^~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:850:17: note: in expansion of macro 'dev_dbg'
     850 |                 dev_dbg(acio->dev, "USB4 cable: eudo 0x%x, orientation %d -> cable info 0x%x\n",
         |                 ^~~~~~~
   drivers/thunderbolt/apple.c:851:46: error: invalid use of undefined type 'const struct typec_thunderbolt_switch_data'
     851 |                         data->usb4.eudo, data->orientation, acio->target_cable_info);
         |                                              ^~
   include/linux/dynamic_debug.h:231:29: note: in definition of macro '__dynamic_func_call_cls'
     231 |                 func(&id, ##__VA_ARGS__);                       \
         |                             ^~~~~~~~~~~
   include/linux/dynamic_debug.h:261:9: note: in expansion of macro '_dynamic_func_call_cls'
     261 |         _dynamic_func_call_cls(_DPRINTK_CLASS_DFLT, fmt, func, ##__VA_ARGS__)
         |         ^~~~~~~~~~~~~~~~~~~~~~
   include/linux/dynamic_debug.h:284:9: note: in expansion of macro '_dynamic_func_call'
     284 |         _dynamic_func_call(fmt, __dynamic_dev_dbg,              \
         |         ^~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:165:9: note: in expansion of macro 'dynamic_dev_dbg'
     165 |         dynamic_dev_dbg(dev, dev_fmt(fmt), ##__VA_ARGS__)
         |         ^~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:850:17: note: in expansion of macro 'dev_dbg'
     850 |                 dev_dbg(acio->dev, "USB4 cable: eudo 0x%x, orientation %d -> cable info 0x%x\n",
         |                 ^~~~~~~
   drivers/thunderbolt/apple.c: In function 'apple_cio_probe':
>> drivers/thunderbolt/apple.c:946:16: error: variable 'desc' has initializer but incomplete type
     946 |         struct typec_thunderbolt_switch_desc desc = {
         |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/thunderbolt/apple.c:947:18: error: 'struct typec_thunderbolt_switch_desc' has no member named 'fwnode'
     947 |                 .fwnode = pdev->dev.fwnode,
         |                  ^~~~~~
   drivers/thunderbolt/apple.c:947:27: warning: excess elements in struct initializer
     947 |                 .fwnode = pdev->dev.fwnode,
         |                           ^~~~
   drivers/thunderbolt/apple.c:947:27: note: (near initialization for 'desc')
>> drivers/thunderbolt/apple.c:948:18: error: 'struct typec_thunderbolt_switch_desc' has no member named 'set'
     948 |                 .set = apple_cio_tbt_switch_set,
         |                  ^~~
   drivers/thunderbolt/apple.c:948:24: warning: excess elements in struct initializer
     948 |                 .set = apple_cio_tbt_switch_set,
         |                        ^~~~~~~~~~~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:948:24: note: (near initialization for 'desc')
>> drivers/thunderbolt/apple.c:949:18: error: 'struct typec_thunderbolt_switch_desc' has no member named 'drvdata'
     949 |                 .drvdata = acio,
         |                  ^~~~~~~
   drivers/thunderbolt/apple.c:949:28: warning: excess elements in struct initializer
     949 |                 .drvdata = acio,
         |                            ^~~~
   drivers/thunderbolt/apple.c:949:28: note: (near initialization for 'desc')
>> drivers/thunderbolt/apple.c:946:46: error: storage size of 'desc' isn't known
     946 |         struct typec_thunderbolt_switch_desc desc = {
         |                                              ^~~~
>> drivers/thunderbolt/apple.c:951:28: error: implicit declaration of function 'typec_thunderbolt_switch_register' [-Wimplicit-function-declaration]
     951 |         acio->tbt_switch = typec_thunderbolt_switch_register(dev, &desc);
         |                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:946:46: warning: unused variable 'desc' [-Wunused-variable]
     946 |         struct typec_thunderbolt_switch_desc desc = {
         |                                              ^~~~
   drivers/thunderbolt/apple.c: In function 'apple_cio_remove':
>> drivers/thunderbolt/apple.c:963:9: error: implicit declaration of function 'typec_thunderbolt_switch_unregister'; did you mean 'typec_switch_unregister'? [-Wimplicit-function-declaration]
     963 |         typec_thunderbolt_switch_unregister(acio->tbt_switch);
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |         typec_switch_unregister


vim +811 drivers/thunderbolt/apple.c

   795	
   796	/**
   797	 * apple_cio_tbt_switch_set - Handle a USB4/Thunderbolt cable transition
   798	 * @sw: USB4/Thunderbolt switch
   799	 * @data: New cable state and negotiated cable details
   800	 *
   801	 * Translate the cable details into the Apple host-router representation and
   802	 * synchronously power ACIO up or down. The Type-C PD driver must configure
   803	 * the PHY before an active transition and must request the inactive state
   804	 * before shutting the PHY down.
   805	 *
   806	 * Return: 0 on success or a negative error code on failure.
   807	 */
   808	static int apple_cio_tbt_switch_set(struct typec_thunderbolt_switch_dev *sw,
   809					    const struct typec_thunderbolt_switch_data *data)
   810	{
 > 811		struct apple_cio *acio = typec_thunderbolt_switch_get_drvdata(sw);
   812	
   813		guard(mutex)(&acio->lock);
   814	
 > 815		dev_dbg(acio->dev, "set cable state: %d\n", data->state);
   816	
   817		switch (data->state) {
 > 818		case TYPEC_THUNDERBOLT_SWITCH_OFF:
   819			acio->target_cable_info = 0;
   820			break;
 > 821		case TYPEC_THUNDERBOLT_SWITCH_TBT:
   822			acio->target_cable_info = TB_VSE_CAP_APPLE_CABLE_INFO_PRESENT;
   823			acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_TBT2_3;
   824			if (data->tbt.cable_mode & TBT_CABLE_ACTIVE_PASSIVE) {
   825				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_ACTIVE_CABLE;
   826				if (!(data->tbt.cable_mode & TBT_CABLE_LINK_TRAINING))
   827					acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_BIDIR_LSRX;
   828			}
   829			/* bit 16 of the Device Discover Mode VDO is 1 for a legacy TBT2 adapter */
   830			if (TBT_ADAPTER(data->tbt.device_mode))
   831				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_LEGACY_ADAPTER;
   832			if (TBT_CABLE_SPEED(data->tbt.cable_mode) == TBT_CABLE_10_AND_20GBPS)
   833				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_20_GBPS;
   834			if (data->orientation == TYPEC_ORIENTATION_REVERSE)
   835				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_ORIENTATION_REVERSE;
   836			dev_dbg(acio->dev,
   837				"TBT cable: cable_mode 0x%x, device_mode 0x%x, enter_vdo 0x%x, orientation %d -> cable info 0x%x\n",
   838				data->tbt.cable_mode, data->tbt.device_mode,
   839				data->tbt.enter_vdo, data->orientation,
   840				acio->target_cable_info);
   841			break;
 > 842		case TYPEC_THUNDERBOLT_SWITCH_USB4:
   843			acio->target_cable_info = TB_VSE_CAP_APPLE_CABLE_INFO_PRESENT;
   844			if (FIELD_GET(EUDO_CABLE_TYPE_MASK, data->usb4.eudo) != EUDO_CABLE_TYPE_PASSIVE)
   845				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_ACTIVE_CABLE;
   846			if (FIELD_GET(EUDO_CABLE_SPEED_MASK, data->usb4.eudo) == EUDO_CABLE_SPEED_USB4_GEN3)
   847				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_20_GBPS;
   848			if (data->orientation == TYPEC_ORIENTATION_REVERSE)
   849				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_ORIENTATION_REVERSE;
   850			dev_dbg(acio->dev, "USB4 cable: eudo 0x%x, orientation %d -> cable info 0x%x\n",
   851				data->usb4.eudo, data->orientation, acio->target_cable_info);
   852			break;
   853		}
   854	
   855		if (acio->target_cable_info == acio->current_cable_info)
   856			return 0;
   857	
   858		/*
   859		 * Transitions between different cables without a shutdown inbetween are invalid and can
   860		 * only happen when there's a bug inside the Type-C PD driver. If we tried such a
   861		 * transition, ACIO would crash and then trigger some watchdog that would reset the entire
   862		 * SoC a few seconds later. Shutting down instead only makes the connected device not work
   863		 * but we should be able to recover once the next cable is plugged in.
   864		 */
   865		if (acio->current_cable_info && acio->target_cable_info) {
   866			dev_err(acio->dev,
   867				"Invalid cable transition from 0x%x to 0x%x, shutting down instead\n",
   868				acio->current_cable_info, acio->target_cable_info);
   869			acio->target_cable_info = 0;
   870		}
   871	
   872		/*
   873		 * Bring up or power down the ACIO complex
   874		 * current_cable_info will be updated in the start/stop functions
   875		 */
   876		if (acio->target_cable_info)
   877			return apple_cio_start(acio);
   878	
   879		apple_cio_stop(acio);
   880		return 0;
   881	}
   882	
   883	static int apple_cio_probe(struct platform_device *pdev)
   884	{
   885		struct device *dev = &pdev->dev;
   886		struct apple_cio *acio;
   887		int ret;
   888	
   889		acio = devm_kzalloc(dev, sizeof(*acio), GFP_KERNEL);
   890		if (!acio)
   891			return -ENOMEM;
   892		platform_set_drvdata(pdev, acio);
   893	
   894		ret = devm_mutex_init(dev, &acio->lock);
   895		if (ret)
   896			return ret;
   897		init_completion(&acio->nhi_boot_completion);
   898		acio->dev = &pdev->dev;
   899		acio->np = dev->of_node;
   900	
   901		acio->sram_res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "sram");
   902		if (!acio->sram_res)
   903			return dev_err_probe(dev, -EIO, "Failed to get SRAM resource\n");
   904		acio->sram_base = devm_ioremap_resource(dev, acio->sram_res);
   905		if (IS_ERR(acio->sram_base))
   906			return dev_err_probe(dev, PTR_ERR(acio->sram_base), "Failed to map SRAM\n");
   907	
   908		acio->rc_res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "rc");
   909		acio->rc_base = devm_ioremap_resource(&pdev->dev, acio->rc_res);
   910		if (IS_ERR(acio->rc_base))
   911			return dev_err_probe(dev, PTR_ERR(acio->rc_base), "Unable to map rc regs\n");
   912		acio->rc_tunable =
   913			devm_apple_tunable_parse(dev, acio->np, "apple,tunable-rc", acio->rc_res);
   914		if (IS_ERR(acio->rc_tunable))
   915			return dev_err_probe(dev, PTR_ERR(acio->rc_tunable), "Unable to load rc tunable\n");
   916	
   917		acio->reset = devm_reset_control_get_exclusive(dev, NULL);
   918		if (IS_ERR(acio->reset))
   919			return dev_err_probe(dev, PTR_ERR(acio->reset), "Unable to get CIO reset\n");
   920	
   921		/*
   922		 * If there is only a single domain listed in the device tree the platform driver
   923		 * framework will already attach it. Thus, if we find an already attached domain
   924		 * here something's wrong in the device tree because we expect at least three separate
   925		 * domains that we have to control manually.
   926		 */
   927		if (dev->pm_domain) {
   928			dev_err(dev, "PM domain already attached, check if the DT lists three domains\n");
   929			return -EINVAL;
   930		}
   931	
   932		/*
   933		 * Find and attach the PM domains but don't power them on yet since we must only
   934		 * do that after the PHY has already been configured into USB4/Thunderbolt mode.
   935		 */
   936		struct dev_pm_domain_attach_data pd_data = {
   937			.pd_flags = PD_FLAG_NO_DEV_LINK,
   938		};
   939		ret = devm_pm_domain_attach_list(dev, &pd_data, &acio->pd_list);
   940		if (ret < 0)
   941			return dev_err_probe(dev, ret, "Unable to attach PM domains\n");
   942		else if (ret < 3)
   943			return dev_err_probe(dev, -EINVAL, "Not enough PM domains\n");
   944	
   945		/* And finally register the OOB notification for Thunderbolt/USB4 cables */
 > 946		struct typec_thunderbolt_switch_desc desc = {
 > 947			.fwnode = pdev->dev.fwnode,
 > 948			.set = apple_cio_tbt_switch_set,
 > 949			.drvdata = acio,
   950		};
 > 951		acio->tbt_switch = typec_thunderbolt_switch_register(dev, &desc);
   952		if (IS_ERR(acio->tbt_switch))
   953			return dev_err_probe(dev, PTR_ERR(acio->tbt_switch),
   954					     "Unable to register thunderbolt switch\n");
   955	
   956		return 0;
   957	}
   958	
   959	static void apple_cio_remove(struct platform_device *pdev)
   960	{
   961		struct apple_cio *acio = platform_get_drvdata(pdev);
   962	
 > 963		typec_thunderbolt_switch_unregister(acio->tbt_switch);
   964	
   965		guard(mutex)(&acio->lock);
   966		if (acio->current_cable_info)
   967			apple_cio_stop(acio);
   968	}
   969	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
