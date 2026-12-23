Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798061261;
	b=d+sCQBeNhdDWQnug5OkRWZesc6mpmBaYf4F6z8WjlidbHJSgRCqS+rA+egyj9zYoaf4h
	 Gfx4L55690Hv0jpMceo69zG9sXkdLpEVj9JbgVHBgQmCEfDH+aCVL0vqu38R+xZ9hkM92
	 80P8rWKmT12q5+yJI/ruXYHVW/ly5B4PYr6IDgGc4GWIXGTYVskcbL7dqN0mh6yiPsmc3
	 NfpTfcGawD7I5cN6nJIYBapNrA3ToMEGiW3W45uqyFWfA0G7S8QB88OY+DWbx+sZVIw3x
	 XOT4Ty48BCzZ6V6bNdKtaVF4O4GBEdMYPTAR1QU3OeA8lMBAs5E+VT0P/kkILLbS7Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061261;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dwWohyc0fEL5KB9C9CsH6ixhhU7dPJaL5ByxpkiOHKw=;
	b=YiewQOzMfvXdTc2uCU4Vf0ir4wpHHPTc82yHabYGxiaOn8EWj7cpNhKXAjbMhJzmewoB
	 dqoylVyh6XSfULaF8CHU/SWrQC3UbtyTX0uIwFQXVT+kJ9BFgS8wQ+6qk2QZMiHncJUOv
	 j/swXNqZZXQg9ID6gOZNphkliFuIEgvY/ZYXg464bTy68J6pZgbGu+TkG9BmDUmPjdA34
	 r7o0PyF/mNdSFaP2xqasbB2hgfqBRmE3k5WRt70JudD8Twp51ie1MZeH0VpVPqy3LkQth
	 uaQ2aHODz+KVsA5qW3/i6EgEk+zlRxgSPAH9fsAtbt0Ci1YVNgZPHOOcotrRFWmtXZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BHvJKNO6;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6053E606A31A
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 21:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6053E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BHvJKNO6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798061260; x=1829597260;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=bEM3pBZzp3igaAVKXf3wyapODzANSjD2yNDw2fUrDks=;
  b=BHvJKNO6XOjmYIYWvVhIaZwseHPOD3f2g+DVqcsDsMRVGXMgvmhI7Hdu
   diNnnIMQXCmiYrMKx33diF3yj7PJmm5I++A13TbzINbEHe2fnIPYXuwgP
   9TbYM1etFy5AC++jMCMu8KYD/DjdXHdglr7DZpBtImvI/In88KFQDN3es
   Zk1cHFoAlbTQZJqsm1ormMBXyAhRx3ezu2zNYxb72E/5ETYe+oDFdfT44
   nGtr+NtNZhBmK83hqZ4XdNKmniXvl5hQng6M3xWysFOfDbYF2x4VjAnmH
   GfMK9FSksPM6WA6SWkySejne7wBD5sSLdMyUND59jl9axUadTeStKgtPe
   w==;
X-CSE-ConnectionGUID: bGsJKo9HRY2rY75e1ce2nQ==
X-CSE-MsgGUID: SWxgf7+/RbuqDpyi7K7cQw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1934213"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="1934213"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 13:27:40 -0800
X-CSE-ConnectionGUID: V6FNNg3FS5ix/49aATJzyw==
X-CSE-MsgGUID: yuJQGW98S/OZbyXK1rdu0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19324640"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 23 Dec 2026 13:27:38 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgTs0-000000001Tx-2f03;
	Wed, 23 Dec 2026 21:27:36 +0000
Date: Wed, 23 Dec 2026 22:27:06 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 0/18]
 drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c:68:34: warning: unused variable
 'i2c_hid_acpi_prp0001_of_match'
Message-ID: <20261223222105.oVVJdotg-lkp@intel.com>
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

Hi =E8=B0=A2=E8=87=B4=E9=82=A6,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   24ed9ed6cd5a870ca1d9053c5df39830c31aa767
commit: f54c3219db759d3f0eb70172be5c50a080ff784d [0/18] HID: i2c-hid: Refac=
tor _DSM helper and add i2c-hid-acpi-prp0001 driver
config: x86_64-randconfig-2001-20261223 (https://download.01.org/0day-ci/ar=
chive/20261223/20261223222105.oVVJdotg-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7=
f0e77138b8a5a310dd1d74e74510aa32a3)
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261223/20261223222105.oVVJdotg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223222105.oVVJdotg-lkp=
@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c:68:34: warning: unused variab=
le 'i2c_hid_acpi_prp0001_of_match' [-Wunused-const-variable]
      68 | static const struct of_device_id i2c_hid_acpi_prp0001_of_match[]=
 =3D {
         |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   1 warning generated.


vim +/i2c_hid_acpi_prp0001_of_match +68 drivers/hid/i2c-hid/i2c-hid-acpi-pr=
p0001.c

    67=09
  > 68	static const struct of_device_id i2c_hid_acpi_prp0001_of_match[] =3D {
    69		{ .compatible =3D "hid-over-i2c" },
    70		{},
    71	};
    72	MODULE_DEVICE_TABLE(of, i2c_hid_acpi_prp0001_of_match);
    73=09

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
