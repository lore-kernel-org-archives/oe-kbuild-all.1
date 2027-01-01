Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816372;
	b=exOelhsyczQw3thd6qPfZm+TMrylwNRC2uQI53/BSVLcIPno+YWMEAiZ4nHtbC1VTpeu
	 Bh08JVtKiAb7F0XzY34djnpjsKW5Q+RZrIimRw2XwgOTXGPngs5SvuIgR857EIghRZJo2
	 eSjWQe8zOYMweZrM8bNM4VyVElC+cdRLhl+uSMo8NFYaKIapQhRRCfhkx2g8IxMpI7cFh
	 pz+5JsiyZjqs93k9NTBhx4TgCJBBkYkban6IJM7DRewr6SeGW09UyubbwD8+TBwFOAuOn
	 j+6H3nyCu/xyNj0eE7O+a76wEpCGKN9TMF8bPX1lcKhT9FovBguiyr+H4g72wrCLUGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816372;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=KuYdzZhfGRtTPXuFyqCZC079mvv93vJxOXS7heKMaH0=;
	b=uF/CYvAO/AzCiyv/qGZ5AlZhn6nT64j5+GxtFt8+dYritfle/GYPAfoaxebDZ/vC49ee
	 7g5NndqgU/q6WhCqGcHwSClcwMIISx3F6HMQc12VuIMT9PTQCPaG7lA73U2CxUDi6SUAZ
	 zF17R5japejA3g2lTmzk0q8SoWf3QYo7k4cQNhYVHY0mQIMzfVe7G9SSxCIoz4I0D2XMw
	 GRTJDFYXz1LxNl8DAzDQyTwp93Nl3uvIO5PFTJiA3C72uW7kEbImsSKaKa8gU1T16HvyX
	 lwwRxMsFnA9QddY1VpvVcfgU2DIyy11C9p59DRLmFulxEFj28WdIethyDx7rx31qZ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VQb1vPEv;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBA2606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 15:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EBA2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VQb1vPEv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798816371; x=1830352371;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=KuYdzZhfGRtTPXuFyqCZC079mvv93vJxOXS7heKMaH0=;
  b=VQb1vPEvixvZj5bXaLrmEYqc9gxw7WZhzLVapoqXtEN24hDv02iao1Z7
   oCgJ6oIjh1hNeKt7zm5KrWesEIl43SSRHAfTCvKpf9zdFpX8Y8qozRIUN
   0UB2FnheL/kwpelGiVqio9XyKez+nK6KfOiK0Gyd8Ah/CeJYT0owby0Q9
   ZGTS9GNwIQnhXsEB/HSFkTCtRN+3yyaej12mPHDwECQeVWsKo0Ktf8OwO
   jMLUHRIO9whmRLUEsG2fjiu5T/W3GU7ZVh9ULmjU4/IGyyIVWihZCGeGA
   yemJsuim9SArXB9YT5vGM8gnNGiiiAwugIcxtK0yCzrAH8ZzilNxELozL
   Q==;
X-CSE-ConnectionGUID: FdgoYBKeQUOAPHoke0r9gA==
X-CSE-MsgGUID: Rgq6fkwURK+0qg1H5lvvrA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7612397"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7612397"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 07:12:51 -0800
X-CSE-ConnectionGUID: BOrjdAkKTcyRvBmZ9VO8Gg==
X-CSE-MsgGUID: qqmD+DkvQ26YHVn4CcZM0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="17765167"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 01 Jan 2027 07:12:50 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjeJD-000000000xr-35cU;
	Fri, 01 Jan 2027 15:12:47 +0000
Date: Fri, 1 Jan 2027 16:12:02 +0100
From: kernel test robot <lkp@intel.com>
To: Aaron Dyck <aaron.p.dyck@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: Re: [RFC PATCH v3 2/5] drm/amdgpu: release the display lock when a
 GPU recovery fails
Message-ID: <20270101160614.JaUVvpyq-lkp@intel.com>
References: <20270101000016.2000279-3-aaron.p.dyck@gmail.com>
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
In-Reply-To: <20270101000016.2000279-3-aaron.p.dyck@gmail.com>

Hi Aaron,

[This is a private test report for your RFC patch.]
kernel test robot noticed the following build warnings:

[auto build test WARNING on e7b61e848adbfe70a19a9505852d853cd9c8ffde]

url:    https://github.com/intel-lab-lkp/linux/commits/Aaron-Dyck/drm-amdgpu-clear-asic_reset_res-when-a-GPU-reset-fails/20261231-200012
base:   e7b61e848adbfe70a19a9505852d853cd9c8ffde
patch link:    https://lore.kernel.org/r/20270101000016.2000279-3-aaron.p.dyck%40gmail.com
patch subject: [RFC PATCH v3 2/5] drm/amdgpu: release the display lock when a GPU recovery fails
config: sparc-randconfig-r2106-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101160614.JaUVvpyq-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101160614.JaUVvpyq-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:258:1-20: amdgpu_dm_sw_counter_freeze() asserts &dm->dc_lock is held but lacks __must_hold(&dm->dc_lock) or __must_hold_shared(&dm->dc_lock); check prototype
   drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:288:1-20: amdgpu_dm_sw_counter_resume() asserts &dm->dc_lock is held but lacks __must_hold(&dm->dc_lock) or __must_hold_shared(&dm->dc_lock); check prototype
   drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:4129:1-20: dm_hold_self_refresh() asserts &dm->dc_lock is held but lacks __must_hold(&dm->dc_lock) or __must_hold_shared(&dm->dc_lock)
   drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:4150:1-20: dm_release_self_refresh() asserts &dm->dc_lock is held but lacks __must_hold(&dm->dc_lock) or __must_hold_shared(&dm->dc_lock)
>> drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:4189:1-20: amdgpu_dm_update_saved_planes() asserts &dm->dc_lock is held but lacks __must_hold(&dm->dc_lock) or __must_hold_shared(&dm->dc_lock)
>> drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:5119:1-20: amdgpu_dm_release_stale_dc_state() asserts &dm->dc_lock is held but lacks __must_hold(&dm->dc_lock) or __must_hold_shared(&dm->dc_lock)
   drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:4038:1-19: dm_arm_vblank_event() asserts &acrtc->base.dev->event_lock is held but lacks __must_hold(&acrtc->base.dev->event_lock); check prototype
   drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:4077:1-19: dm_arm_vblank_event_pre_programming() asserts &acrtc->base.dev->event_lock is held but lacks __must_hold(&acrtc->base.dev->event_lock); check prototype

vim +4189 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c

  4157	
  4158	/*
  4159	 * A commit that passed atomic_check before a GPU reset failed can run after
  4160	 * amdgpu_dm_reset_failed() released dc_lock. DC does not apply its plane
  4161	 * updates: the stream is not in the hardware state. The DC state saved for the
  4162	 * next reset shares its stream and plane states with the commit, but the plane
  4163	 * address there is still that of the previous framebuffer, which the commit
  4164	 * unpins. Write the new address into the saved plane state, so that the next
  4165	 * successful reset scans out the framebuffer of the atomic state. A native
  4166	 * cursor that stays on the CRTC is written into the stream, which the saved
  4167	 * state shares, and needs nothing here. A commit that adds, replaces or
  4168	 * removes a plane carries DM state: amdgpu_dm_commit_streams() has committed
  4169	 * its streams to the hardware that was not resumed. If DC accepted them, the
  4170	 * stream has a status, nothing is done here, and the next reset saves the
  4171	 * current state. If DC refused them, or if the commit changes more than the
  4172	 * address of planes in the saved state in another way, the saved state is
  4173	 * stale: release it, as amdgpu_dm_release_stale_dc_state() does for a
  4174	 * modeset.
  4175	 */
  4176	static void amdgpu_dm_update_saved_planes(struct amdgpu_display_manager *dm,
  4177						  struct drm_atomic_commit *state,
  4178						  struct drm_crtc *pcrtc,
  4179						  struct dc_stream_state *stream,
  4180						  struct dc_surface_update *updates,
  4181						  int count, bool other_updates)
  4182	{
  4183		struct drm_plane_state *old_plane_state, *new_plane_state;
  4184		struct dc_state *saved = dm->cached_dc_state;
  4185		struct dc_stream_status *status = NULL;
  4186		struct drm_plane *plane;
  4187		int i, j;
  4188	
> 4189		lockdep_assert_held(&dm->dc_lock);
  4190	
  4191		if (!dm->display_reset_failed || !saved || dc_stream_get_status(stream))
  4192			return;
  4193	
  4194		if (other_updates)
  4195			goto stale;
  4196	
  4197		for (i = 0; i < saved->stream_count; i++) {
  4198			if (saved->streams[i] == stream) {
  4199				status = &saved->stream_status[i];
  4200				break;
  4201			}
  4202		}
  4203		if (!status)
  4204			goto stale;
  4205	
  4206		/* A plane that leaves the CRTC would stay in the saved state */
  4207		for_each_oldnew_plane_in_state(state, plane, old_plane_state,
  4208					       new_plane_state, i) {
  4209			if (old_plane_state->crtc == pcrtc && old_plane_state->fb &&
  4210			    (new_plane_state->crtc != pcrtc || !new_plane_state->fb))
  4211				goto stale;
  4212		}
  4213	
  4214		for (i = 0; i < count; i++) {
  4215			if (updates[i].plane_info || updates[i].scaling_info)
  4216				goto stale;
  4217	
  4218			for (j = 0; j < status->plane_count; j++)
  4219				if (status->plane_states[j] == updates[i].surface)
  4220					break;
  4221			if (j == status->plane_count)
  4222				goto stale;
  4223		}
  4224	
  4225		for (i = 0; i < count; i++)
  4226			if (updates[i].flip_addr)
  4227				updates[i].surface->address = updates[i].flip_addr->address;
  4228	
  4229		return;
  4230	
  4231	stale:
  4232		dc_state_release(dm->cached_dc_state);
  4233		dm->cached_dc_state = NULL;
  4234	}
  4235	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
