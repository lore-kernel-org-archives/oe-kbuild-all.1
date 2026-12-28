Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490015;
	b=SClYoY4WJhzlLlF7/1CDmbR7kkXq3qpHMbRF7fLBh//Ym6XmXTX9TJ8kg5mDSeFdzBRj
	 ykj4jiHj5hDiZQcr3dINWKMUCfu6fUUgisEjRF+4xHa2O9kD9WkawjPW5XYeDpmZaRhFy
	 zpBWFuD9+929+WdDnHqWFFUqSm0QQYQbTB2JdtrLDDZ+VFRLwrzl+Xu+hpvQrcMjUpe4L
	 4ult0Mpzz9YqZtvOvxHW0+2ntdVjVGajOdrT63au9SRMDaGjICecr5jh+Z0APsyW7VJ3d
	 Ee9suQpq229uKVS5HuQqeYupTIDnRlaDbA0/Am5o1vwOUbnX9mO4KW7EyVBCibknTYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490015;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=oUXIYSbbPXo6MxSsD37zwtR9b7+Hul+Xjlji1aJ0gC8=;
	b=jEehkLwm3B1cCNOOXjdpB3gz3IdOZS2GFuxGOGyOx26ra2Gatkvfk2Q6Mvi2nKsJcr5t
	 SrsAqoUBKWpZZOWEfNelU05kaiDgWHZgb48ErGv7DpBHhkPzsaFYcF9za/5R3OKM5ZUmO
	 H8thFq4seKy+jNpkOezkFdc3HArs0As5B7tLcM5T/e9btcbMlimOULLN3NvDAV5jRj7X7
	 Gs7pXbkH0V/Npugms3B3LCvVpboqTBCTqOXwX95n3jxtW30j7gGTUE+xllYjlDiSMZA4g
	 8oRVGax81FamARMNwDU45wZUi7ro2/mZM2pbeQeFkvozEj4UEhn89+p4r5CoQ3Dhn0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i0aMV+m9;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C43C606A335
	for <oe-kbuild-all@lists.linux.dev>; Mon, 28 Dec 2026 20:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C43C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i0aMV+m9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798490015; x=1830026015;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=oUXIYSbbPXo6MxSsD37zwtR9b7+Hul+Xjlji1aJ0gC8=;
  b=i0aMV+m98+F7wXHC7DsGpzcZadtpp23/p+9nM5tIXp1dnv/dmiAZ69Hm
   /WKULWYzXb2ecpnQNaId/FnSY3XbAWK7qJg9oYgCd6jEx3V/g6OWXnl82
   DU3sXi//Vi4PW66uDVGeAtXWITboTbdNsj0rSMcvL+tWJqch+prdJ8t+S
   kr6SFLzLLVEJDTS891407BwHo0CN7ZnRT6rlYK0ws7TVcr3lEZvje3oC2
   36hIssI/a/0I9SZp0CfbTADhPDB1TYYgT2AzZyGsHKJjbGmnQTs8j62E9
   ORNoXJwrm29ssn0aHd8lVu5roAYO6Ol4ReXvWYhn/qBUtmYZ34Syz2eoa
   w==;
X-CSE-ConnectionGUID: uLFPJBgVT0+5CuNv5MSZdw==
X-CSE-MsgGUID: UmpFeZ3pSGW+b7NcW6hzVw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7390191"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7390191"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 12:33:34 -0800
X-CSE-ConnectionGUID: Ttf6C4kDT7S4FTBnroWQzw==
X-CSE-MsgGUID: zhq+he1ESuWkMQa8P1Uejw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="22028115"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 28 Dec 2026 12:33:32 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiHPO-000000003s5-0Y8J;
	Mon, 28 Dec 2026 20:33:30 +0000
Date: Mon, 28 Dec 2026 21:32:44 +0100
From: kernel test robot <lkp@intel.com>
To: "Stefan =?utf-8?Q?D=C3=B6singer"?= <stefandoesinger@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [stefandoesinger-zx297520:myrtl8192es 54/136] checkpatch:
 WARNING:BLOCK_COMMENT_STYLE: Block comments should align the * on each line
Message-ID: <20261228212234.nSMhq6Ar-lkp@intel.com>
User-Agent: s-nail v14.9.25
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

tree:   https://gitlab.com/stefandoesinger/zx297520-kernel myrtl8192es
head:   f60b61cf4f2a5944a75f7932ca056f1579b2658c
commit: 3e114a3d6fe635b3e8869bb903540acb4d8638a4 [54/136] zx29 mailbox part1
reproduce: (https://download.01.org/0day-ci/archive/20261228/20261228212234.nSMhq6Ar-lkp@intel.com/reproduce)

# many are suggestions rather than must-fix

WARNING:BLOCK_COMMENT_STYLE: Block comments should align the * on each line
#40: FILE: arch/arm/boot/dts/zte/zx297520v3.dtsi:510:
+		/* There are more mailboxes, but only these two seem to generate IRQs on the
+			* main CPU. The registers run from 0x1302008 to 0x13023c8 and then repeat.

WARNING:BLOCK_COMMENT_STYLE: Block comments should align the * on each line
#41: FILE: arch/arm/boot/dts/zte/zx297520v3.dtsi:511:
+			* main CPU. The registers run from 0x1302008 to 0x13023c8 and then repeat.
+		*/

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
