Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307017;
	b=zwgPvFa1DrxoEtu0QhelK8+RLr4+ibN+Y8EDPbESu//owMQEDpZuTscriiBLY7OjA8iM
	 y1UuUYgnD4XMaGnvPDzymcVgIiYv4NJPtknTK5KVTDvQ2tQdloM0gvl+B/yRYW1q3Q38U
	 g5QseFrPOWeUViOPhint6SS3BZgS2XG2CF6fEDLhSiXf7yZSK5WMEg/zCXHJ8KBUiAka5
	 gJRh8aGX2w3TdvY0tsc/qD1kcDEon14+4aTsoFjJfOm2CY5S9w9650uMUVLNdwDpdblLX
	 gtDlh2FMWduVHbi5dPirXyLvCk78+8pmeIkFUl1qFbdURT+VnOv0gRdhgndh0Zw33zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307017;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+/M4Nfm3FDBt1FRCsLP8XVITEOVI/HGTkc3qdzZQEEs=;
	b=OV9oN51AzOGIPaFijl6KA79Q6H8lW3AgQN4EkISp+bNISsRsrRArY2KfNYIaAQvTn/u+
	 yQfbWA2rwCqX2L+inDnFlfhjhd76jP9JXLEo1obvNYOX46/0CaVoGS+BC3edJYBWXyxLy
	 8uBIHaPbWt5qKI8ozxhxBd11f4f2Ok4nCWFtFvk/1sn5PaF42IzsdRFPca0E2zxeBdgD2
	 l+jE0PCA2SFpPJ94Zh8htaj05iSBZ6+Az9+QtGNtbbN5Ui4vwgrynyTyNFmD3qjUjD1Am
	 ZC7cepGAoR2yvaiq8N7X5zEcYulY701mWI7FAvMAn+GKV1TNmrm/HlqZOyIRZ9BC5CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m6gfQU32;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11150606A32D
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 14:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11150606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m6gfQU32
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796307017; x=1827843017;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+/M4Nfm3FDBt1FRCsLP8XVITEOVI/HGTkc3qdzZQEEs=;
  b=m6gfQU32XKhuRcg6oO4yYoDHdH6Yhq7rKMdcq3xlKST9NnBw7iEECRUP
   A13ezdvcTL2BX7lnthzCm0AHeF2p86rUZUYbSycw+FyfK0/bwaQfugpwn
   S9GLn99qrj71xvLR4DY3ZibaWn2WNicBz43hU2inxNNVdrNYyimteTe3S
   IFSOl/j2LQM1Y0sNZcbk0cU3v5tcjQqlNNVU4FudnRoKX1VfjwffK8b1n
   i2NRD8aTAn9q7zii5vOxyb0T9gp7YOB2ZCUvpeopa3eau2tbdEjAk+Xzg
   WtKXqHwovXyClrOs7bjUp2naCsrRtBIfgEMbKonDqgaDC9Ec5YWUlAXSl
   Q==;
X-CSE-ConnectionGUID: YrwoTnTQRVuP3Hh3aq/wDw==
X-CSE-MsgGUID: pIUK7gAYQiC/5ExUFgc8Tg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5173833"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5173833"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:10:14 -0800
X-CSE-ConnectionGUID: 4h9/o+f7RhmTgOIKP8fB2A==
X-CSE-MsgGUID: +kijg+vTSyeJPdJTdv+D3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="15793440"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 03 Dec 2026 06:10:10 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ7Ve-00000001hrV-2Y7D;
	Thu, 03 Dec 2026 14:10:06 +0000
Date: Thu, 3 Dec 2026 22:09:25 +0800
From: kernel test robot <lkp@intel.com>
To: Shivang Upadhyay <shivangu@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, maddy@linux.ibm.com, mpe@ellerman.id.au,
	npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
	sshegde@linux.ibm.com, jpoimboe@kernel.org, peterz@infradead.org,
	shivangu@linux.ibm.com, ardb@kernel.org, will@kernel.org,
	sv@linux.ibm.com, joe.lawrence@redhat.com, song@kernel.org,
	mingo@kernel.org, mbenes@suse.cz
Subject: Re: [PATCH v3 10/11] powerpc: Always build objtool for powerpc
Message-ID: <20261203220545.vC9asd9y-lkp@intel.com>
References: <20261202074059.899491-11-shivangu@linux.ibm.com>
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
In-Reply-To: <20261202074059.899491-11-shivangu@linux.ibm.com>

Hi Shivang,

kernel test robot noticed the following build errors:

[auto build test ERROR on powerpc/next]
[also build test ERROR on powerpc/fixes linus/master v7.4-rc5 next-20261202]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Shivang-Upadhyay/objtool-Make-symbol-offsets-section-relative-in-linked-objects/20261202-131048
base:   https://git.kernel.org/pub/scm/linux/kernel/git/powerpc/linux.git next
patch link:    https://lore.kernel.org/r/20261202074059.899491-11-shivangu%40linux.ibm.com
patch subject: [PATCH v3 10/11] powerpc: Always build objtool for powerpc
config: powerpc64-randconfig-1000-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203220545.vC9asd9y-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203220545.vC9asd9y-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203220545.vC9asd9y-lkp@intel.com/

All errors (new ones prefixed by >>):

>> vmlinux.unstripped: error: objtool: p_rela(): can't find starting instruction

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
