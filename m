Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798773395;
	b=BmaG5nyrwbN22vFPIPxcAGO0eC9PBuw0L+uYDU9itRf8n3gk84O15wSvHu4IJVkqFiXW
	 4Z3AcfdpkNSig/MsU1JZAwbQEdQru1J2fQGUTFaVe/xXrtL9mE+XFqIntZKnQfsojse1x
	 e9Y6v8qF33T6QKUAOctr7DFfxbbkDjvzM/12K+jR6TE9bDnl5hLaZtzkashDdWn5J2pib
	 pKuixwQAgLlZWc6ueSu2YQldGyqzklC/UflhrP9C+X8c8LW0b2WyfBDCd/vYb9XSMDhiy
	 cTCaD/GwNqESsn+TySQemxdwEYJejHPSU6ZgVeqqzzcOhWlb3QNZp7cYc3ii+B/jRsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798773395;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=sFJGqNbJpIjouYZXnxsJ2Oggld6UIuvzNTDYQM2V224=;
	b=OUY0GV1MrL7yMEYltncUD6Bm39mZv3PUEEdLQnnZsvoL8gfkmYWZB+ksVDXdZROiZJXA
	 E4MgXwKjZA5V6ra58r4L5rY7WZRcIzE+N4btdWfPbWdG5UGwrEUdoB1c9g7PpxTV2P2Sv
	 10N144VFvF54X9vwM/Uwv0LiVBGoHBhG8HZJX2v3SnttTQMAm9rkgkrCkb77677youtcA
	 aYyvsMu/osTMFUQkkttoAqr7GwVPZK8s/+WEyy3i+j01cMC+KnQAzlni3h3GtzDN361rd
	 WfAGSbP9DZqLDJMteG5S7uA3nWR7XuIReBQ4F5MkSBR91LjNn9qEeTVZ1rSnMBnNqHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WqzmFya8;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AB0606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 03:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16AB0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WqzmFya8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798773395; x=1830309395;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=sFJGqNbJpIjouYZXnxsJ2Oggld6UIuvzNTDYQM2V224=;
  b=WqzmFya8OMhgqj45jFBQOKByBPwh5EFaA+hUBsGJt3IWSs+48RI1Oorb
   M2B+VkPnlnQ5SrZzqfFeupnQsSrHXS3g1BpasM3kLhGWNc8h8t+yRyZga
   5gjooTuq3PSSyS3+1BDWhtBZImdwSOkoUIFYn+JcRZYzcb9uWqGTfD3kN
   Ti4UVtpuGAxoMcnwmH1MRvdBPRH/i+vq8PMqUH1iaWRSk2Bzn329nyRIm
   hB+FPcdew6XPegig9g6Jjqg7KYlGoPlrgIqtfa6C0UZaTQPl0FbqowYJ3
   28uT6nU5LuLZSlRiWpDvTycqrF/7RK+Zf07+oZR9JIfRgRMJXQ74GchjM
   g==;
X-CSE-ConnectionGUID: JS3e10/LSCuVFGx3RyRLcg==
X-CSE-MsgGUID: G5BU0GFARTW4lba0zaE3fw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7595660"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7595660"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 19:16:34 -0800
X-CSE-ConnectionGUID: H6ZZhy9gSLe5p5LwxTrxQg==
X-CSE-MsgGUID: RxXKo4TgSOmghfIfDvm7oQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="18188574"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 31 Dec 2026 19:16:33 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjT83-000000000mZ-0P6A;
	Fri, 01 Jan 2027 03:16:31 +0000
Date: Fri, 1 Jan 2027 04:16:22 +0100
From: kernel test robot <lkp@intel.com>
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: Re: [RFC net-next  4/4] net: phy: Add driver for Motorcomm Quad
 2.5GbE phy
Message-ID: <20270101041348.NbANdKT5-lkp@intel.com>
References: <20261231091050.539312-5-kyle.switch@motor-comm.com>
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
In-Reply-To: <20261231091050.539312-5-kyle.switch@motor-comm.com>

Hi Kyle,

[This is a private test report for your RFC patch.]
kernel test robot noticed the following build warnings:

[auto build test WARNING on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Kyle-Switch/dt-bindings-net-Document-Motorcomm-YT8824-PHY-package/20261231-171047
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261231091050.539312-5-kyle.switch%40motor-comm.com
patch subject: [RFC net-next  4/4] net: phy: Add driver for Motorcomm Quad 2.5GbE phy
config: x86_64-randconfig-2105-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101041348.NbANdKT5-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101041348.NbANdKT5-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/net/phy/motorcomm.c:791:1-20: ytphy_read_top_ext() asserts &phydev->mdio.bus->mdio_lock is held but lacks __must_hold(&phydev->mdio.bus->mdio_lock) or __must_hold_shared(&phydev->mdio.bus->mdio_lock)
>> drivers/net/phy/motorcomm.c:812:1-20: ytphy_write_top_ext() asserts &phydev->mdio.bus->mdio_lock is held but lacks __must_hold(&phydev->mdio.bus->mdio_lock) or __must_hold_shared(&phydev->mdio.bus->mdio_lock)

vim +791 drivers/net/phy/motorcomm.c

   779	
   780	/**
   781	 * ytphy_read_top_ext() - read a PHY's top extended register for YT8824
   782	 * @phydev: a pointer to a &struct phy_device
   783	 * @regnum: register number to read
   784	 *
   785	 * Returns: the value of regnum reg or negative error code
   786	 */
   787	static int ytphy_read_top_ext(struct phy_device *phydev, u16 regnum)
   788	{
   789		int ret;
   790	
 > 791		lockdep_assert_held(&phydev->mdio.bus->mdio_lock);
   792		ret = __phy_package_write(phydev, 0, YTPHY_PAGE_SELECT, regnum);
   793		if (ret < 0)
   794			return ret;
   795	
   796		return __phy_package_read(phydev, 0, YTPHY_PAGE_DATA);
   797	}
   798	
   799	/**
   800	 * ytphy_write_top_ext() - write a PHY's top extended register for YT8824
   801	 * @phydev: a pointer to a &struct phy_device
   802	 * @regnum: register number to write
   803	 * @val: register val to write
   804	 *
   805	 * Returns: 0 or negative error code
   806	 */
   807	static int ytphy_write_top_ext(struct phy_device *phydev, u16 regnum,
   808				       u16 val)
   809	{
   810		int ret;
   811	
 > 812		lockdep_assert_held(&phydev->mdio.bus->mdio_lock);
   813		ret = __phy_package_write(phydev, 0, YTPHY_PAGE_SELECT, regnum);
   814		if (ret < 0)
   815			return ret;
   816	
   817		return __phy_package_write(phydev, 0, YTPHY_PAGE_DATA, val);
   818	}
   819	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
