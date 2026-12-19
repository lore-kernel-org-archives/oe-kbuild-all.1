Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716324;
	b=a9LuLLU2ICmy1TJjUCDlqISsprf7vwNpMAJePjeiJRZu2S9Qe6w0G/XLsdoDuYqdlRbM
	 ssE+YK69uuEq4Au636h0rfGv3vPOXS79us6T4ZW+28dFJO69o0IxswQOWT3lh1q2YTZEb
	 oiSis3Mgv/x5GWrwCWzhOwQyHS5YO7XtYEbOLFNREhHPuZ932XvlGeFhkLpP4rxVE4qJ8
	 SabLC5CvVaMfSAa1IehcK/tE2HZUrWWMEHGK5P+rp4/be4gceY2ta6PTlNuaDAjeBjGUG
	 2HQJUPWgLkrGW+wRqv0U37n+vhU8fabxiJDsXIiGHY/94QZFIka6PNSfVzN0S0DWDbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716324;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=IWZeA6vhVQMuFGSfrgMTGc9/EGCLwO6Mc9JKsihx+zg=;
	b=rTyo6HaZ1O+vYR4sgsxhoIhdZkEC3cCsEszwPEFd1tukDNgEXiD6CTuhp47OLUHhEhTZ
	 U4gYxTx+RkTiBdsMcr7LbaD2VdquJolhoMiIMGy7IbCyr8OuMRYGrC82ty0/yKk31hpSm
	 V63SXDLO5TXyOz2629s+wuVdMuGL8ptUHPkvh7QXJfV39eRCypg8mp2gt115RGShZqtli
	 GsfTzuA92Tmu1gJzmJfQGmST4I/DaFVArujNcZKZPjxOnpiuOvjm+OpQ27WacFQKXzmJI
	 WdxUTnTrRrGHTGG2mTQjInhL6qL6zXFT/drX1EHaVcQRJNItxW1vyFrgOa4LLLozQLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LfRExaB0;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19471606A32F
	for <oe-kbuild-all@lists.linux.dev>; Sat, 19 Dec 2026 21:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19471606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LfRExaB0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797716324; x=1829252324;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=IWZeA6vhVQMuFGSfrgMTGc9/EGCLwO6Mc9JKsihx+zg=;
  b=LfRExaB0ByY7Fl7C14uOKl7BYtK792r8I4m685pH4ZWkKXORgbLQTe0y
   8pz373y7bnE7y0HDj90iF3HG1sjCUAFsmA3KwemaqrpbS1SNhPWSFQjNP
   IDg6puD+L2/Y3cLrbIRmcPfPfKhxMgQQNtSrsv8aNGsu287MCO7M8PRSI
   N1NZypwSr1p/xA+E6vDVDjLX2F/DTO42O42aRwF1zMtTkJfG7tjjtqQyM
   P+kjIDMF2OgowWYIeJrxX3snIeW62j3foZYyRSA/XPRNFapf7aV7AAJI9
   TTldOntaUNbH5Erfyq6IkUvgDKyT/bKw+5T9IyFRUeqwyTWxjxmCSQ6VA
   Q==;
X-CSE-ConnectionGUID: rVLX1o9IT8SQjXN1rHz7Ww==
X-CSE-MsgGUID: V/mzeDdAS/CTGdd9TmEPWg==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6872971"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6872971"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 13:38:43 -0800
X-CSE-ConnectionGUID: iIa9gLoxQNa4kYqYNEBy9w==
X-CSE-MsgGUID: GeW5B3eLQ16tWtVZsCWnXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18420958"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 19 Dec 2026 13:38:40 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xf28T-0000000054r-2N04;
	Sat, 19 Dec 2026 21:38:37 +0000
Date: Sat, 19 Dec 2026 22:37:57 +0100
From: kernel test robot <lkp@intel.com>
To: l1za0.sec@gmail.com, rostedt@goodmis.org
Cc: oe-kbuild-all@lists.linux.dev, mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com, sh_def@163.com,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>, Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: Re: [PATCH] tracing: reject cross-instance named histograms with
 variables
Message-ID: <20261219223242.hZHSGtA2-lkp@intel.com>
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
config: s390-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261219/20261219223242.hZHSGtA2-lkp@intel.com/config)
compiler: s390x-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219223242.hZHSGtA2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261219223242.hZHSGtA2-lkp@intel.com/

All errors (new ones prefixed by >>):

   kernel/trace/trace_events_hist.c: In function 'existing_hist_update_only':
>> kernel/trace/trace_events_hist.c:6568:59: error: 'tr' undeclared (first use in this function); did you mean 'tm'?
    6568 |                         if (named_hist->event_file->tr != tr &&
         |                                                           ^~
         |                                                           tm
   kernel/trace/trace_events_hist.c:6568:59: note: each undeclared identifier is reported only once for each function it appears in
>> kernel/trace/trace_events_hist.c:6570:33: error: 'ret' undeclared (first use in this function); did you mean 'net'?
    6570 |                                 ret = -EINVAL;
         |                                 ^~~
         |                                 net


vim +6568 kernel/trace/trace_events_hist.c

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
