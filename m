Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118226;
	b=iG6MsE+aAFuPCcgSE0WOooSLk05i5VeQVUQ5H25whvMf/Ey7vgQ7W5EtX7gW+4cUBuP1
	 0uHBDnRMUE+4DyGz3+pfbgFQfswLOCrNBesA89itVoyWyhURSVeWEli3LUH2I4tHtJwZi
	 u3tpxkkwbA6pnhTUHWfHUZhCl2m2i9XJ9erHUSu5HV+yXB+9xHn6WWAi4rLlzwxRPeioR
	 tUwS8kZ/qD9OIhKPisE5cYjGubYUOsECgC1EPl7M/86cXZaxVJ73UB5YDECnNb7pI3dF2
	 ubgkNzDk1Aa7RKcg2+SHHantKzUWYgYTgv/1LN8o4Dkf9M1a7yq/NJW2Xqn6fm9VVKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118226;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=Ym2m5x/ymhgj7XNXetR/O0YTxdYOdjepbX7wMXkkKSU=;
	b=gaAYc3VENlqkV/yiZKNYWpg7NsTO/eDF8H9KkTH3fDUL7xs7S/7gkUsrzw3luSnMNcqh
	 Vja7fQdiFqCIPGKcIlUObDLTEgxBZzhSF3Akndg3Pvl2i+blcmFWnYJ3XbK0HGMEDkfzg
	 eYJxNjRQ+HCD5r5JEqQ3dEQWqKIexOjIcRQ35nNRVRyM/FikuL3rwUqzCcBDx4wWn3QyR
	 oRTncDeE4I4Z9aZIWga8zAGuh1JfKDb3RxjpTfOeCGhYHZoNGcNRHadztjn43cBzFZUsr
	 G1rGPjcuJO15oYvdLgDy5VmVBdM1RwRYjWE/hOvdGcFlXVxMDNClKkdj25wWGfhe16Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FgsdYt0C;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3697A606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 13:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3697A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FgsdYt0C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798118226; x=1829654226;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Ym2m5x/ymhgj7XNXetR/O0YTxdYOdjepbX7wMXkkKSU=;
  b=FgsdYt0CP59oPl+5aMXTTvP/AtFkwcAJRIy/7cnxA2Rw4jB9moLqwkMV
   6mnlZRdy0loJ4j6pm2Ac/P4tkF4lMKQEu+1UEKKujhF2JKEqKPj3f0p3/
   O1LWJPKqOk0BfuuMtDal8kZaS7NawWRnx6u3klpLHghwq76w3CYSj+veT
   Kh0ENzs/yucRqxYvLGRuln3zHtENqjCtmEehF3iTdcwfcSH2gIgrhrAbQ
   k/xZLA2yHo4c8K/aSbxzJX62o0+DDNtWLt3SXiXZfGYMnICTSBeUlqTa8
   whNpdCsw7Vz+roD16W/wADP6HBYrZKKhPVhfGhyUMfZZRhQzTIkvQ+2pY
   g==;
X-CSE-ConnectionGUID: FqWuywucQwWKOAbjWcL47g==
X-CSE-MsgGUID: bbt7dkp6TsCYSRNi/4aeyA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7254666"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7254666"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 05:17:05 -0800
X-CSE-ConnectionGUID: uR8YwiwfQ8yIciJjV5LYig==
X-CSE-MsgGUID: bx5F2a/4Rzen+jIEtumpXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19822252"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 24 Dec 2026 05:17:02 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgigl-000000001qN-42vF;
	Thu, 24 Dec 2026 13:16:59 +0000
Date: Thu, 24 Dec 2026 14:16:36 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android13-5.15 2/2]
 =?us-ascii?Q?drivers/gpu/drm/amd/amdgpu/../display/dc/dml/dcn30/displ?=
 =?us-ascii?Q?ay=5Fmode=5Fvba=5F30.c:3647:6:?= warning: stack frame size
 (2896) exceeds limit (2048) in
 'dml30_ModeSupportAndSystemConfigurationFull'
Message-ID: <20261224141153.gzpMMgHZ-lkp@intel.com>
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
Content-Type: text/plain; charset=us-ascii

tree:   https://android.googlesource.com/kernel/common android13-5.15
head:   f0804c70c8ba1d2b6e84a49c7d7c0e04be05e37b
commit: d08146795689a0b2563b1eec8e4b6f4d050b2453 [2/2] drm/amd/display: Do not add '-mhard-float' to dml_ccflags for clang
config: x86_64-randconfig-r2309-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224141153.gzpMMgHZ-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project b60438191e575262ff44ab5583f2efee7d8e15cb)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224141153.gzpMMgHZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224141153.gzpMMgHZ-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from <built-in>:3:
   In file included from include/linux/compiler_types.h:80:
   include/linux/compiler-clang.h:24:9: warning: '__SANITIZE_ADDRESS__' macro redefined [-Wmacro-redefined]
      24 | #define __SANITIZE_ADDRESS__
         |         ^
   <built-in>:371:9: note: previous definition is here
     371 | #define __SANITIZE_ADDRESS__ 1
         |         ^
   drivers/gpu/drm/amd/amdgpu/../display/dc/dml/dcn30/display_mode_vba_30.c:3058:10: warning: variable 'MaxUsedBW' set but not used [-Wunused-but-set-variable]
    3058 |                 double MaxUsedBW = 0;
         |                        ^
   drivers/gpu/drm/amd/amdgpu/../display/dc/dml/dcn30/display_mode_vba_30.c:1921:13: warning: stack frame size (2360) exceeds limit (2048) in 'DISPCLKDPPCLKDCFCLKDeepSleepPrefetchParametersWatermarksAndPerformanceCalculation' [-Wframe-larger-than]
    1921 | static void DISPCLKDPPCLKDCFCLKDeepSleepPrefetchParametersWatermarksAndPerformanceCalculation(
         |             ^
>> drivers/gpu/drm/amd/amdgpu/../display/dc/dml/dcn30/display_mode_vba_30.c:3647:6: warning: stack frame size (2896) exceeds limit (2048) in 'dml30_ModeSupportAndSystemConfigurationFull' [-Wframe-larger-than]
    3647 | void dml30_ModeSupportAndSystemConfigurationFull(struct display_mode_lib *mode_lib)
         |      ^
   4 warnings generated.


vim +/dml30_ModeSupportAndSystemConfigurationFull +3647 drivers/gpu/drm/amd/amdgpu/../display/dc/dml/dcn30/display_mode_vba_30.c

6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3646  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21 @3647  void dml30_ModeSupportAndSystemConfigurationFull(struct display_mode_lib *mode_lib)
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3648  {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3649  	struct vba_vars_st *v = &mode_lib->vba;
61d861cf478576d Nicholas Kazlauskas 2020-05-13  3650  	int MinPrefetchMode, MaxPrefetchMode;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3651  	int i;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3652  	unsigned int j, k, m;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3653  	bool   EnoughWritebackUnits = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3654  	bool   WritebackModeSupport = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3655  	bool   ViewportExceedsSurface = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3656  	double MaxTotalVActiveRDBandwidth = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3657  	long ReorderingBytes = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3658  	bool NotUrgentLatencyHiding[DC__NUM_DPP__MAX] = { 0 };
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3659  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3660  	/*MODE SUPPORT, VOLTAGE STATE AND SOC CONFIGURATION*/
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3661  
61d861cf478576d Nicholas Kazlauskas 2020-05-13  3662  	CalculateMinAndMaxPrefetchMode(
61d861cf478576d Nicholas Kazlauskas 2020-05-13  3663  		mode_lib->vba.AllowDRAMSelfRefreshOrDRAMClockChangeInVblank,
61d861cf478576d Nicholas Kazlauskas 2020-05-13  3664  		&MinPrefetchMode, &MaxPrefetchMode);
61d861cf478576d Nicholas Kazlauskas 2020-05-13  3665  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3666  	/*Scale Ratio, taps Support Check*/
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3667  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3668  	v->ScaleRatioAndTapsSupport = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3669  	for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3670  		if (v->ScalerEnabled[k] == false
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3671  				&& ((v->SourcePixelFormat[k] != dm_444_64
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3672  						&& v->SourcePixelFormat[k] != dm_444_32
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3673  						&& v->SourcePixelFormat[k] != dm_444_16
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3674  						&& v->SourcePixelFormat[k] != dm_mono_16
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3675  						&& v->SourcePixelFormat[k] != dm_mono_8
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3676  						&& v->SourcePixelFormat[k] != dm_rgbe
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3677  						&& v->SourcePixelFormat[k] != dm_rgbe_alpha)
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3678  						|| v->HRatio[k] != 1.0
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3679  						|| v->htaps[k] != 1.0
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3680  						|| v->VRatio[k] != 1.0
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3681  						|| v->vtaps[k] != 1.0)) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3682  			v->ScaleRatioAndTapsSupport = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3683  		} else if (v->vtaps[k] < 1.0 || v->vtaps[k] > 8.0
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3684  				|| v->htaps[k] < 1.0 || v->htaps[k] > 8.0
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3685  				|| (v->htaps[k] > 1.0
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3686  						&& (v->htaps[k] % 2) == 1)
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3687  				|| v->HRatio[k] > v->MaxHSCLRatio
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3688  				|| v->VRatio[k] > v->MaxVSCLRatio
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3689  				|| v->HRatio[k] > v->htaps[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3690  				|| v->VRatio[k] > v->vtaps[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3691  				|| (v->SourcePixelFormat[k] != dm_444_64
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3692  						&& v->SourcePixelFormat[k] != dm_444_32
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3693  						&& v->SourcePixelFormat[k] != dm_444_16
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3694  						&& v->SourcePixelFormat[k] != dm_mono_16
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3695  						&& v->SourcePixelFormat[k] != dm_mono_8
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3696  						&& v->SourcePixelFormat[k] != dm_rgbe
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3697  						&& (v->VTAPsChroma[k] < 1
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3698  							|| v->VTAPsChroma[k] > 8
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3699  							|| v->HTAPsChroma[k] < 1
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3700  							|| v->HTAPsChroma[k] > 8
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3701  							|| (v->HTAPsChroma[k] > 1 && v->HTAPsChroma[k] % 2 == 1)
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3702  							|| v->HRatioChroma[k] > v->MaxHSCLRatio
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3703  							|| v->VRatioChroma[k] > v->MaxVSCLRatio
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3704  							|| v->HRatioChroma[k] > v->HTAPsChroma[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3705  							|| v->VRatioChroma[k] > v->VTAPsChroma[k]))) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3706  			v->ScaleRatioAndTapsSupport = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3707  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3708  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3709  	/*Source Format, Pixel Format and Scan Support Check*/
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3710  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3711  	v->SourceFormatPixelAndScanSupport = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3712  	for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3713  		if ((v->SurfaceTiling[k] == dm_sw_linear && (!(v->SourceScan[k] != dm_vert) || v->DCCEnable[k] == true))
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3714  				|| ((v->SurfaceTiling[k] == dm_sw_64kb_d || v->SurfaceTiling[k] == dm_sw_64kb_d_t || v->SurfaceTiling[k] == dm_sw_64kb_d_x)
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3715  						&& !(v->SourcePixelFormat[k] == dm_444_64))) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3716  			v->SourceFormatPixelAndScanSupport = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3717  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3718  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3719  	/*Bandwidth Support Check*/
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3720  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3721  	for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3722  		CalculateBytePerPixelAnd256BBlockSizes(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3723  				v->SourcePixelFormat[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3724  				v->SurfaceTiling[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3725  				&v->BytePerPixelY[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3726  				&v->BytePerPixelC[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3727  				&v->BytePerPixelInDETY[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3728  				&v->BytePerPixelInDETC[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3729  				&v->Read256BlockHeightY[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3730  				&v->Read256BlockHeightC[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3731  				&v->Read256BlockWidthY[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3732  				&v->Read256BlockWidthC[k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3733  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3734  	for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3735  		if (v->SourceScan[k] != dm_vert) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3736  			v->SwathWidthYSingleDPP[k] = v->ViewportWidth[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3737  			v->SwathWidthCSingleDPP[k] = v->ViewportWidthChroma[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3738  		} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3739  			v->SwathWidthYSingleDPP[k] = v->ViewportHeight[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3740  			v->SwathWidthCSingleDPP[k] = v->ViewportHeightChroma[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3741  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3742  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3743  	for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3744  		v->ReadBandwidthLuma[k] = v->SwathWidthYSingleDPP[k] * dml_ceil(v->BytePerPixelInDETY[k], 1.0) / (v->HTotal[k] / v->PixelClock[k]) * v->VRatio[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3745  		v->ReadBandwidthChroma[k] = v->SwathWidthYSingleDPP[k] / 2 * dml_ceil(v->BytePerPixelInDETC[k], 2.0) / (v->HTotal[k] / v->PixelClock[k]) * v->VRatio[k] / 2.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3746  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3747  	for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3748  		if (v->WritebackEnable[k] == true
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3749  				&& v->WritebackPixelFormat[k] == dm_444_64) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3750  			v->WriteBandwidth[k] = v->WritebackDestinationWidth[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3751  					* v->WritebackDestinationHeight[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3752  					/ (v->WritebackSourceHeight[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3753  							* v->HTotal[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3754  							/ v->PixelClock[k]) * 8.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3755  		} else if (v->WritebackEnable[k] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3756  			v->WriteBandwidth[k] = v->WritebackDestinationWidth[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3757  					* v->WritebackDestinationHeight[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3758  					/ (v->WritebackSourceHeight[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3759  							* v->HTotal[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3760  							/ v->PixelClock[k]) * 4.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3761  		} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3762  			v->WriteBandwidth[k] = 0.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3763  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3764  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3765  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3766  	/*Writeback Latency support check*/
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3767  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3768  	v->WritebackLatencySupport = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3769  	for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3770  		if (v->WritebackEnable[k] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3771  			if (v->WritebackConfiguration == dm_whole_buffer_for_single_stream_no_interleave ||
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3772  			    v->WritebackConfiguration == dm_whole_buffer_for_single_stream_interleave) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3773  				if (v->WriteBandwidth[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3774  						> 2.0 * v->WritebackInterfaceBufferSize * 1024
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3775  								/ v->WritebackLatency) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3776  					v->WritebackLatencySupport = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3777  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3778  			} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3779  				if (v->WriteBandwidth[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3780  						> v->WritebackInterfaceBufferSize * 1024
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3781  								/ v->WritebackLatency) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3782  					v->WritebackLatencySupport = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3783  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3784  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3785  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3786  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3787  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3788  	/*Writeback Mode Support Check*/
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3789  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3790  	v->TotalNumberOfActiveWriteback = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3791  	for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3792  		if (v->WritebackEnable[k] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3793  			v->TotalNumberOfActiveWriteback =
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3794  					v->TotalNumberOfActiveWriteback + 1;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3795  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3796  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3797  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3798  	if (v->TotalNumberOfActiveWriteback > v->MaxNumWriteback) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3799  		EnoughWritebackUnits = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3800  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3801  	if (!v->WritebackSupportInterleaveAndUsingWholeBufferForASingleStream
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3802  			&& (v->WritebackConfiguration == dm_whole_buffer_for_single_stream_no_interleave
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3803  					|| v->WritebackConfiguration == dm_whole_buffer_for_single_stream_interleave)) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3804  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3805  		WritebackModeSupport = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3806  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3807  	if (v->WritebackConfiguration == dm_whole_buffer_for_single_stream_no_interleave && v->TotalNumberOfActiveWriteback > 1) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3808  		WritebackModeSupport = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3809  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3810  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3811  	/*Writeback Scale Ratio and Taps Support Check*/
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3812  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3813  	v->WritebackScaleRatioAndTapsSupport = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3814  	for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3815  		if (v->WritebackEnable[k] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3816  			if (v->WritebackHRatio[k] > v->WritebackMaxHSCLRatio
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3817  					|| v->WritebackVRatio[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3818  							> v->WritebackMaxVSCLRatio
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3819  					|| v->WritebackHRatio[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3820  							< v->WritebackMinHSCLRatio
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3821  					|| v->WritebackVRatio[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3822  							< v->WritebackMinVSCLRatio
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3823  					|| v->WritebackHTaps[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3824  							> v->WritebackMaxHSCLTaps
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3825  					|| v->WritebackVTaps[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3826  							> v->WritebackMaxVSCLTaps
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3827  					|| v->WritebackHRatio[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3828  							> v->WritebackHTaps[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3829  					|| v->WritebackVRatio[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3830  							> v->WritebackVTaps[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3831  					|| (v->WritebackHTaps[k] > 2.0
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3832  							&& ((v->WritebackHTaps[k] % 2)
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3833  									== 1))) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3834  				v->WritebackScaleRatioAndTapsSupport = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3835  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3836  			if (2.0 * v->WritebackDestinationWidth[k] * (v->WritebackVTaps[k] - 1) * 57 > v->WritebackLineBufferSize) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3837  				v->WritebackScaleRatioAndTapsSupport = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3838  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3839  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3840  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3841  	/*Maximum DISPCLK/DPPCLK Support check*/
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3842  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3843  	v->WritebackRequiredDISPCLK = 0.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3844  	for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3845  		if (v->WritebackEnable[k] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3846  			v->WritebackRequiredDISPCLK = dml_max(v->WritebackRequiredDISPCLK,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3847  					dml30_CalculateWriteBackDISPCLK(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3848  							v->WritebackPixelFormat[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3849  							v->PixelClock[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3850  							v->WritebackHRatio[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3851  							v->WritebackVRatio[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3852  							v->WritebackHTaps[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3853  							v->WritebackVTaps[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3854  							v->WritebackSourceWidth[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3855  							v->WritebackDestinationWidth[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3856  							v->HTotal[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3857  							v->WritebackLineBufferSize));
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3858  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3859  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3860  	for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3861  		if (v->HRatio[k] > 1.0) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3862  			v->PSCL_FACTOR[k] = dml_min(v->MaxDCHUBToPSCLThroughput, v->MaxPSCLToLBThroughput * v->HRatio[k] / dml_ceil(v->htaps[k] / 6.0, 1.0));
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3863  		} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3864  			v->PSCL_FACTOR[k] = dml_min(v->MaxDCHUBToPSCLThroughput, v->MaxPSCLToLBThroughput);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3865  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3866  		if (v->BytePerPixelC[k] == 0.0) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3867  			v->PSCL_FACTOR_CHROMA[k] = 0.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3868  			v->MinDPPCLKUsingSingleDPP[k] = v->PixelClock[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3869  					* dml_max3(v->vtaps[k] / 6.0 * dml_min(1.0, v->HRatio[k]), v->HRatio[k] * v->VRatio[k] / v->PSCL_FACTOR[k], 1.0);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3870  			if ((v->htaps[k] > 6.0 || v->vtaps[k] > 6.0) && v->MinDPPCLKUsingSingleDPP[k] < 2.0 * v->PixelClock[k]) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3871  				v->MinDPPCLKUsingSingleDPP[k] = 2.0 * v->PixelClock[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3872  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3873  		} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3874  			if (v->HRatioChroma[k] > 1.0) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3875  				v->PSCL_FACTOR_CHROMA[k] = dml_min(v->MaxDCHUBToPSCLThroughput,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3876  						v->MaxPSCLToLBThroughput * v->HRatioChroma[k] / dml_ceil(v->HTAPsChroma[k] / 6.0, 1.0));
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3877  			} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3878  				v->PSCL_FACTOR_CHROMA[k] = dml_min(v->MaxDCHUBToPSCLThroughput, v->MaxPSCLToLBThroughput);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3879  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3880  			v->MinDPPCLKUsingSingleDPP[k] = v->PixelClock[k] * dml_max5(v->vtaps[k] / 6.0 * dml_min(1.0, v->HRatio[k]),
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3881  							v->HRatio[k] * v->VRatio[k] / v->PSCL_FACTOR[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3882  							v->VTAPsChroma[k] / 6.0 * dml_min(1.0, v->HRatioChroma[k]),
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3883  							v->HRatioChroma[k] * v->VRatioChroma[k] / v->PSCL_FACTOR_CHROMA[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3884  							1.0);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3885  			if ((v->htaps[k] > 6.0 || v->vtaps[k] > 6.0 || v->HTAPsChroma[k] > 6.0 || v->VTAPsChroma[k] > 6.0)
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3886  					&& v->MinDPPCLKUsingSingleDPP[k] < 2.0 * v->PixelClock[k]) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3887  				v->MinDPPCLKUsingSingleDPP[k] = 2.0 * v->PixelClock[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3888  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3889  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3890  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3891  	for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3892  		int MaximumSwathWidthSupportLuma = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3893  		int MaximumSwathWidthSupportChroma = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3894  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3895  		if (v->SurfaceTiling[k] == dm_sw_linear) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3896  			MaximumSwathWidthSupportLuma = 8192.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3897  		} else if (v->SourceScan[k] == dm_vert && v->BytePerPixelC[k] > 0) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3898  			MaximumSwathWidthSupportLuma = 2880.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3899  		} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3900  			MaximumSwathWidthSupportLuma = 5760.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3901  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3902  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3903  		if (v->SourcePixelFormat[k] == dm_420_8 || v->SourcePixelFormat[k] == dm_420_10 || v->SourcePixelFormat[k] == dm_420_12) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3904  			MaximumSwathWidthSupportChroma = MaximumSwathWidthSupportLuma / 2.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3905  		} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3906  			MaximumSwathWidthSupportChroma = MaximumSwathWidthSupportLuma;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3907  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3908  		v->MaximumSwathWidthInLineBufferLuma = v->LineBufferSize * dml_max(v->HRatio[k], 1.0) / v->LBBitPerPixel[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3909  				/ (v->vtaps[k] + dml_max(dml_ceil(v->VRatio[k], 1.0) - 2, 0.0));
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3910  		if (v->BytePerPixelC[k] == 0.0) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3911  			v->MaximumSwathWidthInLineBufferChroma = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3912  		} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3913  			v->MaximumSwathWidthInLineBufferChroma = v->LineBufferSize * dml_max(v->HRatioChroma[k], 1.0) / v->LBBitPerPixel[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3914  					/ (v->VTAPsChroma[k] + dml_max(dml_ceil(v->VRatioChroma[k], 1.0) - 2, 0.0));
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3915  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3916  		v->MaximumSwathWidthLuma[k] = dml_min(MaximumSwathWidthSupportLuma, v->MaximumSwathWidthInLineBufferLuma);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3917  		v->MaximumSwathWidthChroma[k] = dml_min(MaximumSwathWidthSupportChroma, v->MaximumSwathWidthInLineBufferChroma);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3918  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3919  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3920  	CalculateSwathAndDETConfiguration(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3921  			true,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3922  			v->NumberOfActivePlanes,
4469201b19354a2 Chaitanya Dhere     2021-04-20  3923  			v->DETBufferSizeInKByte[0],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3924  			v->MaximumSwathWidthLuma,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3925  			v->MaximumSwathWidthChroma,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3926  			v->SourceScan,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3927  			v->SourcePixelFormat,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3928  			v->SurfaceTiling,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3929  			v->ViewportWidth,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3930  			v->ViewportHeight,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3931  			v->SurfaceWidthY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3932  			v->SurfaceWidthC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3933  			v->SurfaceHeightY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3934  			v->SurfaceHeightC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3935  			v->Read256BlockHeightY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3936  			v->Read256BlockHeightC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3937  			v->Read256BlockWidthY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3938  			v->Read256BlockWidthC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3939  			v->odm_combine_dummy,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3940  			v->BlendingAndTiming,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3941  			v->BytePerPixelY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3942  			v->BytePerPixelC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3943  			v->BytePerPixelInDETY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3944  			v->BytePerPixelInDETC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3945  			v->HActive,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3946  			v->HRatio,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3947  			v->HRatioChroma,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3948  			v->DPPPerPlane,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3949  			v->swath_width_luma_ub,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3950  			v->swath_width_chroma_ub,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3951  			v->SwathWidthY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3952  			v->SwathWidthC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3953  			v->SwathHeightY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3954  			v->SwathHeightC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3955  			v->DETBufferSizeY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3956  			v->DETBufferSizeC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3957  			v->SingleDPPViewportSizeSupportPerPlane,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3958  			&v->ViewportSizeSupport[0][0]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3959  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3960  	for (i = 0; i < v->soc.num_states; i++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3961  		for (j = 0; j < 2; j++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3962  			v->MaxDispclkRoundedDownToDFSGranularity = RoundToDFSGranularityDown(v->MaxDispclk[i], v->DISPCLKDPPCLKVCOSpeed);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3963  			v->MaxDppclkRoundedDownToDFSGranularity = RoundToDFSGranularityDown(v->MaxDppclk[i], v->DISPCLKDPPCLKVCOSpeed);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3964  			v->RequiredDISPCLK[i][j] = 0.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3965  			v->DISPCLK_DPPCLK_Support[i][j] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3966  			for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3967  				v->PlaneRequiredDISPCLKWithoutODMCombine = v->PixelClock[k] * (1.0 + v->DISPCLKDPPCLKDSCCLKDownSpreading / 100.0)
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3968  						* (1.0 + v->DISPCLKRampingMargin / 100.0);
e4e3678260e9734 Wesley Chalmers     2021-04-28  3969  				if ((v->PlaneRequiredDISPCLKWithoutODMCombine >= v->MaxDispclk[i] && v->MaxDispclk[i] == v->MaxDispclk[mode_lib->soc.num_states - 1]
e4e3678260e9734 Wesley Chalmers     2021-04-28  3970  						&& v->MaxDppclk[i] == v->MaxDppclk[mode_lib->soc.num_states - 1])) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3971  					v->PlaneRequiredDISPCLKWithoutODMCombine = v->PixelClock[k] * (1 + v->DISPCLKDPPCLKDSCCLKDownSpreading / 100.0);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3972  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3973  				v->PlaneRequiredDISPCLKWithODMCombine2To1 = v->PixelClock[k] / 2 * (1 + v->DISPCLKDPPCLKDSCCLKDownSpreading / 100.0)
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3974  						* (1 + v->DISPCLKRampingMargin / 100.0);
e4e3678260e9734 Wesley Chalmers     2021-04-28  3975  				if ((v->PlaneRequiredDISPCLKWithODMCombine2To1 >= v->MaxDispclk[i] && v->MaxDispclk[i] == v->MaxDispclk[mode_lib->soc.num_states - 1]
e4e3678260e9734 Wesley Chalmers     2021-04-28  3976  						&& v->MaxDppclk[i] == v->MaxDppclk[mode_lib->soc.num_states - 1])) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3977  					v->PlaneRequiredDISPCLKWithODMCombine2To1 = v->PixelClock[k] / 2 * (1 + v->DISPCLKDPPCLKDSCCLKDownSpreading / 100.0);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3978  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3979  				v->PlaneRequiredDISPCLKWithODMCombine4To1 = v->PixelClock[k] / 4 * (1 + v->DISPCLKDPPCLKDSCCLKDownSpreading / 100.0)
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3980  						* (1 + v->DISPCLKRampingMargin / 100.0);
e4e3678260e9734 Wesley Chalmers     2021-04-28  3981  				if ((v->PlaneRequiredDISPCLKWithODMCombine4To1 >= v->MaxDispclk[i] && v->MaxDispclk[i] == v->MaxDispclk[mode_lib->soc.num_states - 1]
e4e3678260e9734 Wesley Chalmers     2021-04-28  3982  						&& v->MaxDppclk[i] == v->MaxDppclk[mode_lib->soc.num_states - 1])) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3983  					v->PlaneRequiredDISPCLKWithODMCombine4To1 = v->PixelClock[k] / 4 * (1 + v->DISPCLKDPPCLKDSCCLKDownSpreading / 100.0);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3984  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3985  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3986  				if (v->ODMCombinePolicy == dm_odm_combine_policy_none) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3987  					v->ODMCombineEnablePerState[i][k] = dm_odm_combine_mode_disabled;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3988  					v->PlaneRequiredDISPCLK = v->PlaneRequiredDISPCLKWithoutODMCombine;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3989  				} else if (v->ODMCombinePolicy == dm_odm_combine_policy_2to1) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3990  					v->ODMCombineEnablePerState[i][k] = dm_odm_combine_mode_2to1;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3991  					v->PlaneRequiredDISPCLK = v->PlaneRequiredDISPCLKWithODMCombine2To1;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3992  				} else if (v->ODMCombinePolicy == dm_odm_combine_policy_4to1
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3993  						|| v->PlaneRequiredDISPCLKWithODMCombine2To1 > v->MaxDispclkRoundedDownToDFSGranularity) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3994  					v->ODMCombineEnablePerState[i][k] = dm_odm_combine_mode_4to1;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3995  					v->PlaneRequiredDISPCLK = v->PlaneRequiredDISPCLKWithODMCombine4To1;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3996  				} else if (v->PlaneRequiredDISPCLKWithoutODMCombine > v->MaxDispclkRoundedDownToDFSGranularity) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3997  					v->ODMCombineEnablePerState[i][k] = dm_odm_combine_mode_2to1;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3998  					v->PlaneRequiredDISPCLK = v->PlaneRequiredDISPCLKWithODMCombine2To1;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  3999  				} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4000  					v->ODMCombineEnablePerState[i][k] = dm_odm_combine_mode_disabled;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4001  					v->PlaneRequiredDISPCLK = v->PlaneRequiredDISPCLKWithoutODMCombine;
346cf627fb27c0f Nikola Cornij       2021-05-18  4002  				}
346cf627fb27c0f Nikola Cornij       2021-05-18  4003  				if (v->DSCEnabled[k] && v->HActive[k] > DCN30_MAX_DSC_IMAGE_WIDTH
346cf627fb27c0f Nikola Cornij       2021-05-18  4004  						&& v->ODMCombineEnablePerState[i][k] != dm_odm_combine_mode_4to1) {
346cf627fb27c0f Nikola Cornij       2021-05-18  4005  					if (v->HActive[k] / 2 > DCN30_MAX_DSC_IMAGE_WIDTH) {
346cf627fb27c0f Nikola Cornij       2021-05-18  4006  						v->ODMCombineEnablePerState[i][k] = dm_odm_combine_mode_4to1;
346cf627fb27c0f Nikola Cornij       2021-05-18  4007  						v->PlaneRequiredDISPCLK = v->PlaneRequiredDISPCLKWithODMCombine4To1;
346cf627fb27c0f Nikola Cornij       2021-05-18  4008  					} else {
346cf627fb27c0f Nikola Cornij       2021-05-18  4009  						v->ODMCombineEnablePerState[i][k] = dm_odm_combine_mode_2to1;
346cf627fb27c0f Nikola Cornij       2021-05-18  4010  						v->PlaneRequiredDISPCLK = v->PlaneRequiredDISPCLKWithODMCombine2To1;
346cf627fb27c0f Nikola Cornij       2021-05-18  4011  					}
346cf627fb27c0f Nikola Cornij       2021-05-18  4012  				}
346cf627fb27c0f Nikola Cornij       2021-05-18  4013  				if (v->OutputFormat[k] == dm_420 && v->HActive[k] > DCN30_MAX_FMT_420_BUFFER_WIDTH
346cf627fb27c0f Nikola Cornij       2021-05-18  4014  						&& v->ODMCombineEnablePerState[i][k] != dm_odm_combine_mode_4to1) {
346cf627fb27c0f Nikola Cornij       2021-05-18  4015  					if (v->HActive[k] / 2 > DCN30_MAX_FMT_420_BUFFER_WIDTH) {
346cf627fb27c0f Nikola Cornij       2021-05-18  4016  						v->ODMCombineEnablePerState[i][k] = dm_odm_combine_mode_4to1;
346cf627fb27c0f Nikola Cornij       2021-05-18  4017  						v->PlaneRequiredDISPCLK = v->PlaneRequiredDISPCLKWithODMCombine4To1;
346cf627fb27c0f Nikola Cornij       2021-05-18  4018  					} else {
f8b9f9a599db594 Chris Park          2020-06-09  4019  						v->ODMCombineEnablePerState[i][k] = dm_odm_combine_mode_2to1;
f8b9f9a599db594 Chris Park          2020-06-09  4020  						v->PlaneRequiredDISPCLK = v->PlaneRequiredDISPCLKWithODMCombine2To1;
f8b9f9a599db594 Chris Park          2020-06-09  4021  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4022  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4023  				if (v->ODMCombineEnablePerState[i][k] == dm_odm_combine_mode_4to1) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4024  					v->MPCCombine[i][j][k] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4025  					v->NoOfDPP[i][j][k] = 4;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4026  					v->RequiredDPPCLK[i][j][k] = v->MinDPPCLKUsingSingleDPP[k] * (1 + v->DISPCLKDPPCLKDSCCLKDownSpreading / 100.0) / 4;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4027  				} else if (v->ODMCombineEnablePerState[i][k] == dm_odm_combine_mode_2to1) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4028  					v->MPCCombine[i][j][k] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4029  					v->NoOfDPP[i][j][k] = 2;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4030  					v->RequiredDPPCLK[i][j][k] = v->MinDPPCLKUsingSingleDPP[k] * (1 + v->DISPCLKDPPCLKDSCCLKDownSpreading / 100.0) / 2;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4031  				} else if ((v->WhenToDoMPCCombine == dm_mpc_never
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4032  						|| (v->MinDPPCLKUsingSingleDPP[k] * (1 + v->DISPCLKDPPCLKDSCCLKDownSpreading / 100.0) <= v->MaxDppclkRoundedDownToDFSGranularity
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4033  								&& v->SingleDPPViewportSizeSupportPerPlane[k] == true))) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4034  					v->MPCCombine[i][j][k] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4035  					v->NoOfDPP[i][j][k] = 1;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4036  					v->RequiredDPPCLK[i][j][k] = v->MinDPPCLKUsingSingleDPP[k] * (1.0 + v->DISPCLKDPPCLKDSCCLKDownSpreading / 100.0);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4037  				} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4038  					v->MPCCombine[i][j][k] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4039  					v->NoOfDPP[i][j][k] = 2;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4040  					v->RequiredDPPCLK[i][j][k] = v->MinDPPCLKUsingSingleDPP[k] * (1.0 + v->DISPCLKDPPCLKDSCCLKDownSpreading / 100.0) / 2.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4041  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4042  				v->RequiredDISPCLK[i][j] = dml_max(v->RequiredDISPCLK[i][j], v->PlaneRequiredDISPCLK);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4043  				if ((v->MinDPPCLKUsingSingleDPP[k] / v->NoOfDPP[i][j][k] * (1.0 + v->DISPCLKDPPCLKDSCCLKDownSpreading / 100.0)
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4044  						> v->MaxDppclkRoundedDownToDFSGranularity) || (v->PlaneRequiredDISPCLK > v->MaxDispclkRoundedDownToDFSGranularity)) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4045  					v->DISPCLK_DPPCLK_Support[i][j] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4046  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4047  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4048  			v->TotalNumberOfActiveDPP[i][j] = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4049  			v->TotalNumberOfSingleDPPPlanes[i][j] = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4050  			for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4051  				v->TotalNumberOfActiveDPP[i][j] = v->TotalNumberOfActiveDPP[i][j] + v->NoOfDPP[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4052  				if (v->NoOfDPP[i][j][k] == 1)
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4053  					v->TotalNumberOfSingleDPPPlanes[i][j] = v->TotalNumberOfSingleDPPPlanes[i][j] + 1;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4054  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4055  			if (j == 1 && v->WhenToDoMPCCombine != dm_mpc_never) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4056  				while (!(v->TotalNumberOfActiveDPP[i][j] >= v->MaxNumDPP || v->TotalNumberOfSingleDPPPlanes[i][j] == 0)) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4057  					double BWOfNonSplitPlaneOfMaximumBandwidth = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4058  					unsigned int NumberOfNonSplitPlaneOfMaximumBandwidth = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4059  					BWOfNonSplitPlaneOfMaximumBandwidth = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4060  					NumberOfNonSplitPlaneOfMaximumBandwidth = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4061  					for (k = 0; k < v->NumberOfActivePlanes; ++k) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4062  						if (v->ReadBandwidthLuma[k] + v->ReadBandwidthChroma[k] > BWOfNonSplitPlaneOfMaximumBandwidth
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4063  								&& v->ODMCombineEnablePerState[i][k] == dm_odm_combine_mode_disabled && v->MPCCombine[i][j][k] == false) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4064  							BWOfNonSplitPlaneOfMaximumBandwidth = v->ReadBandwidthLuma[k] + v->ReadBandwidthChroma[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4065  							NumberOfNonSplitPlaneOfMaximumBandwidth = k;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4066  						}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4067  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4068  					v->MPCCombine[i][j][NumberOfNonSplitPlaneOfMaximumBandwidth] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4069  					v->NoOfDPP[i][j][NumberOfNonSplitPlaneOfMaximumBandwidth] = 2;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4070  					v->RequiredDPPCLK[i][j][NumberOfNonSplitPlaneOfMaximumBandwidth] = v->MinDPPCLKUsingSingleDPP[NumberOfNonSplitPlaneOfMaximumBandwidth]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4071  							* (1 + v->DISPCLKDPPCLKDSCCLKDownSpreading / 100) / 2;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4072  					v->TotalNumberOfActiveDPP[i][j] = v->TotalNumberOfActiveDPP[i][j] + 1;
b8cc3e504622e7d Dillon Varone       2021-02-19  4073  					v->TotalNumberOfSingleDPPPlanes[i][j] = v->TotalNumberOfSingleDPPPlanes[i][j] - 1;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4074  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4075  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4076  			if (v->TotalNumberOfActiveDPP[i][j] > v->MaxNumDPP) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4077  				v->RequiredDISPCLK[i][j] = 0.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4078  				v->DISPCLK_DPPCLK_Support[i][j] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4079  				for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4080  					v->ODMCombineEnablePerState[i][k] = dm_odm_combine_mode_disabled;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4081  					if (v->SingleDPPViewportSizeSupportPerPlane[k] == false && v->WhenToDoMPCCombine != dm_mpc_never) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4082  						v->MPCCombine[i][j][k] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4083  						v->NoOfDPP[i][j][k] = 2;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4084  						v->RequiredDPPCLK[i][j][k] = v->MinDPPCLKUsingSingleDPP[k] * (1.0 + v->DISPCLKDPPCLKDSCCLKDownSpreading / 100.0) / 2.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4085  					} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4086  						v->MPCCombine[i][j][k] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4087  						v->NoOfDPP[i][j][k] = 1;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4088  						v->RequiredDPPCLK[i][j][k] = v->MinDPPCLKUsingSingleDPP[k] * (1.0 + v->DISPCLKDPPCLKDSCCLKDownSpreading / 100.0);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4089  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4090  					if (!(v->MaxDispclk[i] == v->MaxDispclk[v->soc.num_states - 1] && v->MaxDppclk[i] == v->MaxDppclk[v->soc.num_states - 1])) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4091  						v->PlaneRequiredDISPCLK = v->PixelClock[k] * (1.0 + v->DISPCLKDPPCLKDSCCLKDownSpreading / 100.0)
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4092  								* (1.0 + v->DISPCLKRampingMargin / 100.0);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4093  					} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4094  						v->PlaneRequiredDISPCLK = v->PixelClock[k] * (1.0 + v->DISPCLKDPPCLKDSCCLKDownSpreading / 100.0);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4095  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4096  					v->RequiredDISPCLK[i][j] = dml_max(v->RequiredDISPCLK[i][j], v->PlaneRequiredDISPCLK);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4097  					if ((v->MinDPPCLKUsingSingleDPP[k] / v->NoOfDPP[i][j][k] * (1.0 + v->DISPCLKDPPCLKDSCCLKDownSpreading / 100.0)
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4098  							> v->MaxDppclkRoundedDownToDFSGranularity) || (v->PlaneRequiredDISPCLK > v->MaxDispclkRoundedDownToDFSGranularity)) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4099  						v->DISPCLK_DPPCLK_Support[i][j] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4100  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4101  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4102  				v->TotalNumberOfActiveDPP[i][j] = 0.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4103  				for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4104  					v->TotalNumberOfActiveDPP[i][j] = v->TotalNumberOfActiveDPP[i][j] + v->NoOfDPP[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4105  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4106  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4107  			v->RequiredDISPCLK[i][j] = dml_max(v->RequiredDISPCLK[i][j], v->WritebackRequiredDISPCLK);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4108  			if (v->MaxDispclkRoundedDownToDFSGranularity < v->WritebackRequiredDISPCLK) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4109  				v->DISPCLK_DPPCLK_Support[i][j] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4110  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4111  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4112  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4113  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4114  	/*Total Available Pipes Support Check*/
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4115  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4116  	for (i = 0; i < v->soc.num_states; i++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4117  		for (j = 0; j < 2; j++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4118  			if (v->TotalNumberOfActiveDPP[i][j] <= v->MaxNumDPP) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4119  				v->TotalAvailablePipesSupport[i][j] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4120  			} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4121  				v->TotalAvailablePipesSupport[i][j] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4122  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4123  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4124  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4125  	/*Display IO and DSC Support Check*/
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4126  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4127  	v->NonsupportedDSCInputBPC = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4128  	for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4129  		if (!(v->DSCInputBitPerComponent[k] == 12.0
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4130  				|| v->DSCInputBitPerComponent[k] == 10.0
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4131  				|| v->DSCInputBitPerComponent[k] == 8.0)) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4132  			v->NonsupportedDSCInputBPC = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4133  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4134  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4135  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4136  	/*Number Of DSC Slices*/
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4137  	for (k = 0; k < v->NumberOfActivePlanes; ++k) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4138  		if (v->BlendingAndTiming[k] == k) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4139  			if (v->PixelClockBackEnd[k] > 3200) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4140  				v->NumberOfDSCSlices[k] = dml_ceil(v->PixelClockBackEnd[k] / 400.0, 4.0);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4141  			} else if (v->PixelClockBackEnd[k] > 1360) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4142  				v->NumberOfDSCSlices[k] = 8;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4143  			} else if (v->PixelClockBackEnd[k] > 680) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4144  				v->NumberOfDSCSlices[k] = 4;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4145  			} else if (v->PixelClockBackEnd[k] > 340) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4146  				v->NumberOfDSCSlices[k] = 2;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4147  			} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4148  				v->NumberOfDSCSlices[k] = 1;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4149  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4150  		} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4151  			v->NumberOfDSCSlices[k] = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4152  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4153  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4154  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4155  	for (i = 0; i < v->soc.num_states; i++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4156  		for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4157  			v->RequiresDSC[i][k] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4158  			v->RequiresFEC[i][k] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4159  			if (v->BlendingAndTiming[k] == k) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4160  				if (v->Output[k] == dm_hdmi) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4161  					v->RequiresDSC[i][k] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4162  					v->RequiresFEC[i][k] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4163  					v->OutputBppPerState[i][k] = TruncToValidBPP(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4164  							dml_min(600.0, v->PHYCLKPerState[i]) * 10,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4165  							3,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4166  							v->HTotal[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4167  							v->HActive[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4168  							v->PixelClockBackEnd[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4169  							v->ForcedOutputLinkBPP[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4170  							false,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4171  							v->Output[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4172  							v->OutputFormat[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4173  							v->DSCInputBitPerComponent[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4174  							v->NumberOfDSCSlices[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4175  							v->AudioSampleRate[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4176  							v->AudioSampleLayout[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4177  							v->ODMCombineEnablePerState[i][k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4178  				} else if (v->Output[k] == dm_dp || v->Output[k] == dm_edp) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4179  					if (v->DSCEnable[k] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4180  						v->RequiresDSC[i][k] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4181  						v->LinkDSCEnable = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4182  						if (v->Output[k] == dm_dp) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4183  							v->RequiresFEC[i][k] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4184  						} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4185  							v->RequiresFEC[i][k] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4186  						}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4187  					} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4188  						v->RequiresDSC[i][k] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4189  						v->LinkDSCEnable = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4190  						v->RequiresFEC[i][k] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4191  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4192  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4193  					v->Outbpp = BPP_INVALID;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4194  					if (v->PHYCLKPerState[i] >= 270.0) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4195  						v->Outbpp = TruncToValidBPP(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4196  								(1.0 - v->Downspreading / 100.0) * 2700,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4197  								v->OutputLinkDPLanes[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4198  								v->HTotal[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4199  								v->HActive[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4200  								v->PixelClockBackEnd[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4201  								v->ForcedOutputLinkBPP[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4202  								v->LinkDSCEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4203  								v->Output[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4204  								v->OutputFormat[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4205  								v->DSCInputBitPerComponent[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4206  								v->NumberOfDSCSlices[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4207  								v->AudioSampleRate[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4208  								v->AudioSampleLayout[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4209  								v->ODMCombineEnablePerState[i][k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4210  						v->OutputBppPerState[i][k] = v->Outbpp;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4211  						// TODO: Need some other way to handle this nonsense
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4212  						// v->OutputTypeAndRatePerState[i][k] = v->Output[k] & " HBR"
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4213  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4214  					if (v->Outbpp == BPP_INVALID && v->PHYCLKPerState[i] >= 540.0) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4215  						v->Outbpp = TruncToValidBPP(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4216  								(1.0 - v->Downspreading / 100.0) * 5400,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4217  								v->OutputLinkDPLanes[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4218  								v->HTotal[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4219  								v->HActive[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4220  								v->PixelClockBackEnd[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4221  								v->ForcedOutputLinkBPP[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4222  								v->LinkDSCEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4223  								v->Output[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4224  								v->OutputFormat[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4225  								v->DSCInputBitPerComponent[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4226  								v->NumberOfDSCSlices[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4227  								v->AudioSampleRate[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4228  								v->AudioSampleLayout[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4229  								v->ODMCombineEnablePerState[i][k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4230  						v->OutputBppPerState[i][k] = v->Outbpp;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4231  						// TODO: Need some other way to handle this nonsense
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4232  						// v->OutputTypeAndRatePerState[i][k] = v->Output[k] & " HBR2"
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4233  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4234  					if (v->Outbpp == BPP_INVALID && v->PHYCLKPerState[i] >= 810.0) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4235  						v->Outbpp = TruncToValidBPP(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4236  								(1.0 - v->Downspreading / 100.0) * 8100,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4237  								v->OutputLinkDPLanes[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4238  								v->HTotal[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4239  								v->HActive[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4240  								v->PixelClockBackEnd[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4241  								v->ForcedOutputLinkBPP[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4242  								v->LinkDSCEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4243  								v->Output[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4244  								v->OutputFormat[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4245  								v->DSCInputBitPerComponent[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4246  								v->NumberOfDSCSlices[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4247  								v->AudioSampleRate[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4248  								v->AudioSampleLayout[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4249  								v->ODMCombineEnablePerState[i][k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4250  						if (v->Outbpp == BPP_INVALID && v->ForcedOutputLinkBPP[k] == 0) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4251  							//if (v->Outbpp == BPP_INVALID && v->DSCEnabled[k] == dm_dsc_enable_only_if_necessary && v->ForcedOutputLinkBPP[k] == 0) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4252  							v->RequiresDSC[i][k] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4253  							v->LinkDSCEnable = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4254  							if (v->Output[k] == dm_dp) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4255  								v->RequiresFEC[i][k] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4256  							}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4257  							v->Outbpp = TruncToValidBPP(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4258  									(1.0 - v->Downspreading / 100.0) * 8100,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4259  									v->OutputLinkDPLanes[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4260  									v->HTotal[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4261  									v->HActive[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4262  									v->PixelClockBackEnd[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4263  									v->ForcedOutputLinkBPP[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4264  									v->LinkDSCEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4265  									v->Output[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4266  									v->OutputFormat[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4267  									v->DSCInputBitPerComponent[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4268  									v->NumberOfDSCSlices[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4269  									v->AudioSampleRate[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4270  									v->AudioSampleLayout[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4271  									v->ODMCombineEnablePerState[i][k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4272  						}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4273  						v->OutputBppPerState[i][k] = v->Outbpp;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4274  						// TODO: Need some other way to handle this nonsense
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4275  						// v->OutputTypeAndRatePerState[i][k] = v->Output[k] & " HBR3"
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4276  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4277  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4278  			} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4279  				v->OutputBppPerState[i][k] = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4280  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4281  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4282  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4283  	for (i = 0; i < v->soc.num_states; i++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4284  		v->DIOSupport[i] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4285  		for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
91a51fbf24e2d9e Wesley Chalmers     2021-01-29  4286  			if (!v->skip_dio_check[k] && v->BlendingAndTiming[k] == k && (v->Output[k] == dm_dp || v->Output[k] == dm_edp || v->Output[k] == dm_hdmi)
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4287  					&& (v->OutputBppPerState[i][k] == 0
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4288  							|| (v->OutputFormat[k] == dm_420 && v->Interlace[k] == true && v->ProgressiveToInterlaceUnitInOPP == true))) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4289  				v->DIOSupport[i] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4290  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4291  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4292  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4293  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4294  	for (i = 0; i < v->soc.num_states; ++i) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4295  		v->ODMCombine4To1SupportCheckOK[i] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4296  		for (k = 0; k < v->NumberOfActivePlanes; ++k) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4297  			if (v->BlendingAndTiming[k] == k && v->ODMCombineEnablePerState[i][k] == dm_odm_combine_mode_4to1
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4298  					&& (v->ODMCombine4To1Supported == false || v->Output[k] == dm_dp || v->Output[k] == dm_edp || v->Output[k] == dm_hdmi)) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4299  				v->ODMCombine4To1SupportCheckOK[i] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4300  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4301  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4302  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4303  
346cf627fb27c0f Nikola Cornij       2021-05-18  4304  	/* Skip dscclk validation: as long as dispclk is supported, dscclk is also implicitly supported */
346cf627fb27c0f Nikola Cornij       2021-05-18  4305  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4306  	for (i = 0; i < v->soc.num_states; i++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4307  		v->NotEnoughDSCUnits[i] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4308  		v->TotalDSCUnitsRequired = 0.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4309  		for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4310  			if (v->RequiresDSC[i][k] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4311  				if (v->ODMCombineEnablePerState[i][k] == dm_odm_combine_mode_4to1) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4312  					v->TotalDSCUnitsRequired = v->TotalDSCUnitsRequired + 4.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4313  				} else if (v->ODMCombineEnablePerState[i][k] == dm_odm_combine_mode_2to1) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4314  					v->TotalDSCUnitsRequired = v->TotalDSCUnitsRequired + 2.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4315  				} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4316  					v->TotalDSCUnitsRequired = v->TotalDSCUnitsRequired + 1.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4317  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4318  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4319  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4320  		if (v->TotalDSCUnitsRequired > v->NumberOfDSC) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4321  			v->NotEnoughDSCUnits[i] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4322  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4323  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4324  	/*DSC Delay per state*/
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4325  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4326  	for (i = 0; i < v->soc.num_states; i++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4327  		for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4328  			if (v->OutputBppPerState[i][k] == BPP_INVALID) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4329  				v->BPP = 0.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4330  			} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4331  				v->BPP = v->OutputBppPerState[i][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4332  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4333  			if (v->RequiresDSC[i][k] == true && v->BPP != 0.0) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4334  				if (v->ODMCombineEnablePerState[i][k] == dm_odm_combine_mode_disabled) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4335  					v->DSCDelayPerState[i][k] = dscceComputeDelay(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4336  							v->DSCInputBitPerComponent[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4337  							v->BPP,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4338  							dml_ceil(1.0 * v->HActive[k] / v->NumberOfDSCSlices[k], 1.0),
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4339  							v->NumberOfDSCSlices[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4340  							v->OutputFormat[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4341  							v->Output[k]) + dscComputeDelay(v->OutputFormat[k], v->Output[k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4342  				} else if (v->ODMCombineEnablePerState[i][k] == dm_odm_combine_mode_2to1) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4343  					v->DSCDelayPerState[i][k] = 2.0
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4344  							* dscceComputeDelay(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4345  									v->DSCInputBitPerComponent[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4346  									v->BPP,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4347  									dml_ceil(1.0 * v->HActive[k] / v->NumberOfDSCSlices[k], 1.0),
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4348  									v->NumberOfDSCSlices[k] / 2,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4349  									v->OutputFormat[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4350  									v->Output[k]) + dscComputeDelay(v->OutputFormat[k], v->Output[k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4351  				} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4352  					v->DSCDelayPerState[i][k] = 4.0
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4353  							* (dscceComputeDelay(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4354  									v->DSCInputBitPerComponent[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4355  									v->BPP,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4356  									dml_ceil(1.0 * v->HActive[k] / v->NumberOfDSCSlices[k], 1.0),
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4357  									v->NumberOfDSCSlices[k] / 4,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4358  									v->OutputFormat[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4359  									v->Output[k]) + dscComputeDelay(v->OutputFormat[k], v->Output[k]));
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4360  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4361  				v->DSCDelayPerState[i][k] = v->DSCDelayPerState[i][k] * v->PixelClock[k] / v->PixelClockBackEnd[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4362  			} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4363  				v->DSCDelayPerState[i][k] = 0.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4364  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4365  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4366  		for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4367  			for (m = 0; m <= v->NumberOfActivePlanes - 1; m++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4368  				if (v->BlendingAndTiming[k] == m && v->RequiresDSC[i][m] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4369  					v->DSCDelayPerState[i][k] = v->DSCDelayPerState[i][m];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4370  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4371  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4372  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4373  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4374  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4375  	//Calculate Swath, DET Configuration, DCFCLKDeepSleep
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4376  	//
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4377  	for (i = 0; i < mode_lib->soc.num_states; ++i) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4378  		for (j = 0; j <= 1; ++j) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4379  			for (k = 0; k < v->NumberOfActivePlanes; ++k) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4380  				v->RequiredDPPCLKThisState[k] = v->RequiredDPPCLK[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4381  				v->NoOfDPPThisState[k] = v->NoOfDPP[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4382  				v->ODMCombineEnableThisState[k] = v->ODMCombineEnablePerState[i][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4383  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4384  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4385  			CalculateSwathAndDETConfiguration(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4386  					false,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4387  					v->NumberOfActivePlanes,
4469201b19354a2 Chaitanya Dhere     2021-04-20  4388  					v->DETBufferSizeInKByte[0],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4389  					v->MaximumSwathWidthLuma,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4390  					v->MaximumSwathWidthChroma,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4391  					v->SourceScan,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4392  					v->SourcePixelFormat,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4393  					v->SurfaceTiling,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4394  					v->ViewportWidth,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4395  					v->ViewportHeight,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4396  					v->SurfaceWidthY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4397  					v->SurfaceWidthC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4398  					v->SurfaceHeightY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4399  					v->SurfaceHeightC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4400  					v->Read256BlockHeightY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4401  					v->Read256BlockHeightC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4402  					v->Read256BlockWidthY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4403  					v->Read256BlockWidthC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4404  					v->ODMCombineEnableThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4405  					v->BlendingAndTiming,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4406  					v->BytePerPixelY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4407  					v->BytePerPixelC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4408  					v->BytePerPixelInDETY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4409  					v->BytePerPixelInDETC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4410  					v->HActive,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4411  					v->HRatio,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4412  					v->HRatioChroma,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4413  					v->NoOfDPPThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4414  					v->swath_width_luma_ub_this_state,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4415  					v->swath_width_chroma_ub_this_state,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4416  					v->SwathWidthYThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4417  					v->SwathWidthCThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4418  					v->SwathHeightYThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4419  					v->SwathHeightCThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4420  					v->DETBufferSizeYThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4421  					v->DETBufferSizeCThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4422  					v->dummystring,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4423  					&v->ViewportSizeSupport[i][j]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4424  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4425  			for (k = 0; k < v->NumberOfActivePlanes; ++k) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4426  				v->swath_width_luma_ub_all_states[i][j][k] = v->swath_width_luma_ub_this_state[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4427  				v->swath_width_chroma_ub_all_states[i][j][k] = v->swath_width_chroma_ub_this_state[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4428  				v->SwathWidthYAllStates[i][j][k] = v->SwathWidthYThisState[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4429  				v->SwathWidthCAllStates[i][j][k] = v->SwathWidthCThisState[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4430  				v->SwathHeightYAllStates[i][j][k] = v->SwathHeightYThisState[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4431  				v->SwathHeightCAllStates[i][j][k] = v->SwathHeightCThisState[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4432  				v->DETBufferSizeYAllStates[i][j][k] = v->DETBufferSizeYThisState[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4433  				v->DETBufferSizeCAllStates[i][j][k] = v->DETBufferSizeCThisState[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4434  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4435  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4436  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4437  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4438  	for (k = 0; k < v->NumberOfActivePlanes; ++k) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4439  		v->cursor_bw[k] = v->NumberOfCursors[k] * v->CursorWidth[k][0] * v->CursorBPP[k][0] / 8.0 / (v->HTotal[k] / v->PixelClock[k]) * v->VRatio[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4440  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4441  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4442  	for (i = 0; i < v->soc.num_states; i++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4443  		for (j = 0; j < 2; j++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4444  			for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4445  				v->swath_width_luma_ub_this_state[k] = v->swath_width_luma_ub_all_states[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4446  				v->swath_width_chroma_ub_this_state[k] = v->swath_width_chroma_ub_all_states[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4447  				v->SwathWidthYThisState[k] = v->SwathWidthYAllStates[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4448  				v->SwathWidthCThisState[k] = v->SwathWidthCAllStates[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4449  				v->SwathHeightYThisState[k] = v->SwathHeightYAllStates[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4450  				v->SwathHeightCThisState[k] = v->SwathHeightCAllStates[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4451  				v->DETBufferSizeYThisState[k] = v->DETBufferSizeYAllStates[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4452  				v->DETBufferSizeCThisState[k] = v->DETBufferSizeCAllStates[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4453  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4454  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4455  			v->TotalNumberOfDCCActiveDPP[i][j] = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4456  			for (k = 0; k < v->NumberOfActivePlanes; ++k) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4457  				if (v->DCCEnable[k] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4458  					v->TotalNumberOfDCCActiveDPP[i][j] = v->TotalNumberOfDCCActiveDPP[i][j] + v->NoOfDPP[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4459  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4460  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4461  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4462  			for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4463  				if (v->SourcePixelFormat[k] == dm_420_8 || v->SourcePixelFormat[k] == dm_420_10 || v->SourcePixelFormat[k] == dm_420_12
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4464  						|| v->SourcePixelFormat[k] == dm_rgbe_alpha) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4465  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4466  					if ((v->SourcePixelFormat[k] == dm_420_10 || v->SourcePixelFormat[k] == dm_420_12) && v->SourceScan[k] != dm_vert) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4467  						v->PTEBufferSizeInRequestsForLuma = (v->PTEBufferSizeInRequestsLuma + v->PTEBufferSizeInRequestsChroma) / 2;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4468  						v->PTEBufferSizeInRequestsForChroma = v->PTEBufferSizeInRequestsForLuma;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4469  					} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4470  						v->PTEBufferSizeInRequestsForLuma = v->PTEBufferSizeInRequestsLuma;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4471  						v->PTEBufferSizeInRequestsForChroma = v->PTEBufferSizeInRequestsChroma;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4472  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4473  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4474  					v->PDEAndMetaPTEBytesPerFrameC = CalculateVMAndRowBytes(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4475  							mode_lib,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4476  							v->DCCEnable[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4477  							v->Read256BlockHeightC[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4478  							v->Read256BlockWidthY[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4479  							v->SourcePixelFormat[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4480  							v->SurfaceTiling[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4481  							v->BytePerPixelC[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4482  							v->SourceScan[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4483  							v->SwathWidthCThisState[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4484  							v->ViewportHeightChroma[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4485  							v->GPUVMEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4486  							v->HostVMEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4487  							v->HostVMMaxNonCachedPageTableLevels,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4488  							v->GPUVMMinPageSize,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4489  							v->HostVMMinPageSize,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4490  							v->PTEBufferSizeInRequestsForChroma,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4491  							v->PitchC[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4492  							0.0,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4493  							&v->MacroTileWidthC[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4494  							&v->MetaRowBytesC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4495  							&v->DPTEBytesPerRowC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4496  							&v->PTEBufferSizeNotExceededC[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4497  							&v->dummyinteger7,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4498  							&v->dpte_row_height_chroma[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4499  							&v->dummyinteger28,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4500  							&v->dummyinteger26,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4501  							&v->dummyinteger23,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4502  							&v->meta_row_height_chroma[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4503  							&v->dummyinteger8,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4504  							&v->dummyinteger9,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4505  							&v->dummyinteger19,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4506  							&v->dummyinteger20,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4507  							&v->dummyinteger17,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4508  							&v->dummyinteger10,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4509  							&v->dummyinteger11);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4510  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4511  					v->PrefetchLinesC[i][j][k] = CalculatePrefetchSourceLines(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4512  							mode_lib,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4513  							v->VRatioChroma[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4514  							v->VTAPsChroma[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4515  							v->Interlace[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4516  							v->ProgressiveToInterlaceUnitInOPP,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4517  							v->SwathHeightCThisState[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4518  							v->ViewportYStartC[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4519  							&v->PrefillC[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4520  							&v->MaxNumSwC[k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4521  				} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4522  					v->PTEBufferSizeInRequestsForLuma = v->PTEBufferSizeInRequestsLuma + v->PTEBufferSizeInRequestsChroma;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4523  					v->PTEBufferSizeInRequestsForChroma = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4524  					v->PDEAndMetaPTEBytesPerFrameC = 0.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4525  					v->MetaRowBytesC = 0.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4526  					v->DPTEBytesPerRowC = 0.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4527  					v->PrefetchLinesC[i][j][k] = 0.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4528  					v->PTEBufferSizeNotExceededC[i][j][k] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4529  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4530  				v->PDEAndMetaPTEBytesPerFrameY = CalculateVMAndRowBytes(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4531  						mode_lib,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4532  						v->DCCEnable[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4533  						v->Read256BlockHeightY[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4534  						v->Read256BlockWidthY[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4535  						v->SourcePixelFormat[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4536  						v->SurfaceTiling[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4537  						v->BytePerPixelY[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4538  						v->SourceScan[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4539  						v->SwathWidthYThisState[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4540  						v->ViewportHeight[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4541  						v->GPUVMEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4542  						v->HostVMEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4543  						v->HostVMMaxNonCachedPageTableLevels,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4544  						v->GPUVMMinPageSize,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4545  						v->HostVMMinPageSize,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4546  						v->PTEBufferSizeInRequestsForLuma,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4547  						v->PitchY[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4548  						v->DCCMetaPitchY[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4549  						&v->MacroTileWidthY[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4550  						&v->MetaRowBytesY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4551  						&v->DPTEBytesPerRowY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4552  						&v->PTEBufferSizeNotExceededY[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4553  						v->dummyinteger4,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4554  						&v->dpte_row_height[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4555  						&v->dummyinteger29,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4556  						&v->dummyinteger27,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4557  						&v->dummyinteger24,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4558  						&v->meta_row_height[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4559  						&v->dummyinteger25,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4560  						&v->dpte_group_bytes[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4561  						&v->dummyinteger21,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4562  						&v->dummyinteger22,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4563  						&v->dummyinteger18,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4564  						&v->dummyinteger5,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4565  						&v->dummyinteger6);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4566  				v->PrefetchLinesY[i][j][k] = CalculatePrefetchSourceLines(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4567  						mode_lib,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4568  						v->VRatio[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4569  						v->vtaps[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4570  						v->Interlace[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4571  						v->ProgressiveToInterlaceUnitInOPP,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4572  						v->SwathHeightYThisState[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4573  						v->ViewportYStartY[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4574  						&v->PrefillY[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4575  						&v->MaxNumSwY[k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4576  				v->PDEAndMetaPTEBytesPerFrame[i][j][k] = v->PDEAndMetaPTEBytesPerFrameY + v->PDEAndMetaPTEBytesPerFrameC;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4577  				v->MetaRowBytes[i][j][k] = v->MetaRowBytesY + v->MetaRowBytesC;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4578  				v->DPTEBytesPerRow[i][j][k] = v->DPTEBytesPerRowY + v->DPTEBytesPerRowC;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4579  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4580  				CalculateRowBandwidth(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4581  						v->GPUVMEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4582  						v->SourcePixelFormat[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4583  						v->VRatio[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4584  						v->VRatioChroma[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4585  						v->DCCEnable[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4586  						v->HTotal[k] / v->PixelClock[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4587  						v->MetaRowBytesY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4588  						v->MetaRowBytesC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4589  						v->meta_row_height[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4590  						v->meta_row_height_chroma[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4591  						v->DPTEBytesPerRowY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4592  						v->DPTEBytesPerRowC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4593  						v->dpte_row_height[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4594  						v->dpte_row_height_chroma[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4595  						&v->meta_row_bandwidth[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4596  						&v->dpte_row_bandwidth[i][j][k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4597  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4598  			v->UrgLatency[i] = CalculateUrgentLatency(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4599  					v->UrgentLatencyPixelDataOnly,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4600  					v->UrgentLatencyPixelMixedWithVMData,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4601  					v->UrgentLatencyVMDataOnly,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4602  					v->DoUrgentLatencyAdjustment,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4603  					v->UrgentLatencyAdjustmentFabricClockComponent,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4604  					v->UrgentLatencyAdjustmentFabricClockReference,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4605  					v->FabricClockPerState[i]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4606  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4607  			for (k = 0; k < v->NumberOfActivePlanes; ++k) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4608  				CalculateUrgentBurstFactor(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4609  						v->swath_width_luma_ub_this_state[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4610  						v->swath_width_chroma_ub_this_state[k],
4469201b19354a2 Chaitanya Dhere     2021-04-20  4611  						v->DETBufferSizeInKByte[0],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4612  						v->SwathHeightYThisState[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4613  						v->SwathHeightCThisState[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4614  						v->HTotal[k] / v->PixelClock[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4615  						v->UrgLatency[i],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4616  						v->CursorBufferSize,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4617  						v->CursorWidth[k][0],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4618  						v->CursorBPP[k][0],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4619  						v->VRatio[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4620  						v->VRatioChroma[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4621  						v->BytePerPixelInDETY[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4622  						v->BytePerPixelInDETC[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4623  						v->DETBufferSizeYThisState[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4624  						v->DETBufferSizeCThisState[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4625  						&v->UrgentBurstFactorCursor[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4626  						&v->UrgentBurstFactorLuma[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4627  						&v->UrgentBurstFactorChroma[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4628  						&NotUrgentLatencyHiding[k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4629  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4630  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4631  			v->NotUrgentLatencyHiding[i][j] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4632  			for (k = 0; k < v->NumberOfActivePlanes; ++k) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4633  				if (NotUrgentLatencyHiding[k]) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4634  					v->NotUrgentLatencyHiding[i][j] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4635  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4636  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4637  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4638  			for (k = 0; k < v->NumberOfActivePlanes; ++k) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4639  				v->VActivePixelBandwidth[i][j][k] = v->ReadBandwidthLuma[k] * v->UrgentBurstFactorLuma[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4640  						+ v->ReadBandwidthChroma[k] * v->UrgentBurstFactorChroma[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4641  				v->VActiveCursorBandwidth[i][j][k] = v->cursor_bw[k] * v->UrgentBurstFactorCursor[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4642  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4643  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4644  			v->TotalVActivePixelBandwidth[i][j] = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4645  			v->TotalVActiveCursorBandwidth[i][j] = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4646  			v->TotalMetaRowBandwidth[i][j] = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4647  			v->TotalDPTERowBandwidth[i][j] = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4648  			for (k = 0; k < v->NumberOfActivePlanes; ++k) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4649  				v->TotalVActivePixelBandwidth[i][j] = v->TotalVActivePixelBandwidth[i][j] + v->VActivePixelBandwidth[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4650  				v->TotalVActiveCursorBandwidth[i][j] = v->TotalVActiveCursorBandwidth[i][j] + v->VActiveCursorBandwidth[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4651  				v->TotalMetaRowBandwidth[i][j] = v->TotalMetaRowBandwidth[i][j] + v->NoOfDPP[i][j][k] * v->meta_row_bandwidth[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4652  				v->TotalDPTERowBandwidth[i][j] = v->TotalDPTERowBandwidth[i][j] + v->NoOfDPP[i][j][k] * v->dpte_row_bandwidth[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4653  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4654  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4655  			CalculateDCFCLKDeepSleep(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4656  					mode_lib,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4657  					v->NumberOfActivePlanes,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4658  					v->BytePerPixelY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4659  					v->BytePerPixelC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4660  					v->VRatio,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4661  					v->VRatioChroma,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4662  					v->SwathWidthYThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4663  					v->SwathWidthCThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4664  					v->NoOfDPPThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4665  					v->HRatio,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4666  					v->HRatioChroma,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4667  					v->PixelClock,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4668  					v->PSCL_FACTOR,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4669  					v->PSCL_FACTOR_CHROMA,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4670  					v->RequiredDPPCLKThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4671  					v->ReadBandwidthLuma,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4672  					v->ReadBandwidthChroma,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4673  					v->ReturnBusWidth,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4674  					&v->ProjectedDCFCLKDeepSleep[i][j]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4675  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4676  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4677  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4678  	//Calculate Return BW
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4679  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4680  	for (i = 0; i < mode_lib->soc.num_states; ++i) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4681  		for (j = 0; j <= 1; ++j) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4682  			for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4683  				if (v->BlendingAndTiming[k] == k) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4684  					if (v->WritebackEnable[k] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4685  						v->WritebackDelayTime[k] = v->WritebackLatency
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4686  								+ CalculateWriteBackDelay(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4687  										v->WritebackPixelFormat[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4688  										v->WritebackHRatio[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4689  										v->WritebackVRatio[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4690  										v->WritebackVTaps[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4691  										v->WritebackDestinationWidth[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4692  										v->WritebackDestinationHeight[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4693  										v->WritebackSourceHeight[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4694  										v->HTotal[k]) / v->RequiredDISPCLK[i][j];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4695  					} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4696  						v->WritebackDelayTime[k] = 0.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4697  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4698  					for (m = 0; m <= v->NumberOfActivePlanes - 1; m++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4699  						if (v->BlendingAndTiming[m] == k && v->WritebackEnable[m] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4700  							v->WritebackDelayTime[k] = dml_max(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4701  									v->WritebackDelayTime[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4702  									v->WritebackLatency
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4703  											+ CalculateWriteBackDelay(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4704  													v->WritebackPixelFormat[m],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4705  													v->WritebackHRatio[m],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4706  													v->WritebackVRatio[m],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4707  													v->WritebackVTaps[m],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4708  													v->WritebackDestinationWidth[m],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4709  													v->WritebackDestinationHeight[m],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4710  													v->WritebackSourceHeight[m],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4711  													v->HTotal[m]) / v->RequiredDISPCLK[i][j]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4712  						}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4713  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4714  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4715  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4716  			for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4717  				for (m = 0; m <= v->NumberOfActivePlanes - 1; m++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4718  					if (v->BlendingAndTiming[k] == m) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4719  						v->WritebackDelayTime[k] = v->WritebackDelayTime[m];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4720  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4721  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4722  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4723  			v->MaxMaxVStartup[i][j] = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4724  			for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4725  				v->MaximumVStartup[i][j][k] = v->VTotal[k] - v->VActive[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4726  						- dml_max(1.0, dml_ceil(1.0 * v->WritebackDelayTime[k] / (v->HTotal[k] / v->PixelClock[k]), 1.0));
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4727  				v->MaxMaxVStartup[i][j] = dml_max(v->MaxMaxVStartup[i][j], v->MaximumVStartup[i][j][k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4728  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4729  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4730  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4731  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4732  	ReorderingBytes = v->NumberOfChannels
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4733  			* dml_max3(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4734  					v->UrgentOutOfOrderReturnPerChannelPixelDataOnly,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4735  					v->UrgentOutOfOrderReturnPerChannelPixelMixedWithVMData,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4736  					v->UrgentOutOfOrderReturnPerChannelVMDataOnly);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4737  	v->FinalDRAMClockChangeLatency = (v->DRAMClockChangeLatencyOverride > 0 ? v->DRAMClockChangeLatencyOverride : v->DRAMClockChangeLatency);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4738  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4739  	for (i = 0; i < mode_lib->soc.num_states; ++i) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4740  		for (j = 0; j <= 1; ++j) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4741  			v->DCFCLKState[i][j] = v->DCFCLKPerState[i];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4742  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4743  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4744  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4745  	if (v->UseMinimumRequiredDCFCLK == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4746  		UseMinimumDCFCLK(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4747  				mode_lib,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4748  				v->MaxInterDCNTileRepeaters,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4749  				MaxPrefetchMode,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4750  				v->FinalDRAMClockChangeLatency,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4751  				v->SREnterPlusExitTime,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4752  				v->ReturnBusWidth,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4753  				v->RoundTripPingLatencyCycles,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4754  				ReorderingBytes,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4755  				v->PixelChunkSizeInKByte,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4756  				v->MetaChunkSize,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4757  				v->GPUVMEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4758  				v->GPUVMMaxPageTableLevels,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4759  				v->HostVMEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4760  				v->NumberOfActivePlanes,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4761  				v->HostVMMinPageSize,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4762  				v->HostVMMaxNonCachedPageTableLevels,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4763  				v->DynamicMetadataVMEnabled,
9f95e77800f3ba1 Alvin Lee           2021-06-17  4764  				v->ImmediateFlipRequirement[0],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4765  				v->ProgressiveToInterlaceUnitInOPP,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4766  				v->MaxAveragePercentOfIdealSDPPortBWDisplayCanUseInNormalSystemOperation,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4767  				v->PercentOfIdealDRAMFabricAndSDPPortBWReceivedAfterUrgLatencyPixelMixedWithVMData,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4768  				v->PercentOfIdealDRAMFabricAndSDPPortBWReceivedAfterUrgLatencyVMDataOnly,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4769  				v->PercentOfIdealDRAMFabricAndSDPPortBWReceivedAfterUrgLatencyPixelDataOnly,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4770  				v->VTotal,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4771  				v->VActive,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4772  				v->DynamicMetadataTransmittedBytes,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4773  				v->DynamicMetadataLinesBeforeActiveRequired,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4774  				v->Interlace,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4775  				v->RequiredDPPCLK,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4776  				v->RequiredDISPCLK,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4777  				v->UrgLatency,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4778  				v->NoOfDPP,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4779  				v->ProjectedDCFCLKDeepSleep,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4780  				v->MaximumVStartup,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4781  				v->TotalVActivePixelBandwidth,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4782  				v->TotalVActiveCursorBandwidth,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4783  				v->TotalMetaRowBandwidth,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4784  				v->TotalDPTERowBandwidth,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4785  				v->TotalNumberOfActiveDPP,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4786  				v->TotalNumberOfDCCActiveDPP,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4787  				v->dpte_group_bytes,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4788  				v->PrefetchLinesY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4789  				v->PrefetchLinesC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4790  				v->swath_width_luma_ub_all_states,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4791  				v->swath_width_chroma_ub_all_states,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4792  				v->BytePerPixelY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4793  				v->BytePerPixelC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4794  				v->HTotal,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4795  				v->PixelClock,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4796  				v->PDEAndMetaPTEBytesPerFrame,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4797  				v->DPTEBytesPerRow,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4798  				v->MetaRowBytes,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4799  				v->DynamicMetadataEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4800  				v->VActivePixelBandwidth,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4801  				v->VActiveCursorBandwidth,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4802  				v->ReadBandwidthLuma,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4803  				v->ReadBandwidthChroma,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4804  				v->DCFCLKPerState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4805  				v->DCFCLKState);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4806  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4807  		if (v->ClampMinDCFCLK) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4808  			/* Clamp calculated values to actual minimum */
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4809  			for (i = 0; i < mode_lib->soc.num_states; ++i) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4810  				for (j = 0; j <= 1; ++j) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4811  					if (v->DCFCLKState[i][j] < mode_lib->soc.min_dcfclk) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4812  						v->DCFCLKState[i][j] = mode_lib->soc.min_dcfclk;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4813  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4814  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4815  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4816  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4817  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4818  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4819  	for (i = 0; i < mode_lib->soc.num_states; ++i) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4820  		for (j = 0; j <= 1; ++j) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4821  			v->IdealSDPPortBandwidthPerState[i][j] = dml_min3(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4822  					v->ReturnBusWidth * v->DCFCLKState[i][j],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4823  					v->DRAMSpeedPerState[i] * v->NumberOfChannels * v->DRAMChannelWidth,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4824  					v->FabricClockPerState[i] * v->FabricDatapathToDCNDataReturn);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4825  			if (v->HostVMEnable != true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4826  				v->ReturnBWPerState[i][j] = v->IdealSDPPortBandwidthPerState[i][j] * v->PercentOfIdealDRAMFabricAndSDPPortBWReceivedAfterUrgLatencyPixelDataOnly
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4827  						/ 100;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4828  			} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4829  				v->ReturnBWPerState[i][j] = v->IdealSDPPortBandwidthPerState[i][j]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4830  						* v->PercentOfIdealDRAMFabricAndSDPPortBWReceivedAfterUrgLatencyPixelMixedWithVMData / 100;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4831  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4832  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4833  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4834  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4835  	//Re-ordering Buffer Support Check
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4836  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4837  	for (i = 0; i < mode_lib->soc.num_states; ++i) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4838  		for (j = 0; j <= 1; ++j) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4839  			if ((v->ROBBufferSizeInKByte - v->PixelChunkSizeInKByte) * 1024 / v->ReturnBWPerState[i][j]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4840  					> (v->RoundTripPingLatencyCycles + 32) / v->DCFCLKState[i][j] + ReorderingBytes / v->ReturnBWPerState[i][j]) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4841  				v->ROBSupport[i][j] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4842  			} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4843  				v->ROBSupport[i][j] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4844  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4845  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4846  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4847  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4848  	//Vertical Active BW support check
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4849  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4850  	MaxTotalVActiveRDBandwidth = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4851  	for (k = 0; k < v->NumberOfActivePlanes; ++k) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4852  		MaxTotalVActiveRDBandwidth = MaxTotalVActiveRDBandwidth + v->ReadBandwidthLuma[k] + v->ReadBandwidthChroma[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4853  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4854  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4855  	for (i = 0; i < mode_lib->soc.num_states; ++i) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4856  		for (j = 0; j <= 1; ++j) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4857  			v->MaxTotalVerticalActiveAvailableBandwidth[i][j] = dml_min(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4858  					v->IdealSDPPortBandwidthPerState[i][j] * v->MaxAveragePercentOfIdealSDPPortBWDisplayCanUseInNormalSystemOperation / 100,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4859  					v->DRAMSpeedPerState[i] * v->NumberOfChannels * v->DRAMChannelWidth * v->MaxAveragePercentOfIdealDRAMBWDisplayCanUseInNormalSystemOperation
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4860  							/ 100);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4861  			if (MaxTotalVActiveRDBandwidth <= v->MaxTotalVerticalActiveAvailableBandwidth[i][j]) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4862  				v->TotalVerticalActiveBandwidthSupport[i][j] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4863  			} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4864  				v->TotalVerticalActiveBandwidthSupport[i][j] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4865  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4866  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4867  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4868  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4869  	//Prefetch Check
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4870  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4871  	for (i = 0; i < mode_lib->soc.num_states; ++i) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4872  		for (j = 0; j <= 1; ++j) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4873  			int NextPrefetchModeState = MinPrefetchMode;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4874  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4875  			v->TimeCalc = 24 / v->ProjectedDCFCLKDeepSleep[i][j];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4876  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4877  			v->BandwidthWithoutPrefetchSupported[i][j] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4878  			if (v->TotalVActivePixelBandwidth[i][j] + v->TotalVActiveCursorBandwidth[i][j] + v->TotalMetaRowBandwidth[i][j] + v->TotalDPTERowBandwidth[i][j]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4879  					> v->ReturnBWPerState[i][j] || v->NotUrgentLatencyHiding[i][j]) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4880  				v->BandwidthWithoutPrefetchSupported[i][j] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4881  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4882  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4883  			for (k = 0; k < v->NumberOfActivePlanes; ++k) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4884  				v->NoOfDPPThisState[k] = v->NoOfDPP[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4885  				v->swath_width_luma_ub_this_state[k] = v->swath_width_luma_ub_all_states[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4886  				v->swath_width_chroma_ub_this_state[k] = v->swath_width_chroma_ub_all_states[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4887  				v->SwathWidthYThisState[k] = v->SwathWidthYAllStates[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4888  				v->SwathWidthCThisState[k] = v->SwathWidthCAllStates[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4889  				v->SwathHeightYThisState[k] = v->SwathHeightYAllStates[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4890  				v->SwathHeightCThisState[k] = v->SwathHeightCAllStates[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4891  				v->DETBufferSizeYThisState[k] = v->DETBufferSizeYAllStates[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4892  				v->DETBufferSizeCThisState[k] = v->DETBufferSizeCAllStates[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4893  				v->ODMCombineEnabled[k] = v->ODMCombineEnablePerState[i][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4894  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4895  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4896  			v->ExtraLatency = CalculateExtraLatency(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4897  					v->RoundTripPingLatencyCycles,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4898  					ReorderingBytes,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4899  					v->DCFCLKState[i][j],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4900  					v->TotalNumberOfActiveDPP[i][j],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4901  					v->PixelChunkSizeInKByte,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4902  					v->TotalNumberOfDCCActiveDPP[i][j],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4903  					v->MetaChunkSize,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4904  					v->ReturnBWPerState[i][j],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4905  					v->GPUVMEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4906  					v->HostVMEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4907  					v->NumberOfActivePlanes,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4908  					v->NoOfDPPThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4909  					v->dpte_group_bytes,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4910  					v->PercentOfIdealDRAMFabricAndSDPPortBWReceivedAfterUrgLatencyPixelMixedWithVMData,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4911  					v->PercentOfIdealDRAMFabricAndSDPPortBWReceivedAfterUrgLatencyVMDataOnly,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4912  					v->HostVMMinPageSize,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4913  					v->HostVMMaxNonCachedPageTableLevels);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4914  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4915  			v->NextMaxVStartup = v->MaxMaxVStartup[i][j];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4916  			do {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4917  				v->PrefetchModePerState[i][j] = NextPrefetchModeState;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4918  				v->MaxVStartup = v->NextMaxVStartup;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4919  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4920  				v->TWait = CalculateTWait(v->PrefetchModePerState[i][j], v->FinalDRAMClockChangeLatency, v->UrgLatency[i], v->SREnterPlusExitTime);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4921  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4922  				for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4923  					Pipe myPipe = { 0 };
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4924  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4925  					myPipe.DPPCLK = v->RequiredDPPCLK[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4926  					myPipe.DISPCLK = v->RequiredDISPCLK[i][j];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4927  					myPipe.PixelClock = v->PixelClock[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4928  					myPipe.DCFCLKDeepSleep = v->ProjectedDCFCLKDeepSleep[i][j];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4929  					myPipe.DPPPerPlane = v->NoOfDPP[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4930  					myPipe.ScalerEnabled = v->ScalerEnabled[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4931  					myPipe.SourceScan = v->SourceScan[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4932  					myPipe.BlockWidth256BytesY = v->Read256BlockWidthY[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4933  					myPipe.BlockHeight256BytesY = v->Read256BlockHeightY[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4934  					myPipe.BlockWidth256BytesC = v->Read256BlockWidthC[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4935  					myPipe.BlockHeight256BytesC = v->Read256BlockHeightC[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4936  					myPipe.InterlaceEnable = v->Interlace[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4937  					myPipe.NumberOfCursors = v->NumberOfCursors[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4938  					myPipe.VBlank = v->VTotal[k] - v->VActive[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4939  					myPipe.HTotal = v->HTotal[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4940  					myPipe.DCCEnable = v->DCCEnable[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4941  					myPipe.ODMCombineEnabled = !!v->ODMCombineEnabled[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4942  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4943  					v->NoTimeForPrefetch[i][j][k] = CalculatePrefetchSchedule(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4944  							mode_lib,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4945  							v->PercentOfIdealDRAMFabricAndSDPPortBWReceivedAfterUrgLatencyPixelMixedWithVMData,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4946  							v->PercentOfIdealDRAMFabricAndSDPPortBWReceivedAfterUrgLatencyVMDataOnly,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4947  							&myPipe,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4948  							v->DSCDelayPerState[i][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4949  							v->DPPCLKDelaySubtotal + v->DPPCLKDelayCNVCFormater,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4950  							v->DPPCLKDelaySCL,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4951  							v->DPPCLKDelaySCLLBOnly,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4952  							v->DPPCLKDelayCNVCCursor,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4953  							v->DISPCLKDelaySubtotal,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4954  							v->SwathWidthYThisState[k] / v->HRatio[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4955  							v->OutputFormat[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4956  							v->MaxInterDCNTileRepeaters,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4957  							dml_min(v->MaxVStartup, v->MaximumVStartup[i][j][k]),
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4958  							v->MaximumVStartup[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4959  							v->GPUVMMaxPageTableLevels,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4960  							v->GPUVMEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4961  							v->HostVMEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4962  							v->HostVMMaxNonCachedPageTableLevels,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4963  							v->HostVMMinPageSize,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4964  							v->DynamicMetadataEnable[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4965  							v->DynamicMetadataVMEnabled,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4966  							v->DynamicMetadataLinesBeforeActiveRequired[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4967  							v->DynamicMetadataTransmittedBytes[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4968  							v->UrgLatency[i],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4969  							v->ExtraLatency,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4970  							v->TimeCalc,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4971  							v->PDEAndMetaPTEBytesPerFrame[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4972  							v->MetaRowBytes[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4973  							v->DPTEBytesPerRow[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4974  							v->PrefetchLinesY[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4975  							v->SwathWidthYThisState[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4976  							v->BytePerPixelY[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4977  							v->PrefillY[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4978  							v->MaxNumSwY[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4979  							v->PrefetchLinesC[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4980  							v->SwathWidthCThisState[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4981  							v->BytePerPixelC[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4982  							v->PrefillC[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4983  							v->MaxNumSwC[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4984  							v->swath_width_luma_ub_this_state[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4985  							v->swath_width_chroma_ub_this_state[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4986  							v->SwathHeightYThisState[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4987  							v->SwathHeightCThisState[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4988  							v->TWait,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4989  							v->ProgressiveToInterlaceUnitInOPP,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4990  							&v->DSTXAfterScaler[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4991  							&v->DSTYAfterScaler[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4992  							&v->LineTimesForPrefetch[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4993  							&v->PrefetchBW[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4994  							&v->LinesForMetaPTE[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4995  							&v->LinesForMetaAndDPTERow[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4996  							&v->VRatioPreY[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4997  							&v->VRatioPreC[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4998  							&v->RequiredPrefetchPixelDataBWLuma[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  4999  							&v->RequiredPrefetchPixelDataBWChroma[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5000  							&v->NoTimeForDynamicMetadata[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5001  							&v->Tno_bw[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5002  							&v->prefetch_vmrow_bw[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5003  							&v->Tdmdl_vm[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5004  							&v->Tdmdl[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5005  							&v->VUpdateOffsetPix[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5006  							&v->VUpdateWidthPix[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5007  							&v->VReadyOffsetPix[k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5008  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5009  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5010  				for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5011  					CalculateUrgentBurstFactor(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5012  							v->swath_width_luma_ub_this_state[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5013  							v->swath_width_chroma_ub_this_state[k],
4469201b19354a2 Chaitanya Dhere     2021-04-20  5014  							v->DETBufferSizeInKByte[0],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5015  							v->SwathHeightYThisState[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5016  							v->SwathHeightCThisState[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5017  							v->HTotal[k] / v->PixelClock[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5018  							v->UrgentLatency,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5019  							v->CursorBufferSize,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5020  							v->CursorWidth[k][0],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5021  							v->CursorBPP[k][0],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5022  							v->VRatioPreY[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5023  							v->VRatioPreC[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5024  							v->BytePerPixelInDETY[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5025  							v->BytePerPixelInDETC[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5026  							v->DETBufferSizeYThisState[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5027  							v->DETBufferSizeCThisState[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5028  							&v->UrgentBurstFactorCursorPre[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5029  							&v->UrgentBurstFactorLumaPre[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5030  							&v->UrgentBurstFactorChroma[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5031  							&v->NoUrgentLatencyHidingPre[k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5032  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5033  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5034  				v->MaximumReadBandwidthWithPrefetch = 0.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5035  				for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5036  					v->cursor_bw_pre[k] = v->NumberOfCursors[k] * v->CursorWidth[k][0] * v->CursorBPP[k][0] / 8.0 / (v->HTotal[k] / v->PixelClock[k])
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5037  							* v->VRatioPreY[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5038  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5039  					v->MaximumReadBandwidthWithPrefetch = v->MaximumReadBandwidthWithPrefetch
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5040  							+ dml_max4(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5041  									v->VActivePixelBandwidth[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5042  									v->VActiveCursorBandwidth[i][j][k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5043  											+ v->NoOfDPP[i][j][k] * (v->meta_row_bandwidth[i][j][k] + v->dpte_row_bandwidth[i][j][k]),
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5044  									v->NoOfDPP[i][j][k] * v->prefetch_vmrow_bw[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5045  									v->NoOfDPP[i][j][k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5046  											* (v->RequiredPrefetchPixelDataBWLuma[i][j][k] * v->UrgentBurstFactorLumaPre[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5047  													+ v->RequiredPrefetchPixelDataBWChroma[i][j][k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5048  															* v->UrgentBurstFactorChromaPre[k])
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5049  											+ v->cursor_bw_pre[k] * v->UrgentBurstFactorCursorPre[k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5050  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5051  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5052  				v->NotEnoughUrgentLatencyHidingPre = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5053  				for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5054  					if (v->NoUrgentLatencyHidingPre[k] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5055  						v->NotEnoughUrgentLatencyHidingPre = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5056  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5057  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5058  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5059  				v->PrefetchSupported[i][j] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5060  				if (v->BandwidthWithoutPrefetchSupported[i][j] == false || v->MaximumReadBandwidthWithPrefetch > v->ReturnBWPerState[i][j]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5061  						|| v->NotEnoughUrgentLatencyHidingPre == 1) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5062  					v->PrefetchSupported[i][j] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5063  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5064  				for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5065  					if (v->LineTimesForPrefetch[k] < 2.0 || v->LinesForMetaPTE[k] >= 32.0 || v->LinesForMetaAndDPTERow[k] >= 16.0
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5066  							|| v->NoTimeForPrefetch[i][j][k] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5067  						v->PrefetchSupported[i][j] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5068  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5069  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5070  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5071  				v->DynamicMetadataSupported[i][j] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5072  				for (k = 0; k < v->NumberOfActivePlanes; ++k) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5073  					if (v->NoTimeForDynamicMetadata[i][j][k] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5074  						v->DynamicMetadataSupported[i][j] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5075  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5076  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5077  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5078  				v->VRatioInPrefetchSupported[i][j] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5079  				for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5080  					if (v->VRatioPreY[i][j][k] > 4.0 || v->VRatioPreC[i][j][k] > 4.0 || v->NoTimeForPrefetch[i][j][k] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5081  						v->VRatioInPrefetchSupported[i][j] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5082  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5083  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5084  				v->AnyLinesForVMOrRowTooLarge = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5085  				for (k = 0; k < v->NumberOfActivePlanes; ++k) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5086  					if (v->LinesForMetaAndDPTERow[k] >= 16 || v->LinesForMetaPTE[k] >= 32) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5087  						v->AnyLinesForVMOrRowTooLarge = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5088  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5089  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5090  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5091  				if (v->PrefetchSupported[i][j] == true && v->VRatioInPrefetchSupported[i][j] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5092  					v->BandwidthAvailableForImmediateFlip = v->ReturnBWPerState[i][j];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5093  					for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5094  						v->BandwidthAvailableForImmediateFlip = v->BandwidthAvailableForImmediateFlip
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5095  								- dml_max(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5096  										v->VActivePixelBandwidth[i][j][k] + v->VActiveCursorBandwidth[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5097  										v->NoOfDPP[i][j][k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5098  												* (v->RequiredPrefetchPixelDataBWLuma[i][j][k] * v->UrgentBurstFactorLumaPre[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5099  														+ v->RequiredPrefetchPixelDataBWChroma[i][j][k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5100  																* v->UrgentBurstFactorChromaPre[k])
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5101  												+ v->cursor_bw_pre[k] * v->UrgentBurstFactorCursorPre[k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5102  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5103  					v->TotImmediateFlipBytes = 0.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5104  					for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5105  						v->TotImmediateFlipBytes = v->TotImmediateFlipBytes + v->NoOfDPP[i][j][k] * v->PDEAndMetaPTEBytesPerFrame[i][j][k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5106  								+ v->MetaRowBytes[i][j][k] + v->DPTEBytesPerRow[i][j][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5107  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5108  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5109  					for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5110  						CalculateFlipSchedule(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5111  								mode_lib,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5112  								v->PercentOfIdealDRAMFabricAndSDPPortBWReceivedAfterUrgLatencyPixelMixedWithVMData,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5113  								v->PercentOfIdealDRAMFabricAndSDPPortBWReceivedAfterUrgLatencyVMDataOnly,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5114  								v->ExtraLatency,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5115  								v->UrgLatency[i],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5116  								v->GPUVMMaxPageTableLevels,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5117  								v->HostVMEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5118  								v->HostVMMaxNonCachedPageTableLevels,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5119  								v->GPUVMEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5120  								v->HostVMMinPageSize,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5121  								v->PDEAndMetaPTEBytesPerFrame[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5122  								v->MetaRowBytes[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5123  								v->DPTEBytesPerRow[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5124  								v->BandwidthAvailableForImmediateFlip,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5125  								v->TotImmediateFlipBytes,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5126  								v->SourcePixelFormat[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5127  								v->HTotal[k] / v->PixelClock[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5128  								v->VRatio[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5129  								v->VRatioChroma[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5130  								v->Tno_bw[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5131  								v->DCCEnable[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5132  								v->dpte_row_height[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5133  								v->meta_row_height[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5134  								v->dpte_row_height_chroma[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5135  								v->meta_row_height_chroma[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5136  								&v->DestinationLinesToRequestVMInImmediateFlip[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5137  								&v->DestinationLinesToRequestRowInImmediateFlip[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5138  								&v->final_flip_bw[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5139  								&v->ImmediateFlipSupportedForPipe[k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5140  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5141  					v->total_dcn_read_bw_with_flip = 0.0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5142  					for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5143  						v->total_dcn_read_bw_with_flip = v->total_dcn_read_bw_with_flip
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5144  								+ dml_max3(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5145  										v->NoOfDPP[i][j][k] * v->prefetch_vmrow_bw[k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5146  										v->NoOfDPP[i][j][k] * v->final_flip_bw[k] + v->VActivePixelBandwidth[i][j][k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5147  												+ v->VActiveCursorBandwidth[i][j][k],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5148  										v->NoOfDPP[i][j][k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5149  												* (v->final_flip_bw[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5150  														+ v->RequiredPrefetchPixelDataBWLuma[i][j][k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5151  																* v->UrgentBurstFactorLumaPre[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5152  														+ v->RequiredPrefetchPixelDataBWChroma[i][j][k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5153  																* v->UrgentBurstFactorChromaPre[k])
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5154  												+ v->cursor_bw_pre[k] * v->UrgentBurstFactorCursorPre[k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5155  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5156  					v->ImmediateFlipSupportedForState[i][j] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5157  					if (v->total_dcn_read_bw_with_flip > v->ReturnBWPerState[i][j]) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5158  						v->ImmediateFlipSupportedForState[i][j] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5159  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5160  					for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5161  						if (v->ImmediateFlipSupportedForPipe[k] == false) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5162  							v->ImmediateFlipSupportedForState[i][j] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5163  						}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5164  					}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5165  				} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5166  					v->ImmediateFlipSupportedForState[i][j] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5167  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5168  				if (v->MaxVStartup <= 13 || v->AnyLinesForVMOrRowTooLarge == false) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5169  					v->NextMaxVStartup = v->MaxMaxVStartup[i][j];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5170  					NextPrefetchModeState = NextPrefetchModeState + 1;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5171  				} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5172  					v->NextMaxVStartup = v->NextMaxVStartup - 1;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5173  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5174  			} while (!((v->PrefetchSupported[i][j] == true && v->DynamicMetadataSupported[i][j] == true && v->VRatioInPrefetchSupported[i][j] == true
9f95e77800f3ba1 Alvin Lee           2021-06-17  5175  					&& ((v->HostVMEnable == false && v->ImmediateFlipRequirement[0] != dm_immediate_flip_required)
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5176  							|| v->ImmediateFlipSupportedForState[i][j] == true))
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5177  					|| (v->NextMaxVStartup == v->MaxMaxVStartup[i][j] && NextPrefetchModeState > MaxPrefetchMode)));
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5178  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5179  			CalculateWatermarksAndDRAMSpeedChangeSupport(
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5180  					mode_lib,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5181  					v->PrefetchModePerState[i][j],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5182  					v->NumberOfActivePlanes,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5183  					v->MaxLineBufferLines,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5184  					v->LineBufferSize,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5185  					v->DPPOutputBufferPixels,
4469201b19354a2 Chaitanya Dhere     2021-04-20  5186  					v->DETBufferSizeInKByte[0],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5187  					v->WritebackInterfaceBufferSize,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5188  					v->DCFCLKState[i][j],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5189  					v->ReturnBWPerState[i][j],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5190  					v->GPUVMEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5191  					v->dpte_group_bytes,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5192  					v->MetaChunkSize,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5193  					v->UrgLatency[i],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5194  					v->ExtraLatency,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5195  					v->WritebackLatency,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5196  					v->WritebackChunkSize,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5197  					v->SOCCLKPerState[i],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5198  					v->FinalDRAMClockChangeLatency,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5199  					v->SRExitTime,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5200  					v->SREnterPlusExitTime,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5201  					v->ProjectedDCFCLKDeepSleep[i][j],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5202  					v->NoOfDPPThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5203  					v->DCCEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5204  					v->RequiredDPPCLKThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5205  					v->DETBufferSizeYThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5206  					v->DETBufferSizeCThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5207  					v->SwathHeightYThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5208  					v->SwathHeightCThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5209  					v->LBBitPerPixel,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5210  					v->SwathWidthYThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5211  					v->SwathWidthCThisState,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5212  					v->HRatio,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5213  					v->HRatioChroma,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5214  					v->vtaps,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5215  					v->VTAPsChroma,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5216  					v->VRatio,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5217  					v->VRatioChroma,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5218  					v->HTotal,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5219  					v->PixelClock,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5220  					v->BlendingAndTiming,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5221  					v->BytePerPixelInDETY,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5222  					v->BytePerPixelInDETC,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5223  					v->DSTXAfterScaler,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5224  					v->DSTYAfterScaler,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5225  					v->WritebackEnable,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5226  					v->WritebackPixelFormat,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5227  					v->WritebackDestinationWidth,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5228  					v->WritebackDestinationHeight,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5229  					v->WritebackSourceHeight,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5230  					&v->DRAMClockChangeSupport[i][j],
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5231  					&v->UrgentWatermark,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5232  					&v->WritebackUrgentWatermark,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5233  					&v->DRAMClockChangeWatermark,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5234  					&v->WritebackDRAMClockChangeWatermark,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5235  					&v->StutterExitWatermark,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5236  					&v->StutterEnterPlusExitWatermark,
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5237  					&v->MinActiveDRAMClockChangeLatencySupported);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5238  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5239  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5240  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5241  	/*PTE Buffer Size Check*/
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5242  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5243  	for (i = 0; i < v->soc.num_states; i++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5244  		for (j = 0; j < 2; j++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5245  			v->PTEBufferSizeNotExceeded[i][j] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5246  			for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5247  				if (v->PTEBufferSizeNotExceededY[i][j][k] == false || v->PTEBufferSizeNotExceededC[i][j][k] == false) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5248  					v->PTEBufferSizeNotExceeded[i][j] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5249  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5250  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5251  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5252  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5253  	/*Cursor Support Check*/
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5254  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5255  	v->CursorSupport = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5256  	for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5257  		if (v->CursorWidth[k][0] > 0.0) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5258  			if (v->CursorBPP[k][0] == 64 && v->Cursor64BppSupport == false) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5259  				v->CursorSupport = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5260  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5261  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5262  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5263  	/*Valid Pitch Check*/
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5264  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5265  	v->PitchSupport = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5266  	for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5267  		v->AlignedYPitch[k] = dml_ceil(dml_max(v->PitchY[k], v->SurfaceWidthY[k]), v->MacroTileWidthY[k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5268  		if (v->DCCEnable[k] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5269  			v->AlignedDCCMetaPitchY[k] = dml_ceil(dml_max(v->DCCMetaPitchY[k], v->SurfaceWidthY[k]), 64.0 * v->Read256BlockWidthY[k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5270  		} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5271  			v->AlignedDCCMetaPitchY[k] = v->DCCMetaPitchY[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5272  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5273  		if (v->SourcePixelFormat[k] != dm_444_64 && v->SourcePixelFormat[k] != dm_444_32 && v->SourcePixelFormat[k] != dm_444_16 && v->SourcePixelFormat[k] != dm_mono_16
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5274  				&& v->SourcePixelFormat[k] != dm_rgbe && v->SourcePixelFormat[k] != dm_mono_8) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5275  			v->AlignedCPitch[k] = dml_ceil(dml_max(v->PitchC[k], v->SurfaceWidthC[k]), v->MacroTileWidthC[k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5276  			if (v->DCCEnable[k] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5277  				v->AlignedDCCMetaPitchC[k] = dml_ceil(dml_max(v->DCCMetaPitchC[k], v->SurfaceWidthC[k]), 64.0 * v->Read256BlockWidthC[k]);
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5278  			} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5279  				v->AlignedDCCMetaPitchC[k] = v->DCCMetaPitchC[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5280  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5281  		} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5282  			v->AlignedCPitch[k] = v->PitchC[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5283  			v->AlignedDCCMetaPitchC[k] = v->DCCMetaPitchC[k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5284  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5285  		if (v->AlignedYPitch[k] > v->PitchY[k] || v->AlignedCPitch[k] > v->PitchC[k] || v->AlignedDCCMetaPitchY[k] > v->DCCMetaPitchY[k]
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5286  				|| v->AlignedDCCMetaPitchC[k] > v->DCCMetaPitchC[k]) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5287  			v->PitchSupport = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5288  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5289  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5290  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5291  	for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5292  		if (v->ViewportWidth[k] > v->SurfaceWidthY[k] || v->ViewportHeight[k] > v->SurfaceHeightY[k])
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5293  			ViewportExceedsSurface = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5294  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5295  		if (v->SourcePixelFormat[k] != dm_444_64 && v->SourcePixelFormat[k] != dm_444_32 && v->SourcePixelFormat[k] != dm_444_16
71f49c4898eef4b Ye Bin              2020-09-17  5296  				&& v->SourcePixelFormat[k] != dm_444_8 && v->SourcePixelFormat[k] != dm_rgbe) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5297  			if (v->ViewportWidthChroma[k] > v->SurfaceWidthC[k] || v->ViewportHeightChroma[k] > v->SurfaceHeightC[k]) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5298  				ViewportExceedsSurface = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5299  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5300  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5301  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5302  	/*Mode Support, Voltage State and SOC Configuration*/
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5303  
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5304  	for (i = v->soc.num_states - 1; i >= 0; i--) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5305  		for (j = 0; j < 2; j++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5306  			if (v->ScaleRatioAndTapsSupport == 1 && v->SourceFormatPixelAndScanSupport == 1 && v->ViewportSizeSupport[i][j] == 1
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5307  					&& v->DIOSupport[i] == 1 && v->ODMCombine4To1SupportCheckOK[i] == 1
346cf627fb27c0f Nikola Cornij       2021-05-18  5308  					&& v->NotEnoughDSCUnits[i] == 0
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5309  					&& v->DTBCLKRequiredMoreThanSupported[i] == 0
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5310  					&& v->ROBSupport[i][j] == 1 && v->DISPCLK_DPPCLK_Support[i][j] == 1 && v->TotalAvailablePipesSupport[i][j] == 1
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5311  					&& EnoughWritebackUnits == 1 && WritebackModeSupport == 1
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5312  					&& v->WritebackLatencySupport == 1 && v->WritebackScaleRatioAndTapsSupport == 1 && v->CursorSupport == 1 && v->PitchSupport == 1
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5313  					&& ViewportExceedsSurface == 0 && v->PrefetchSupported[i][j] == 1 && v->DynamicMetadataSupported[i][j] == 1
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5314  					&& v->TotalVerticalActiveBandwidthSupport[i][j] == 1 && v->VRatioInPrefetchSupported[i][j] == 1
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5315  					&& v->PTEBufferSizeNotExceeded[i][j] == 1 && v->NonsupportedDSCInputBPC == 0
9f95e77800f3ba1 Alvin Lee           2021-06-17  5316  					&& ((v->HostVMEnable == 0 && v->ImmediateFlipRequirement[0] != dm_immediate_flip_required)
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5317  							|| v->ImmediateFlipSupportedForState[i][j] == true)) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5318  				v->ModeSupport[i][j] = true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5319  			} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5320  				v->ModeSupport[i][j] = false;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5321  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5322  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5323  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5324  	{
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5325  		unsigned int MaximumMPCCombine = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5326  		for (i = v->soc.num_states; i >= 0; i--) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5327  			if (i == v->soc.num_states || v->ModeSupport[i][0] == true || v->ModeSupport[i][1] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5328  				v->VoltageLevel = i;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5329  				v->ModeIsSupported = v->ModeSupport[i][0] == true || v->ModeSupport[i][1] == true;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5330  				if (v->ModeSupport[i][1] == true) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5331  					MaximumMPCCombine = 1;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5332  				} else {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5333  					MaximumMPCCombine = 0;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5334  				}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5335  			}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5336  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5337  		v->ImmediateFlipSupport = v->ImmediateFlipSupportedForState[v->VoltageLevel][MaximumMPCCombine];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5338  		for (k = 0; k <= v->NumberOfActivePlanes - 1; k++) {
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5339  			v->MPCCombineEnable[k] = v->MPCCombine[v->VoltageLevel][MaximumMPCCombine][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5340  			v->DPPPerPlane[k] = v->NoOfDPP[v->VoltageLevel][MaximumMPCCombine][k];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5341  		}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5342  		v->DCFCLK = v->DCFCLKState[v->VoltageLevel][MaximumMPCCombine];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5343  		v->DRAMSpeed = v->DRAMSpeedPerState[v->VoltageLevel];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5344  		v->FabricClock = v->FabricClockPerState[v->VoltageLevel];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5345  		v->SOCCLK = v->SOCCLKPerState[v->VoltageLevel];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5346  		v->ReturnBW = v->ReturnBWPerState[v->VoltageLevel][MaximumMPCCombine];
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5347  		v->maxMpcComb = MaximumMPCCombine;
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5348  	}
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5349  }
6725a88f88a7e92 Bhawanpreet Lakha   2020-05-21  5350  

:::::: The code at line 3647 was first introduced by commit
:::::: 6725a88f88a7e922e91c45bf83d320487810c192 drm/amd/display: Add DCN3 DML

:::::: TO: Bhawanpreet Lakha <Bhawanpreet.Lakha@amd.com>
:::::: CC: Alex Deucher <alexander.deucher@amd.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
