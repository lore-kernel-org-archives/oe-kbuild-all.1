Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857686;
	b=0J3GCO4tCwbDCAPs1vKAGp9qa8BsTeiN7ILbITKORt5ld3Ddpbg6NF5mDwALnh5373ct
	 uDSnStCi+pmZ040Y1bI62dAIxiedU00+attiCFwLkDzHpotXY5dvVqSy95XOoZOtxiTjt
	 CGXa94Bo8Ukk06NPJ5FsS7LVpW6Jc5ofFHAymO9wBnt2ztXhxY7IOCsM1r1FmsO9HIYjR
	 sUhcy/ts4H3CKymDjUam5R5EY6uo2CyNj5X7qsA5VUAEMHZXsIlMDLDQsjNsgqpPdKx5O
	 OPC+Q1VuDPuxk0A7Bjfmd/AImGV7aT/9WversfoUmmtxy5H15tJ16yMDvFIpi96OesQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857686;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=EAIw1OGjznXYin/bYmNwHbdxcvKApNZlSJz/GpDss/Q=;
	b=dPqVRK5yHRwRzH6YlJC8WUHmjr5HK8A8fEusI6eob+gR0DLPG0kWUXZQiwXxBIcaGsEz
	 zSHV50d8b6XZMGuuCoT7dYbIPwf1aYk3Kle3ePFFeAryKpFCeZSCB5WBq2gwsWD/612ug
	 eLsGURYbo5soPZx1re859XT35GAG9G1ZGYNh86Za2WQztR7a4TJeuoKatCjArUqOYvi2Z
	 1hn7f0eLbx8V7tFwK2nL19SwHVxDLLTd9Bzu9KFnKbX03Cm173jdMebC4NuGmjdQ6lEbh
	 6YFduh+5W7gikaLKjwAH73d0GK+dSUnecXIrw4KbCQWmXIPd1W8joE37Q744tzF6wXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PJ5BN3e0;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA8E606A333
	for <oe-kbuild-all@lists.linux.dev>; Mon, 21 Dec 2026 12:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBA8E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PJ5BN3e0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797857685; x=1829393685;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=EAIw1OGjznXYin/bYmNwHbdxcvKApNZlSJz/GpDss/Q=;
  b=PJ5BN3e0kAyozsjMeAG8wwiC10SpJ1PkyxoLwnNfWVhpASVDNbtWm/sN
   h7Ry5Ph1YMx1CC3J0DKVHx+Gy3bvhoHOFF0lgkPUjHs6e6cUnvyv8QeKa
   eq6JYz5VtFnps0smn1PFAQxzOepsZ4RGKDwRJ0jUz0H+F5tli4ScVeqrZ
   9e450WJ5WeDoda6YBodols0U/DzKLrjEQSKo6uuPSAjmYWMzwg0PXMKWZ
   hPfJlrok/fcI0Ve4/Gt3jKlhxv6e2bxwEN8XHE3LjdexUK5gEx/MkNbpO
   s00qwnksj9FPirPfDSDYFyQoGZZAB4ErNa6Bmrbr4XpKNftUV+JdTmHYF
   g==;
X-CSE-ConnectionGUID: 4DUafH0uSVqYi14cHdBeXQ==
X-CSE-MsgGUID: hEQi6bc7THuBHU0ZJg9jyg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6831623"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6831623"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 04:54:45 -0800
X-CSE-ConnectionGUID: zrsSeCY8ROGNgxNMe8JvVQ==
X-CSE-MsgGUID: Gg3TrgHqT+Ou7OlHNzXTSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18891509"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 21 Dec 2026 04:54:42 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfcuV-000000000P9-0WAF;
	Mon, 21 Dec 2026 12:54:39 +0000
Date: Mon, 21 Dec 2026 13:53:47 +0100
From: kernel test robot <lkp@intel.com>
To: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>,
	Sebastian Reichel <sre@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Hans de Goede <hansg@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	Purism Kernel Team <kernel@puri.sm>, Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
Subject: Re: [PATCH 5/5] power: supply: max17042_battery: Read the
 temperature from an io-channel
Message-ID: <20261221134828.im6phNma-lkp@intel.com>
References: <20261221-b4-max17042-v1-5-90ae61a26cc5@enser.io>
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
In-Reply-To: <20261221-b4-max17042-v1-5-90ae61a26cc5@enser.io>

Hi Erik,

kernel test robot noticed the following build errors:

[auto build test ERROR on 1c7085b7b1c1af7a491a7c8275f02acb853e4045]

url:    https://github.com/intel-lab-lkp/linux/commits/Erik-Peterson-via-B4-Relay/power-supply-max17042_battery-Treat-a-missing-platform-IRQ-as-no-IRQ/20261221-074825
base:   1c7085b7b1c1af7a491a7c8275f02acb853e4045
patch link:    https://lore.kernel.org/r/20261221-b4-max17042-v1-5-90ae61a26cc5%40enser.io
patch subject: [PATCH 5/5] power: supply: max17042_battery: Read the temperature from an io-channel
config: microblaze-randconfig-2200-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221134828.im6phNma-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 15.3.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221134828.im6phNma-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221134828.im6phNma-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/power/supply/max17042_battery.ko: symbol 'iio_read_channel_processed' undefined!
>> ERROR: modpost: drivers/power/supply/max17042_battery.ko: symbol 'devm_iio_channel_get' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
