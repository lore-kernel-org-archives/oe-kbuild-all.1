Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114461;
	b=wh6zhtpYVSr+3LBXt7HduFrwWL7GfpHDcKCHohJS5eztJVC/stojiHdD3W2OZDaq1fW3
	 bkxNyEUQUQh6E7BFjUkc+h2ICLblNcjtXGD2uAjSKBASAzJj9T+zryiuMH5O3XOr8Txku
	 00V8B+xC28G7zcZuP/avyamuH1CFSIdthHNsUCb507bGLQmbTpjgKaLDNTcvR7hEUqvaf
	 taWEs0ZnIxeXc7YQfX8wsp4EA5wAZLIsAPqLYNg3D6IbgAsKdL5/RW+F2cjkVmTbWA2ft
	 /VBl9Hv6lX8I4gQUZmUmHz7+zUx3doPoQ/wI24yumIHceyuwMRGZuf4Q8z4MR/YCi5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114461;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cSQRMF9o16LtVtVwpURBnMA4zBQr0n3DoOnEpVsnuIA=;
	b=DuKqHTbUhwFvpdj43JEgalHl2XsLbX6Xe7Dw+/v04fAI1IKRiJxpdLJl3eAXqf5of8c6
	 eKsPbxmEMYlPQngskEwUM/kmxtSyKuxCJcLNAyaolndbD0tUHbote+dqHS1pvc3lwIDFq
	 paWkD0e1Wz9gIhVGdR4o0o93mUFfdn0G5WaHF700OR4EZmXUgmuUNX1QwCZhotNFQWQtI
	 oWNC1ToaIHGQ98+AyqOUz8pHehhbfAPTMP5S3LMMP3clcFwI8VrDa+W6nY51TczqNEOnl
	 RK4ob36RZ58GElA3ZZ8uLEyYT1l8rEaJKet2pWl0WKj2pyq3Z8c5nLeidfdbt/CJzAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LEcd8+xU;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C127A606A339
	for <oe-kbuild-all@lists.linux.dev>; Tue,  1 Dec 2026 08:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C127A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LEcd8+xU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796114459; x=1827650459;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=cSQRMF9o16LtVtVwpURBnMA4zBQr0n3DoOnEpVsnuIA=;
  b=LEcd8+xUm4MnMjMqPSWjIEG+fDZJbPfVR4OasFKhTMjugoPeVBc7X1pt
   QgajMaHHrASkQJlsgZENxFvQFZuZ+5+T1ba0217hXt8gFEShvokbx67fl
   nc3EUZuR7MVDr45Mdg7x0CbxouufHYwWx/Qo6kbQdRHXBLFEpnJCThsVd
   YCFKulabXoNxCDfYt+rjU0vtXwZ+y/sSTU8euE1nQsDm+lIe6CSKgeZmu
   mjO7KH22luVeTRrCNaT163Zih11NfVQag2twmkvLS1sXyIbIOPglnqL+4
   sbZs5q371D/JrJCSw3cgY9P+PPiiU0FsoYvcVNFrP6uxtB8ujpNajhqp1
   Q==;
X-CSE-ConnectionGUID: K7F98SW1T3u7Ons1SArMeA==
X-CSE-MsgGUID: +tm3tm++RuS4zS92RFFtnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4981216"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4981216"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 00:40:59 -0800
X-CSE-ConnectionGUID: NAK8qW4UTFKnmbMm/U1noQ==
X-CSE-MsgGUID: FohLI0ZySji42tNlkxp7lg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13311907"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa005.fm.intel.com with ESMTP; 01 Dec 2026 00:40:58 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYJPz-00000001cWr-1HJA;
	Tue, 01 Dec 2026 08:40:55 +0000
Date: Tue, 1 Dec 2026 16:40:45 +0800
From: kernel test robot <lkp@intel.com>
To: Avi Kivity <avi@lists.scylladb.com>, linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Avi Kivity <avi@scylladb.com>
Subject: Re: [PATCH v1 2/5] nfs: run the direct write completion tail from
 task_work
Message-ID: <20261201162835.FD9ZTWyI-lkp@intel.com>
References: <20261130161103.1972677-3-avi@lists.scylladb.com>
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
In-Reply-To: <20261130161103.1972677-3-avi@lists.scylladb.com>

Hi Avi,

kernel test robot noticed the following build errors:

[auto build test ERROR on trondmy-nfs/linux-next]
[also build test ERROR on linus/master v7.4-rc5 next-20261127]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Avi-Kivity/nfs-complete-direct-writes-inline-when-nothing-is-left-to-do/20261130-180942
base:   git://git.linux-nfs.org/projects/trondmy/linux-nfs.git linux-next
patch link:    https://lore.kernel.org/r/20261130161103.1972677-3-avi%40lists.scylladb.com
patch subject: [PATCH v1 2/5] nfs: run the direct write completion tail from task_work
config: parisc-defconfig (https://download.01.org/0day-ci/archive/20261201/20261201162835.FD9ZTWyI-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201162835.FD9ZTWyI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201162835.FD9ZTWyI-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: fs/nfs/nfs.ko: symbol 'task_work_add' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
