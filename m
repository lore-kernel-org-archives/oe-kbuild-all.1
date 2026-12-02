Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238027;
	b=b6SJcdH8dQj9lX+hHCd2cvR8oE1/4nNs9IHpXxW4QJ8IaCcYXkdWE/YBV8SOfx8S7rMx
	 X8xDd4++cHHk9I4YZUgTKmsnZ8ap8tGw9ipHPVdDJ67+15iHPu14nLLYvATHmKvMftO/j
	 d6e1E9X3LLiDgAzOIaMwGXZWFRAFaUR0FbfqAUXbk4Zm4/JafzqA6vx5CeU7gQDJKsFWL
	 f5a6lY8T9TO89RU1CviPrxuEhDLRoysQUHNcsxnukdHq/pQjrSyVXDw1Dd0cbPzbXuPex
	 vVsGwEM6YdOScitFEopsamlXVz2nDI3k81DJ+L/3Q+A6i4mXcU+fnGirRhtBM72Gq0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238027;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=RptrGFZ7zn4vZAdIWllbSo55KmdqKuf7ccBZAfHPYJk=;
	b=5jP+rDpXuvBEuz3+llOySTMBrP07vDWLgKhkyYJi7iGNiEKzWcJu7tglEwZHi+W/3AFp
	 ht2KnedoAsuHLl5iMbRoMngT+CvXEJl5+OSlY6mEn1vx3P6sA9Ogw2QveCOeIMk6OGv9B
	 3bJL6VwA3Cytf4N0gDFJ6/+fkQoOuIPfP+EZHBwxtnK0mXED2uwIWLZD4cAM+hAoQ/Bo0
	 lCfnqRy0rqxPBm1JBsLE0GjivuU0KG/63AxEsvY10N/joRQFrghSy0FUdGcA6JGIsHwYB
	 P4FDnJE2rHM+bTc/c7LmHOgJs7msZxnxm4t5sGXg6Y5J6uCbIf23v485FKnUz++JnQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y2GGyc39;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1BCE606A685
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 19:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1BCE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y2GGyc39
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796238021; x=1827774021;
  h=date:from:to:cc:subject:message-id;
  bh=RptrGFZ7zn4vZAdIWllbSo55KmdqKuf7ccBZAfHPYJk=;
  b=Y2GGyc39oDSzdvJDnb4Tb0gJWQw+nNtMD0f0wdBCg3mXLmaa12yj4jqN
   f2xYoWEL1Yr1xepIEK1EoPWXadI2g0EXN4CkTYCh6gBLzEkhw0BI+au2x
   vVoSnn7LshcDT+zU6NnAsprcf8P8leWlfg7RUitHGhr0ysIUtKsswS12V
   R8QCpCtD3YcZnPtJ6P30nqZN4sV/EycMp29HTNXsyx3j4ayHR4yNyXkhG
   /i5oy7veWAysZ+r4hRc3Wx1zl7tM2aBduRYEXs8grGpg7tqhPbWmlxyDF
   XuojT5dspqOhijjLZ8dUkdMgUYsBWmhAxmhDiZErm9aJX1cDS/L4SBwZQ
   Q==;
X-CSE-ConnectionGUID: f0xAQTvzTGi97NvPsumJkg==
X-CSE-MsgGUID: bmGRsdEJRUu/ySpBkHIDVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5058961"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5058961"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 10:41:23 -0800
X-CSE-ConnectionGUID: AqEBzCHDRp6vhUkKV0csGA==
X-CSE-MsgGUID: +Hda0qIJQImcnqDZTKFpGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13798199"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 02 Dec 2026 10:41:21 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYpGY-0000000038V-3n0A;
	Wed, 02 Dec 2026 18:41:18 +0000
Date: Wed, 02 Dec 2026 19:40:59 +0100
From: kernel test robot <lkp@intel.com>
To: Dragos Tatulea <dtatulea@nvidia.com>
Cc: oe-kbuild-all@lists.linux.dev, Doug Ledford <dledford@redhat.com>,
 Jason Gunthorpe <jgg+lists@ziepe.ca>, linux-rdma@vger.kernel.org,
 Leon Romanovsky <leon@kernel.org>, Tariq Toukan <tariqt@nvidia.com>,
 Yishai Hadas <yishaih@nvidia.com>
Subject: [rdma:wip/leon-for-next 115/135]
 drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:2: error: no member
 named 'order_write_after_write_umr' in 'mlx5_ifc_cmd_hca_cap_bits'
Message-ID: <20261202193036.kFGCXSSL-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git wip/leon-for-next
head:   dbdfbc3279f441150311e80fe5fd1ddf175c4835
commit: ff25d5711f4d3bc1cb7af7b19c5ca2d224f8c2f8 [115/135] net/mlx5: Add capability filtering in adversarial mode
config: i386-randconfig-2200-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202193036.kFGCXSSL-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202193036.kFGCXSSL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202193036.kFGCXSSL-lkp@intel.com/

Note: the rdma/wip/leon-for-next HEAD dbdfbc3279f441150311e80fe5fd1ddf175c4835 builds fine.
      It only hurts bisectability.

All errors (new ones prefixed by >>):

>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:2: error: no member named 'order_write_after_write_umr' in 'mlx5_ifc_cmd_hca_cap_bits'
      78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
         |         ^                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:26: note: expanded from macro 'MLX5_HCA_CAP_ALLOW'
      10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
         |                                 ^                  ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:62:62: note: expanded from macro 'MLX5_GET'
      62 | #define MLX5_GET(typ, p, fld) ((be32_to_cpu(*((__be32 *)(p) +\
         |                                                              ^
      63 | __mlx5_dw_off(typ, fld))) >> __mlx5_dw_bit_off(typ, fld)) & \
         |                    ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:19:34: note: expanded from macro '\
   __mlx5_dw_off'
      19 | #define __mlx5_dw_off(typ, fld) (__mlx5_bit_off(typ, fld) / 32)
         |                                  ^                   ~~~
   note: (skipping 2 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
   include/uapi/linux/byteorder/little_endian.h:41:59: note: expanded from macro '__be32_to_cpu'
      41 | #define __be32_to_cpu(x) __swab32((__force __u32)(__be32)(x))
         |                                                           ^
   include/uapi/linux/swab.h:115:54: note: expanded from macro '__swab32'
     115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
         |                                                      ^
   include/linux/mlx5/mlx5_ifc_macros.h:41:11: note: expanded from macro 'MLX5_SET'
      41 |         u32 _v = v; \
         |                  ^
>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:34: error: no member named 'order_write_after_write_umr' in 'struct mlx5_ifc_cmd_hca_cap_bits'
      78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:45: note: expanded from macro 'MLX5_HCA_CAP_ALLOW'
      10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~
   include/linux/mlx5/mlx5_ifc_macros.h:63:53: note: expanded from macro 'MLX5_GET'
      63 | __mlx5_dw_off(typ, fld))) >> __mlx5_dw_bit_off(typ, fld)) & \
         |                                                     ^
   include/linux/mlx5/mlx5_ifc_macros.h:22:62: note: expanded from macro '__mlx5_dw_bit_off'
      22 | #define __mlx5_dw_bit_off(typ, fld) (32 - __mlx5_bit_sz(typ, fld) - (__mlx5_bit_off(typ, fld) & 0x1f))
         |                                                              ^
   include/linux/mlx5/mlx5_ifc_macros.h:16:59: note: expanded from macro '__mlx5_bit_sz'
      16 | #define __mlx5_bit_sz(typ, fld) sizeof(__mlx5_nullp(typ)->fld)
         |                                                           ^
   include/linux/mlx5/mlx5_ifc_macros.h:41:11: note: expanded from macro 'MLX5_SET'
      41 |         u32 _v = v; \
         |                  ^
>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:2: error: no member named 'order_write_after_write_umr' in 'mlx5_ifc_cmd_hca_cap_bits'
      78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
         |         ^                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:26: note: expanded from macro 'MLX5_HCA_CAP_ALLOW'
      10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
         |                                 ^                  ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:63:30: note: expanded from macro 'MLX5_GET'
      63 | __mlx5_dw_off(typ, fld))) >> __mlx5_dw_bit_off(typ, fld)) & \
         |                              ^                      ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:22:70: note: expanded from macro '__mlx5_dw_bit_off'
      22 | #define __mlx5_dw_bit_off(typ, fld) (32 - __mlx5_bit_sz(typ, fld) - (__mlx5_bit_off(typ, fld) & 0x1f))
         |                                                                      ^                   ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:17:35: note: expanded from macro '__mlx5_bit_off'
      17 | #define __mlx5_bit_off(typ, fld) (offsetof(struct mlx5_ifc_##typ##_bits, fld))
         |                                   ^                                      ~~~
   include/linux/stddef.h:16:32: note: expanded from macro 'offsetof'
      16 | #define offsetof(TYPE, MEMBER)  __builtin_offsetof(TYPE, MEMBER)
         |                                 ^                        ~~~~~~
   include/linux/mlx5/mlx5_ifc_macros.h:41:11: note: expanded from macro 'MLX5_SET'
      41 |         u32 _v = v; \
         |                  ^
>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:34: error: no member named 'order_write_after_write_umr' in 'struct mlx5_ifc_cmd_hca_cap_bits'
      78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:45: note: expanded from macro 'MLX5_HCA_CAP_ALLOW'
      10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~
   include/linux/mlx5/mlx5_ifc_macros.h:64:18: note: expanded from macro 'MLX5_GET'
      64 | __mlx5_mask(typ, fld))
         |                  ^
   include/linux/mlx5/mlx5_ifc_macros.h:23:66: note: expanded from macro '\
   __mlx5_mask'
      23 | #define __mlx5_mask(typ, fld) ((u32)((1ull << __mlx5_bit_sz(typ, fld)) - 1))
         |                                                                  ^
   include/linux/mlx5/mlx5_ifc_macros.h:16:59: note: expanded from macro '__mlx5_bit_sz'
      16 | #define __mlx5_bit_sz(typ, fld) sizeof(__mlx5_nullp(typ)->fld)
         |                                                           ^
   include/linux/mlx5/mlx5_ifc_macros.h:41:11: note: expanded from macro 'MLX5_SET'
      41 |         u32 _v = v; \
         |                  ^
>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:2: error: no member named 'order_write_after_write_umr' in 'mlx5_ifc_cmd_hca_cap_bits'
      78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
         |         ^                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:2: note: expanded from macro 'MLX5_HCA_CAP_ALLOW'
      10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
         |         ^                  ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:43:20: note: expanded from macro 'MLX5_SET'
      43 |         *((__be32 *)(p) + __mlx5_dw_off(typ, fld)) = \
         |                           ^                  ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:19:34: note: expanded from macro '__mlx5_dw_off'
      19 | #define __mlx5_dw_off(typ, fld) (__mlx5_bit_off(typ, fld) / 32)
         |                                  ^                   ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:17:35: note: expanded from macro '__mlx5_bit_off'
      17 | #define __mlx5_bit_off(typ, fld) (offsetof(struct mlx5_ifc_##typ##_bits, fld))
         |                                   ^                                      ~~~
   include/linux/stddef.h:16:32: note: expanded from macro 'offsetof'
      16 | #define offsetof(TYPE, MEMBER)  __builtin_offsetof(TYPE, MEMBER)
         |                                 ^                        ~~~~~~
>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:2: error: no member named 'order_write_after_write_umr' in 'mlx5_ifc_cmd_hca_cap_bits'
      78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
         |         ^                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:2: note: expanded from macro 'MLX5_HCA_CAP_ALLOW'
      10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
         |         ^                  ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:44:45: note: expanded from macro 'MLX5_SET'
      44 |         cpu_to_be32((be32_to_cpu(*((__be32 *)(p) + __mlx5_dw_off(typ, fld))) & \
         |                                                    ^                  ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:19:34: note: expanded from macro '__mlx5_dw_off'
      19 | #define __mlx5_dw_off(typ, fld) (__mlx5_bit_off(typ, fld) / 32)
         |                                  ^                   ~~~
   note: (skipping 3 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
   include/uapi/linux/swab.h:115:54: note: expanded from macro '__swab32'
     115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
         |                                                      ^
   include/uapi/linux/byteorder/little_endian.h:40:53: note: expanded from macro '__cpu_to_be32'
      40 | #define __cpu_to_be32(x) ((__force __be32)__swab32((x)))
         |                                                     ^
   include/uapi/linux/swab.h:115:54: note: expanded from macro '__swab32'
     115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
         |                                                      ^
>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:34: error: no member named 'order_write_after_write_umr' in 'struct mlx5_ifc_cmd_hca_cap_bits'
      78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:21: note: expanded from macro 'MLX5_HCA_CAP_ALLOW'
      10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
         |         ~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/mlx5/mlx5_ifc_macros.h:45:30: note: expanded from macro 'MLX5_SET'
      44 |         cpu_to_be32((be32_to_cpu(*((__be32 *)(p) + __mlx5_dw_off(typ, fld))) & \
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      45 |                      (~__mlx5_dw_mask(typ, fld))) | (((_v) & __mlx5_mask(typ, fld)) \
         |                      ~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      46 |                      << __mlx5_dw_bit_off(typ, fld))); \
         |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/mlx5/mlx5_ifc_macros.h:24:52: note: expanded from macro '__mlx5_dw_mask'
      24 | #define __mlx5_dw_mask(typ, fld) (__mlx5_mask(typ, fld) << __mlx5_dw_bit_off(typ, fld))
         |                                                    ^
   note: (skipping 1 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
   include/linux/mlx5/mlx5_ifc_macros.h:16:59: note: expanded from macro '__mlx5_bit_sz'
      16 | #define __mlx5_bit_sz(typ, fld) sizeof(__mlx5_nullp(typ)->fld)
         |                                                           ^
   include/uapi/linux/byteorder/little_endian.h:40:53: note: expanded from macro '__cpu_to_be32'
      40 | #define __cpu_to_be32(x) ((__force __be32)__swab32((x)))
         |                                           ~~~~~~~~~~^~~
   include/uapi/linux/swab.h:115:54: note: expanded from macro '__swab32'
     115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
         |                                                      ^
>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:34: error: no member named 'order_write_after_write_umr' in 'struct mlx5_ifc_cmd_hca_cap_bits'
      78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:21: note: expanded from macro 'MLX5_HCA_CAP_ALLOW'
      10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
         |         ~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/mlx5/mlx5_ifc_macros.h:45:30: note: expanded from macro 'MLX5_SET'
      44 |         cpu_to_be32((be32_to_cpu(*((__be32 *)(p) + __mlx5_dw_off(typ, fld))) & \
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      45 |                      (~__mlx5_dw_mask(typ, fld))) | (((_v) & __mlx5_mask(typ, fld)) \
         |                      ~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      46 |                      << __mlx5_dw_bit_off(typ, fld))); \
         |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/mlx5/mlx5_ifc_macros.h:24:83: note: expanded from macro '__mlx5_dw_mask'
      24 | #define __mlx5_dw_mask(typ, fld) (__mlx5_mask(typ, fld) << __mlx5_dw_bit_off(typ, fld))
         |                                                                                   ^
   note: (skipping 1 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
   include/linux/mlx5/mlx5_ifc_macros.h:16:59: note: expanded from macro '__mlx5_bit_sz'
      16 | #define __mlx5_bit_sz(typ, fld) sizeof(__mlx5_nullp(typ)->fld)
         |                                                           ^
   include/uapi/linux/byteorder/little_endian.h:40:53: note: expanded from macro '__cpu_to_be32'
      40 | #define __cpu_to_be32(x) ((__force __be32)__swab32((x)))
         |                                           ~~~~~~~~~~^~~
   include/uapi/linux/swab.h:115:54: note: expanded from macro '__swab32'
     115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
         |                                                      ^
>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:2: error: no member named 'order_write_after_write_umr' in 'mlx5_ifc_cmd_hca_cap_bits'
      78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
         |         ^                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:2: note: expanded from macro 'MLX5_HCA_CAP_ALLOW'
      10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
         |         ^                  ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:45:10: note: expanded from macro 'MLX5_SET'
      45 |                      (~__mlx5_dw_mask(typ, fld))) | (((_v) & __mlx5_mask(typ, fld)) \
         |                        ^                   ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:24:60: note: expanded from macro '__mlx5_dw_mask'
      24 | #define __mlx5_dw_mask(typ, fld) (__mlx5_mask(typ, fld) << __mlx5_dw_bit_off(typ, fld))
         |                                                            ^                      ~~~
   note: (skipping 2 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
   include/linux/stddef.h:16:32: note: expanded from macro 'offsetof'
      16 | #define offsetof(TYPE, MEMBER)  __builtin_offsetof(TYPE, MEMBER)
         |                                 ^                        ~~~~~~
   include/uapi/linux/byteorder/little_endian.h:40:53: note: expanded from macro '__cpu_to_be32'
      40 | #define __cpu_to_be32(x) ((__force __be32)__swab32((x)))
         |                                                     ^
   include/uapi/linux/swab.h:115:54: note: expanded from macro '__swab32'
     115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
         |                                                      ^
>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:34: error: no member named 'order_write_after_write_umr' in 'struct mlx5_ifc_cmd_hca_cap_bits'
      78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:21: note: expanded from macro 'MLX5_HCA_CAP_ALLOW'
      10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
         |         ~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/mlx5/mlx5_ifc_macros.h:45:65: note: expanded from macro 'MLX5_SET'
      44 |         cpu_to_be32((be32_to_cpu(*((__be32 *)(p) + __mlx5_dw_off(typ, fld))) & \
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      45 |                      (~__mlx5_dw_mask(typ, fld))) | (((_v) & __mlx5_mask(typ, fld)) \
         |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
      46 |                      << __mlx5_dw_bit_off(typ, fld))); \
         |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/mlx5/mlx5_ifc_macros.h:23:66: note: expanded from macro '__mlx5_mask'
      23 | #define __mlx5_mask(typ, fld) ((u32)((1ull << __mlx5_bit_sz(typ, fld)) - 1))
         |                                                                  ^
   include/linux/mlx5/mlx5_ifc_macros.h:16:59: note: expanded from macro '__mlx5_bit_sz'
      16 | #define __mlx5_bit_sz(typ, fld) sizeof(__mlx5_nullp(typ)->fld)
         |                                                           ^
   include/uapi/linux/byteorder/little_endian.h:40:53: note: expanded from macro '__cpu_to_be32'
      40 | #define __cpu_to_be32(x) ((__force __be32)__swab32((x)))
         |                                           ~~~~~~~~~~^~~
   include/uapi/linux/swab.h:115:54: note: expanded from macro '__swab32'
     115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
         |                                                      ^
>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:34: error: no member named 'order_write_after_write_umr' in 'struct mlx5_ifc_cmd_hca_cap_bits'
      78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:21: note: expanded from macro 'MLX5_HCA_CAP_ALLOW'
      10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
         |         ~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/mlx5/mlx5_ifc_macros.h:46:34: note: expanded from macro 'MLX5_SET'
      44 |         cpu_to_be32((be32_to_cpu(*((__be32 *)(p) + __mlx5_dw_off(typ, fld))) & \
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      45 |                      (~__mlx5_dw_mask(typ, fld))) | (((_v) & __mlx5_mask(typ, fld)) \
         |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      46 |                      << __mlx5_dw_bit_off(typ, fld))); \
         |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
   include/linux/mlx5/mlx5_ifc_macros.h:22:62: note: expanded from macro '__mlx5_dw_bit_off'
      22 | #define __mlx5_dw_bit_off(typ, fld) (32 - __mlx5_bit_sz(typ, fld) - (__mlx5_bit_off(typ, fld) & 0x1f))
         |                                                              ^
   include/linux/mlx5/mlx5_ifc_macros.h:16:59: note: expanded from macro '__mlx5_bit_sz'
      16 | #define __mlx5_bit_sz(typ, fld) sizeof(__mlx5_nullp(typ)->fld)
         |                                                           ^
   include/uapi/linux/byteorder/little_endian.h:40:53: note: expanded from macro '__cpu_to_be32'
      40 | #define __cpu_to_be32(x) ((__force __be32)__swab32((x)))
         |                                           ~~~~~~~~~~^~~
   include/uapi/linux/swab.h:115:54: note: expanded from macro '__swab32'
     115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
         |                                                      ^
>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:2: error: no member named 'order_write_after_write_umr' in 'mlx5_ifc_cmd_hca_cap_bits'
      78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
         |         ^                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:2: note: expanded from macro 'MLX5_HCA_CAP_ALLOW'
      10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
         |         ^                  ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:46:11: note: expanded from macro 'MLX5_SET'
      46 |                      << __mlx5_dw_bit_off(typ, fld))); \
         |                         ^                      ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:22:70: note: expanded from macro '__mlx5_dw_bit_off'
      22 | #define __mlx5_dw_bit_off(typ, fld) (32 - __mlx5_bit_sz(typ, fld) - (__mlx5_bit_off(typ, fld) & 0x1f))
         |                                                                      ^                   ~~~
   note: (skipping 1 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
   include/linux/stddef.h:16:32: note: expanded from macro 'offsetof'
      16 | #define offsetof(TYPE, MEMBER)  __builtin_offsetof(TYPE, MEMBER)
         |                                 ^                        ~~~~~~
   include/uapi/linux/byteorder/little_endian.h:40:53: note: expanded from macro '__cpu_to_be32'
      40 | #define __cpu_to_be32(x) ((__force __be32)__swab32((x)))
         |                                                     ^
   include/uapi/linux/swab.h:115:54: note: expanded from macro '__swab32'
     115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
         |                                                      ^
>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:2: error: no member named 'pci_relaxed_ordered_read_umr' in 'mlx5_ifc_cmd_hca_cap_bits'
      79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
         |         ^                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:26: note: expanded from macro 'MLX5_HCA_CAP_ALLOW'
      10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
         |                                 ^                  ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:62:62: note: expanded from macro 'MLX5_GET'
      62 | #define MLX5_GET(typ, p, fld) ((be32_to_cpu(*((__be32 *)(p) +\
         |                                                              ^
      63 | __mlx5_dw_off(typ, fld))) >> __mlx5_dw_bit_off(typ, fld)) & \
         |                    ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:19:34: note: expanded from macro '\
   __mlx5_dw_off'
      19 | #define __mlx5_dw_off(typ, fld) (__mlx5_bit_off(typ, fld) / 32)
         |                                  ^                   ~~~
   note: (skipping 2 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
   include/uapi/linux/byteorder/little_endian.h:41:59: note: expanded from macro '__be32_to_cpu'
      41 | #define __be32_to_cpu(x) __swab32((__force __u32)(__be32)(x))
         |                                                           ^
   include/uapi/linux/swab.h:115:54: note: expanded from macro '__swab32'
     115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
         |                                                      ^
   include/linux/mlx5/mlx5_ifc_macros.h:41:11: note: expanded from macro 'MLX5_SET'
      41 |         u32 _v = v; \
         |                  ^
>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:34: error: no member named 'pci_relaxed_ordered_read_umr' in 'struct mlx5_ifc_cmd_hca_cap_bits'
      79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:45: note: expanded from macro 'MLX5_HCA_CAP_ALLOW'
      10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~
   include/linux/mlx5/mlx5_ifc_macros.h:63:53: note: expanded from macro 'MLX5_GET'
      63 | __mlx5_dw_off(typ, fld))) >> __mlx5_dw_bit_off(typ, fld)) & \
         |                                                     ^
   include/linux/mlx5/mlx5_ifc_macros.h:22:62: note: expanded from macro '__mlx5_dw_bit_off'
      22 | #define __mlx5_dw_bit_off(typ, fld) (32 - __mlx5_bit_sz(typ, fld) - (__mlx5_bit_off(typ, fld) & 0x1f))
         |                                                              ^
   include/linux/mlx5/mlx5_ifc_macros.h:16:59: note: expanded from macro '__mlx5_bit_sz'
      16 | #define __mlx5_bit_sz(typ, fld) sizeof(__mlx5_nullp(typ)->fld)
         |                                                           ^
   include/linux/mlx5/mlx5_ifc_macros.h:41:11: note: expanded from macro 'MLX5_SET'
      41 |         u32 _v = v; \
         |                  ^
>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:2: error: no member named 'pci_relaxed_ordered_read_umr' in 'mlx5_ifc_cmd_hca_cap_bits'
      79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
         |         ^                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:26: note: expanded from macro 'MLX5_HCA_CAP_ALLOW'
      10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
         |                                 ^                  ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:63:30: note: expanded from macro 'MLX5_GET'
      63 | __mlx5_dw_off(typ, fld))) >> __mlx5_dw_bit_off(typ, fld)) & \
         |                              ^                      ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:22:70: note: expanded from macro '__mlx5_dw_bit_off'
      22 | #define __mlx5_dw_bit_off(typ, fld) (32 - __mlx5_bit_sz(typ, fld) - (__mlx5_bit_off(typ, fld) & 0x1f))
         |                                                                      ^                   ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:17:35: note: expanded from macro '__mlx5_bit_off'
      17 | #define __mlx5_bit_off(typ, fld) (offsetof(struct mlx5_ifc_##typ##_bits, fld))
         |                                   ^                                      ~~~
   include/linux/stddef.h:16:32: note: expanded from macro 'offsetof'
      16 | #define offsetof(TYPE, MEMBER)  __builtin_offsetof(TYPE, MEMBER)
         |                                 ^                        ~~~~~~
   include/linux/mlx5/mlx5_ifc_macros.h:41:11: note: expanded from macro 'MLX5_SET'
      41 |         u32 _v = v; \
         |                  ^
>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:34: error: no member named 'pci_relaxed_ordered_read_umr' in 'struct mlx5_ifc_cmd_hca_cap_bits'
      79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:45: note: expanded from macro 'MLX5_HCA_CAP_ALLOW'
      10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~
   include/linux/mlx5/mlx5_ifc_macros.h:64:18: note: expanded from macro 'MLX5_GET'
      64 | __mlx5_mask(typ, fld))
         |                  ^
   include/linux/mlx5/mlx5_ifc_macros.h:23:66: note: expanded from macro '\
   __mlx5_mask'
      23 | #define __mlx5_mask(typ, fld) ((u32)((1ull << __mlx5_bit_sz(typ, fld)) - 1))
         |                                                                  ^
   include/linux/mlx5/mlx5_ifc_macros.h:16:59: note: expanded from macro '__mlx5_bit_sz'
      16 | #define __mlx5_bit_sz(typ, fld) sizeof(__mlx5_nullp(typ)->fld)
         |                                                           ^
   include/linux/mlx5/mlx5_ifc_macros.h:41:11: note: expanded from macro 'MLX5_SET'
      41 |         u32 _v = v; \
         |                  ^
>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:2: error: no member named 'pci_relaxed_ordered_read_umr' in 'mlx5_ifc_cmd_hca_cap_bits'
      79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
         |         ^                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:2: note: expanded from macro 'MLX5_HCA_CAP_ALLOW'
      10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
         |         ^                  ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:43:20: note: expanded from macro 'MLX5_SET'
      43 |         *((__be32 *)(p) + __mlx5_dw_off(typ, fld)) = \
         |                           ^                  ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:19:34: note: expanded from macro '__mlx5_dw_off'
      19 | #define __mlx5_dw_off(typ, fld) (__mlx5_bit_off(typ, fld) / 32)
         |                                  ^                   ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:17:35: note: expanded from macro '__mlx5_bit_off'
      17 | #define __mlx5_bit_off(typ, fld) (offsetof(struct mlx5_ifc_##typ##_bits, fld))
         |                                   ^                                      ~~~
   include/linux/stddef.h:16:32: note: expanded from macro 'offsetof'
      16 | #define offsetof(TYPE, MEMBER)  __builtin_offsetof(TYPE, MEMBER)
         |                                 ^                        ~~~~~~
>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:2: error: no member named 'pci_relaxed_ordered_read_umr' in 'mlx5_ifc_cmd_hca_cap_bits'
      79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
         |         ^                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:2: note: expanded from macro 'MLX5_HCA_CAP_ALLOW'
      10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
         |         ^                  ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:44:45: note: expanded from macro 'MLX5_SET'
      44 |         cpu_to_be32((be32_to_cpu(*((__be32 *)(p) + __mlx5_dw_off(typ, fld))) & \
         |                                                    ^                  ~~~
   include/linux/mlx5/mlx5_ifc_macros.h:19:34: note: expanded from macro '__mlx5_dw_off'
      19 | #define __mlx5_dw_off(typ, fld) (__mlx5_bit_off(typ, fld) / 32)
         |                                  ^                   ~~~
   note: (skipping 3 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
   include/uapi/linux/swab.h:115:54: note: expanded from macro '__swab32'
     115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
         |                                                      ^
   include/uapi/linux/byteorder/little_endian.h:40:53: note: expanded from macro '__cpu_to_be32'
      40 | #define __cpu_to_be32(x) ((__force __be32)__swab32((x)))
         |                                                     ^
   include/uapi/linux/swab.h:115:54: note: expanded from macro '__swab32'
     115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
         |                                                      ^
>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:34: error: no member named 'pci_relaxed_ordered_read_umr' in 'struct mlx5_ifc_cmd_hca_cap_bits'
      79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:21: note: expanded from macro 'MLX5_HCA_CAP_ALLOW'
      10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
         |         ~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/mlx5/mlx5_ifc_macros.h:45:30: note: expanded from macro 'MLX5_SET'
      44 |         cpu_to_be32((be32_to_cpu(*((__be32 *)(p) + __mlx5_dw_off(typ, fld))) & \
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      45 |                      (~__mlx5_dw_mask(typ, fld))) | (((_v) & __mlx5_mask(typ, fld)) \
         |                      ~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      46 |                      << __mlx5_dw_bit_off(typ, fld))); \
         |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/mlx5/mlx5_ifc_macros.h:24:52: note: expanded from macro '__mlx5_dw_mask'
      24 | #define __mlx5_dw_mask(typ, fld) (__mlx5_mask(typ, fld) << __mlx5_dw_bit_off(typ, fld))
         |                                                    ^
   note: (skipping 1 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
   include/linux/mlx5/mlx5_ifc_macros.h:16:59: note: expanded from macro '__mlx5_bit_sz'
      16 | #define __mlx5_bit_sz(typ, fld) sizeof(__mlx5_nullp(typ)->fld)
         |                                                           ^
   include/uapi/linux/byteorder/little_endian.h:40:53: note: expanded from macro '__cpu_to_be32'
      40 | #define __cpu_to_be32(x) ((__force __be32)__swab32((x)))
         |                                           ~~~~~~~~~~^~~
   include/uapi/linux/swab.h:115:54: note: expanded from macro '__swab32'
     115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
         |                                                      ^
   fatal error: too many errors emitted, stopping now [-ferror-limit=]
   20 errors generated.


vim +78 drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c

    54	
    55	static int mlx5_adversarial_filter_general(struct mlx5_core_dev *dev, void *dst,
    56						   void *src)
    57	{
    58		int err;
    59	
    60		memset(dst, 0, MLX5_UN_SZ_BYTES(hca_cap_union));
    61	
    62		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, page_request_disable);
    63		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, vhca_resource_manager);
    64		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, hca_cap_2);
    65		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, event_on_vhca_state_teardown_request);
    66		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, event_on_vhca_state_in_use);
    67		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, event_on_vhca_state_active);
    68		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, event_on_vhca_state_allocated);
    69		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, event_on_vhca_state_invalid);
    70		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, vhca_id);
    71		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_srq_sz);
    72		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_qp_sz);
    73		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, event_cap);
    74		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_qp);
    75		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_srq);
    76		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, max_sgl_for_optimized_performance);
    77		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_cq_sz);
  > 78		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
  > 79		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
    80		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_cq);
    81		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, mkc_order_write_after_write_ro);
    82		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, relaxed_ordering_read_pci_enabled);
    83		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_mkey);
    84		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, terminate_scatter_list_mkey);
    85		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, fast_teardown);
    86		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_eq);
    87		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, max_indirection);
    88		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, fixed_buffer_size);
    89		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, force_teardown);
    90		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, umr_extended_translation_offset);
    91		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_klm_list_size);
    92		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, qpc_extension);
    93		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_ra_req_dc);
    94		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, vnic_env_cq_overrun);
    95		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_ra_res_dc);
    96		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, release_all_pages);
    97		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, roce_accl);
    98		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_ra_req_qp);
    99		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_ra_res_qp);
   100		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, end_pad);
   101		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, cc_query_allowed);
   102		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, cc_modify_allowed);
   103		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, cache_line_128byte);
   104		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, rts2rts_qp_counters_set_id);
   105		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, vnic_env_int_rq_oob);
   106		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, sbcam_reg);
   107		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, qcam_reg);
   108		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, gid_table_size);
   109	
   110		/* Values outside of [0, 4] range are unexpected. */
   111		err = MLX5_HCA_CAP_CHECK(cmd_hca_cap, gid_table_size, 0, 4);
   112		if (err)
   113			return err;
   114	
   115		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, out_of_seq_cnt);
   116		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, vport_counters);
   117		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, retransmission_q_counters);
   118		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, debug);
   119		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, modify_rq_counter_set_id);
   120		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, rq_delay_drop);
   121		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, max_qp_cnt);
   122		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pkey_table_size);
   123		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, vport_group_manager);
   124		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, vnic_env_queue_counters);
   125		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, ets);
   126		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, nic_flow_table);
   127		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, mcam_reg);
   128		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pcam_reg);
   129		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, local_ca_ack_delay);
   130		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, enhanced_error_q_counters);
   131		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, beacon_led);
   132		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, port_type);
   133		/* 0 is invalid, 8 is for MLX5_MAX_PORTS */
   134		MLX5_HCA_CAP_CLAMP(cmd_hca_cap, num_ports, 1, 8);
   135		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_msg);
   136		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, max_tc);
   137		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, dcbx);
   138		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, general_notification_event);
   139		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, stat_rate_support);
   140		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_sync_for_fw_update_event);
   141		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, cqe_version);
   142		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, umr_modify_entity_size_disabled);
   143		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, umr_modify_atomic_disabled);
   144		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, umr_indirect_mkey_disabled);
   145		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, umr_fence);
   146		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, cmdif_checksum);
   147		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, sho);
   148		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, qos);
   149		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, eth_net_offloads);
   150		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, roce);
   151		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, atomic);
   152		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, cq_moderation);
   153		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, cq_period_mode_modify);
   154		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, cq_period_start_from_cqe);
   155		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, apm);
   156		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, umr_ptr_rlky);
   157		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, qp_packet_based);
   158		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pkv);
   159		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, rc);
   160		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, uar_4k);
   161		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, fl_rc_qp_when_roce_disabled);
   162		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_pg_sz);
   163		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, bf);
   164		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, driver_version);
   165		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, mkey_by_name);
   166		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_bf_reg_size);
   167		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, disciplined_fr_counter);
   168		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, qp_error_syndrome);
   169		MLX5_HCA_CAP_CLAMP(cmd_hca_cap, num_lag_ports, 0, 1);
   170		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, max_wqe_sz_sq);
   171		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, icm_mng_function_id_mode);
   172		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, tis_tir_td_order);
   173		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, max_wqe_sz_rq);
   174		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, query_host_net_function_num_max);
   175		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, max_qp_mcg);
   176		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_mcg);
   177		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_transport_domain);
   178		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read);
   179		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_pd);
   180		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, dp_ordering_ooo_all_ud);
   181		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, dp_ordering_ooo_all_uc);
   182		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, dp_ordering_ooo_all_xrc);
   183		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, dp_ordering_ooo_all_dc);
   184		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, dp_ordering_ooo_all_rc);
   185		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pcie_reset_using_hotreset_method);
   186		MLX5_HCA_CAP_ALLOW(cmd_hca_cap,
   187				   pci_sync_for_fw_update_with_driver_unload);
   188		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, vnic_env_cnt_steering_fail);
   189		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, vport_counter_local_loopback);
   190		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, q_counter_aggregation);
   191		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, q_counter_other_vport);
   192		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, nic_receive_steering_discard);
   193		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, receive_discard_vport_down);
   194		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, transmit_discard_vport_down);
   195		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, eq_overrun_count);
   196		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, invalid_command_count);
   197		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, quota_exceeded_count);
   198		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_flow_counter_bulk);
   199		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_rq);
   200		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_sq);
   201		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_tir);
   202		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, basic_cyclic_rcv_wqe);
   203		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_rqt);
   204		MLX5_HCA_CAP_CLAMP(cmd_hca_cap, log_max_rqt_size, 0, 13);
   205		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, vnic_env_cnt_bar_uar_access);
   206		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, vnic_env_cnt_odp_page_fault);
   207		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, roce_rw_supported);
   208		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_wq_sz);
   209		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, vhca_state);
   210		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_vlan_list);
   211		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_current_mc_list);
   212		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_current_uc_list);
   213		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, sq_ts_format);
   214		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, rq_ts_format);
   215		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, steering_format_version);
   216		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, create_qp_start_hint);
   217		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, ats);
   218		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, cross_vhca_rqt);
   219		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_uctx);
   220		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, max_num_eqs);
   221		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_uar_page_sz);
   222		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, max_geneve_tlv_options);
   223		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, max_geneve_tlv_option_data_len);
   224		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_dci_stream_channels);
   225		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, log_max_dci_errored_streams);
   226		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, crossing_vhca_mkey);
   227		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, native_port_num);
   228		MLX5_HCA_CAP_CLAMP(cmd_hca_cap, num_vhca_ports, 0, 1);
   229		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, sw_owner_id);
   230		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, max_num_of_monitor_counters);
   231		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, num_ppcnt_monitor_counters);
   232		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, num_q_monitor_counters);
   233		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, apu);
   234		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, uctx_cap);
   235		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, num_total_dynamic_vf_msix);
   236		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, min_dynamic_vf_msix_table_size);
   237		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, data_direct);
   238		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, max_dynamic_vf_msix_table_size);
   239		MLX5_HCA_CAP_ALLOW64(cmd_hca_cap, vhca_tunnel_commands);
   240	
   241		MLX5_SET(cmd_hca_cap, dst, num_of_uars_per_page, MLX5_UARS_IN_PAGE);
   242	
   243		MLX5_HCA_CAP_ALLOW(cmd_hca_cap, flow_counter_bulk_alloc);
   244	
   245		err = MLX5_HCA_CAP_CHECK(cmd_hca_cap, log_pg_sz,
   246					 MLX5_ADAPTER_PAGE_SHIFT,
   247					 MLX5_ADAPTER_PAGE_SHIFT);
   248		if (err)
   249			return err;
   250	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
