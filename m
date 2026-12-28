Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475667;
	b=Lky7UrZW527KreOpjTvsTENpi9o4NtVCgSM6POm52fwesm6ikItn+Zv9MxCQrfBa/00k
	 DBwnbUX8+QvQWxWx8TgIh7XA3ILXB9aihzO6L0WO2YK3dwTVoNyVP6G7PUyuJe3t0p5tw
	 m0+WFvhoWnCkn1wwKGKFlWBeiQw5EW8E8E4vjgyFIHQsDztz/sVS6Ca5M4lWyvmdDuvm4
	 OELEFgXrgtgJK38mRzzUiNMvu5fnAdAabIJYYrNkA3azljpbyAckDJPhpvyjBsoqkqQhB
	 W9a36d5ZDIg7++zuBdQkMp5IerMMh0v4fTjGf+iqlisJI4Jk0tczSMfxdwHkjeVE/NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475667;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=VmyLxUNIcwES0VGLmPw2ejO5zCZl6/2WSwoy1LCFP3Q=;
	b=xrmWBMDzKG2IwbrCaE8mUJI9dLiLosz0zwPQbWqHLq9c94pDFg0F/qOBRn1rTEKvzUnc
	 utDTv4Ydgnlb3ov4ZGrtWkvzo9sNeN5ZBiZkCEoHfOisReQFfW8RN9QPrxDWnLmAcLnX9
	 d6SuQwWWo1B+9BPyDyjfYCPzB93CazY3uBidHzsVBCW5m9qrj7UYp4D91vfpWgFdigylR
	 NGYWnNiyogOPMlFFobzvgXBV5Jo9VO9JWpfVNI8gYCvevdMyruHlf1dtFHJ8gTSjhsmvD
	 RYBMRaBr75ZDLt8P6j83sSf2I5KynRz4DI82EiosIj1MChamXV5n1ar2KN24z9ewjJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=FOw2L7zu;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81508606A31F
	for <oe-kbuild-all@lists.linux.dev>; Mon, 28 Dec 2026 16:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81508606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=FOw2L7zu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=VmyLxUNIcwES0VGLmPw2ejO5zCZl6/2WSwoy1LCFP3Q=;
  b=FOw2L7zuIa11VSOu6N26i9Xo0AfWFm9vs/cm0HDQoouHEOHMKjqcgHJ+
   56NGOQUesinsnIXuBjw/QE4tXxfs6QHgMFdEpgo6joYwZwzMHcbCgKMdX
   vaCnrnAsbAsPXKZoR4v2zzjATA9B6rKKvZExxWbGtaZryWlxStKFwI0/G
   Q=;
X-CSE-ConnectionGUID: WjrQZg5WQfmQRRoBpoSC6A==
X-CSE-MsgGUID: HyqsL9iDRneG0+2iIBvFzg==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,132,1794870000"; 
   d="scan'208";a="312115730"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 17:34:23 +0100
Date: Mon, 28 Dec 2026 17:34:23 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: =?ISO-8859-15?Q?Thomas_Wei=DFschuh?= <thomas.weissschuh@linutronix.de>
cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/timekeeping-tz-update 3/8]
 kernel/time/timekeeping.c:1796:1-20: update_sys_tz() asserts &tk_core.lock
 is held but lacks __must_hold(&tk_core.lock) or __must_hold_shared(&tk_core.lock)
 (fwd)
Message-ID: <629565ff-f38f-4ee6-6f45-672b3519ba30@inria.fr>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-677533820-1798475663=:35561"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-677533820-1798475663=:35561
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8BIT

Using __must_hold allows clang to check callers.

julia

---------- Forwarded message ----------
Date: Mon, 28 Dec 2026 17:26:58 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [thomas-weissschuh:b4/timekeeping-tz-update 3/8]
    kernel/time/timekeeping.c:1796:1-20: update_sys_tz() asserts &tk_core.lock
    is held but lacks __must_hold(&tk_core.lock) or
    __must_hold_shared(&tk_core.lock)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "Thomas Weißschuh" <thomas.weissschuh@linutronix.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/timekeeping-tz-update
head:   988002a84c0d63512b59f5e4c7fdac60c8fe8eee
commit: 0554825219191f0690ef3cbe8bac7f6d20326c1e [3/8] time: Synchronize the settimeofday() timezone update
:::::: branch date: 10 hours ago
:::::: commit date: 10 hours ago
config: sparc-randconfig-r2108-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228172228.VdzzTpMf-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261228172228.VdzzTpMf-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> kernel/time/timekeeping.c:1796:1-20: update_sys_tz() asserts &tk_core.lock is held but lacks __must_hold(&tk_core.lock) or __must_hold_shared(&tk_core.lock)
>> kernel/time/timekeeping.c:1943:1-20: timekeeping_warp_clock() asserts &tk_core.lock is held but lacks __must_hold(&tk_core.lock) or __must_hold_shared(&tk_core.lock)
   kernel/time/timekeeping.c:763:1-20: tk_update_leap_state_all() asserts &tkd->lock is held but lacks __must_hold(&tkd->lock) or __must_hold_shared(&tkd->lock)
   kernel/time/timekeeping.c:842:1-20: timekeeping_restore_shadow() asserts &tkd->lock is held but lacks __must_hold(&tkd->lock) or __must_hold_shared(&tkd->lock)
   kernel/time/timekeeping.c:850:1-20: timekeeping_update_from_shadow() asserts &tkd->lock is held but lacks __must_hold(&tkd->lock) or __must_hold_shared(&tkd->lock)

vim +1796 kernel/time/timekeeping.c

0554825219191f Thomas Weißschuh   2026-12-22  1791
0554825219191f Thomas Weißschuh   2026-12-22  1792  static void update_sys_tz(const struct timezone *tz, bool warp)
0554825219191f Thomas Weißschuh   2026-12-22  1793  {
0554825219191f Thomas Weißschuh   2026-12-22  1794  	static int firsttime = 1;
0554825219191f Thomas Weißschuh   2026-12-22  1795
0554825219191f Thomas Weißschuh   2026-12-22 @1796  	lockdep_assert_held(&tk_core.lock);
0554825219191f Thomas Weißschuh   2026-12-22  1797
0554825219191f Thomas Weißschuh   2026-12-22  1798  	sys_tz = *tz;
0554825219191f Thomas Weißschuh   2026-12-22  1799  	update_vsyscall_tz();
0554825219191f Thomas Weißschuh   2026-12-22  1800  	if (firsttime) {
0554825219191f Thomas Weißschuh   2026-12-22  1801  		firsttime = 0;
0554825219191f Thomas Weißschuh   2026-12-22  1802  		if (warp)
0554825219191f Thomas Weißschuh   2026-12-22  1803  			timekeeping_warp_clock();
0554825219191f Thomas Weißschuh   2026-12-22  1804  	}
0554825219191f Thomas Weißschuh   2026-12-22  1805  }
0554825219191f Thomas Weißschuh   2026-12-22  1806
8524070b7982d7 John Stultz        2007-05-08  1807  /**
0554825219191f Thomas Weißschuh   2026-12-22  1808   * timekeeping_settimeofday64 - Sets the time of day.
21f7eca555ad14 pang.xunlei        2014-11-18  1809   * @ts:     pointer to the timespec64 variable containing the new time
0554825219191f Thomas Weißschuh   2026-12-22  1810   * @tz:     pointer to the new timezone
8524070b7982d7 John Stultz        2007-05-08  1811   *
8524070b7982d7 John Stultz        2007-05-08  1812   * Sets the time of day to the new time and update NTP and notify hrtimers
8524070b7982d7 John Stultz        2007-05-08  1813   */
0554825219191f Thomas Weißschuh   2026-12-22  1814  int timekeeping_settimeofday64(const struct timespec64 *ts, const struct timezone *tz)
8524070b7982d7 John Stultz        2007-05-08  1815  {
21f7eca555ad14 pang.xunlei        2014-11-18  1816  	struct timespec64 ts_delta, xt;
8524070b7982d7 John Stultz        2007-05-08  1817
0554825219191f Thomas Weißschuh   2026-12-22  1818  	if (!ts && !tz)
0554825219191f Thomas Weißschuh   2026-12-22  1819  		return 0;
0554825219191f Thomas Weißschuh   2026-12-22  1820
0554825219191f Thomas Weißschuh   2026-12-22  1821  	if (ts && !timespec64_valid_settod(ts))
0554825219191f Thomas Weißschuh   2026-12-22  1822  		return -EINVAL;
0554825219191f Thomas Weißschuh   2026-12-22  1823
0554825219191f Thomas Weißschuh   2026-12-22  1824  	/* Verify we're within the +-15 hrs range */
0554825219191f Thomas Weißschuh   2026-12-22  1825  	if (tz && (tz->tz_minuteswest > 15*60 || tz->tz_minuteswest < -15*60))
8524070b7982d7 John Stultz        2007-05-08  1826  			return -EINVAL;
8524070b7982d7 John Stultz        2007-05-08  1827
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1828  	scoped_guard (raw_spinlock_irqsave, &tk_core.lock) {
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1829  		struct timekeeper *tks = &tk_core.shadow_timekeeper;
8524070b7982d7 John Stultz        2007-05-08  1830
0554825219191f Thomas Weißschuh   2026-12-22  1831  		if (tz)
0554825219191f Thomas Weißschuh   2026-12-22  1832  			update_sys_tz(tz, /* warp= */!ts);
0554825219191f Thomas Weißschuh   2026-12-22  1833
0554825219191f Thomas Weißschuh   2026-12-22  1834  		if (!ts)
0554825219191f Thomas Weißschuh   2026-12-22  1835  			break;
0554825219191f Thomas Weißschuh   2026-12-22  1836
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1837  		timekeeping_forward_now(tks);
8524070b7982d7 John Stultz        2007-05-08  1838
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1839  		xt = tk_xtime(tks);
4e8c11b6b3f0b6 Yu Liao            2021-12-13  1840  		ts_delta = timespec64_sub(*ts, xt);
1e75fa8be9fb61 John Stultz        2012-07-13  1841
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1842  		if (timespec64_compare(&tks->wall_to_monotonic, &ts_delta) > 0) {
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1843  			timekeeping_restore_shadow(&tk_core);
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1844  			return -EINVAL;
e1d7ba8735551e Wang YanQing       2015-06-23  1845  		}
e1d7ba8735551e Wang YanQing       2015-06-23  1846
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1847  		tk_set_wall_to_mono(tks, timespec64_sub(tks->wall_to_monotonic, ts_delta));
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1848  		tk_set_xtime(tks, ts);
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1849  		timekeeping_update_from_shadow(&tk_core, TK_UPDATE_ALL);
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1850  	}
8524070b7982d7 John Stultz        2007-05-08  1851
17a1b8826b451c Thomas Gleixner    2021-07-13  1852  	/* Signal hrtimers about time change */
17a1b8826b451c Thomas Gleixner    2021-07-13  1853  	clock_was_set(CLOCK_SET_WALL);
8524070b7982d7 John Stultz        2007-05-08  1854
0554825219191f Thomas Weißschuh   2026-12-22  1855  	if (ts) {
2d87a0674bd60d Ondrej Mosnáček    2019-04-10  1856  		audit_tk_injoffset(ts_delta);
b8ac29b40183a6 Jason A. Donenfeld 2022-07-17  1857  		add_device_randomness(ts, sizeof(*ts));
0554825219191f Thomas Weißschuh   2026-12-22  1858  	}
0554825219191f Thomas Weißschuh   2026-12-22  1859
bba9898ef39966 Anna-Maria Behnsen 2024-10-09  1860  	return 0;
8524070b7982d7 John Stultz        2007-05-08  1861  }
0554825219191f Thomas Weißschuh   2026-12-22  1862
0554825219191f Thomas Weißschuh   2026-12-22  1863  int do_settimeofday64(const struct timespec64 *ts)
0554825219191f Thomas Weißschuh   2026-12-22  1864  {
0554825219191f Thomas Weißschuh   2026-12-22  1865  	return timekeeping_settimeofday64(ts, NULL);
0554825219191f Thomas Weißschuh   2026-12-22  1866  }
21f7eca555ad14 pang.xunlei        2014-11-18  1867  EXPORT_SYMBOL(do_settimeofday64);
8524070b7982d7 John Stultz        2007-05-08  1868
c528f7c6c208f1 John Stultz        2011-02-01  1869  /**
7e55b6ba1fe698 Thomas Gleixner    2025-05-19  1870   * __timekeeping_inject_offset - Adds or subtracts from the current time.
e8db3a55798d70 Thomas Gleixner    2025-06-25  1871   * @tkd:	Pointer to the timekeeper to modify
6e5a91901c2dff Alex Shi           2020-11-13  1872   * @ts:		Pointer to the timespec variable containing the offset
c528f7c6c208f1 John Stultz        2011-02-01  1873   *
c528f7c6c208f1 John Stultz        2011-02-01  1874   * Adds or subtracts an offset value from the current time.
c528f7c6c208f1 John Stultz        2011-02-01  1875   */
e8db3a55798d70 Thomas Gleixner    2025-06-25  1876  static int __timekeeping_inject_offset(struct tk_data *tkd, const struct timespec64 *ts)
c528f7c6c208f1 John Stultz        2011-02-01  1877  {
e8db3a55798d70 Thomas Gleixner    2025-06-25  1878  	struct timekeeper *tks = &tkd->shadow_timekeeper;
7e55b6ba1fe698 Thomas Gleixner    2025-05-19  1879  	struct timespec64 tmp;
7e55b6ba1fe698 Thomas Gleixner    2025-05-19  1880
1572fa03784831 Arnd Bergmann      2017-10-19  1881  	if (ts->tv_nsec < 0 || ts->tv_nsec >= NSEC_PER_SEC)
c528f7c6c208f1 John Stultz        2011-02-01  1882  		return -EINVAL;
c528f7c6c208f1 John Stultz        2011-02-01  1883
82214756d35f48 Anna-Maria Behnsen 2024-10-09  1884  	timekeeping_forward_now(tks);
c528f7c6c208f1 John Stultz        2011-02-01  1885
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1886  	if (timekeeper_is_core_tk(tks)) {
4e8b14526ca7fb John Stultz        2012-08-08  1887  		/* Make sure the proposed value is valid */
82214756d35f48 Anna-Maria Behnsen 2024-10-09  1888  		tmp = timespec64_add(tk_xtime(tks), *ts);
82214756d35f48 Anna-Maria Behnsen 2024-10-09  1889  		if (timespec64_compare(&tks->wall_to_monotonic, ts) > 0 ||
7a8e61f8478639 Thomas Gleixner    2019-03-23  1890  		    !timespec64_valid_settod(&tmp)) {
e8db3a55798d70 Thomas Gleixner    2025-06-25  1891  			timekeeping_restore_shadow(tkd);
82214756d35f48 Anna-Maria Behnsen 2024-10-09  1892  			return -EINVAL;
4e8b14526ca7fb John Stultz        2012-08-08  1893  		}
1e75fa8be9fb61 John Stultz        2012-07-13  1894
82214756d35f48 Anna-Maria Behnsen 2024-10-09  1895  		tk_xtime_add(tks, ts);
82214756d35f48 Anna-Maria Behnsen 2024-10-09  1896  		tk_set_wall_to_mono(tks, timespec64_sub(tks->wall_to_monotonic, *ts));
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1897  	} else {
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1898  		struct tk_read_base *tkr_mono = &tks->tkr_mono;
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1899  		ktime_t now, offs;
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1900
c1b96ba87e3caa Avi Weiss          2026-11-03  1901  		tk_update_ktime_data(tks);
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1902  		/* Get the current time */
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1903  		now = ktime_add_ns(tkr_mono->base, timekeeping_get_ns(tkr_mono));
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1904  		/* Add the relative offset change */
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1905  		offs = ktime_add(tks->offs_aux, timespec64_to_ktime(*ts));
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1906
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1907  		/* Prevent that the resulting time becomes negative */
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1908  		if (ktime_add(now, offs) < 0) {
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1909  			timekeeping_restore_shadow(tkd);
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1910  			return -EINVAL;
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1911  		}
762af5a2aa0ad1 Thomas Weißschuh   2025-08-25  1912  		tk_update_aux_offs(tks, offs);
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1913  	}
2c8aea59c206b1 Thomas Gleixner    2025-06-25  1914
e8db3a55798d70 Thomas Gleixner    2025-06-25  1915  	timekeeping_update_from_shadow(tkd, TK_UPDATE_ALL);
7e55b6ba1fe698 Thomas Gleixner    2025-05-19  1916  	return 0;
82214756d35f48 Anna-Maria Behnsen 2024-10-09  1917  }
c528f7c6c208f1 John Stultz        2011-02-01  1918
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1919  /*
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1920   * Indicates if there is an offset between the system clock and the hardware
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1921   * clock/persistent clock/rtc.
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1922   */
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1923  int persistent_clock_is_local;
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1924
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1925  /*
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1926   * Adjust the time obtained from the CMOS to be UTC time instead of
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1927   * local time.
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1928   *
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1929   * This is ugly, but preferable to the alternatives.  Otherwise we
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1930   * would either need to write a program to do it in /etc/rc (and risk
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1931   * confusion if the program gets run more than once; it would also be
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1932   * hard to make the program warp the clock precisely n hours)  or
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1933   * compile in the timezone information into the kernel.  Bad, bad....
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1934   *
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1935   *						- TYT, 1992-01-01
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1936   *
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1937   * The best thing to do is to keep the CMOS clock in universal time (UTC)
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1938   * as real UNIX machines always do it. This avoids all headaches about
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1939   * daylight saving times and warping kernel clocks.
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1940   */
0554825219191f Thomas Weißschuh   2026-12-22  1941  static void timekeeping_warp_clock(void)
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1942  {
0554825219191f Thomas Weißschuh   2026-12-22 @1943  	lockdep_assert_held(&tk_core.lock);
0554825219191f Thomas Weißschuh   2026-12-22  1944
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1945  	if (sys_tz.tz_minuteswest != 0) {
1572fa03784831 Arnd Bergmann      2017-10-19  1946  		struct timespec64 adjust;
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1947
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1948  		persistent_clock_is_local = 1;
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1949  		adjust.tv_sec = sys_tz.tz_minuteswest * 60;
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1950  		adjust.tv_nsec = 0;
0554825219191f Thomas Weißschuh   2026-12-22  1951  		__timekeeping_inject_offset(&tk_core, &adjust);
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1952  	}
e0956dcc4ba74e Arnd Bergmann      2017-10-19  1953  }
c528f7c6c208f1 John Stultz        2011-02-01  1954

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
--8323329-677533820-1798475663=:35561--
