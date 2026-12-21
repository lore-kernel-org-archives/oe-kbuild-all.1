Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866338;
	b=A1qs84gJhwlWuQpcjqxc9Zt+CunuDfL06TPnZShQ5/kW04CoMOQtLFZ8ZuCstwdPIGWJ
	 ifJl/IUHnZcSBjbjQvMzmeqGbaij1iLQBKkrmG3krLvBS9XaIoHpH9uW9a93Bp9/MHSuc
	 Nrrr9m8dNozodhcA8RR+HQKQnYz+yBjXt9P37QCouWPK6JjpBbN8A9U8KTgBulOBxEVfI
	 esGvbsLa53OmejSeDeXlj+XSqvX19Nzgog2+UjGEtiaMK8XKca/SZZb2nCVXH3jcrUFzh
	 C6iFvR4GlpFaAsT+44mpPMMmmbqeZMrEoIHHoNxcCIq5jQlGl2seUKZypiW5yLMNQag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866338;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Qd4oertE4eShS9mMvlaP6P0A3k8D/bBHmqQyqR+FzIk=;
	b=APmgHlcR2Q5D1TkE0kW+9ZbH0gnK2TleZFhe9GizT2gTSy7W+euw8XERK0e0+fPDtAVG
	 6HfxMDU2mIMD7bmNTsy+pHcHA18H9Nont9SO40L5gA2Qt9GV8SrD/9HWd1/BREc9WMg/m
	 4xFUPRWeZhNNATF9wq6aWH1Nc84iV7Ww40k9xuM+YsycpcsUteHwNqKK4qFsQDJjHlUEZ
	 UGvV7mIKjamMGGZyd5MxOqISrXCje84+7GWHmV5ihVrllxcXqNAWcFbt1uRLBwQ8neu3j
	 2Oxt+8LcvwCEDMMqIaCp4qivF71SdsJrk2HFYnvqTCAmyjBbpY5YKvp73oPBEHB/4zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YaToeTOC;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A3B606A334
	for <oe-kbuild-all@lists.linux.dev>; Mon, 21 Dec 2026 15:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2A3B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YaToeTOC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797866338; x=1829402338;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Qd4oertE4eShS9mMvlaP6P0A3k8D/bBHmqQyqR+FzIk=;
  b=YaToeTOCnrPZxfkOMfZrsa6RrGY9oXaHedDh3Rl893ycuiTnot3436G9
   R0IyDMq+fy0FFY3I1gk8MhWF2gU1TAVhAz3LoOCoKW6loJMDo/enN+VPo
   QhxiP1lvcYGYRsxNbxRy1GFR9xCyJdUSKf5VtoioYuXqmZO6zQ+f26Ijq
   8g6DQyJnOiogI2HPUgAItGiGFNd5zFuCVQbm1xjieLJEByyGdV1b8vuPK
   RAtXcp4vy3BbN/sN+VBatGGjFsASPDDG2HPXnh6zbx80hnVwaRUYgBPFF
   7QfsOZgwFGx+9MqCTRekr7OKp3Ecy9x9+iK63dRg64coBWFjwitoe9bcs
   g==;
X-CSE-ConnectionGUID: RP8AAUO+T0G6TUd8W0XWbg==
X-CSE-MsgGUID: oCaj+xXqR+myMCyuNph4zg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6558789"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6558789"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 07:18:56 -0800
X-CSE-ConnectionGUID: AqPN3DCNTM6ck305w15hAg==
X-CSE-MsgGUID: mBOzEGFoQCSZ9rA5lFrIxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18818986"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 21 Dec 2026 07:18:54 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xffA4-000000000Qd-27wG;
	Mon, 21 Dec 2026 15:18:52 +0000
Date: Mon, 21 Dec 2026 16:18:43 +0100
From: kernel test robot <lkp@intel.com>
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>,
	ville.syrjala@linux.intel.com
Cc: oe-kbuild-all@lists.linux.dev, intel-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
	cengjianeng@huaqin.corp-partner.google.com
Subject: Re: [PATCH v10 1/2] drm/edid: prefer the highest vrefresh native
 mode for adaptive sync panels
Message-ID: <20261221161102.EkKF8cvk-lkp@intel.com>
References: <e1392fa1b2badfec611424d9cd151689eeb0e28d.1797842983.git.cengjianeng@huaqin.corp-partner.google.com>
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
In-Reply-To: <e1392fa1b2badfec611424d9cd151689eeb0e28d.1797842983.git.cengjianeng@huaqin.corp-partner.google.com>

Hi cengjianeng,

kernel test robot noticed the following build errors:

[auto build test ERROR on drm-misc/drm-misc-next]
[also build test ERROR on drm-i915/for-linux-next drm-i915/for-linux-next-fixes drm-tip/drm-tip linus/master v7.4 next-20261218]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/cengjianeng/drm-i915-panel-anchor-VRR-on-the-highest-vrefresh-mode-of-the-panel/20261221-170032
base:   https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
patch link:    https://lore.kernel.org/r/e1392fa1b2badfec611424d9cd151689eeb0e28d.1797842983.git.cengjianeng%40huaqin.corp-partner.google.com
patch subject: [PATCH v10 1/2] drm/edid: prefer the highest vrefresh native mode for adaptive sync panels
config: powerpc-randconfig-2200-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221161102.EkKF8cvk-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221161102.EkKF8cvk-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221161102.EkKF8cvk-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/gpu/drm/drm_edid.c:7519:51: error: no member named 'head' in 'struct list_head'
    7519 |                     base_last_mode->next != detailed_last_mode->head.next)
         |                                             ~~~~~~~~~~~~~~~~~~  ^
   drivers/gpu/drm/drm_edid.c:7523:25: error: no member named 'head' in 'struct list_head'
    7523 |                                 detailed_last_mode->head.next, preferred_mode);
         |                                 ~~~~~~~~~~~~~~~~~~  ^
   2 errors generated.


vim +7519 drivers/gpu/drm/drm_edid.c

  7438	
  7439	static int _drm_edid_connector_add_modes(struct drm_connector *connector,
  7440						 const struct drm_edid *drm_edid)
  7441	{
  7442		struct list_head *base_last_mode, *detailed_last_mode, *last_mode;
  7443		struct drm_display_mode *preferred_mode = NULL;
  7444		int num_modes = 0;
  7445	
  7446		if (!drm_edid)
  7447			return 0;
  7448	
  7449		/*
  7450		 * EDID spec says modes should be preferred in this order:
  7451		 * - preferred detailed mode
  7452		 * - other detailed modes from base block
  7453		 * - detailed modes from extension blocks
  7454		 * - CVT 3-byte code modes
  7455		 * - standard timing codes
  7456		 * - established timing codes
  7457		 * - modes inferred from GTF or CVT range information
  7458		 *
  7459		 * We get this pretty much right.
  7460		 *
  7461		 * XXX order for additional mode types in extension blocks?
  7462		 */
  7463		base_last_mode = connector->probed_modes.prev;
  7464		num_modes += add_detailed_modes(connector, drm_edid);
  7465		detailed_last_mode = connector->probed_modes.prev;
  7466	
  7467		/*
  7468		 * Do this right after the detailed timings were added, so that the
  7469		 * candidates are limited to the panel's own timing descriptors.
  7470		 * Start from the first mode added by add_detailed_modes(), so that
  7471		 * modes already on probed_modes from an earlier probe are not
  7472		 * scanned.
  7473		 */
  7474		if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
  7475		    !list_empty(&connector->probed_modes) &&
  7476		    base_last_mode->next != &connector->probed_modes)
  7477			preferred_mode =
  7478				edid_fixup_preferred_max_vrefresh(connector,
  7479					list_entry(base_last_mode->next,
  7480						   struct drm_display_mode, head),
  7481					&connector->probed_modes, NULL);
  7482	
  7483		num_modes += add_cvt_modes(connector, drm_edid);
  7484		num_modes += add_standard_modes(connector, drm_edid);
  7485		num_modes += add_established_modes(connector, drm_edid);
  7486		num_modes += add_cea_modes(connector, drm_edid);
  7487		num_modes += add_alternate_cea_modes(connector, drm_edid);
  7488	
  7489		last_mode = connector->probed_modes.prev;
  7490		num_modes += add_displayid_detailed_modes(connector, drm_edid);
  7491	
  7492		/*
  7493		 * The DisplayID detailed timings are added after the CVT, standard,
  7494		 * established and CEA modes, which do not come from the panel's own
  7495		 * timing descriptors. Scan the two descriptor ranges, the base block
  7496		 * and extension detailed timings and the DisplayID detailed timings,
  7497		 * separately so that a non-descriptor mode can not be promoted to the
  7498		 * preferred mode. If the base EDID block had no preferred mode at
  7499		 * all, the base block detailed timings were never scanned either, so
  7500		 * scan them against the DisplayID preferred mode instead of leaving a
  7501		 * valid higher refresh rate detailed timing unpromoted.
  7502		 */
  7503		if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
  7504		    !list_empty(&connector->probed_modes) &&
  7505		    last_mode->next != &connector->probed_modes) {
  7506			if (preferred_mode)
  7507				edid_fixup_preferred_max_vrefresh(connector,
  7508					list_entry(last_mode->next,
  7509						   struct drm_display_mode, head),
  7510					&connector->probed_modes, preferred_mode);
  7511			else
  7512				preferred_mode =
  7513					edid_fixup_preferred_max_vrefresh(connector,
  7514						list_entry(last_mode->next,
  7515							   struct drm_display_mode, head),
  7516						&connector->probed_modes, NULL);
  7517	
  7518			if (preferred_mode &&
> 7519			    base_last_mode->next != detailed_last_mode->head.next)
  7520				edid_fixup_preferred_max_vrefresh(connector,
  7521					list_entry(base_last_mode->next,
  7522						   struct drm_display_mode, head),
  7523					detailed_last_mode->head.next, preferred_mode);
  7524		}
  7525	
  7526		if (drm_edid->edid->features & DRM_EDID_FEATURE_CONTINUOUS_FREQ)
  7527			num_modes += add_inferred_modes(connector, drm_edid);
  7528	
  7529		if (drm_edid_has_internal_quirk(connector, EDID_QUIRK_PREFER_LARGE_60) ||
  7530		    drm_edid_has_internal_quirk(connector, EDID_QUIRK_PREFER_LARGE_75))
  7531			edid_fixup_preferred(connector);
  7532	
  7533		return num_modes;
  7534	}
  7535	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
