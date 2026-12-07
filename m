Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632781;
	b=klrFOO0r/V/7bepqbYU6xyBvhg7oqtB/riYJk9tQ1MfF9guVPz/G3sNW5rsLVaXV5coV
	 meLw9t+H4pJb55EeENDQQwd9o8gc8k2PekB4ZKDA/WmEY4eW0vV7CeoV7BBv+2sOQkdMB
	 8YYuNi86xKfDnkVyauYyJWleGeFGN9zGJ7bOa4CEE3pXme+7rRvL+D9T758bMjEn7Vhb+
	 Q4ptvW336sUULlGXZsRT4aLEy5riESd4n8nwx4JAc/B7OR7ziRKc7EguO+ctszs+scO9B
	 9JJk1yq/JkpQIJw6c2W4wKcjquarYchYuVaHoCdmdcaLz0ySrYjSfQ4i5vNOiEP6oPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632781;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9ee5ingu46ej1yk0gR0w8BXLLXuguyUhZTj7Gskw8jA=;
	b=I78X62/Xwta/zWF66Vi0Zr/5uRYOB/Kl8skmN+Hlvqp6ePOr3VORM4nkXOINnHK4luII
	 JJN4cbxlqy1J9naSQhgx+kmJEB45QkTItxO2RrgpgvsyNtQblpW2DrwL2NUg5V74WO8By
	 ma4TdDtzuuRdzG3yoDR2rDRPNSi5alYDmpF7t4UggHLPXiYlwtI2P8Q3akftWwZ+3z6Ft
	 dD2UclDiNczLDEtl99DBHlpA60GUSP6B2hjzcEs5rY6kb2+tKOwoHD5nWvOBAqoE1mwez
	 dGhlHlitvNLBV3Tm8EVrHoxKpT0jssXayXYKdoedVZxwUBC/OzpGgRZXarLYJS+y7gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mT2Pf5vh;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A9AA606A324
	for <oe-kbuild-all@lists.linux.dev>; Mon,  7 Dec 2026 08:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A9AA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mT2Pf5vh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796632780; x=1828168780;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=9ee5ingu46ej1yk0gR0w8BXLLXuguyUhZTj7Gskw8jA=;
  b=mT2Pf5vhS3eqNo6Z2K+kU8V5RmmHdqP7dYihuFrZMc8cBX70nIKj2USj
   yYzNk9E7VuNAZEpSTcsnmVH0oFprbed5hHXgX5GaysZjlPgpwvb2UPSaU
   poVjIoIfRoMUsTWTGwjUDhIRskzlgXPzWitt9v9714B7E5glwiZAhqvmU
   7pzcnDeEg/T6R278aqhQEDssMTrRrG7hwrty6Fe9UQ23UJ4i4TaxIr0z3
   uFn7ccgxQA1+XBfY73GuKPgfz99YgUjUSO7ZzS9PXGQ/yMYBmk7JLst3o
   cipAjj0Amz0KXrS7wTr3GkQU4K1e6XJhXlbdeJGMFGMFNXBs/JUQ9dQo2
   A==;
X-CSE-ConnectionGUID: G7N2NqC3QBOvJu1GF5+rBQ==
X-CSE-MsgGUID: mV2cMwwPT4GAIlIdLfk+xw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5389964"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5389964"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:39:39 -0800
X-CSE-ConnectionGUID: l5gJfHYLQW64KYe7v9RFgA==
X-CSE-MsgGUID: 99n75Q26T2mtEcHg38FpVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14687219"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 07 Dec 2026 00:39:38 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaUFz-000000005QA-2X3W;
	Mon, 07 Dec 2026 08:39:35 +0000
Date: Mon, 07 Dec 2026 09:38:49 +0100
From: kernel test robot <lkp@intel.com>
To: "Ilpo =?utf-8?Q?J=C3=A4rvinen"?= <ilpo.jarvinen@linux.intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-pci@vger.kernel.org,
 Bjorn Helgaas <helgaas@kernel.org>
Subject: [pci:resource 23/31] drivers/edac/i82875p_edac.c:293:17:
 error: implicit declaration of function 'pci_bus_assign_resources'; did you
 mean 'pci_bus_claim_resources'?
Message-ID: <20261207092922.9M12Bv7u-lkp@intel.com>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git resource
head:   f3e72ae65605707d433fa96e87afc3594eafe7a1
commit: 970e8e3c8ee834ff713fabc71dc1d3ac3cf7708c [23/31] PCI: Remove pci_bu=
s_assign_resources()
config: i386-randconfig-2105-20261207 (https://download.01.org/0day-ci/arch=
ive/20261207/20261207092922.9M12Bv7u-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261207/20261207092922.9M12Bv7u-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261207092922.9M12Bv7u-lkp=
@intel.com/

All errors (new ones prefixed by >>):

   drivers/edac/i82875p_edac.c: In function 'i82875p_setup_overfl_dev':
>> drivers/edac/i82875p_edac.c:293:17: error: implicit declaration of funct=
ion 'pci_bus_assign_resources'; did you mean 'pci_bus_claim_resources'? [-W=
error=3Dimplicit-function-declaration]
     293 |                 pci_bus_assign_resources(dev->bus);
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~
         |                 pci_bus_claim_resources
   cc1: some warnings being treated as errors


vim +293 drivers/edac/i82875p_edac.c

0d88a10e566d46 Alan Cox                           2006-01-18  268 =20
1318952514d565 Doug Thompson                      2006-06-30  269  /* Retur=
n 0 on success or 1 on failure. */
1318952514d565 Doug Thompson                      2006-06-30  270  static i=
nt i82875p_setup_overfl_dev(struct pci_dev *pdev,
466b71d58413a5 Dave Jiang                         2007-07-19  271  				stru=
ct pci_dev **ovrfl_pdev,
466b71d58413a5 Dave Jiang                         2007-07-19  272  				void=
 __iomem **ovrfl_window)
0d88a10e566d46 Alan Cox                           2006-01-18  273  {
1318952514d565 Doug Thompson                      2006-06-30  274  	struct =
pci_dev *dev;
1318952514d565 Doug Thompson                      2006-06-30  275  	void __=
iomem *window;
0d88a10e566d46 Alan Cox                           2006-01-18  276 =20
1318952514d565 Doug Thompson                      2006-06-30  277  	*ovrfl_=
pdev =3D NULL;
1318952514d565 Doug Thompson                      2006-06-30  278  	*ovrfl_=
window =3D NULL;
78d86a71de6ea7 Uwe Kleine-K=C3=B6nig (The Capable Hub  2026-05-27  279) 	de=
v =3D pci_get_device(PCI_VENDOR_ID_INTEL, PCI_DEVICE_ID_INTEL_82875_6, NULL=
);
0d88a10e566d46 Alan Cox                           2006-01-18  280 =20
1318952514d565 Doug Thompson                      2006-06-30  281  	if (dev=
 =3D=3D NULL) {
1318952514d565 Doug Thompson                      2006-06-30  282  		/* Int=
el tells BIOS developers to hide device 6 which
0d88a10e566d46 Alan Cox                           2006-01-18  283  		 * con=
figures the overflow device access containing
0d88a10e566d46 Alan Cox                           2006-01-18  284  		 * the=
 DRBs - this is where we expose device 6.
0d88a10e566d46 Alan Cox                           2006-01-18  285  		 * htt=
p://www.x86-secret.com/articles/tweak/pat/patsecrets-2.htm
0d88a10e566d46 Alan Cox                           2006-01-18  286  		 */
0d88a10e566d46 Alan Cox                           2006-01-18  287  		pci_wr=
ite_bits8(pdev, 0xf4, 0x2, 0x2);
1318952514d565 Doug Thompson                      2006-06-30  288  		dev =
=3D pci_scan_single_device(pdev->bus, PCI_DEVFN(6, 0));
e7ecd891029356 Dave Peterson                      2006-03-26  289 =20
1318952514d565 Doug Thompson                      2006-06-30  290  		if (de=
v =3D=3D NULL)
1318952514d565 Doug Thompson                      2006-06-30  291  			retur=
n 1;
62456726d71504 John Feeney                        2007-05-08  292 =20
307d114441f905 Jarkko Lavinen                     2008-12-01 @293  		pci_bu=
s_assign_resources(dev->bus);
617b4157a5c82a Bjorn Helgaas                      2014-05-30  294  		pci_bu=
s_add_device(dev);
0d88a10e566d46 Alan Cox                           2006-01-18  295  	}
e7ecd891029356 Dave Peterson                      2006-03-26  296 =20
1318952514d565 Doug Thompson                      2006-06-30  297  	*ovrfl_=
pdev =3D dev;
1318952514d565 Doug Thompson                      2006-06-30  298 =20
1318952514d565 Doug Thompson                      2006-06-30  299  	if (pci=
_enable_device(dev)) {
1318952514d565 Doug Thompson                      2006-06-30  300  		i82875=
p_printk(KERN_ERR, "%s(): Failed to enable overflow "
1318952514d565 Doug Thompson                      2006-06-30  301  			"devi=
ce\n", __func__);
1318952514d565 Doug Thompson                      2006-06-30  302  		return=
 1;
0d88a10e566d46 Alan Cox                           2006-01-18  303  	}
0d88a10e566d46 Alan Cox                           2006-01-18  304 =20
1318952514d565 Doug Thompson                      2006-06-30  305  	if (pci=
_request_regions(dev, pci_name(dev))) {
0d88a10e566d46 Alan Cox                           2006-01-18  306  #ifdef C=
ORRECT_BIOS
637beb697b8dc7 Dave Peterson                      2006-03-26  307  		goto f=
ail0;
0d88a10e566d46 Alan Cox                           2006-01-18  308  #endif
0d88a10e566d46 Alan Cox                           2006-01-18  309  	}
e7ecd891029356 Dave Peterson                      2006-03-26  310 =20
0d88a10e566d46 Alan Cox                           2006-01-18  311  	/* cach=
e is irrelevant for PCI bus reads/writes */
1dca00bd028e96 Arjan van de Ven                   2009-01-06  312  	window =
=3D pci_ioremap_bar(dev, 0);
1318952514d565 Doug Thompson                      2006-06-30  313  	if (win=
dow =3D=3D NULL) {
537fba28928c01 Dave Peterson                      2006-03-26  314  		i82875=
p_printk(KERN_ERR, "%s(): Failed to ioremap bar6\n",
537fba28928c01 Dave Peterson                      2006-03-26  315  			__fun=
c__);
637beb697b8dc7 Dave Peterson                      2006-03-26  316  		goto f=
ail1;
0d88a10e566d46 Alan Cox                           2006-01-18  317  	}
0d88a10e566d46 Alan Cox                           2006-01-18  318 =20
1318952514d565 Doug Thompson                      2006-06-30  319  	*ovrfl_=
window =3D window;
1318952514d565 Doug Thompson                      2006-06-30  320  	return =
0;
0d88a10e566d46 Alan Cox                           2006-01-18  321 =20
1318952514d565 Doug Thompson                      2006-06-30  322  fail1:
1318952514d565 Doug Thompson                      2006-06-30  323  	pci_rel=
ease_regions(dev);
0d88a10e566d46 Alan Cox                           2006-01-18  324 =20

:::::: The code at line 293 was first introduced by commit
:::::: 307d114441f905e4576871ff28d06408a1af1a7e i82875p_edac: fix overflow =
device resource setup

:::::: TO: Jarkko Lavinen <jlavi@iki.fi>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
