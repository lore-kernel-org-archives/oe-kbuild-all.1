Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177284;
	b=Y8qQNtHkwbkEkw023I/ywWVHEH5i/8sBC7ZLZOSXZEjz5I+chztOZmekcyQMVokcKuun
	 +mURjYD3wtpxgEz5zJn/qW5+gMhehEdooZiytpPik6N47vbB6FECPLlwweMeQgOgBDh38
	 f+cO+3Sfdf2/xzE2+ApYXKWlCxn45h6t56wWRn+f+JKD4OkvBntn4DBTWHT44Ow6E36M4
	 yQ9+bpbbsTFK/npcZ5Aj8t2fpE47kd5a1E8XVOkXcN6zcviMmuc8F3AS5UBFdp2H8ZlEL
	 /ou+tDdLDOStumu+9LSY90bKX/z5pRMcdSfWaB5ISB6DKUQLiW3a3RDDIrapIjX9bqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177284;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8HhXQut5f9emH4T1AOh1Sq1xc7S6uh+76wBC5FxTEtc=;
	b=sp4HVWab72Z2HAKM1aMJ/GLzdqEFuNXK75DiWhUohWoM0Qfnbj5R0BEVB549wxuF49AT
	 77INU5ewhO2FIMr4O2IeqQaaBLIRzxSPufocbIxsSX8VrKUlOKF356bM5uqOE2SaiNi8+
	 ufKG84abWN7M1z+wXUhz2+DFLo0B6mmAJT8rORLjBzqnR1D8k22UX1FPrYQHvAIFEx89Q
	 TMcxXDDoQDskVCbk8p0MifT7wyih750IZ4lcoUC70UTwrxKRS8+mX85tKBMAW3BOh/9gu
	 ApQooFiQTQTfeYjTsPZa4W1QByGZNxJdE2iY1bjWz87NrEqlMsBBA2d0+WOZycdAlTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O1MW0sa5;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57871606A31D
	for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 15:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57871606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O1MW0sa5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797177282; x=1828713282;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=8HhXQut5f9emH4T1AOh1Sq1xc7S6uh+76wBC5FxTEtc=;
  b=O1MW0sa5d/z+qf5TpHKxmpitPqFoig8BCPDeL1zhUne7wDAfyPpxNQ7S
   XGgvPRkirb+kTid0ZWmQdkSiBettf37BmoiB/QlnaHhjb4NMiuOkuBctR
   j22U+PattDKlLKNdVUFXXw2W0q2o3w2XHtx655M2MwKsZxpvTwotAw3vc
   xZZKZNJJxlPKUvtKJuB6q8MhH0q1eGgmNAhP+jvqSn64suxDcmCXqE1sl
   9R/Rij68A1gCkSw6674TgRWv2bnF75vHpZhdcCvVdJ3w0E+aTmwQkB4aC
   wjUD4eVemcHz3MRyN13P53dHX7rLSmuRXAL/pakXCDuvlObcwXrluwfPL
   Q==;
X-CSE-ConnectionGUID: h9lLOy58QoahBmf25O/spw==
X-CSE-MsgGUID: IpdQ55x+SqyaxzMUY/sgTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6081872"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6081872"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 07:54:41 -0800
X-CSE-ConnectionGUID: vNo2AjY/ReKkjBtlTR4cXQ==
X-CSE-MsgGUID: l0Hy9VqjTxK1mPh+SwvJoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18047308"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 13 Dec 2026 07:54:38 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcluF-00000000EwF-1w7e;
	Sun, 13 Dec 2026 15:54:35 +0000
Date: Sun, 13 Dec 2026 23:53:40 +0800
From: kernel test robot <lkp@intel.com>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Matthias Schiffer <matthias.schiffer@ew.tq-group.com>,
	Vincent Huang <vincent.huang@tw.synaptics.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-input@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, Shujath Mohd <shujath@outlook.in>
Subject: Re: [PATCH v2 2/3] Input: synaptics-rmi4: Support drm_panel_follower
Message-ID: <20261213235002.Dtyz8HoM-lkp@intel.com>
References: <20261209-topic-rmi4_panel_follower-v2-2-726a9bfd2041@oss.qualcomm.com>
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
In-Reply-To: <20261209-topic-rmi4_panel_follower-v2-2-726a9bfd2041@oss.qualcomm.com>

Hi Konrad,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 9506959bd8b31926e29de94eb4edadf4ff2b1653]

url:    https://github.com/intel-lab-lkp/linux/commits/Konrad-Dybcio/dt-bindings-input-syna-rmi4-Allow-panel-property/20261209-180146
base:   9506959bd8b31926e29de94eb4edadf4ff2b1653
patch link:    https://lore.kernel.org/r/20261209-topic-rmi4_panel_follower-v2-2-726a9bfd2041%40oss.qualcomm.com
patch subject: [PATCH v2 2/3] Input: synaptics-rmi4: Support drm_panel_follower
config: x86_64-rhel-9.4-ltp (https://download.01.org/0day-ci/archive/20261213/20261213235002.Dtyz8HoM-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213235002.Dtyz8HoM-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213235002.Dtyz8HoM-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/input/rmi4/rmi_i2c.c:46 struct member 'panel_follower' not described in 'rmi_i2c_xport'
>> Warning: drivers/input/rmi4/rmi_i2c.c:46 struct member 'powered' not described in 'rmi_i2c_xport'
>> Warning: drivers/input/rmi4/rmi_i2c.c:46 struct member 'transport_registered' not described in 'rmi_i2c_xport'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
