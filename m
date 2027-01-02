Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798866485;
	b=wLOQAMJfsEkBiCgyfHnpcLxsSn2rYVrM60iS580bEsgZlpoGdSj0CEdtAMid2PmxnfqO
	 ppHHO2L03zBehk25VbI2kNOWiJKnKcZEK8D4D/IRkUMG3U2/8waDf/Jfrq5pzNG0Z8Qb3
	 6XXwCJ1FUuEXuoHVlMcYyXWZl9Hem/foX+DrxLdYSNHyxuRHhAuD9wxusjFt7AuE8BlqF
	 ip2an/xcFw9O2R1aUVMsUhloFm3wjMkU2b4TiFbLlp6oVSWlyNxtWQh+pSN2Ul6EZi+Re
	 DaTH/xwKS+BvyFMZsNWR7CWyuhVTVoVG4BxhdZx618cYT6qJDGVB1E8fVvbjmN+9irg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798866485;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=WEm4pqBtM9efLJneX4hDtX0egP46IB0rcPsc6cHTQVo=;
	b=OPffwqjyIBUGziee9VFJz+UsCJawUkKUDZuAdnNreDscASC+TkeWud4CFN33sULlUO2V
	 YeQiBSuCDovKkN3pYir0GFte/JROe9qWX8qVnL9r670lLKHuSowra5rP4Go7/a2yZnTZi
	 vLkanZY5wNxXjO34yDO75heHKxdxonfDVR9m0hXLS5v3ZalIw1519yRRC9z5D58qUWhbR
	 A32i8JLsPWtUU6rN9pe/o9KiggBLb4y8ZQTw23Bt4D4Jj9byWdpw3XyfwcyeCwyr/W543
	 eVuIqFmfcFweVkXQuRmJdf4QDmQ7tQDrhi9BQSbnKeyoSb0STXG0Qzkyr8DjJl96i9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wf1yhhhm;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B280606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 05:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B280606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wf1yhhhm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798866484; x=1830402484;
  h=date:from:to:cc:subject:message-id;
  bh=WEm4pqBtM9efLJneX4hDtX0egP46IB0rcPsc6cHTQVo=;
  b=Wf1yhhhm5rnv8EurJsyaFloGAKHt5yB0avSyJ3ieXCja0eV1WFVwQExQ
   4xyjbojNpynGNYoRUFvo+5YXYR94Da7nA5aDukyPyaHtHmmlNnIb/ulXV
   OPXRKwVKE80PBJe2+vRV1hXe7ejEDUkFwAo0vYGP7RKSFfqMnpnV/NwbK
   FroZ4UP8eNoeGKTFB/LqZjSj4ko85I523EGQkwdhTB/9a7cnqmV2bJijy
   IFCO9z77cPCG3sXHVv1EsZTP8jJLfZHwoOarxgQeyGSZ7eMI6dndtDcF/
   MgWMjge6ZRF+q1wtBGhIZvxhwARstmMA24x9zmqGyPWDoqFw8VtmnL55q
   A==;
X-CSE-ConnectionGUID: l+oknUJfQOemPolkyTaPAA==
X-CSE-MsgGUID: G4eQFFj/RTO10SQhPVLUsg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7644008"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7644008"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 21:08:04 -0800
X-CSE-ConnectionGUID: /44+DDYkSaCTaXPW380g+w==
X-CSE-MsgGUID: SUw2ShinTC+mAS4rXL6KGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="20824672"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 01 Jan 2027 21:08:03 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjrLU-00000000199-1yy6;
	Sat, 02 Jan 2027 05:08:00 +0000
Date: Sat, 02 Jan 2027 06:07:04 +0100
From: kernel test robot <lkp@intel.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [ebiggers:block-pending 1/5]
 block/blk-crypto-profile.c:194:1-20: blk_crypto_find_keyslot() asserts
 &profile->idle_slots_lock is held but lacks
 __must_hold(&profile->idle_slots_lock) or
 __must_hold_shared(&profile->idle_slots_lock)
Message-ID: <20270102060352.z1X91zaI-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git block-pending
head:   ad013c5a8d97e324b01d877ecdd1ba8e3b909a0f
commit: e21a49f89bf6fe7698393017d78cf85fd3ff27f8 [1/5] blk-crypto: Use RCU and hlist_nulls for keyslot lookups
config: sparc64-randconfig-r2102-20261231 (https://download.01.org/0day-ci/archive/20270102/20270102060352.z1X91zaI-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102060352.z1X91zaI-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> block/blk-crypto-profile.c:194:1-20: blk_crypto_find_keyslot() asserts &profile->idle_slots_lock is held but lacks __must_hold(&profile->idle_slots_lock) or __must_hold_shared(&profile->idle_slots_lock)
>> block/blk-crypto-profile.c:193:1-20: blk_crypto_find_keyslot() asserts &profile->lock is held but lacks __must_hold(&profile->lock) or __must_hold_shared(&profile->lock)

vim +194 block/blk-crypto-profile.c

   178	
   179	/*
   180	 * Find the keyslot for @key.  Caller must hold both profile->lock and
   181	 * profile->idle_slots_lock.
   182	 */
   183	static struct blk_crypto_keyslot *
   184	blk_crypto_find_keyslot(struct blk_crypto_profile *profile,
   185				const struct blk_crypto_key *key)
   186	{
   187		struct hlist_nulls_head *head =
   188			&profile->slot_hashtable[blk_crypto_hash_bucket_idx(profile,
   189									    key)];
   190		struct hlist_nulls_node *node;
   191		struct blk_crypto_keyslot *slotp;
   192	
 > 193		lockdep_assert_held(&profile->lock);
 > 194		lockdep_assert_held(&profile->idle_slots_lock);
   195	
   196		hlist_nulls_for_each_entry(slotp, node, head, hash_node) {
   197			if (slotp->key == key)
   198				return slotp;
   199		}
   200		return NULL;
   201	}
   202	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
