Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885966;
	b=M8W/icNDNOrh0T3nntBYKT6pCzzRtxdhvr1kL+vn8c+0A80pFtxpzDsYaLNTmTHZDTHv
	 YH4YjAFimk9rMZgdgznUQYx2W8IjkPx1YkTIuW7VziFL8YuoyKmpbNOVm6HY+KLLkdFqb
	 wne0Gv8obqn3hDjynCpbGubpX9DLv/vM4pP2FO9zLUFot6zK+JsyHlwzMBNAP8ROgsd9A
	 SHn4BL6dW6vn3H2FJZlpTnM/emiNm5vAULYhTlyjMW63acCS6vJD437PBd7yMMNhgJwLA
	 1hGG3eH06m+h1iBPMQhvHn9RmBwW0sqdlqmhFmtedQLWSRdEMwYT5JSqDcJZRtDgjAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885966;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=3rJ/vDIxL+3aVAuffDczarsAcnSKETuvYhIdAhB6iXo=;
	b=TK2xhQ6tUMT3pMvWCuKItI6Biftfh6pTWTJEVwTq00Lm34mRky1qa1nMdBQFM75clSSw
	 IG7PrmTMiIhUQn0kZMO70x3EYt5/TbqoKLYDJ8a3LUKnQQ5efdt3SrLRmE5+gRxOTCmsZ
	 nFtsPFPzoofbhs3tncsmmLC1pqvFX0FALpvBBhQsnM2r8OryydodmMAsfXy/EMc/M+aes
	 BLpM5+ksf6VKV+x2QswAeZGn4eoWEwH+SOVt32XjlZHtJFkbx1lTOLTq4rsc64VauzRR1
	 riNpQWEgpM7LXU2o52nT2ib48X1MP+yFeDpCHV86Eprz2l8uYGIJ1Mv7qUsPBTAMGoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nRkkos1A;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D799B606A330
	for <oe-kbuild-all@lists.linux.dev>; Mon, 21 Dec 2026 20:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D799B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nRkkos1A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797885967; x=1829421967;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=3rJ/vDIxL+3aVAuffDczarsAcnSKETuvYhIdAhB6iXo=;
  b=nRkkos1ALRFl2vIhgfL8D4/fbxwryAWnMf2G+YUtuc7TYgAzFkaaiZdl
   R0aXoXj9jbemzpjfCc7P+iyxph16kbN0W0E8uwcsE2GHOGPlUoQ7wPGnP
   8XdPo3oJPMDr0+Wff7f2rwZ8Q9FLapntYOmVVrrCaFmgc2+H3QXdNBa+/
   aITwkQ4a2DB/UcYeHWi9SI4M7PWDGS9Sg7h3H+jv227ZidXpbz2T8IZYT
   h5yXNyOB4UFqWra+dLI0L+d0XuCNVZ5W4LgDx+H9xltlwxCFExJGsDFqe
   ViUPyzUt+7Jp8lL29+2i9EURylcH1Jj05T2TCnyDMFXfSwY0E1Yaol9tP
   Q==;
X-CSE-ConnectionGUID: GmUKjf3sR8SeU8cnNmGx/w==
X-CSE-MsgGUID: a+/QMOqCQqi1k9RxwX9isA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6846806"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6846806"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 12:46:06 -0800
X-CSE-ConnectionGUID: afyBER+5RFSctHdklUMDJA==
X-CSE-MsgGUID: XF+FjwIdQRuVB8cQ1ry2ww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19079921"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa001.jf.intel.com with ESMTP; 21 Dec 2026 12:46:04 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfkGe-000000002pL-2L2R;
	Mon, 21 Dec 2026 20:46:00 +0000
Date: Tue, 22 Dec 2026 04:45:11 +0800
From: kernel test robot <lkp@intel.com>
To: Jan Engelhardt <jengelh@inai.de>, sparclinux@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
	glaubitz@physik.fu-berlin.de, stian@itx.no, davem@davemloft.net,
	unixpro1970@gmail.com, andreas@gaisler.com
Subject: Re: [PATCH v4] sparc: populate sysfs cache topology information on
 sun4v
Message-ID: <20261222044143.Xf13tVqp-lkp@intel.com>
References: <20261221153658.13967-1-jengelh@inai.de>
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
In-Reply-To: <20261221153658.13967-1-jengelh@inai.de>

Hi Jan,

kernel test robot noticed the following build warnings:

[auto build test WARNING on v7.4]
[also build test WARNING on linus/master next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Jan-Engelhardt/sparc-populate-sysfs-cache-topology-information-on-sun4v/20261221-163548
base:   v7.4
patch link:    https://lore.kernel.org/r/20261221153658.13967-1-jengelh%40inai.de
patch subject: [PATCH v4] sparc: populate sysfs cache topology information on sun4v
config: sparc-allnoconfig (https://download.01.org/0day-ci/archive/20261222/20261222044143.Xf13tVqp-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222044143.Xf13tVqp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222044143.Xf13tVqp-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: arch/sparc/kernel/prom_common.c:118 This comment starts with '/**', but isn't a kernel-doc comment. Refer to Documentation/doc-guide/kernel-doc.rst
    * Called from from drivers/base/cacheinfo.c meant to set

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
