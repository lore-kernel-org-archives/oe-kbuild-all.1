Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813031;
	b=1CZrPai9gQ7irziCa63feniUrptI7iFbbqtjxNFHQf+Aab0RKQygLcDXc942QLinjAsF
	 z82r3LYa8P97YbO3dSYtSO2b6CHq1T9ZU4SJ4h1knCDIYu+4glimpvW6r7UsCUjzyAHFB
	 9sOirLcXOaMoZr+Ar5QwFRiNtXLv/MaEByPihoi5CMV9rqAo0B07Nhch6SDme5l48XLiT
	 l2rKPEbz6tAVymf8EbvEUBrV0Yx6mqd4reaQFsDrZyjLGhGx5BCXgTZQbtHOwMAquaVI1
	 ZvnyyW4oImKQfzgphVKtQ3n8CSIp83PdC8aMrAEj1/bWXBc4zUNPSRda42RTCHDYVyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813031;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ba5yL+QgYBv7ZOcr2XoB3Ip703mWSWa43Ea2MlqXEso=;
	b=xB1XqiIHkif6fz5xDHVxUtNXB9P0Ld3obNYN13lly1wqB1lcc3WfWGdZ3IGg4FoXjqWQ
	 kXeJWaQmUxYm5vzHiGqeZcyXG/v/szhbol+FJ+pk8Z7GVSHEXeIbxdA4Jzbgl/sMxx4eg
	 BQ8pAF+sgzh99t7NC2KNMn/x1nTQHnW2bZ2fzvjxYCoY7NRCgcWykqkRk2w+ObwCfbDMo
	 ojjcctLaGolrQo7vX+gaF2dbcMbzRb4e9Mu6ehlN5JuExiyUQgJoUp65hGPHHurp/G5ZV
	 j+V5OwXaHRVv0X9FRJFYIN946zdkMPAjZL5IeuoaHoOBGnDwRIgk/LUsZ2oim/MZkRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hwXYCrM4;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D527606A32F
	for <oe-kbuild-all@lists.linux.dev>; Wed,  9 Dec 2026 10:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D527606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hwXYCrM4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796813030; x=1828349030;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=ba5yL+QgYBv7ZOcr2XoB3Ip703mWSWa43Ea2MlqXEso=;
  b=hwXYCrM4rPmR7BqxQ/K71QslZyV8BD5UpZEH1C2XOhQHY6CM213f8vui
   HBB4O6iu8wR/HRaGM18qJTZYYn4jreZjhQVMsxYEoyJ73ij6XuRW4+KEq
   mSmJD/PpkrU1ih4/L4tdtp+nXKX2uuucRIjDl2enGw8ke562WWcqCxcZG
   CG2yiAifuhAgpqvcz02O5ITjJrEmi+glCPZwXtxIA/dyy4EyfIgGF9Z+6
   8wyU8BI98TQpPDJwQzYpwUnVPx91m1BYMQSQl3DRRlkIKUI8E7e3T7rBr
   s99q2ecE6FYl11EAn94QNjrwwKE9jrOfy0E/phsR1oXjCHdImRBYAGP5m
   Q==;
X-CSE-ConnectionGUID: TydWlk7oTC+TXC6dT0gBVA==
X-CSE-MsgGUID: rrxxog8eTlaArNbgyzyW3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5645830"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5645830"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 02:43:50 -0800
X-CSE-ConnectionGUID: x+4CsrbxRXixY49dSBwDwg==
X-CSE-MsgGUID: q2QhURG/Rcq9Tp/cFTZP4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="16977007"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 09 Dec 2026 02:43:48 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbF9G-000000001FH-1ZEK;
	Wed, 09 Dec 2026 10:43:46 +0000
Date: Wed, 09 Dec 2026 11:43:20 +0100
From: kernel test robot <lkp@intel.com>
To: "Christoph =?utf-8?Q?B=C3=B6hmwalder"?= <christoph.boehmwalder@linbit.com>
Cc: oe-kbuild-all@lists.linux.dev, Jens Axboe <axboe@kernel.dk>
Subject: [linux-next:master 16870/18515]
 drivers/block/drbd/drbd_sender.c:933:2-8: WARNING: do_div() does a 64-by-32
 division, please consider using div64_u64 instead.
Message-ID: <20261209114023.KgaWKG5L-lkp@intel.com>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git=
 master
head:   9506959bd8b31926e29de94eb4edadf4ff2b1653
commit: 0f9f9b83b2f99c9db645485f40ea0a56301a379a [16870/18515] drbd: remove=
 BROKEN for DRBD
config: arc-randconfig-r2108-20261209 (https://download.01.org/0day-ci/arch=
ive/20261209/20261209114023.KgaWKG5L-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261209114023.KgaWKG5L-lkp=
@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/block/drbd/drbd_sender.c:933:2-8: WARNING: do_div() does a 64-by=
-32 division, please consider using div64_u64 instead.
   drivers/block/drbd/drbd_sender.c:949:3-9: WARNING: do_div() does a 64-by=
-32 division, please consider using div64_u64 instead.
   drivers/block/drbd/drbd_sender.c:1008:1-7: WARNING: do_div() does a 64-b=
y-32 division, please consider using div64_u64 instead.
--
>> drivers/block/drbd/drbd_receiver.c:2042:15-20: ERROR: reference preceded=
 by free on line 2013
   drivers/block/drbd/drbd_receiver.c:2046:45-50: ERROR: reference preceded=
 by free on line 2013
--
>> drivers/block/drbd/drbd_nl.c:1173:1-20: iterator with update on line 1178
--
>> drivers/block/drbd/drbd_receiver.c:1333:2-8: preceding lock on line 1402
   drivers/block/drbd/drbd_receiver.c:1348:3-9: preceding lock on line 1402
   drivers/block/drbd/drbd_receiver.c:1369:3-9: preceding lock on line 1402
   drivers/block/drbd/drbd_receiver.c:1379:2-8: preceding lock on line 1402
   drivers/block/drbd/drbd_receiver.c:1516:1-7: preceding lock on line 1402
   drivers/block/drbd/drbd_receiver.c:9912:2-8: preceding lock on line 9910
--
>> drivers/block/drbd/drbd_receiver.c:3591:50-51: WARNING opportunity for m=
ax()
--
>> drivers/block/drbd/drbd_nl.c:7958:37-46: opportunity for str_enabled_dis=
abled(new_value)
--
>> drivers/block/drbd/drbd_sender.c:1252:3-19: opportunity for str_enabled_=
disabled(peer_replication)
--
>> drivers/block/drbd/drbd_state.c:1765:10-22: opportunity for str_yes_no(f=
ail_io [ NEW ])
>> drivers/block/drbd/drbd_state.c:1764:10-22: opportunity for str_yes_no(f=
ail_io [ OLD ])
>> drivers/block/drbd/drbd_state.c:1806:11-27: opportunity for str_yes_no(h=
ave_quorum [ NEW ])
>> drivers/block/drbd/drbd_state.c:1805:11-27: opportunity for str_yes_no(h=
ave_quorum [ OLD ])
>> drivers/block/drbd/drbd_state.c:1846:12-33: opportunity for str_yes_no(p=
eer_replication [ NEW ])
>> drivers/block/drbd/drbd_state.c:1845:12-33: opportunity for str_yes_no(p=
eer_replication [ OLD ])
>> drivers/block/drbd/drbd_state.c:1841:12-28: opportunity for str_yes_no(r=
eplication [ NEW ])
>> drivers/block/drbd/drbd_state.c:1840:12-28: opportunity for str_yes_no(r=
eplication [ OLD ])
--
>> drivers/block/drbd/drbd_transport_tcp.c:1556:37-54: opportunity for str_=
yes_no(new_net_conf -> tls)
>> drivers/block/drbd/drbd_transport_tcp.c:1556:3-20: opportunity for str_y=
es_no(old_net_conf -> tls)

vim +933 drivers/block/drbd/drbd_sender.c

9958c857c760ee drivers/block/drbd/drbd_worker.c Philipp Reisner      2011-0=
5-03  905 =20
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  906  /* FIXME by choosing to calculate in nano seconds, we now h=
ave several do_div()
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  907   * in here, which I find very ugly.
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  908   */
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  909  static int drbd_rs_controller(struct drbd_peer_device *peer=
_device, u64 sect_in, u64 duration_ns)
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  910  {
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  911  	const u64 max_duration_ns =3D RS_MAKE_REQS_INTV_NS * 10;
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  912  	struct drbd_peer_device_conf *pdc;
7f34f61490ee87 drivers/block/drbd/drbd_worker.c Lars Ellenberg       2014-0=
4-22  913  	unsigned int want;     /* The number of sectors we want in-flig=
ht */
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  914  	int req_sect; /* Number of sectors to request in this turn */
7f34f61490ee87 drivers/block/drbd/drbd_worker.c Lars Ellenberg       2014-0=
4-22  915  	int correction; /* Number of sectors more we need in-flight */
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  916  	int cps; /* correction per invocation of drbd_rs_controller() */
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  917  	int steps; /* Number of time steps to plan ahead */
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  918  	int curr_corr;
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  919  	u64 max_sect;
813472ced7fac7 drivers/block/drbd/drbd_worker.c Philipp Reisner      2011-0=
5-03  920  	struct fifo_buffer *plan;
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  921  	u64 duration_ms;
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  922 =20
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  923  	if (duration_ns =3D=3D 0)
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  924  		duration_ns =3D 1;
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  925  	else if (duration_ns > max_duration_ns)
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  926  		duration_ns =3D max_duration_ns;
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  927 =20
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  928  	if (duration_ns < RS_MAKE_REQS_INTV_NS) {
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  929  		/* Scale sect_in so that it represents the number of sect=
ors which
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  930  		 * would have arrived if the cycle had lasted the normal =
time
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  931  		 * (RS_MAKE_REQS_INTV). */
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  932  		sect_in =3D sect_in * RS_MAKE_REQS_INTV_NS;
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07 @933  		do_div(sect_in, duration_ns);
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  934  	}
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  935 =20
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  936  	pdc =3D rcu_dereference(peer_device->conf);
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  937  	plan =3D rcu_dereference(peer_device->rs_plan_s);
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  938 =20
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  939  	steps =3D plan->size; /* (pdc->c_plan_ahead * 10 * RS_MAKE=
_REQS_INTV) / HZ; */
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  940 =20
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  941  	if (drbd_rs_outstanding(peer_device) + sect_in =3D=3D 0) {=
 /* At start of resync */
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  942  		want =3D ((pdc->resync_rate * 2 * RS_MAKE_REQS_INTV) / HZ=
) * steps;
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  943  	} else { /* normal path */
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  944  		if (pdc->c_fill_target) {
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  945  			want =3D pdc->c_fill_target;
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  946  		} else {
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  947  			u64 tmp =3D sect_in * pdc->c_delay_target * NSEC_PER_SEC;
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  948 =20
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  949  			do_div(tmp, (duration_ns * 10));
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  950  			want =3D tmp;
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  951  		}
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  952  	}
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  953 =20
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  954  	correction =3D want - drbd_rs_outstanding(peer_device) - p=
lan->total;
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  955 =20
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  956  	/* Plan ahead */
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  957  	cps =3D correction / steps;
813472ced7fac7 drivers/block/drbd/drbd_worker.c Philipp Reisner      2011-0=
5-03  958  	fifo_add_val(plan, cps);
813472ced7fac7 drivers/block/drbd/drbd_worker.c Philipp Reisner      2011-0=
5-03  959  	plan->total +=3D cps * steps;
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  960 =20
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  961  	/* What we do in this step */
813472ced7fac7 drivers/block/drbd/drbd_worker.c Philipp Reisner      2011-0=
5-03  962  	curr_corr =3D fifo_push(plan, 0);
813472ced7fac7 drivers/block/drbd/drbd_worker.c Philipp Reisner      2011-0=
5-03  963  	plan->total -=3D curr_corr;
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  964 =20
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  965  	req_sect =3D sect_in + curr_corr;
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  966  	if (req_sect < 0)
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  967  		req_sect =3D 0;
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  968 =20
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  969  	if (pdc->c_max_rate =3D=3D 0) {
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  970  		/* No rate limiting. */
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  971  		max_sect =3D ~0ULL;
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  972  	} else {
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  973  		max_sect =3D (u64)pdc->c_max_rate * 2 * RS_MAKE_REQS_INTV=
_NS;
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  974  		do_div(max_sect, NSEC_PER_SEC);
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  975  	}
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  976 =20
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  977  	duration_ms =3D duration_ns;
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  978  	do_div(duration_ms, NSEC_PER_MSEC);
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  979  	dynamic_drbd_dbg(peer_device, "dur=3D%lluns (%llums) sect_=
in=3D%llu in_flight=3D%d wa=3D%u co=3D%d st=3D%d cps=3D%d cc=3D%d rs=3D%d m=
x=3D%llu dr=3D%u\n",
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  980  		 duration_ns, duration_ms, sect_in, peer_device->rs_in_fl=
ight, want, correction,
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  981  		 steps, cps, curr_corr, req_sect, max_sect,
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  982  		 READ_ONCE(peer_device->device->rs_drain_rate));
7ed52b81a2205c drivers/block/drbd/drbd_sender.c Christoph B=C3=B6hmwalder 2=
026-12-07  983 =20
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  984  	if (req_sect > max_sect)
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  985  		req_sect =3D max_sect;
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  986 =20
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  987  	return req_sect;
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  988  }
778f271dfe7a71 drivers/block/drbd/drbd_worker.c Philipp Reisner      2010-0=
7-06  989 =20

:::::: The code at line 933 was first introduced by commit
:::::: 7ed52b81a2205c5649ef528ed3cb03b42d351182 drbd: rework sender for DRB=
D 9 multi-peer

:::::: TO: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>
:::::: CC: Jens Axboe <axboe@kernel.dk>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
