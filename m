Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245705;
	b=xxDs5nu+tlLZju+T7xTw7X2220oEA5DjXDr18k8WkKEH3MxgEo0488jz9o+8n37IDWEc
	 c2CciccX1gbF3JXHOm1LaebHzagGdY8ODW0JixGMFCnSzikQj4LEaH4UzcwoXgMNEYvSp
	 GieRHasDc9BquThR4rP4lq9sdhzfgAF4FgTszJMh6y8uU7SEdXmooDPnZU9gFarx+K78N
	 k/9s/88ySqT882zfI1zZRmBOqgLoD50VrNflRmSIi1lS7vgUy9wne1KQFxkqOelVVbnge
	 Xk7Fce+3OYiKX4203HwjVgXSfgUuk34u6WK4WRwLrKdbXbAtYApr1n6+E5I3pn5vCcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245705;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=w9YHBIbpP90UlDMKk0YU1mXWQhGYG6z8M/E1I51kP/4=;
	b=czkbgOhfGohagFUiMIZJJbbVUD4YlPqVN93crxZwTRnER5WYDQ3K9Xtttkku1wJr3BZw
	 HDZRn55Vdl8eETUwQ/hkBd15CL7fVIw8pn4bI+9AelEzWspS7DsZEP0Wm5xzBjBwNFckl
	 eQWeeNe8l2nyH/4SdtiLZQ2kDHjrNzIHMjy5IrqcY5vKRgsUKEzfRVrQlVTlL+fZFXf0Q
	 gtKhZzhKthM5mimLjan/VcRu0v4KqMjxPNayVa6aos7yMiLalef+2CLtL8xfGHOAj6V+l
	 tLmMsLDHrpnrJP/sP4CSsp1Pe4ABQBYWrwpIoBLMrM6/Bfz8A8LzhzdSkqnnA6UGs+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z2eF4GiU;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1B9606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 10:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z2eF4GiU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797245704; x=1828781704;
  h=date:from:to:cc:subject:message-id;
  bh=w9YHBIbpP90UlDMKk0YU1mXWQhGYG6z8M/E1I51kP/4=;
  b=Z2eF4GiU7lStHZSqmUq2cmgbgRPeOaJsEMh22271Oe7hfjdkv9+a/mVG
   NpjsCpmY+Wequ3GDpe1Qtqru/i/6Gj7h+cmTMinvQ+G21MkBsnlh/XIR9
   o0nDg8i9FQAVDpJ13PuXYhVaRUdZh6gNu26r/ITDceANqNCXwbzhc/opu
   BM0tcKBcL+MWdis4VoMhXhk5VCJNOF/DHW8rjzjEuZfuzC77Cpr7KgY+1
   kQJQ49PJs6FD/sXTgz4Sg+td29A14Yr+OwrPXYO7uwVzG6uAlKrqwaK8u
   ogHkIYtC0kieM8L432FZmqJSMYbodA3sxoDClFaerHNQsO5uCSRfuT2o/
   A==;
X-CSE-ConnectionGUID: wDXBDTXZTFGtBU2q9aYhDg==
X-CSE-MsgGUID: UyHoGpKiSy+Z5W/Ekg1uBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6164444"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6164444"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:55:04 -0800
X-CSE-ConnectionGUID: /uI7s4uLSCKhRiq1mbUcYg==
X-CSE-MsgGUID: ZvnrWI02Te+AkzcvjuBJPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17204311"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 14 Dec 2026 02:55:03 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd3hs-000000002qD-1kDV;
	Mon, 14 Dec 2026 10:55:00 +0000
Date: Mon, 14 Dec 2026 11:54:48 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:mirror-chromeos-5.10-arcvm 25/25]
 fs/erofs/decompressor_lzma.c:136:15: warning: assignment makes pointer from
 integer without a cast
Message-ID: <20261214114444.AHUBRA69-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Gao,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common mirror-chromeos-5.10-arcvm
head:   3feddb3494a9fdc8d327d6ffd8eb7ea069c42ab4
commit: ede603374aab4bb8a612fd3c1c84ceef11435fa1 [25/25] FROMGIT: erofs: lzma compression support
config: arm-randconfig-2200-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214114444.AHUBRA69-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 7.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214114444.AHUBRA69-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214114444.AHUBRA69-lkp@intel.com/

All warnings (new ones prefixed by >>):

   fs/erofs/decompressor_lzma.c: In function 'z_erofs_lzma_exit':
   fs/erofs/decompressor_lzma.c:42:5: error: implicit declaration of function 'xz_dec_microlzma_end'; did you mean 'xz_dec_end'? [-Werror=implicit-function-declaration]
        xz_dec_microlzma_end(strm->state);
        ^~~~~~~~~~~~~~~~~~~~
        xz_dec_end
   fs/erofs/decompressor_lzma.c: In function 'z_erofs_load_lzma_config':
   fs/erofs/decompressor_lzma.c:136:17: error: implicit declaration of function 'xz_dec_microlzma_alloc' [-Werror=implicit-function-declaration]
      strm->state = xz_dec_microlzma_alloc(XZ_PREALLOC, dict_size);
                    ^~~~~~~~~~~~~~~~~~~~~~
>> fs/erofs/decompressor_lzma.c:136:15: warning: assignment makes pointer from integer without a cast [-Wint-conversion]
      strm->state = xz_dec_microlzma_alloc(XZ_PREALLOC, dict_size);
                  ^
   fs/erofs/decompressor_lzma.c: In function 'z_erofs_lzma_decompress':
   fs/erofs/decompressor_lzma.c:193:2: error: implicit declaration of function 'xz_dec_microlzma_reset'; did you mean 'xz_dec_reset'? [-Werror=implicit-function-declaration]
     xz_dec_microlzma_reset(strm->state, inlen, outlen,
     ^~~~~~~~~~~~~~~~~~~~~~
     xz_dec_reset
   fs/erofs/decompressor_lzma.c:266:12: error: implicit declaration of function 'xz_dec_microlzma_run'; did you mean 'xz_dec_run'? [-Werror=implicit-function-declaration]
      xz_err = xz_dec_microlzma_run(strm->state, &strm->buf);
               ^~~~~~~~~~~~~~~~~~~~
               xz_dec_run
   cc1: some warnings being treated as errors


vim +136 fs/erofs/decompressor_lzma.c

    21	
    22	void z_erofs_lzma_exit(void)
    23	{
    24		/* there should be no running fs instance */
    25		while (z_erofs_lzma_avail_strms) {
    26			struct z_erofs_lzma *strm;
    27	
    28			spin_lock(&z_erofs_lzma_lock);
    29			strm = z_erofs_lzma_head;
    30			if (!strm) {
    31				spin_unlock(&z_erofs_lzma_lock);
    32				DBG_BUGON(1);
    33				return;
    34			}
    35			z_erofs_lzma_head = NULL;
    36			spin_unlock(&z_erofs_lzma_lock);
    37	
    38			while (strm) {
    39				struct z_erofs_lzma *n = strm->next;
    40	
    41				if (strm->state)
  > 42					xz_dec_microlzma_end(strm->state);
    43				kfree(strm);
    44				--z_erofs_lzma_avail_strms;
    45				strm = n;
    46			}
    47		}
    48	}
    49	
    50	int z_erofs_lzma_init(void)
    51	{
    52		unsigned int i;
    53	
    54		/* by default, use # of possible CPUs instead */
    55		if (!z_erofs_lzma_nstrms)
    56			z_erofs_lzma_nstrms = num_possible_cpus();
    57	
    58		for (i = 0; i < z_erofs_lzma_nstrms; ++i) {
    59			struct z_erofs_lzma *strm = kzalloc(sizeof(*strm), GFP_KERNEL);
    60	
    61			if (!strm) {
    62				z_erofs_lzma_exit();
    63				return -ENOMEM;
    64			}
    65			spin_lock(&z_erofs_lzma_lock);
    66			strm->next = z_erofs_lzma_head;
    67			z_erofs_lzma_head = strm;
    68			spin_unlock(&z_erofs_lzma_lock);
    69			++z_erofs_lzma_avail_strms;
    70		}
    71		return 0;
    72	}
    73	
    74	int z_erofs_load_lzma_config(struct super_block *sb,
    75				     struct erofs_super_block *dsb,
    76				     struct z_erofs_lzma_cfgs *lzma, int size)
    77	{
    78		static DEFINE_MUTEX(lzma_resize_mutex);
    79		unsigned int dict_size, i;
    80		struct z_erofs_lzma *strm, *head = NULL;
    81		int err;
    82	
    83		if (!lzma || size < sizeof(struct z_erofs_lzma_cfgs)) {
    84			erofs_err(sb, "invalid lzma cfgs, size=%u", size);
    85			return -EINVAL;
    86		}
    87		if (lzma->format) {
    88			erofs_err(sb, "unidentified lzma format %x, please check kernel version",
    89				  le16_to_cpu(lzma->format));
    90			return -EINVAL;
    91		}
    92		dict_size = le32_to_cpu(lzma->dict_size);
    93		if (dict_size > Z_EROFS_LZMA_MAX_DICT_SIZE || dict_size < 4096) {
    94			erofs_err(sb, "unsupported lzma dictionary size %u",
    95				  dict_size);
    96			return -EINVAL;
    97		}
    98	
    99		erofs_info(sb, "EXPERIMENTAL MicroLZMA in use. Use at your own risk!");
   100	
   101		/* in case 2 z_erofs_load_lzma_config() race to avoid deadlock */
   102		mutex_lock(&lzma_resize_mutex);
   103	
   104		if (z_erofs_lzma_max_dictsize >= dict_size) {
   105			mutex_unlock(&lzma_resize_mutex);
   106			return 0;
   107		}
   108	
   109		/* 1. collect/isolate all streams for the following check */
   110		for (i = 0; i < z_erofs_lzma_avail_strms; ++i) {
   111			struct z_erofs_lzma *last;
   112	
   113	again:
   114			spin_lock(&z_erofs_lzma_lock);
   115			strm = z_erofs_lzma_head;
   116			if (!strm) {
   117				spin_unlock(&z_erofs_lzma_lock);
   118				wait_event(z_erofs_lzma_wq,
   119					   READ_ONCE(z_erofs_lzma_head));
   120				goto again;
   121			}
   122			z_erofs_lzma_head = NULL;
   123			spin_unlock(&z_erofs_lzma_lock);
   124	
   125			for (last = strm; last->next; last = last->next)
   126				++i;
   127			last->next = head;
   128			head = strm;
   129		}
   130	
   131		err = 0;
   132		/* 2. walk each isolated stream and grow max dict_size if needed */
   133		for (strm = head; strm; strm = strm->next) {
   134			if (strm->state)
   135				xz_dec_microlzma_end(strm->state);
 > 136			strm->state = xz_dec_microlzma_alloc(XZ_PREALLOC, dict_size);
   137			if (!strm->state)
   138				err = -ENOMEM;
   139		}
   140	
   141		/* 3. push back all to the global list and update max dict_size */
   142		spin_lock(&z_erofs_lzma_lock);
   143		DBG_BUGON(z_erofs_lzma_head);
   144		z_erofs_lzma_head = head;
   145		spin_unlock(&z_erofs_lzma_lock);
   146	
   147		z_erofs_lzma_max_dictsize = dict_size;
   148		mutex_unlock(&lzma_resize_mutex);
   149		return err;
   150	}
   151	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
