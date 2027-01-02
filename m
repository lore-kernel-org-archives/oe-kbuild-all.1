Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798875065;
	b=n7hJnwWzjL+EoEOYIpcbIRmogZ2ahE5ghFPOcA2KeNWr+5FAPfQsrVOUAC/4S/dTsOBL
	 OxeLILZGi3rIjBPf7kdKBbR0bzpJaQssYywbsucW1xYPbWAIRz693AV/sm/9rOs7mOKOn
	 8H4guTRxMkELCaDXzOuoDAInKlqkRGJviIM0OIZuahLNXmqYJQRPMhtUF3O/CflQileww
	 Dcmo+cS5CeUf5NjcM/wimlaRPzJ23lNqlB5hl/oJGvBZ3W3YcXOG/qitnoeGAmuGovF3H
	 BlCDAp/ZFb2lD4Q51ySlo7pLJLAq0os13nMZ3dVL5mZswpm3kczBWJK+Cr12rbkbMQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875065;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=qcqsd4/WgaFl/eAJMZeUPOeGNdpdYtWeYwzRB3Vezu4=;
	b=gjSs6jgdVpd9c7/kPw5XiV6eG1ZsIKrlNSs4Vi4Oy5840bB0lUCx+/L4/mrDyu30Uwiy
	 jTKprAgZIQD5BaoZeed2u1EZ2MDrPFgBGys+V0l1SBxAJBd+5qaShU2qwaHCLNumVPc/i
	 hzTejsOLAjpy9Cj9fuQgP8Sqz7lAxi/gZVgPSTV1VJo6HEcPZ/2m5GFPB71H4NCUH3TXY
	 ZwFcWw17kQDaMOx9sxQLF1IpVcFwy/w0NrNjjwDWfOGjMxDl2fiFidqWrXGjkI3luwckT
	 +s99JsstAiviBfPCY5jzcW4GjHffNsJlkWalwolag/lVok0e1Ino+aedaCMYU6CmJmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iPFgST1e;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E90F2606A683
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 07:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E90F2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iPFgST1e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798875064; x=1830411064;
  h=date:from:to:cc:subject:message-id:mime-version:
   in-reply-to;
  bh=qcqsd4/WgaFl/eAJMZeUPOeGNdpdYtWeYwzRB3Vezu4=;
  b=iPFgST1eqfyWpA9XlB0yUHAZfbhSWwGUMnoNsp1ow9PUqT6jUVfIqbws
   lcEbQchr+dHJ89PLQnPiE/xYtSx7dVGKMP56VemKvErH/MUWHCGGOys3i
   dMweHTqm2n4/ZX3ko/fJ9WbrH0Q7TOCQicHLIyFY264s8mAarySPoMXnD
   sjyzZqjtbZBYGjhE47zoHcTScIT+tcNRD7CXuQrTGv8kNrqJYNRGISA+Q
   YvczkOn6b584RNM9mZVg/QZXtd8MHmsyP9i/pFIsp9H4C5jwn2b/x7qdp
   7A/68BNx0ZDNP9OQAAjk25zxhw0GTv7rzGt7QeI+rv4TIdlA1bCMRJnhd
   g==;
X-CSE-ConnectionGUID: 2T1UzhxsSgyxtqZ3Px59fw==
X-CSE-MsgGUID: gkak9P5jSIWMelvS6mw+VQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7837910"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7837910"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 23:31:04 -0800
X-CSE-ConnectionGUID: Up0U9jA1SKyNAyk1CGOzbQ==
X-CSE-MsgGUID: 8aFmUSE8Tc2nxRSIZpWpuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21040765"
Received: from lkp-server01.sh.intel.com (HELO 037ba506300c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 01 Jan 2027 23:31:03 -0800
Received: from kbuild by 037ba506300c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjtZs-000000004UT-1XuG;
	Sat, 02 Jan 2027 07:31:00 +0000
Date: Sat, 2 Jan 2027 15:30:17 +0800
From: kernel test robot <lkp@intel.com>
To: Daniel Owens <dowens@arescorporation.com>
Cc: stable@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: Re: [PATCH 6.1-6.18] caif: fix stack buffer overflow in
 cfctrl_link_setup()
Message-ID: <aziniQi5CNpoP63c@468179ee2278>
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
In-Reply-To: <PH1P110MB1363BC312A6C12075DF219C6DA2DA@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>

Hi,

Thanks for your patch.

FYI: kernel test robot notices the stable kernel rule is not satisfied.

  Patch:   [PATCH 6.1-6.18] caif: fix stack buffer overflow in cfctrl_link_setup()
  Found:   stable@vger.kernel.org is in To, for a stable kernel
  Missing: the mainline commit ID in the commit message

To fix, pick one:

  a) Already in mainline: put one of these lines above the commit text and
     send the patch again

       commit <sha1> upstream.
       [ Upstream commit <sha1> ]

     If the backport differs from the mainline patch, say why.

  b) Not in mainline yet: submit it there first, with this tag next to your
     Signed-off-by

       Cc: stable@vger.kernel.org

  c) Only stable kernels need it: say why in the commit message, for example

       [ Stable-only: <why mainline does not need it> ]

Rule: https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html#option-3
Link: https://lore.kernel.org/r/PH1P110MB1363BC312A6C12075DF219C6DA2DA@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM

Please ignore this mail if the patch is not relevant for upstream.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki



