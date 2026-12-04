Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360079;
	b=0dI7I0E3dvAvJmecb03y91xQ1UeWbr0inHheQAO9gNeIZIjgDmqaRwOPHD7kwZvOplsv
	 eEMWkF+1vFr+9h4xHrrhQXcKgjPFb0a81JaTOAHdozgONB1WEDncqLisB9Vq+ZCNWSZq1
	 qJzFj4LUxlmsBzay45sttX1+8PcO1oLTKeNxRve/MC2WxutFzgzJxWz2RS4o0fTvn0aIi
	 ympA3cENOc0fNE/hSWgWiNHzIkWuHQQxqWu1SMRyCfkBdiHD55eIEbxJh52nTUvIsnvry
	 IwHxyAaT9ZG50RAL5+7zBAezRXGGexKY0oXd9s108xnYRYkUWfJ1zZuLZzLiefyt2fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360079;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=fs2CNfjg9M1EIBtqUWeA2Uk4gaz5Ab6vZyXqrHt9+8Y=;
	b=MkDoy0hVqMdIRwW32pljPmutr/qaZeBHPBOGe81oK5i+1VtXuomXAwT6eZa5roP3vJzv
	 GccUbGuscRjYMI7QH7epKFgcVNAtFYiWCwrwMvAaxrt6paa/j7jiPqf1XMFwvC2aQPtIQ
	 jf174rFZVs9eXhiYooLtvzt72ksJzVwjFSVgRqSAfHFzwRLHREG36eMVawjCaBd5JfEy7
	 qmQxvMMEBDBCd91bAuI7w0VvwhKSGLQUHXZcNsBDbCOXDRKYrpxrl6F6KVoFdotB1KtMc
	 sX06OhL310wGIT0nySsndH5f+wEyNgemunDUYMaqWyDc2dwp8cE1JvRV1oEW3+yQ+DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Msp5y7KP;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2664D606A322
	for <oe-kbuild-all@lists.linux.dev>; Fri,  4 Dec 2026 04:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2664D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Msp5y7KP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796360079; x=1827896079;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=75aFOnvytbo5Ng/byPUCR7klkwFYaPJyg/bhhuSRkdY=;
  b=Msp5y7KP/PoD8kGYyoRd47Z3QsrkIIR5ceYEoc/Fiy/vK9PntbEA0vRt
   OiiAPu3rEatARIkFEgZJJw78OeeyPlPV6mtfjereSpkWW/DoP5tZYhEub
   tTLjTE8tM4VbfbqAscasXew/EVgfcBU/lxZ3B+LBvC9iFQ9HYYEgmFMkm
   tG5sXCTGoDEoYZ0OvJh/GZaegO2sPqYHNm7reTDPO11SFyScEMdmz/mD0
   2+XWdG3ErG3QXmdvlOiXKMQ3y7neEDbE8xymdPTGOODXrYSVh7RNecQS8
   bF1btyLKUf8FUT9vPkr0qrHEbJwghRXrypd6GizoymhYETGObgI5uZqDH
   Q==;
X-CSE-ConnectionGUID: LjEfXgqQRY6bB84MsyfhUQ==
X-CSE-MsgGUID: Pu2vsvx/T+Wr8nvjvYdayQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="51499"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="51499"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 20:54:38 -0800
X-CSE-ConnectionGUID: zrPtTW2PSW6o2GUkTrW90Q==
X-CSE-MsgGUID: /DXtPs8kRzybucsQw5ZblQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5478119"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 03 Dec 2026 20:54:36 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZLJZ-00000001j9t-1SY7;
	Fri, 04 Dec 2026 04:54:33 +0000
Date: Fri, 4 Dec 2026 12:54:06 +0800
From: kernel test robot <lkp@intel.com>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>, perex@perex.cz,
	tiwai@suse.de, lgirdwood@gmail.com, broonie@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: Re: [PATCH 2/3] ALSA: hda: hdmi_chmap: Update HDMI channel map codec
 read callers
Message-ID: <20261204124504.62MCVj5F-lkp@intel.com>
References: <20261203170741.3873-3-sreekuttan2156239@gmail.com>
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
In-Reply-To: <20261203170741.3873-3-sreekuttan2156239@gmail.com>

Hi Sreeraj,

kernel test robot noticed the following build warnings:

[auto build test WARNING on tiwai-sound/for-next]
[also build test WARNING on tiwai-sound/for-linus broonie-sound/for-next linus/master v7.4-rc5 next-20261203]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Sreeraj-S-Kurup/ALSA-hda-core-Fix-command-creation-error-handling/20261203-170500
base:   https://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git for-next
patch link:    https://lore.kernel.org/r/20261203170741.3873-3-sreekuttan2156239%40gmail.com
patch subject: [PATCH 2/3] ALSA: hda: hdmi_chmap: Update HDMI channel map codec read callers
config: alpha-allyesconfig (https://download.01.org/0day-ci/archive/20261204/20261204124504.62MCVj5F-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204124504.62MCVj5F-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204124504.62MCVj5F-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from ./arch/alpha/include/generated/asm/current.h:1,
                    from include/linux/mutex.h:14,
                    from include/linux/kernfs.h:11,
                    from include/linux/sysfs.h:16,
                    from include/linux/kobject.h:20,
                    from include/linux/module.h:22,
                    from sound/hda/core/hdmi_chmap.c:6:
   sound/hda/core/hdmi_chmap.c: In function 'hdmi_set_channel_count':
   include/asm-generic/current.h:8:45: error: expected ')' before '->' token
       8 | #define get_current() (current_thread_info()->task)
         |                                             ^~
   include/asm-generic/current.h:9:17: note: in expansion of macro 'get_current'
       9 | #define current get_current()
         |                 ^~~~~~~~~~~
   sound/hda/core/hdmi_chmap.c:221:13: note: in expansion of macro 'current'
     221 |         int current;
         |             ^~~~~~~
   sound/hda/core/hdmi_chmap.c:223:17: error: assignment to 'struct task_struct *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
     223 |         current = hdmi_get_channel_count(codec, cvt_nid);
         |                 ^
>> sound/hda/core/hdmi_chmap.c:224:21: warning: ordered comparison of pointer with integer zero [-Wextra]
     224 |         if (current < 0)
         |                     ^
>> sound/hda/core/hdmi_chmap.c:227:17: warning: comparison between pointer and integer
     227 |         if (chs != current)
         |                 ^~


vim +224 sound/hda/core/hdmi_chmap.c

   217	
   218	static void hdmi_set_channel_count(struct hdac_device *codec,
   219					   hda_nid_t cvt_nid, int chs)
   220	{
   221		int current;
   222	
   223		current = hdmi_get_channel_count(codec, cvt_nid);
 > 224		if (current < 0)
   225			return;
   226	
 > 227		if (chs != current)
   228			snd_hdac_codec_write(codec, cvt_nid, 0,
   229					    AC_VERB_SET_CVT_CHAN_COUNT, chs - 1);
   230	}
   231	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
