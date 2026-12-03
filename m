Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298309;
	b=RVWf5sPnBIp4+oynvNF7N2nKJLTp5qK/ohBidvizunryY75zUoD9HZL0yDG+InePImKX
	 fA3xxuWFLH7o2b8H2WKOz+sRlS6LMXI2iQhzOMm0v+fTllLWtjcTcIeHRZ6IQz5P7kI/W
	 SEwQHZu8LFKE9j9GRntnNfeez9J3X+MM7lt8lanBB/dhFIyiEQFvi8jiYjQ7QTerhEaGH
	 wcFr4ip+N40cPjGfBPm7aZEuTDHRr0IiD6Z3FbF6sB6w/+0L1EEm+aukd+AYP84rvvchd
	 sJPcJYEIAiGKiN0h+wNYIEv8R0aTQMR/JF53IJd+5J9H7zhdWw83Hwuoz5pB4imElBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298309;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=E01a3bzqi6ZZMNEnKTyhH5d3UjvL067DiZs6+DF4pZ8=;
	b=iaBAfRQ08CBzRTgcLMKPDqXaUzUYLwLp4/Ua7PLJo5Jl+fk142MZHAJgUZ8NSTq0rFol
	 E1VDgoLd5IqMz7UZBZxltrXJuv1B0vOtpfo3IvL964OUZbo0IxkhjlaDaCIEFC5EpXn2/
	 MhE+i7StrR+5VidMUJuVew4eqaODgANUFPjfUA1oDeTwImWf1Zlv2nsamPEkDwap3p6Aj
	 05chc9LSzz7Wp7mEjY/ub5PqfrvZor/U2txTe0WdOVtrr17Ph0xb4FV5Ie5fwxCU9meHp
	 mOk291kwrtN4o2Z9n1SGKKp9784bZhhox4QaF+oK/DR+m27tSjL59ZSR0QlFpzJokUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LiDnX0vo;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1142606A32F
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 11:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1142606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LiDnX0vo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796298309; x=1827834309;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=E01a3bzqi6ZZMNEnKTyhH5d3UjvL067DiZs6+DF4pZ8=;
  b=LiDnX0voq5vfpoBh20GY9f60vDlI5/L7RAR21MFc48AQs+wRAv+VePQg
   /Q6xpOk0i6bQNAMCo8tR6OsRk8scfJkUN9YCxugVJuYhNHCRmiIxUHA3I
   FmXFOOhkcFfiHl6k3UXB9RrgiBYXmxc7NnBP+B5tPmXr74izQd7XXrQHG
   vkVNzXtn1duQFG8I1d8zLRwm3DEqacMoAWW/APOEc/8TV8lRG0T8Dyq6Y
   gcb5v82hwTByn7GrZdnQITXrurHwnU8cnIM+CGG6ugm5NBBRMnyCtf4Yd
   ubknS1XwtqQd7i/D7OEq8himYMFltu4OofciYUqHPWUwXpjdTeJ99NKlA
   w==;
X-CSE-ConnectionGUID: fEHZI+dDRGGmC+i1+lcFjw==
X-CSE-MsgGUID: crhe5CdNQLeR3GIk3mfFnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5264690"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5264690"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:41:21 -0800
X-CSE-ConnectionGUID: vL4ahQmaQbOcSXfFJ0J60Q==
X-CSE-MsgGUID: qSH6JiaaQG6SRkGB93f2GA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13608397"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 03 Dec 2026 03:41:17 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ5BZ-00000001hWx-2slY;
	Thu, 03 Dec 2026 11:41:13 +0000
Date: Thu, 3 Dec 2026 19:40:35 +0800
From: kernel test robot <lkp@intel.com>
To: Shuai Liu <847807867@qq.com>, linux-ext4@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, tytso@mit.edu, jack@suse.cz,
	adilger.kernel@dilger.ca, libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com,
	djwong@kernel.org, zhaimingbing@cmss.chinamobile.com,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+68178aa1e39c8606392e@syzkaller.appspotmail.com,
	Shuai Liu <847807867@qq.com>
Subject: Re: [PATCH v3] ext4: fix NULL s_encoding after runtime tune_sb
 enables casefold
Message-ID: <20261203190908.N2uDMQlX-lkp@intel.com>
References: <tencent_F27193C546272ADCA5A46D593AE4139ABE09@qq.com>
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
Content-Disposition: inline
In-Reply-To: <tencent_F27193C546272ADCA5A46D593AE4139ABE09@qq.com>

Hi Shuai,

kernel test robot noticed the following build errors:

[auto build test ERROR on tytso-ext4/dev]
[also build test ERROR on linus/master v7.4-rc5 next-20261202]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Shuai-Liu/ext4-fix-NULL-s_encoding-after-runtime-tune_sb-enables-casefold/20261203-093038
base:   https://git.kernel.org/pub/scm/linux/kernel/git/tytso/ext4.git dev
patch link:    https://lore.kernel.org/r/tencent_F27193C546272ADCA5A46D593AE4139ABE09%40qq.com
patch subject: [PATCH v3] ext4: fix NULL s_encoding after runtime tune_sb enables casefold
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261203/20261203190908.N2uDMQlX-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203190908.N2uDMQlX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203190908.N2uDMQlX-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from <command-line>:
   fs/ext4/ioctl.c: In function 'ext4_ioctl_set_tune_sb':
>> fs/ext4/ioctl.c:1566:47: error: 'struct super_block' has no member named 's_encoding'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                               ^~
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   fs/ext4/ioctl.c:1566:35: note: in expansion of macro 'READ_ONCE'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                   ^~~~~~~~~
>> fs/ext4/ioctl.c:1566:47: error: 'struct super_block' has no member named 's_encoding'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                               ^~
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   fs/ext4/ioctl.c:1566:35: note: in expansion of macro 'READ_ONCE'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                   ^~~~~~~~~
>> fs/ext4/ioctl.c:1566:47: error: 'struct super_block' has no member named 's_encoding'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                               ^~
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   fs/ext4/ioctl.c:1566:35: note: in expansion of macro 'READ_ONCE'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                   ^~~~~~~~~
>> fs/ext4/ioctl.c:1566:47: error: 'struct super_block' has no member named 's_encoding'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                               ^~
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   fs/ext4/ioctl.c:1566:35: note: in expansion of macro 'READ_ONCE'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                   ^~~~~~~~~
>> fs/ext4/ioctl.c:1566:47: error: 'struct super_block' has no member named 's_encoding'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                               ^~
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   fs/ext4/ioctl.c:1566:35: note: in expansion of macro 'READ_ONCE'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                   ^~~~~~~~~
>> fs/ext4/ioctl.c:1566:47: error: 'struct super_block' has no member named 's_encoding'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                               ^~
   include/linux/compiler_types.h:635:53: note: in definition of macro '__unqual_scalar_typeof'
     635 | #define __unqual_scalar_typeof(x) __typeof_unqual__(x)
         |                                                     ^
   include/asm-generic/rwonce.h:50:9: note: in expansion of macro '__READ_ONCE'
      50 |         __READ_ONCE(x);                                                 \
         |         ^~~~~~~~~~~
   fs/ext4/ioctl.c:1566:35: note: in expansion of macro 'READ_ONCE'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                   ^~~~~~~~~
   In file included from ./arch/x86/include/generated/asm/rwonce.h:1,
                    from include/linux/compiler.h:394,
                    from include/linux/export.h:5,
                    from include/linux/linkage.h:7,
                    from arch/x86/include/asm/cache.h:5,
                    from include/vdso/cache.h:5,
                    from include/linux/cache.h:6,
                    from include/linux/time.h:5,
                    from include/linux/stat.h:19,
                    from include/linux/fs_dirent.h:5,
                    from include/linux/fs/super_types.h:5,
                    from include/linux/fs/super.h:5,
                    from include/linux/fs.h:5,
                    from fs/ext4/ioctl.c:11:
>> fs/ext4/ioctl.c:1566:47: error: 'struct super_block' has no member named 's_encoding'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                               ^~
   include/asm-generic/rwonce.h:44:73: note: in definition of macro '__READ_ONCE'
      44 | #define __READ_ONCE(x)  (*(const volatile __unqual_scalar_typeof(x) *)&(x))
         |                                                                         ^
   fs/ext4/ioctl.c:1566:35: note: in expansion of macro 'READ_ONCE'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                   ^~~~~~~~~


vim +1566 fs/ext4/ioctl.c

  1536	
  1537	static int ext4_ioctl_set_tune_sb(struct file *filp,
  1538					  struct ext4_tune_sb_params __user *in)
  1539	{
  1540		struct ext4_tune_sb_params params;
  1541		struct super_block *sb = file_inode(filp)->i_sb;
  1542		struct ext4_sb_info *sbi = EXT4_SB(sb);
  1543		int ret;
  1544		bool enabling_casefold;
  1545	
  1546		if (!capable(CAP_SYS_ADMIN))
  1547			return -EPERM;
  1548	
  1549		if (copy_from_user(&params, in, sizeof(params)))
  1550			return -EFAULT;
  1551	
  1552		ret = ext4_validate_tune_sb_params(sb, &params);
  1553		if (ret)
  1554			return ret;
  1555	
  1556		enabling_casefold = (params.set_flags & EXT4_TUNE_FL_EDIT_FEATURES) &&
  1557			(params.set_feature_incompat_mask &
  1558			 EXT4_FEATURE_INCOMPAT_CASEFOLD) &&
  1559			!ext4_has_feature_casefold(sb);
  1560	
  1561		ret = mnt_want_write_file(filp);
  1562		if (ret)
  1563			return ret;
  1564	
  1565		/* A failed utf8_load() after commit leaves an unmountable fs. */
> 1566		if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
  1567			ret = ext4_encoding_probe(sb, params.encoding);
  1568			if (ret) {
  1569				mnt_drop_write_file(filp);
  1570				return ret;
  1571			}
  1572		}
  1573	
  1574		ret = ext4_update_superblocks_fn(sb, ext4_sb_setparams, &params);
  1575	
  1576		/* Serialise concurrent callers: only one unicode_map may load. */
  1577		if (ret == 0 && enabling_casefold) {
  1578			static DEFINE_MUTEX(casefold_enable_lock);
  1579	
  1580			mutex_lock(&casefold_enable_lock);
  1581			ret = ext4_encoding_init(sb, sbi->s_es);
  1582			mutex_unlock(&casefold_enable_lock);
  1583			if (ret)
  1584				ext4_msg(sb, KERN_ERR,
  1585					 "runtime tune_sb: encoding_init failed (%d)",
  1586					 ret);
  1587		}
  1588	
  1589		mnt_drop_write_file(filp);
  1590	
  1591		if (params.set_flags & EXT4_TUNE_FL_DEF_HASH_ALG)
  1592			sbi->s_def_hash_version = params.def_hash_alg;
  1593	
  1594		return ret;
  1595	}
  1596	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
