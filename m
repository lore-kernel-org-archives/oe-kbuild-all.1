Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643400;
	b=5GgthDBkgsmHeEhQ9E+EtKRZ3s7nXU1FCNZxP5/bfGCHeAs2+P+KzCoy0zzI3q7tU0tD
	 wrV5/2Q7Do2sgEXwcNPGp9TOWaS+/qWHvUCDOha5kYc1PhJpDsjdx6kSJpa9NgkODZ8OC
	 EjlGyBzYQh9a6TagruCsbPraxzqL0Ppi3S/Su/UBw5rZbNkkf6xP80/Mjt/xV7iJLIRtl
	 3n+Sc9uE2URGPOiCEnBFaSeJvRaABr2bj5d1Je/fPblKt9e7Xq0RMulbAiTVDMpEsHlTc
	 yz9jTkusaEDUqn4c6l9szT2dBKMO70NMTQJvHamEfSmn+cQc/YxuXD6If1oH2lD3jIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643400;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=CgpaH/s35rWsgfTs+C6om8ptkhDEAwCB0yMNxTLfZlU=;
	b=hYB3Q1tFYHrD7aeJ26roU7wfMtGgVycZ86361el/HRgDOXIsiwWAbRxcJA5gTZJ4m4sl
	 ksfc9IHjgyjZhUthlEBrnZwr2AGdEwZk+29AJ4695nAUH9zP//yc6FP2Nu3ND6/D0D2tQ
	 We06XsTbcZ5cWQ9hkIjWx7uRHfhk10Av9Zc06F072XJu8+LwAwXYEhl3M0uLVOnxhNhRO
	 9gm/Yh3aT/Rz7c0mc3IkjHtX/mUg3e00duuaFcxFgBeMmW4gXRq9Tg1goQf6Yzq9QC7Jq
	 J8n3IpuEf7tT46Lv3ux/y/195xWI8raUKyDpd9Pnt8l6NJ9RqCSn0wev14rt7x2VGRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XqdtzKvg;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BFB606A683
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 15:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62BFB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XqdtzKvg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798643400; x=1830179400;
  h=date:from:to:cc:subject:message-id;
  bh=CgpaH/s35rWsgfTs+C6om8ptkhDEAwCB0yMNxTLfZlU=;
  b=XqdtzKvgGrolC1Jqifx9Q7WSpfGyy4Uq3Iwc4Rgyjw9EUEdwfNUTXTF2
   rgSnXDNQ3WcwKf+rtWFu91ZNwKRxJRxt0Orda61Qzi51IJixjcrslpRIi
   rQzcGoTmz4/z9XQ+kniXlsB4OLHgmVMzFViGLX3hbPwFMl1ALyCOK00uF
   u3Y6tlJm0u0KW35c2GxUDEw92BAAz2oNWYjd4pcmfeYBDvhG1ly8+2AcV
   k6hCfZ49N9PH97hMVfmwMjF0YpwO6CxPO5N1i2gvHVikO2QDHJ9Z4kJi1
   S5IDGD8sfTiZCgLxdiCu6EwHUxquv2DuwXg5/p7sWi4/WL7g3AC6QXuju
   A==;
X-CSE-ConnectionGUID: MAXlyw/aS1u/d3WqUtJzvg==
X-CSE-MsgGUID: cBIAsRxpQkiBY3dqXq19nw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7571721"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7571721"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 07:09:59 -0800
X-CSE-ConnectionGUID: GfFa1sLYQcCxVZOuwP4AOA==
X-CSE-MsgGUID: 53BtcsMJRDu663L1XMwjig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22665140"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 30 Dec 2026 07:09:57 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xivJL-000000004e1-0FlH;
	Wed, 30 Dec 2026 15:09:55 +0000
Date: Wed, 30 Dec 2026 16:09:02 +0100
From: kernel test robot <lkp@intel.com>
To: Karthik Poosa <karthik.poosa@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Soham Purkait <soham.purkait@intel.com>
Subject: drivers/gpu/drm/xe/xe_hwmon.c:2129:1-20:
 xe_hwmon_get_active_table_pwm() asserts &hwmon->hwmon_lock is held but lacks
 __must_hold(&hwmon->hwmon_lock) or __must_hold_shared(&hwmon->hwmon_lock)
Message-ID: <20261230160815.hGhxcyce-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: db385de15cebf8308467030f62689b6f63e769d3 drm/xe/hwmon: Expose pwm[1-3]_enable
date:   4 weeks ago
config: parisc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261230/20261230160815.hGhxcyce-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: db385de15ceb ("drm/xe/hwmon: Expose pwm[1-3]_enable")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230160815.hGhxcyce-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_hwmon.c:2129:1-20: xe_hwmon_get_active_table_pwm() asserts &hwmon->hwmon_lock is held but lacks __must_hold(&hwmon->hwmon_lock) or __must_hold_shared(&hwmon->hwmon_lock)
   drivers/gpu/drm/xe/xe_hwmon.c:2188:1-20: xe_hwmon_get_pwm_from_pmt() asserts &hwmon->hwmon_lock is held but lacks __must_hold(&hwmon->hwmon_lock) or __must_hold_shared(&hwmon->hwmon_lock)

vim +2129 drivers/gpu/drm/xe/xe_hwmon.c

db385de15cebf83 Karthik Poosa 2026-12-03  2111  
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2112  /**
db385de15cebf83 Karthik Poosa 2026-12-03  2113   * xe_hwmon_get_active_table_pwm - Calculate PWM from the active fan curve
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2114   * @hwmon: hwmon instance, with hwmon_lock held and runtime PM active
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2115   * @channel: fan channel
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2116   * @val: calculated PWM percentage
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2117   *
db385de15cebf83 Karthik Poosa 2026-12-03  2118   * Read package temperature and linearly interpolate the fan table selected by
db385de15cebf83 Karthik Poosa 2026-12-03  2119   * pwm_enable. Temperatures outside the table range use the nearest endpoint.
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2120   *
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2121   * Return: 0 on success, or a negative error code.
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2122   */
db385de15cebf83 Karthik Poosa 2026-12-03  2123  static int xe_hwmon_get_active_table_pwm(struct xe_hwmon *hwmon, int channel, long *val)
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2124  {
db385de15cebf83 Karthik Poosa 2026-12-03  2125  	const struct fan_table *table;
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2126  	long temperature, pwm;
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2127  	int point, ret;
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2128  
2e62fd3fa53bc3e Karthik Poosa 2026-12-03 @2129  	lockdep_assert_held(&hwmon->hwmon_lock);
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2130  
db385de15cebf83 Karthik Poosa 2026-12-03  2131  	switch (hwmon->fi[channel].pwm_enable_mode) {
db385de15cebf83 Karthik Poosa 2026-12-03  2132  	case XE_FAN_PWM_UNINITIALIZED:
db385de15cebf83 Karthik Poosa 2026-12-03  2133  		return -ENODATA;
db385de15cebf83 Karthik Poosa 2026-12-03  2134  	case XE_FAN_PWM_FULL_SPEED:
db385de15cebf83 Karthik Poosa 2026-12-03  2135  		*val = 100;
db385de15cebf83 Karthik Poosa 2026-12-03  2136  		return 0;
db385de15cebf83 Karthik Poosa 2026-12-03  2137  	default:
db385de15cebf83 Karthik Poosa 2026-12-03  2138  		break;
db385de15cebf83 Karthik Poosa 2026-12-03  2139  	}
db385de15cebf83 Karthik Poosa 2026-12-03  2140  
db385de15cebf83 Karthik Poosa 2026-12-03  2141  	table = &hwmon->fi[channel].fan_table[xe_hwmon_get_active_fan_table(hwmon, channel)];
db385de15cebf83 Karthik Poosa 2026-12-03  2142  
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2143  	if (!table->point_count)
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2144  		return -ENODATA;
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2145  
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2146  	ret = xe_hwmon_temp_read(hwmon, hwmon_temp_input, CHANNEL_PKG, &temperature);
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2147  	if (ret)
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2148  		return ret;
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2149  
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2150  	pwm = table->fcp[0].speed;
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2151  	for (point = 1; point < table->point_count; point++) {
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2152  		const struct fan_control_point *lower = &table->fcp[point - 1];
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2153  		const struct fan_control_point *upper = &table->fcp[point];
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2154  		long lower_temp = lower->temp * MILLIDEGREE_PER_DEGREE;
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2155  		long upper_temp = upper->temp * MILLIDEGREE_PER_DEGREE;
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2156  		long pwm_delta = upper->speed - lower->speed;
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2157  
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2158  		/* Find the bracketing points; temperatures outside the curve use endpoints. */
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2159  		if (temperature <= lower_temp)
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2160  			break;
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2161  		if (temperature < upper_temp) {
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2162  			pwm += DIV_ROUND_CLOSEST(pwm_delta * (temperature - lower_temp),
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2163  						upper_temp - lower_temp);
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2164  			break;
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2165  		}
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2166  		pwm = upper->speed;
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2167  	}
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2168  
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2169  	*val = pwm;
db385de15cebf83 Karthik Poosa 2026-12-03  2170  	xe_dbg(hwmon->xe, "fan %d: pwm value from active table cache: %ld\n", channel, pwm);
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2171  	return 0;
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2172  }
2e62fd3fa53bc3e Karthik Poosa 2026-12-03  2173  

:::::: The code at line 2129 was first introduced by commit
:::::: 2e62fd3fa53bc3e17faef3dae41eaf99a046226a drm/xe/hwmon: Expose pwm[1-3]

:::::: TO: Karthik Poosa <karthik.poosa@intel.com>
:::::: CC: Rodrigo Vivi <rodrigo.vivi@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
