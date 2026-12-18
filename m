Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608186;
	b=kRixNTFoPVG8rbgG/TlRK7EzWYU014bFc2dtRJIBLFCbqquoxthB7Ef238xMiZTZJXjv
	 Bfn8FRPAZ6Jif/LxY/DaV/l2kIq/Eg4GBbJ/E65qcatZabr2tvdM8ssN7tXUD3EzHTNha
	 hS/cyZIO1zQPhs6R0wwdWub3rFfD29/B0mS8w/9g9paUk/h4GAmBE0ninHoTZza9YmlnD
	 1bqkTl2MNwFfJ5r9T/tuXb5odp44ijqPfgPdvDYTCoJjemmyMrafMvqNpNuzczQxU+NKS
	 gJWzAT1LAiPxzs/PWjtZD6MWqRv9gasXqsKHQZwJ1f9CyVVU6Rl5PjeUfG1jvdQ/SUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608186;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=4aw6/gkyRno6ZyzG7ByAVv2rmFHNOuk9czfgaV35Y1U=;
	b=mdecEN/3uuw1dcwNPeYF6CO561OFkMi4AzGfL7/0pjNBp76jujIzUIyUjsNUh406Xab1
	 h/6se59IbX3HCsJfkNchLTyPKR+lrkmA1Do5zIVEECvhq3J8JL6yppQcVt1QgVNim+oQ5
	 ajNCI7OVrdXtxWCjDVa5uL04zfSDUjJ3bCUjImIoTRwHpkGnsaRQtR3kS7BS4L1olX7dF
	 cGaGra9giscTSm+MewIdB7XtKr+i6ugnTrxPBIFyn0IsLtaQMLIP1wtbs7Ccdx8BxIqC3
	 vxx/DhBrDyccuXgYCMd6A4H7AKm4uk2BKY604I5+c8cPf+Cg8rytgJMhCBdV5QCBN4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hAwX6jZ6;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E434606A32F;
	Fri, 18 Dec 2026 15:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E434606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hAwX6jZ6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797608185; x=1829144185;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=4aw6/gkyRno6ZyzG7ByAVv2rmFHNOuk9czfgaV35Y1U=;
  b=hAwX6jZ6P6C+Asou8jixnJ1xVVmb1Zhj5g0kXjIoLr+aqQwlrSzhjrkH
   qlMl1S1l/yS6ROkVzxBCAyu5obmVbsgyyoNP+Sti/OBWzkrnLAEOLsmDl
   IHcd+xGdUpR4wes5cUWLpbHtOAFl1UH36Djc4aCWCTBAJxP+M1eD7cgH5
   xLO/MKsGBjdRSOnMQOJPYUoVenDsbe+Lcu6JSvnP/tdRPkco1Mql/x0b6
   dSFQdbG2yNGZuBT0hmkVbh/1S7QXiSlXdWRM7fjH4gYZKMxu4cjxm+aJ0
   NtbHlJVQnPH8jM1r2ns3Yfnwv4ERv7N4zw6aSsnn3VKRMNQA+WY1CHZVp
   Q==;
X-CSE-ConnectionGUID: S2XWzOrXQgqLlfZAVmybyQ==
X-CSE-MsgGUID: 9VNhpa3TTW6HxfiAUnfK+g==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6654810"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6654810"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 07:36:08 -0800
X-CSE-ConnectionGUID: DF6tt19fSwKgMT41v22b1w==
X-CSE-MsgGUID: c5DVpK+LQQ6KadPJZjOAfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="20002046"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 18 Dec 2026 07:36:03 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xea00-000000004dt-1QHO;
	Fri, 18 Dec 2026 15:36:00 +0000
Date: Fri, 18 Dec 2026 16:35:27 +0100
From: kernel test robot <lkp@intel.com>
To: David Matlack <dmatlack@google.com>, amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: oe-kbuild-all@lists.linux.dev, Alexander Graf <graf@amazon.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <helgaas@kernel.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	David Matlack <dmatlack@google.com>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>,
	Josh Hilke <jrhilke@google.com>,
	Kenneth Feng <kenneth.feng@amd.com>, Lukas Wunner <lukas@wunner.de>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Oliver O'Halloran <oohall@gmail.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH v3 20/20] PCI: liveupdate: Add helpers to preserve struct
 pci_saved_state
Message-ID: <20261218163314.WGNCRBMm-lkp@intel.com>
References: <20261215215406.985352-21-dmatlack@google.com>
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
In-Reply-To: <20261215215406.985352-21-dmatlack@google.com>

Hi David,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 507b1167dcd868ab7ad0fdb92051a723aa4bb44d]

url:    https://github.com/intel-lab-lkp/linux/commits/David-Matlack/scsi-stex-Don-t-use-pci_dev-saved_config_space-as-a-scratch-buffer/20261215-215347
base:   507b1167dcd868ab7ad0fdb92051a723aa4bb44d
patch link:    https://lore.kernel.org/r/20261215215406.985352-21-dmatlack%40google.com
patch subject: [PATCH v3 20/20] PCI: liveupdate: Add helpers to preserve struct pci_saved_state
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.1, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261218/20261218163314.WGNCRBMm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218163314.WGNCRBMm-lkp@intel.com/

All warnings (new ones prefixed by >>):

   [WARNING] /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode is defined 2 times: ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:364; ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:234
   [WARNING] /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode_index is defined 2 times: ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:373; ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:243
   [WARNING] /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled is defined 2 times: ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:636; ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:252
   [WARNING] /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled_index is defined 2 times: ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:645; ./Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:261
   Using alabaster theme
>> Documentation/PCI/liveupdate:31: ./include/linux/kho/abi/pci.h:118: WARNING: Inline strong start-string without end-string. [docutils]
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:364; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:234
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:373; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:243
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:636; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:252
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:645; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:261
   Documentation/ABI/testing/sysfs-class-power-rt9467:1: WARNING: Inline emphasis start-string without end-string. [docutils]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
