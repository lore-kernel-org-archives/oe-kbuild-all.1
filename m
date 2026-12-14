Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232262;
	b=AjbkuoxApiDKtKsdYj5qjb/WJ3uMB9RIQ+Pa0ebZOc5g8ZIA8WYSdwm6NpPRkLPLWVuh
	 LuGIHcCWmMHxLlAYL5CQnqFGgifSkHHbMSCM0HyC7EclIPFdkOWrBSbw4KJ2wOYb6IeuE
	 H3L3RTZoylWIi17xi4RguzmFCTcaWJLUAZLMNEWTa97y8t/6Ep0MK6hYWBlv2T0i3W7K2
	 MSVGot/hi/EpQSnMzzHE2hL6s4eJwAodkrTWWSEO9F4/DLx2dy9eM8Z81oL0Ge51SHMiY
	 FbHqIuEFUQ7ea3LoSnrjhtlhW8cB00+cGkXgMJdf1isk9UOH61fy5DSe+GUz1MYSNXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232262;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rpTohBHr9Acc4o1dKLa8iEIxul95IzP9O0+wbCgA7Ak=;
	b=VUZRC37+4/9lBf6/RBfiEk4yDTQg5/2LgoHg2p7YWn4/J1rPAgJGRtvSzh2I1w6RJqKW
	 c7X/jOt7xGK1HGtwINzxEiOrgPJflW15OZADcD3a6BIGPSE17LClvKWTle5X7/U1WjVRu
	 VOpEJ0lHrX69WA/i4s6LkUPS7qynh2PAyCxa6nGPGrFW9I4K1hFDUx3BJuj1GoQ2kYwXJ
	 1sqO5j1ZlrDHz2hBTPmE75byPlGcQqrIglW2PZjlDf2uT0+jS8VPdwU4VOBZGWd6FjA5N
	 S5hy2KeH4rQt6Do6agPNuLzDVxlVt4d1KK9sWr0JQ6eeSN1s6JSjUmp93CIJ1r9yFqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SkSiknzm;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9B0606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 07:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C9B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SkSiknzm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797232262; x=1828768262;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=rpTohBHr9Acc4o1dKLa8iEIxul95IzP9O0+wbCgA7Ak=;
  b=SkSiknzmABaxMFQqkITwxi2w942IKXtwXtUzaDJUI5FF26IPBut6alX0
   YOGBPlFMMNk0SfkbtGs7rINJ6IoSFE1uV9RICLp4CPs7s0J2i+06pk7bO
   I3OhYjd4NSFUjT5PXvfpP9XdFN0PL469Jf8Z7VxAeMAte8fJqF2hcliLh
   0O6R2ZATBiu8dcGIWl8IFU6PcLAiN750a8jhOpouA8IC+tuYRw6Zo1re2
   qBA/WLNJk8RIyjY3q81UIE7dRtAhxGk7koJwhMrCfNIgIhDPF3zM8aaNW
   Jhp82n0eFsyOhA9JSVcBVCOT0ut15+l27jpiBWJFzUx5d9LvMGt3Offzt
   Q==;
X-CSE-ConnectionGUID: ziFtLRAsTu6UJeJDamN+LA==
X-CSE-MsgGUID: 7njmomyNQvyNzokKbkavbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6159546"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6159546"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:11:01 -0800
X-CSE-ConnectionGUID: Br0ayG9wQImcNo0kqMM4og==
X-CSE-MsgGUID: ScxCQ6RSTHyyJg8QOpr74g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18185899"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 13 Dec 2026 23:11:00 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd0D4-000000002oX-1JXk;
	Mon, 14 Dec 2026 07:10:58 +0000
Date: Mon, 14 Dec 2026 08:10:21 +0100
From: kernel test robot <lkp@intel.com>
To: Karthik Poosa <karthik.poosa@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [linux-next:master 13364/20321]
 include/linux/device.h:253:33: error: 'dev_attr_tjmax_fan_control_enable'
 defined but not used
Message-ID: <20261214080353.fC1nHhvW-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git=
 master
head:   b9e6e52465c9671bf006314041a9f8fd5277f9b1
commit: 6cd31c727241a30163081afaa736a5066d331a1e [13364/20321] drm/xe: Expo=
se tjmax_fan_control_enable device sysfs
config: x86_64-randconfig-2007-20261214 (https://download.01.org/0day-ci/ar=
chive/20261214/20261214080353.fC1nHhvW-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261214/20261214080353.fC1nHhvW-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214080353.fC1nHhvW-lkp=
@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/gpu/drm/xe/xe_device_sysfs.c:6:
>> include/linux/device.h:253:33: error: 'dev_attr_tjmax_fan_control_enable=
' defined but not used [-Werror=3Dunused-variable]
     253 |         struct device_attribute dev_attr_##_name =3D __DEVICE_AT=
TR_RW(_name)
         |                                 ^~~~~~~~~
   drivers/gpu/drm/xe/xe_device_sysfs.c:256:8: note: in expansion of macro =
'DEVICE_ATTR_RW'
     256 | static DEVICE_ATTR_RW(tjmax_fan_control_enable);
         |        ^~~~~~~~~~~~~~
   cc1: all warnings being treated as errors


vim +/dev_attr_tjmax_fan_control_enable +253 include/linux/device.h

56e733f78c2230 Thomas Wei=C3=9Fschuh   2026-05-12  222 =20
cd00bc2ca42705 James Seo          2023-05-08  223  /**
cd00bc2ca42705 James Seo          2023-05-08  224   * DEVICE_ATTR - Define =
a device attribute.
cd00bc2ca42705 James Seo          2023-05-08  225   * @_name: Attribute nam=
e.
cd00bc2ca42705 James Seo          2023-05-08  226   * @_mode: File mode.
cd00bc2ca42705 James Seo          2023-05-08  227   * @_show: Show handler.=
 Optional, but mandatory if attribute is readable.
cd00bc2ca42705 James Seo          2023-05-08  228   * @_store: Store handle=
r. Optional, but mandatory if attribute is writable.
cd00bc2ca42705 James Seo          2023-05-08  229   *
cd00bc2ca42705 James Seo          2023-05-08  230   * Convenience macro for=
 defining a struct device_attribute.
cd00bc2ca42705 James Seo          2023-05-08  231   *
cd00bc2ca42705 James Seo          2023-05-08  232   * For example, ``DEVICE=
_ATTR(foo, 0644, foo_show, foo_store);`` expands to:
cd00bc2ca42705 James Seo          2023-05-08  233   *
cd00bc2ca42705 James Seo          2023-05-08  234   * .. code-block:: c
cd00bc2ca42705 James Seo          2023-05-08  235   *
cd00bc2ca42705 James Seo          2023-05-08  236   *	struct device_attribu=
te dev_attr_foo =3D {
cd00bc2ca42705 James Seo          2023-05-08  237   *		.attr	=3D { .name =
=3D "foo", .mode =3D 0644 },
cd00bc2ca42705 James Seo          2023-05-08  238   *		.show	=3D foo_show,
cd00bc2ca42705 James Seo          2023-05-08  239   *		.store	=3D foo_store,
cd00bc2ca42705 James Seo          2023-05-08  240   *	};
cd00bc2ca42705 James Seo          2023-05-08  241   */
a7fd67062efc5b Kay Sievers        2005-10-01  242  #define DEVICE_ATTR(_nam=
e, _mode, _show, _store) \
56e733f78c2230 Thomas Wei=C3=9Fschuh   2026-05-12  243  	struct device_attr=
ibute dev_attr_##_name =3D __DEVICE_ATTR(_name, _mode, _show, _store)
cd00bc2ca42705 James Seo          2023-05-08  244 =20
cd00bc2ca42705 James Seo          2023-05-08  245  /**
cd00bc2ca42705 James Seo          2023-05-08  246   * DEVICE_ATTR_RW - Defi=
ne a read-write device attribute.
cd00bc2ca42705 James Seo          2023-05-08  247   * @_name: Attribute nam=
e.
cd00bc2ca42705 James Seo          2023-05-08  248   *
cd00bc2ca42705 James Seo          2023-05-08  249   * Like DEVICE_ATTR(), b=
ut @_mode is 0644, @_show is <_name>_show,
cd00bc2ca42705 James Seo          2023-05-08  250   * and @_store is <_name=
>_store.
cd00bc2ca42705 James Seo          2023-05-08  251   */
ced321bf915153 Greg Kroah-Hartman 2013-07-14  252  #define DEVICE_ATTR_RW(_=
name) \
56e733f78c2230 Thomas Wei=C3=9Fschuh   2026-05-12 @253  	struct device_attr=
ibute dev_attr_##_name =3D __DEVICE_ATTR_RW(_name)
cd00bc2ca42705 James Seo          2023-05-08  254 =20

:::::: The code at line 253 was first introduced by commit
:::::: 56e733f78c223032368e500af58402840a56e243 driver core: Add low-level =
macros for device attributes

:::::: TO: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
:::::: CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
