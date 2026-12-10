Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876232;
	b=rcxJGTtBaoifgLAjhpVYOGM6PCsUGjDISxkbIb60WjvHAELga7mHxJJBsqq7zBJmB1ve
	 UruAChKN+eCT5F36J7mxtPv+s4bu5VCXV8YwRET437o0JT1X4Kl+jlAJMWiFcvn0MemNg
	 jMVXGqM6/EZ7rlpiYGbMZ9E80rYc9xZPXPqpA7ONvY9ri9f+pQ3DnTR42zsaAtxZDJPnR
	 ozE0myLRoLR0/ZVyW5qnmtgeiFm1bEcu2fI41nqSmVEIusb6Y8EO3cqCAJO7Oyievj+4h
	 7mNnji4afFDpuOo9qfzYbHOygBlftBtPvZ/kapQfRoTkMu63RSBObLtle888zDn7ykw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876232;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=kesGprBjis7MAxPVj2b8CKt9PD9DH7Zd/wTjnsb34K8=;
	b=tF08KUH7BH1pjuqTd+cCvr+x8NeWUk+/aZKnz9oSCHDIc86h9JZdU75sif52Li+RXXOx
	 xz1zZeeJR/zHR19vBADFlW3ZJKpQeAGxO7lG41ysbieNEIYJKqXZoGU+8i4V0RrvadtiZ
	 7n463Oj1wolQeD+l4AvcbhlvFW8mCVAUC/AELDhMSL/nPaN7cEF2uL4FDqZ85Bdh+IHqe
	 UExHkyY08HwCdRPHSD37FDSRduG22twrRg3cmzIgG4XrnZ/dvsRikRsp1j4m7itZdapSX
	 QOX7z4FqTHaYbR58BF8Jeadcb8zEFY9+6I9wEK1hPz1ll5VIVOnapQhNvbQ5/2bulwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hIc1PRcb;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E09C5606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 10 Dec 2026 04:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E09C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hIc1PRcb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796876232; x=1828412232;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=kesGprBjis7MAxPVj2b8CKt9PD9DH7Zd/wTjnsb34K8=;
  b=hIc1PRcbWIjhUNBqqrFQJwAvadjTa+ZEBo8RT75AM8R8L7PrHLsUAqPi
   ngTZChOfTai13ZPKQGnFeo6Ppz4Xqlyl7XRVV9omBxeIgvoBlydaiEl8x
   bGrJ8DAHWn/1ukfqL2la6upHzgzBTKdVZMes9gGHZ2wte9Hi7VurPgWf4
   5uKyjRL0ZTIyZrvOA364musHvSvwbE69hHlgV2zq1RCm2gvrwfgmHvj8l
   WZDE1Dp4U2R9kDxPB6kiAc8CAnYcO6V9RMeHY+kAZhpXtiIgkq4/nMIil
   /yLTiIXo/bhsVRDOu2FUEhEoODnpH+mAjvQZK62BjWf5KPc71ATxkK7FW
   w==;
X-CSE-ConnectionGUID: nDzXXYXYRkm6Vr0lSTFzmg==
X-CSE-MsgGUID: NaovKD1kSJ63/TWMUf29Tw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5766350"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5766350"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 20:17:12 -0800
X-CSE-ConnectionGUID: 6bltbOVBToexraPPu8xOvQ==
X-CSE-MsgGUID: H8ej40FtQOSTErirEbSt0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15294691"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 09 Dec 2026 20:17:09 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbVad-000000004k3-1QPF;
	Thu, 10 Dec 2026 04:17:07 +0000
Date: Thu, 10 Dec 2026 12:17:03 +0800
From: kernel test robot <lkp@intel.com>
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>,
	ville.syrjala@linux.intel.com
Cc: oe-kbuild-all@lists.linux.dev, dri-devel@lists.freedesktop.org,
	dri-misc@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
	cengjianeng@huaqin.corp-partner.google.com
Subject: Re: [PATCH 2/2] drm/i915/panel: anchor VRR on the highest vrefresh
 mode of the panel
Message-ID: <20261210115802.7T20SsKz-lkp@intel.com>
References: <20261209093611.1839943-3-cengjianeng@huaqin.corp-partner.google.com>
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
In-Reply-To: <20261209093611.1839943-3-cengjianeng@huaqin.corp-partner.google.com>

Hi cengjianeng,

kernel test robot noticed the following build warnings:

[auto build test WARNING on drm-misc/drm-misc-next]
[also build test WARNING on drm-i915/for-linux-next drm-i915/for-linux-next-fixes drm-tip/drm-tip linus/master v7.4-rc6 next-20261209]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/cengjianeng/drm-edid-prefer-the-highest-vrefresh-native-mode-for-adaptive-sync-panels/20261209-173610
base:   https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
patch link:    https://lore.kernel.org/r/20261209093611.1839943-3-cengjianeng%40huaqin.corp-partner.google.com
patch subject: [PATCH 2/2] drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel
config: x86_64-rhel-9.4-ltp (https://download.01.org/0day-ci/archive/20261210/20261210115802.7T20SsKz-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210115802.7T20SsKz-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210115802.7T20SsKz-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/gpu/drm/i915/display/intel_panel.c: In function 'intel_panel_fixed_mode_vrr_highest':
>> drivers/gpu/drm/i915/display/intel_panel.c:179:13: warning: unused variable 'vrefresh' [-Wunused-variable]
     179 |         int vrefresh = drm_mode_vrefresh(mode);
         |             ^~~~~~~~


vim +/vrefresh +179 drivers/gpu/drm/i915/display/intel_panel.c

   156	
   157	/*
   158	 * Pick the fixed mode which drives the panel at the highest vrefresh of the
   159	 * family of @mode. Only used without a vrr_ref_mode, to anchor the pixel clock
   160	 * family the pipe is started on: VRR can only stretch the vblank down, so every
   161	 * lower refresh rate of the family stays reachable from that anchor without a
   162	 * full modeset.
   163	 *
   164	 * Membership of the family is decided with is_vrr_compatible() rather than by
   165	 * comparing the resolution, which also matches the fixed modes of a different
   166	 * pixel clock family (e.g. alternate EDID timings for the same resolution).
   167	 * Stretching the vblank of such a mode cannot reach the refresh rate requested
   168	 * for @mode.
   169	 *
   170	 * Modes the panel fitter would need to scale are not considered: the pipe is
   171	 * always driven at the resolution of @mode, so @mode itself still gets picked
   172	 * when no unscaled fixed mode of its family can reach its vrefresh.
   173	 */
   174	static const struct drm_display_mode *
   175	intel_panel_fixed_mode_vrr_highest(struct intel_connector *connector,
   176					   const struct drm_display_mode *mode)
   177	{
   178		const struct drm_display_mode *fixed_mode, *best_mode = NULL;
 > 179		int vrefresh = drm_mode_vrefresh(mode);
   180	
   181		list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
   182			int fixed_mode_vrefresh = drm_mode_vrefresh(fixed_mode);
   183	
   184			if (!intel_vrr_is_in_range(connector, fixed_mode_vrefresh))
   185				continue;
   186	
   187			if (!is_vrr_compatible(fixed_mode, mode))
   188				continue;
   189	
   190			if (fixed_mode->hdisplay != mode->hdisplay ||
   191			    fixed_mode->vdisplay != mode->vdisplay)
   192				continue;
   193	
   194			if (!best_mode ||
   195			    fixed_mode_vrefresh > drm_mode_vrefresh(best_mode))
   196				best_mode = fixed_mode;
   197		}
   198	
   199		return best_mode ?: intel_panel_fixed_mode(connector, mode);
   200	}
   201	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
