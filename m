Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797740696;
	b=NClf2Mp/DHBzrAGHN8D0G2mdn+U3eAVg3tCd0jpAK4+uUsUK/NZ9BpgOp5ziqFfdmHmF
	 ILwxfQq5wGAUZ+4XEB35Ts2Rpl7QCM58s1Ittn1Ok9rALgcOKlXGZm45aHc3u4VR+2OXD
	 XYD5hbr2iqS9328+ycXhoZwobnrnokSWWM5X/BCfzNYBRQFZjKakhhiLXdvexF178uxv2
	 GXpBuUqbTWrPChBYLD8MRoqT7EhGmheLOAIw4WOHBb9NokuIT+vf60hSX4yVaoS6xJU3R
	 ih2bQ0fKVz2VvKG2AtH1RZ/dPQ2mMExOjcbA8T97umtiTT2xgejxQF8mgl8bC0TwLFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797740696;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=RWlBx61TJmi68z7j8iLM5fm7x3BnGQQlBgAioGcZ2Ec=;
	b=GJ5gmgLfNKkdKPJvod5GbB5ThvWp6FXCRhO0JvyIpOd2b5yInE8X7CjKlM+5H7SvE3L6
	 mI28B/M1Baktsl3jYPGVr8GvDeRyinhKQzkwkkdbZ1cA+2XuwFzA3ARbQNViBsPBubfoK
	 eonq695NBd1PxSCeIgtKxCZOFkxfcothCfihMMotxeSwTt4+ZFqrZSkgkToBrwPPRnK2E
	 APejFJF/k2Ta1YjA543293JryDBO9LsunNXp5mKE+kNBkKoqJtZ+wP4jgwLxzfsgJAHeq
	 Udif0rzeWnDHAAdzqCu0BkQvBoMFnZzQyXLmAfS/rGsjeeoMCecLlUnqa5RwsjineQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="AI8UsQM/";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A9D606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sun, 20 Dec 2026 04:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6A9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AI8UsQM/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797740695; x=1829276695;
  h=date:from:to:cc:subject:message-id;
  bh=RWlBx61TJmi68z7j8iLM5fm7x3BnGQQlBgAioGcZ2Ec=;
  b=AI8UsQM/ciUOplIuWDZJsvuwPNYCRsweZjfM3yMIeF08cBUUXrbhZkNY
   h/gXvAisXeJl6HMWE+/GGrVkOpXmuEEChEQWmwxD3oRTf2L1NXltO9LmR
   6gRqPwlFKwQB0aNJsnHoI1BBykkzPAIByV+8lqtLHQ/t2nuEHH/2F99Gn
   WAwDXJbY1iUNsWoKs05ev8ynO4DxDdrh2X3Et/KlMNF14pBPG77Vk7ObY
   Tg39EA/3f0cBH1u6gaD1+hZy3xqhJqAJw47+m3Nuz7CNM39ZG3jsnHDIn
   pthRadf5rwuPBY8+SW9NrLfDp8qLRHTQUVnrVE2Jm5V+qNbAXWtIZWZjD
   Q==;
X-CSE-ConnectionGUID: 05w0ah4wRKKgMyOb/bk64w==
X-CSE-MsgGUID: vxodCJ9mSnug+PELBkjCzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6797988"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6797988"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 20:24:54 -0800
X-CSE-ConnectionGUID: W3ZcVG29QAWLHetFrbojYw==
X-CSE-MsgGUID: f3uvU64rS9ScB1T3nlqPbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18112481"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 19 Dec 2026 20:24:53 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xf8Ta-000000005D3-13LO;
	Sun, 20 Dec 2026 04:24:50 +0000
Date: Sun, 20 Dec 2026 05:24:39 +0100
From: kernel test robot <lkp@intel.com>
To: James Calligeros <jcalligeros99@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, Janne Grunau <j@jannau.net>,
 Oliver Bestmann <oliver.bestmann@googlemail.com>
Subject: [asahilinux:bits/200-dcp 207/237]
 drivers/gpu/drm/apple/plane.c:357:4: error: a label can only be part of a
 statement and a declaration is not a statement
Message-ID: <20261220052046.fP4NYpLw-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/AsahiLinux/linux bits/200-dcp
head:   e703a1b314335598cb9b1415991def4adc5071de
commit: bb0bce62dcb4e3def7b8ada42082b9fe8f86d397 [207/237] drm: apple: Add support for Apple Interchange framebuffers
config: arm64-randconfig-2004-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220052046.fP4NYpLw-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220052046.fP4NYpLw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261220052046.fP4NYpLw-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/gpu/drm/apple/plane.c: In function 'apple_plane_atomic_update':
>> drivers/gpu/drm/apple/plane.c:357:4: error: a label can only be part of a statement and a declaration is not a statement
       struct dcp_image_layout layout;
       ^~~~~~


vim +357 drivers/gpu/drm/apple/plane.c

   284	
   285	static void apple_plane_atomic_update(struct drm_plane *plane,
   286					      struct drm_atomic_commit *commit)
   287	{
   288		struct drm_plane_state *base = drm_atomic_get_new_plane_state(commit, plane);
   289		struct apple_plane_state *new_state;
   290		struct drm_gem_dma_object *obj;
   291		bool is_premultiplied = false;
   292	
   293		if (!base)
   294			return;
   295	
   296		new_state = to_apple_plane_state(base);
   297	
   298		if (!base->fb) {
   299			memset(&new_state->surf, 0, sizeof(new_state->surf));
   300			return;
   301		}
   302	
   303		struct drm_framebuffer *fb = base->fb;
   304		const struct drm_format_info *fmt = fb->format;
   305		/*
   306		 * DCP doesn't support XBGR8 / XRGB8 / XBGR2101010 natively. Blending as
   307		 * pre-multiplied alpha with a black background can be used as
   308		 * workaround for the bottommost plane.
   309		 */
   310		if (fmt->format == DRM_FORMAT_XRGB8888 ||
   311		    fmt->format == DRM_FORMAT_XBGR8888 ||
   312		    fmt->format == DRM_FORMAT_XBGR2101010)
   313			is_premultiplied = true;
   314	
   315		new_state->src_rect = drm_to_dcp_rect_fp(&base->src);
   316		new_state->dst_rect = drm_to_dcp_rect(&base->dst);
   317	
   318		new_state->surf = (struct dcp_surface){
   319			.is_premultiplied = is_premultiplied,
   320			.plane_cnt = fb->format->num_planes,
   321			.plane_cnt2 = fb->format->num_planes,
   322			.format = drm_format_to_dcp(fmt->format, base->color_range),
   323			.xfer_func = get_xfer_func(fmt->is_yuv, base->color_encoding),
   324			.colorspace = get_colorspace(fmt->is_yuv, base->color_encoding),
   325			.stride = fb->pitches[0],
   326			.width = fb->width,
   327			.height = fb->height,
   328			.surface_id = plane->base.id,
   329	
   330			/* Only used for compressed or multiplanar surfaces */
   331			.pix_size = 1,
   332			.pel_w = 1,
   333			.pel_h = 1,
   334			.has_comp = 1,
   335			.has_planes = 1,
   336			.has_compr_info = 1,
   337		};
   338	
   339		/* Populate plane information for planar formats */
   340		struct dcp_surface *surf = &new_state->surf;
   341		for (int i = 0; fb->format->num_planes && i < fb->format->num_planes; i++) {
   342			u32 width = drm_format_info_plane_width(fb->format, fb->width, i);
   343			u32 height = drm_format_info_plane_height(fb->format, fb->height, i);
   344			u32 bpp;
   345			u32 bw;
   346			u32 bh;
   347	
   348			surf->planes[i] = (struct dcp_plane_info){
   349				.width = width,
   350				.height = height,
   351				.base = fb->offsets[i] - fb->offsets[0],
   352				.offset = fb->offsets[i] - fb->offsets[0],
   353			};
   354	
   355			switch (fb->modifier) {
   356			case DRM_FORMAT_MOD_APPLE_INTERCHANGE:
 > 357				struct dcp_image_layout layout;
   358	
   359				bpp = drm_format_info_bpp(fmt, i);
   360				layout = apple_get_ix_layout(width, height, bpp, i, fmt->is_yuv);
   361	
   362				surf->planes[i].tile_w = layout.tile_w;
   363				surf->planes[i].tile_h = layout.tile_h;
   364				surf->planes[i].stride = layout.width_tiles * layout.tile_bytes;
   365				surf->planes[i].size = layout.meta_offset + layout.meta_size;
   366				surf->planes[i].tile_size = layout.tile_bytes;
   367				surf->planes[i].address_fmt = DCP_ADDR_FMT_INTERCHANGE_TILED;
   368	
   369				surf->compression_info[i] = (struct dcp_compression_info) {
   370					.tile_w = layout.tile_w,
   371					.tile_h = layout.tile_h,
   372					.data_offset = surf->planes[i].offset,
   373					.metadata_offset = surf->planes[i].offset + layout.meta_offset,
   374					.meta_bytes = layout.meta_tile_bytes,
   375					.tiles_w = layout.width_tiles,
   376					.tiles_h = layout.height_tiles,
   377					.tile_bytes = layout.tile_bytes,
   378					.row_stride = layout.width_tiles * layout.tile_bytes,
   379					.compression_type = DCP_COMPRESSION_INTERCHANGE,
   380				};
   381				break;
   382			case DRM_FORMAT_MOD_INVALID:
   383			case DRM_FORMAT_MOD_LINEAR:
   384				bh = drm_format_info_block_height(fb->format, i);
   385				bw = drm_format_info_block_width(fb->format, i);
   386				surf->planes[i].tile_w = bw;
   387				surf->planes[i].tile_h = bh;
   388				surf->planes[i].stride = fb->pitches[i];
   389				surf->planes[i].size = height * fb->pitches[i];
   390				surf->planes[i].tile_size = bw * bh;
   391				surf->planes[i].address_fmt = DCP_ADDR_FMT_LINEAR;
   392				break;
   393			default:
   394				break;
   395			}
   396	
   397			surf->buf_size += surf->planes[i].size;
   398		}
   399	
   400		/* the obvious helper call drm_fb_dma_get_gem_addr() adjusts
   401		 * the address for source x/y offsets. Since IOMFB has a direct
   402		 * support source position prefer that.
   403		 */
   404		obj = drm_fb_dma_get_gem_obj(base->fb, 0);
   405		if (obj)
   406			new_state->iova = obj->dma_addr + base->fb->offsets[0];
   407	}
   408	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
