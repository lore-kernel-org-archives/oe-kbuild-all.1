Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695612;
	b=ygM+UACSssmIy/u2APX3qgfe+Na7cnzDxR0vUKDHRYDdoK4OetSKNVC3JkITTlzz9SNu
	 2see8mWKjA6NeVX4Gjklv6e6EJZWlvJjdF3X+TW0+TjU1IoTWRaP4l5V0OuiMeVAXor5B
	 FI5GwaCPyMpgM+J/FefM0kuzbpBqjOzTanNa2XtEDsGer23oREnHUKNVCvMBDExkiTjpN
	 fKPCtOfEO6kO8fQrzgF85K4K7qTo04vazFy03T6AaxYrjSO4KYSvn9GiJTqNTsnxGcZ1d
	 QEi2UFKtPgCbNWaMLtlRz68D8aRiGS3K5wz0Ui1pCtSG8oR+pmpqrhkDh4BmUbJzLIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695612;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=nlVVRVqVGKmcnmg9Pr1X14UyqcqtCZCY52wIRLkTy0A=;
	b=C12HkRu4WDptbQNYY8eq9syR7gv0BMvwERoge/wHN/rQDnr6/h/dWzh+MaYcsBN6BggA
	 WP1BABCkSqonwkpgoqBrfrHVb0A2Zk5k8AbWjKzECqK68MT+cREaAD8vk2Zj+FjyM6OKU
	 aTycVCm6wxvvxhBQLsfze9vBm3TYzObgnlcbrO65f3LrhaOdAWDxiU7zxWavSrongckdW
	 QZdn1SA58S8/yT+NOySEYj4gpYmEXdK05sK8CJF3Hq2UMaIEF8dG5LuuPPQ9/D4n/Y26V
	 NtRkjhHjwH6OwBgDVeiBaeQBHWCRNPctu2bBiSVNJfNqoCJSKFRGDMVZWB2CMxaGKOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JwvFTLIc;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EA1606A334
	for <oe-kbuild-all@lists.linux.dev>; Sat, 19 Dec 2026 15:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6EA1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JwvFTLIc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797695611; x=1829231611;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=nlVVRVqVGKmcnmg9Pr1X14UyqcqtCZCY52wIRLkTy0A=;
  b=JwvFTLIc2/1H2bOvbxZaggy33Lcv/E43+q4IddOPkmUMhQzwT96CuU0g
   d/Mpyp/6j40djsqouXrtvq7bn2e/3sAnOUrsN+BE8zl5BojXw+VMhjrQO
   NWkj/xIN0t+qk0OHc59XvHEKpVQ4CzNcD9CRtvv3RjQiqVFs85PoyC5uA
   h/TqF3vqky1xFZ2+HgBPRadVSg37bEbp8bkHj3kjhcOZj+zDPu+lTty8r
   bn7mV7l5slIhXIFJnNvtVGT3Lz4Ik5JbkX9Ldtj5yjGtC+7F3auAA709K
   VanRW+kUe4nSnyDPhP2cKqqvqvslCGpyqm4KSID2qsLC0LIQanQpNgcC5
   g==;
X-CSE-ConnectionGUID: 5azxJ0AkRT6jNuGReqTOeQ==
X-CSE-MsgGUID: MmPaL1FLTkugxXxuYBDz9A==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6834468"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6834468"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 07:53:31 -0800
X-CSE-ConnectionGUID: 2WESkoYGSvWQ3o8joTrYtA==
X-CSE-MsgGUID: otw0Z71xQpCLl7QUbU0Q0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18469410"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 19 Dec 2026 07:53:27 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xewkP-000000004zZ-1LDM;
	Sat, 19 Dec 2026 15:53:25 +0000
Date: Sat, 19 Dec 2026 16:53:04 +0100
From: kernel test robot <lkp@intel.com>
To: l1za0.sec@gmail.com, rostedt@goodmis.org
Cc: oe-kbuild-all@lists.linux.dev, mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com, sh_def@163.com,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>, Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: Re: [PATCH] tracing: reject cross-instance named histograms with
 variables
Message-ID: <20261219164610.C2V1OYdk-lkp@intel.com>
References: <20261219083021.772558-1-l1za0.sec@gmail.com>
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
In-Reply-To: <20261219083021.772558-1-l1za0.sec@gmail.com>

Hi,

kernel test robot noticed the following build errors:

[auto build test ERROR on 9e74372f2d5d53703018ea93805f0f3315399193]

url:    https://github.com/intel-lab-lkp/linux/commits/l1za0-sec-gmail-com/tracing-reject-cross-instance-named-histograms-with-variables/20261219-163021
base:   9e74372f2d5d53703018ea93805f0f3315399193
patch link:    https://lore.kernel.org/r/20261219083021.772558-1-l1za0.sec%40gmail.com
patch subject: [PATCH] tracing: reject cross-instance named histograms with variables
config: i386-randconfig-2200-20261219 (https://download.01.org/0day-ci/archive/20261219/20261219164610.C2V1OYdk-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219164610.C2V1OYdk-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261219164610.C2V1OYdk-lkp@intel.com/

All errors (new ones prefixed by >>):

>> kernel/trace/trace_events_hist.c:6568:38: error: use of undeclared identifier 'tr'
    6568 |                         if (named_hist->event_file->tr != tr &&
         |                                                           ^~
>> kernel/trace/trace_events_hist.c:6570:5: error: use of undeclared identifier 'ret'
    6570 |                                 ret = -EINVAL;
         |                                 ^~~
   2 errors generated.


vim +/tr +6568 kernel/trace/trace_events_hist.c

  6550	
  6551	static bool existing_hist_update_only(char *glob,
  6552					      struct event_trigger_data *data,
  6553					      struct trace_event_file *file)
  6554	{
  6555		struct hist_trigger_data *hist_data = data->private_data;
  6556		struct event_trigger_data *test, *named_data = NULL;
  6557		bool updated = false;
  6558	
  6559		if (!hist_data->attrs->pause && !hist_data->attrs->cont &&
  6560		    !hist_data->attrs->clear)
  6561			goto out;
  6562	
  6563		if (hist_data->attrs->name) {
  6564			named_data = find_named_trigger(hist_data->attrs->name);
  6565			if (named_data) {
  6566				struct hist_trigger_data *named_hist = named_data->private_data;
  6567	
> 6568				if (named_hist->event_file->tr != tr &&
  6569				    (named_hist->n_vars || named_hist->n_var_refs)) {
> 6570					ret = -EINVAL;
  6571					goto out;
  6572				}
  6573				if (!hist_trigger_match(data, named_data, named_data,
  6574							true))
  6575					goto out;
  6576			}
  6577		}
  6578	
  6579		if (hist_data->attrs->name && !named_data)
  6580			goto out;
  6581	
  6582		list_for_each_entry(test, &file->triggers, list) {
  6583			if (test->cmd_ops->trigger_type == ETT_EVENT_HIST) {
  6584				if (!hist_trigger_match(data, test, named_data, false))
  6585					continue;
  6586				if (hist_data->attrs->pause)
  6587					test->paused = true;
  6588				else if (hist_data->attrs->cont)
  6589					test->paused = false;
  6590				else if (hist_data->attrs->clear)
  6591					hist_clear(test);
  6592				updated = true;
  6593				goto out;
  6594			}
  6595		}
  6596	 out:
  6597		return updated;
  6598	}
  6599	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
