Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375708;
	b=YSggPjNb0Tgd+vpt9g/aHb6J2bZ9geoHrjXIrVD6DuKoBVCD4Y3u6+9a26MOKroW86d0
	 yP4Ky/W4y98sQOqgrjsCO5yu1kIr2MGBbeYEbj19+o0l9dXwRvAxI2jXEQdFAEXqgmNQl
	 5cEWUaD57tlEPtmyjmp/XDmSnymEgeh8dXlZnWd5jtrTKTZDp6UJD/qgQH8ObTVJNwIPx
	 wLuFDi6QEwg3VxqoGNZmAPU79dwVReJJ+ojyerrwoQI6AeAq4X2rcZWRV+r68ZzHBISNk
	 4PcM6Wb6Y0PeFUBk28y8b2WhH4oVzxGxWO7AyA5Y2nWhC2VY8sVRfdHvZXmnaOwRhlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375708;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=hWu+waeEkxGzzTqBPWQlTD/IYzAeNN4DKq66B/EzfbI=;
	b=BBilJyIHXZ7OtUhnJoUdQE8Ju1hreaamlSO6tU7HIoS7MA1xvSLKyOIJfX4Y83rr4P9X
	 czQ+SBcaikg9YjD7FN8MdVZiSPLJoD9q4rEAo7h4gPO5C05f9YXXAJiD676vao5RD7/0P
	 6b2I06kakSLtqHiIVsXK1xLnqtoZIM0NYg0stsljMTGNuz1qSxzXM7Gmeq+LFVzZr/2kA
	 WQLjhuTQGkqfPEqhvmB94fSwKyLb/FDTWBWKgbC0qkMTdk0yS5lk3aPTxYaHoSfmTNJ/W
	 J62cs/OKtGgOkGcuYbtGUG4zOEPyTkEAQB8gIOdmroZV3VegJHfSyLMa8T1x7DJ+zKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PbpmTy0H;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44ED606A322
	for <oe-kbuild-all@lists.linux.dev>; Fri,  4 Dec 2026 09:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E44ED606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PbpmTy0H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796375708; x=1827911708;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=hWu+waeEkxGzzTqBPWQlTD/IYzAeNN4DKq66B/EzfbI=;
  b=PbpmTy0HdgIOi/ip15Wl07+DuNyCZ+Jz1D5JevEl7INA5zBn4C1yeyEM
   Hg62SPeACQY22b9jmz8hlgEz46nyMxCL9Xbg2xkF3QOa1njS3efwdykft
   9reCrqf+OoGQawnc60mPvavfaZNS4JARVGoFkmcJBSbi7OIdXnVm1BbRQ
   qr8T1060KLO1G5QI+c11/KnxVO9zQ2gr5XMI2O3ofIgr9X09jxCTO3WkY
   Re9G4wmrqhFmwx0JGGQs6khkkI2RO1ZAI0VaCRKBxA2opb5RhBRFOkqzu
   lWCjmVpNoCh5UtNmrXYE4tC2TLUyE3wUz4/+Q944p9bnAiWIgtOfrSQN9
   w==;
X-CSE-ConnectionGUID: 9O/tVP/nRv+r346ip4heEQ==
X-CSE-MsgGUID: ccBOw6bCQL+oHNzgo+SyOw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5353095"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5353095"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:15:08 -0800
X-CSE-ConnectionGUID: PNMWIha3QMqfTN60ARLKCQ==
X-CSE-MsgGUID: +Y0fakf+RW+oBKL7Kh+/6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14327043"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.252])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:15:06 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id D0B55121B3F;
	Fri, 04 Dec 2026 11:15:04 +0200 (EET)
Date: Fri, 4 Dec 2026 11:15:04 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Lachlan Michael <Lachlan.Michael@sony.com>
Cc: kernel test robot <lkp@intel.com>, oe-kbuild-all@lists.linux.dev,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	Ricardo Ribalda <ribalda@chromium.org>
Subject: Re: [linux-next:master 5015/14229]
 drivers/media/i2c/imx908.c:1142:9: sparse: sparse: Initializer entry defined
 twice
Message-ID: <axKEmHTnWYal8Co2@kekkonen.localdomain>
References: <20261203130615.auFEmXkI-lkp@intel.com>
 <a8041291-ded3-4042-a960-7aff3cf1c0d8@sony.com>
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
In-Reply-To: <a8041291-ded3-4042-a960-7aff3cf1c0d8@sony.com>

Hi Lachlan,

On Fri, Dec 04, 2026 at 11:43:56AM +0900, Lachlan Michael wrote:
> Hi All,
> 
> On 12/3/2026 9:07 PM, kernel test robot wrote:
> > sparse warnings: (new ones prefixed by >>)
> > > > drivers/media/i2c/imx908.c:1142:9: sparse: sparse: Initializer entry defined twice
> >     drivers/media/i2c/imx908.c:1143:9: sparse:   also defined here
> > 
> > vim +1142 drivers/media/i2c/imx908.c
> > 
> >    1140	
> >    1141	static const struct of_device_id imx908_of_ids[] = {
> > > 1142		{ .compatible = "sony,imx908" },
> >    1143		{ /* sentinel */ }
> >    1144	};
> >    1145	MODULE_DEVICE_TABLE(of, imx908_of_ids);
> >    1146	
> > 
> 
> I believe this is a sparse false positive. Lines 1142 and 1143 are two
> separate array elements (the match entry and the sentinel) of a standard OF
> match table, with no duplicated designators.

I was wondering, too, where that warning came from. I guess we can ignore
it for now.

Also cc Ricardo.

-- 
Regards,

Sakari Ailus
