Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795992452;
	b=JKnSTDsIfyuySmoIARADym038/3pkMTO0lBPkUMO/wqmQ5lK0GfdChWFXgOeUkta1dHs
	 NhnrjOoWL+eDK8jyyDFIpqhtvQhk7RX+WP8uLHJ6FUkKLq0sRbiFAac8gA3uPDCePoZME
	 gbltVN2Fr0FVHj5oUGwBapn0Nfoxg0H1u+gnZybSm3a0gChVlqmqztgdGtkgd0Qr40Uor
	 NiLXUVDa1xhWLDNfXtznOsZ/p18dXJoNdWmCyac+RUpF8N6trcyCUBE29lwZ2eJGp4o+r
	 SkiSKT/agM8RnezIMbqk5p2uotsW/FAmVEWHjHLcvMXxncRxKhIR7k41NZq3mm18lMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795992452;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IAKZ4cV6GPIKl3AVT2Gxr/l3RQ0q+gInG81bbFyzy4U=;
	b=t7N3E5N08lQhKzmWgLhb6ch5lweGSDCUR80ftvutgNQiulGv+PkoQDPu3VqB6nfyFA6I
	 AgWCxy4c7IY049ZhDOgTYC861fDgpXGzzUEOox5E+a/XNNEy7W1/ea1DR2RuUHzTE+m+v
	 oKqVloVQqGK21wJRUp/S6HnL3LnplwI/EvbLaHX+UEI9T3nRpN6X5Bbkc/qsmm9lGZSLK
	 Smymv7NzxJkPj4t64BarBu5k0ENbaEHSAvob5lZLGZZlU/oOkrYx/8ABku2c4qMrbmNz0
	 EcFf6QaLsQ4lnO9Tb1v+IHGTHGbWMjfjEZ2CsvkO9iOkTss2GKHly3cWx7iTQM3X9Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D2sZtRV3;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5FF606A31C
	for <oe-kbuild-all@lists.linux.dev>; Sun, 29 Nov 2026 22:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE5FF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D2sZtRV3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795992451; x=1827528451;
  h=date:from:to:cc:subject:message-id;
  bh=mEp9k/i8KixsH7D6NeIwEvTzJZVqugVvyt3DurYxOlQ=;
  b=D2sZtRV393E/kdMJjE2F6rNAEcDD5S2YmvokiqTLcz5bpj8QHTfxS7b1
   LMay42dIvL4+upkTUoOlf2eCYZiOQdLizAMXl4p/i1f7RimoF2DW+gfW/
   LD93GyS6UuPURY7e4jXCQYieVCXT22dNIWlSoBIX5O6AWc+wVqBYYfWKu
   jl4T6FSR9XqjXs7VmtmtJMl2AuY0koA3ohgnLmNyKdiy6rC3eNRVpU/bn
   f5JTl76pT1j9n6LgYm3cnt4HB3rSmMc1qIdOvqVxpDzGW8OT7/SDEjixv
   HUtqDw75rbE/yp3SnXCiHMyvJXEqUPe1UDlSFLuH/B/OHVDpSVe/OLX3W
   w==;
X-CSE-ConnectionGUID: eDBDnO3dSPyOeSwwpMqkpA==
X-CSE-MsgGUID: 5y3e+OinT/Cq2SKbiUYYPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4719854"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4719854"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 14:47:31 -0800
X-CSE-ConnectionGUID: Aa3fo/FfRTqZ4D6Iwltvqw==
X-CSE-MsgGUID: VhQoMymqRUyqyDrD09BRLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12792800"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 29 Nov 2026 14:47:29 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXng6-0000000019E-3Z3b;
	Sun, 29 Nov 2026 22:47:26 +0000
Date: Sun, 29 Nov 2026 23:46:29 +0100
From: kernel test robot <lkp@intel.com>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [jarkko-tpmdd:keyring_gc 15/19]
 drivers/nvme/common/keyring.c:54:18: warning: assignment to 'char *' from
 'int' makes pointer from integer without a cast
Message-ID: <20261129234212.JK04sd5A-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git keyring_gc
head:   977007b8a422c1f6cb8a43989b90192e98b4de60
commit: 31d8f09417ed28a2d1aeab232c31174d7fc77396 [15/19] nvme-keyring: Move the PSK key type into a separate module
config: parisc-randconfig-2200-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129234212.JK04sd5A-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 12.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129234212.JK04sd5A-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129234212.JK04sd5A-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/nvme/common/keyring.c: In function 'nvme_tls_psk_lookup':
   drivers/nvme/common/keyring.c:54:20: error: implicit declaration of function 'kzalloc'; did you mean 'key_alloc'? [-Werror=implicit-function-declaration]
      54 |         identity = kzalloc(identity_len, GFP_KERNEL);
         |                    ^~~~~~~
         |                    key_alloc
>> drivers/nvme/common/keyring.c:54:18: warning: assignment to 'char *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
      54 |         identity = kzalloc(identity_len, GFP_KERNEL);
         |                  ^
   drivers/nvme/common/keyring.c:72:17: error: implicit declaration of function 'kfree' [-Werror=implicit-function-declaration]
      72 |                 kfree(identity);
         |                 ^~~~~
   drivers/nvme/common/keyring.c: In function 'nvme_keyring_init':
   drivers/nvme/common/keyring.c:213:38: error: implicit declaration of function 'current_cred'; did you mean 'current_work'? [-Werror=implicit-function-declaration]
     213 |                                      current_cred(),
         |                                      ^~~~~~~~~~~~
         |                                      current_work
>> drivers/nvme/common/keyring.c:213:38: warning: passing argument 4 of 'keyring_alloc' makes pointer from integer without a cast [-Wint-conversion]
     213 |                                      current_cred(),
         |                                      ^~~~~~~~~~~~~~
         |                                      |
         |                                      int
   In file included from include/linux/key-type.h:11,
                    from drivers/nvme/common/keyring.c:7:
   include/linux/key.h:431:53: note: expected 'const struct cred *' but argument is of type 'int'
     431 |                                  const struct cred *cred,
         |                                  ~~~~~~~~~~~~~~~~~~~^~~~
   cc1: some warnings being treated as errors


vim +54 drivers/nvme/common/keyring.c

5bc46b49c828a6 Hannes Reinecke   2024-07-22   44  
3bac969b16b7bc Hannes Reinecke   2023-08-24   45  static struct key *nvme_tls_psk_lookup(struct key *keyring,
3bac969b16b7bc Hannes Reinecke   2023-08-24   46  		const char *hostnqn, const char *subnqn,
79559c75332458 Hannes Reinecke   2024-07-22   47  		u8 hmac, u8 psk_ver, bool generated)
3bac969b16b7bc Hannes Reinecke   2023-08-24   48  {
3bac969b16b7bc Hannes Reinecke   2023-08-24   49  	char *identity;
3bac969b16b7bc Hannes Reinecke   2023-08-24   50  	size_t identity_len = (NVMF_NQN_SIZE) * 2 + 11;
3bac969b16b7bc Hannes Reinecke   2023-08-24   51  	key_ref_t keyref;
3bac969b16b7bc Hannes Reinecke   2023-08-24   52  	key_serial_t keyring_id;
3bac969b16b7bc Hannes Reinecke   2023-08-24   53  
3bac969b16b7bc Hannes Reinecke   2023-08-24  @54  	identity = kzalloc(identity_len, GFP_KERNEL);
3bac969b16b7bc Hannes Reinecke   2023-08-24   55  	if (!identity)
3bac969b16b7bc Hannes Reinecke   2023-08-24   56  		return ERR_PTR(-ENOMEM);
3bac969b16b7bc Hannes Reinecke   2023-08-24   57  
79559c75332458 Hannes Reinecke   2024-07-22   58  	snprintf(identity, identity_len, "NVMe%u%c%02u %s %s",
79559c75332458 Hannes Reinecke   2024-07-22   59  		 psk_ver, generated ? 'G' : 'R', hmac, hostnqn, subnqn);
3bac969b16b7bc Hannes Reinecke   2023-08-24   60  
3bac969b16b7bc Hannes Reinecke   2023-08-24   61  	if (!keyring)
3bac969b16b7bc Hannes Reinecke   2023-08-24   62  		keyring = nvme_keyring;
3bac969b16b7bc Hannes Reinecke   2023-08-24   63  	keyring_id = key_serial(keyring);
3bac969b16b7bc Hannes Reinecke   2023-08-24   64  	pr_debug("keyring %x lookup tls psk '%s'\n",
3bac969b16b7bc Hannes Reinecke   2023-08-24   65  		 keyring_id, identity);
3bac969b16b7bc Hannes Reinecke   2023-08-24   66  	keyref = keyring_search(make_key_ref(keyring, true),
3bac969b16b7bc Hannes Reinecke   2023-08-24   67  				&nvme_tls_psk_key_type,
3bac969b16b7bc Hannes Reinecke   2023-08-24   68  				identity, false);
3bac969b16b7bc Hannes Reinecke   2023-08-24   69  	if (IS_ERR(keyref)) {
3bac969b16b7bc Hannes Reinecke   2023-08-24   70  		pr_debug("lookup tls psk '%s' failed, error %ld\n",
3bac969b16b7bc Hannes Reinecke   2023-08-24   71  			 identity, PTR_ERR(keyref));
3bac969b16b7bc Hannes Reinecke   2023-08-24  @72  		kfree(identity);
3bac969b16b7bc Hannes Reinecke   2023-08-24   73  		return ERR_PTR(-ENOKEY);
3bac969b16b7bc Hannes Reinecke   2023-08-24   74  	}
3bac969b16b7bc Hannes Reinecke   2023-08-24   75  	kfree(identity);
3bac969b16b7bc Hannes Reinecke   2023-08-24   76  
3bac969b16b7bc Hannes Reinecke   2023-08-24   77  	return key_ref_to_ptr(keyref);
3bac969b16b7bc Hannes Reinecke   2023-08-24   78  }
3bac969b16b7bc Hannes Reinecke   2023-08-24   79  
62eb89323cb08f Hannes Reinecke   2025-02-24   80  /**
62eb89323cb08f Hannes Reinecke   2025-02-24   81   * nvme_tls_psk_refresh - Refresh TLS PSK
62eb89323cb08f Hannes Reinecke   2025-02-24   82   * @keyring: Keyring holding the TLS PSK
62eb89323cb08f Hannes Reinecke   2025-02-24   83   * @hostnqn: Host NQN to use
62eb89323cb08f Hannes Reinecke   2025-02-24   84   * @subnqn: Subsystem NQN to use
62eb89323cb08f Hannes Reinecke   2025-02-24   85   * @hmac_id: Hash function identifier
62eb89323cb08f Hannes Reinecke   2025-02-24   86   * @data: TLS PSK key material
62eb89323cb08f Hannes Reinecke   2025-02-24   87   * @data_len: Length of @data
62eb89323cb08f Hannes Reinecke   2025-02-24   88   * @digest: TLS PSK digest
62eb89323cb08f Hannes Reinecke   2025-02-24   89   *
62eb89323cb08f Hannes Reinecke   2025-02-24   90   * Refresh a generated version 1 TLS PSK with the identity generated
62eb89323cb08f Hannes Reinecke   2025-02-24   91   * from @hmac_id, @hostnqn, @subnqn, and @digest in the keyring given
62eb89323cb08f Hannes Reinecke   2025-02-24   92   * by @keyring.
62eb89323cb08f Hannes Reinecke   2025-02-24   93   *
62eb89323cb08f Hannes Reinecke   2025-02-24   94   * Returns the updated key success or an error pointer otherwise.
62eb89323cb08f Hannes Reinecke   2025-02-24   95   */
62eb89323cb08f Hannes Reinecke   2025-02-24   96  struct key *nvme_tls_psk_refresh(struct key *keyring,
62eb89323cb08f Hannes Reinecke   2025-02-24   97  		const char *hostnqn, const char *subnqn, u8 hmac_id,
62eb89323cb08f Hannes Reinecke   2025-02-24   98  		u8 *data, size_t data_len, const char *digest)
62eb89323cb08f Hannes Reinecke   2025-02-24   99  {
62eb89323cb08f Hannes Reinecke   2025-02-24  100  	key_perm_t keyperm =
62eb89323cb08f Hannes Reinecke   2025-02-24  101  		KEY_POS_SEARCH | KEY_POS_VIEW | KEY_POS_READ |
62eb89323cb08f Hannes Reinecke   2025-02-24  102  		KEY_POS_WRITE | KEY_POS_LINK | KEY_POS_SETATTR |
62eb89323cb08f Hannes Reinecke   2025-02-24  103  		KEY_USR_SEARCH | KEY_USR_VIEW | KEY_USR_READ;
62eb89323cb08f Hannes Reinecke   2025-02-24  104  	char *identity;
62eb89323cb08f Hannes Reinecke   2025-02-24  105  	key_ref_t keyref;
62eb89323cb08f Hannes Reinecke   2025-02-24  106  	key_serial_t keyring_id;
62eb89323cb08f Hannes Reinecke   2025-02-24  107  	struct key *key;
62eb89323cb08f Hannes Reinecke   2025-02-24  108  
62eb89323cb08f Hannes Reinecke   2025-02-24  109  	if (!hostnqn || !subnqn || !data || !data_len)
62eb89323cb08f Hannes Reinecke   2025-02-24  110  		return ERR_PTR(-EINVAL);
62eb89323cb08f Hannes Reinecke   2025-02-24  111  
62eb89323cb08f Hannes Reinecke   2025-02-24  112  	identity = kasprintf(GFP_KERNEL, "NVMe1G%02d %s %s %s",
62eb89323cb08f Hannes Reinecke   2025-02-24  113  		 hmac_id, hostnqn, subnqn, digest);
62eb89323cb08f Hannes Reinecke   2025-02-24  114  	if (!identity)
62eb89323cb08f Hannes Reinecke   2025-02-24  115  		return ERR_PTR(-ENOMEM);
62eb89323cb08f Hannes Reinecke   2025-02-24  116  
62eb89323cb08f Hannes Reinecke   2025-02-24  117  	if (!keyring)
62eb89323cb08f Hannes Reinecke   2025-02-24  118  		keyring = nvme_keyring;
62eb89323cb08f Hannes Reinecke   2025-02-24  119  	keyring_id = key_serial(keyring);
62eb89323cb08f Hannes Reinecke   2025-02-24  120  	pr_debug("keyring %x refresh tls psk '%s'\n",
62eb89323cb08f Hannes Reinecke   2025-02-24  121  		 keyring_id, identity);
62eb89323cb08f Hannes Reinecke   2025-02-24  122  	keyref = key_create_or_update(make_key_ref(keyring, true),
62eb89323cb08f Hannes Reinecke   2025-02-24  123  				"psk", identity, data, data_len,
62eb89323cb08f Hannes Reinecke   2025-02-24  124  				keyperm, KEY_ALLOC_NOT_IN_QUOTA |
62eb89323cb08f Hannes Reinecke   2025-02-24  125  				      KEY_ALLOC_BUILT_IN |
62eb89323cb08f Hannes Reinecke   2025-02-24  126  				      KEY_ALLOC_BYPASS_RESTRICTION);
62eb89323cb08f Hannes Reinecke   2025-02-24  127  	if (IS_ERR(keyref)) {
62eb89323cb08f Hannes Reinecke   2025-02-24  128  		pr_debug("refresh tls psk '%s' failed, error %ld\n",
62eb89323cb08f Hannes Reinecke   2025-02-24  129  			 identity, PTR_ERR(keyref));
62eb89323cb08f Hannes Reinecke   2025-02-24  130  		kfree(identity);
62eb89323cb08f Hannes Reinecke   2025-02-24  131  		return ERR_PTR(-ENOKEY);
62eb89323cb08f Hannes Reinecke   2025-02-24  132  	}
62eb89323cb08f Hannes Reinecke   2025-02-24  133  	kfree(identity);
62eb89323cb08f Hannes Reinecke   2025-02-24  134  	/*
62eb89323cb08f Hannes Reinecke   2025-02-24  135  	 * Set the default timeout to 1 hour
62eb89323cb08f Hannes Reinecke   2025-02-24  136  	 * as suggested in TP8018.
62eb89323cb08f Hannes Reinecke   2025-02-24  137  	 */
62eb89323cb08f Hannes Reinecke   2025-02-24  138  	key = key_ref_to_ptr(keyref);
62eb89323cb08f Hannes Reinecke   2025-02-24  139  	key_set_timeout(key, 3600);
62eb89323cb08f Hannes Reinecke   2025-02-24  140  	return key;
62eb89323cb08f Hannes Reinecke   2025-02-24  141  }
62eb89323cb08f Hannes Reinecke   2025-02-24  142  EXPORT_SYMBOL_GPL(nvme_tls_psk_refresh);
62eb89323cb08f Hannes Reinecke   2025-02-24  143  
501cc6f4aca8dc Hannes Reinecke   2023-08-24  144  /*
501cc6f4aca8dc Hannes Reinecke   2023-08-24  145   * NVMe PSK priority list
501cc6f4aca8dc Hannes Reinecke   2023-08-24  146   *
79559c75332458 Hannes Reinecke   2024-07-22  147   * 'Retained' PSKs (ie 'generated == false') should be preferred to 'generated'
79559c75332458 Hannes Reinecke   2024-07-22  148   * PSKs, PSKs with hash (psk_ver 1) should be preferred to PSKs without hash
79559c75332458 Hannes Reinecke   2024-07-22  149   * (psk_ver 0), and SHA-384 should be preferred to SHA-256.
501cc6f4aca8dc Hannes Reinecke   2023-08-24  150   */
2abd2c39ada820 Christoph Hellwig 2023-12-26  151  static struct nvme_tls_psk_priority_list {
501cc6f4aca8dc Hannes Reinecke   2023-08-24  152  	bool generated;
79559c75332458 Hannes Reinecke   2024-07-22  153  	u8 psk_ver;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  154  	enum nvme_tcp_tls_cipher cipher;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  155  } nvme_tls_psk_prio[] = {
501cc6f4aca8dc Hannes Reinecke   2023-08-24  156  	{ .generated = false,
79559c75332458 Hannes Reinecke   2024-07-22  157  	  .psk_ver = 1,
79559c75332458 Hannes Reinecke   2024-07-22  158  	  .cipher = NVME_TCP_TLS_CIPHER_SHA384, },
79559c75332458 Hannes Reinecke   2024-07-22  159  	{ .generated = false,
79559c75332458 Hannes Reinecke   2024-07-22  160  	  .psk_ver = 1,
79559c75332458 Hannes Reinecke   2024-07-22  161  	  .cipher = NVME_TCP_TLS_CIPHER_SHA256, },
79559c75332458 Hannes Reinecke   2024-07-22  162  	{ .generated = false,
79559c75332458 Hannes Reinecke   2024-07-22  163  	  .psk_ver = 0,
501cc6f4aca8dc Hannes Reinecke   2023-08-24  164  	  .cipher = NVME_TCP_TLS_CIPHER_SHA384, },
501cc6f4aca8dc Hannes Reinecke   2023-08-24  165  	{ .generated = false,
79559c75332458 Hannes Reinecke   2024-07-22  166  	  .psk_ver = 0,
79559c75332458 Hannes Reinecke   2024-07-22  167  	  .cipher = NVME_TCP_TLS_CIPHER_SHA256, },
79559c75332458 Hannes Reinecke   2024-07-22  168  	{ .generated = true,
79559c75332458 Hannes Reinecke   2024-07-22  169  	  .psk_ver = 1,
79559c75332458 Hannes Reinecke   2024-07-22  170  	  .cipher = NVME_TCP_TLS_CIPHER_SHA384, },
79559c75332458 Hannes Reinecke   2024-07-22  171  	{ .generated = true,
79559c75332458 Hannes Reinecke   2024-07-22  172  	  .psk_ver = 1,
501cc6f4aca8dc Hannes Reinecke   2023-08-24  173  	  .cipher = NVME_TCP_TLS_CIPHER_SHA256, },
501cc6f4aca8dc Hannes Reinecke   2023-08-24  174  	{ .generated = true,
79559c75332458 Hannes Reinecke   2024-07-22  175  	  .psk_ver = 0,
501cc6f4aca8dc Hannes Reinecke   2023-08-24  176  	  .cipher = NVME_TCP_TLS_CIPHER_SHA384, },
501cc6f4aca8dc Hannes Reinecke   2023-08-24  177  	{ .generated = true,
79559c75332458 Hannes Reinecke   2024-07-22  178  	  .psk_ver = 0,
501cc6f4aca8dc Hannes Reinecke   2023-08-24  179  	  .cipher = NVME_TCP_TLS_CIPHER_SHA256, },
501cc6f4aca8dc Hannes Reinecke   2023-08-24  180  };
501cc6f4aca8dc Hannes Reinecke   2023-08-24  181  
501cc6f4aca8dc Hannes Reinecke   2023-08-24  182  /*
501cc6f4aca8dc Hannes Reinecke   2023-08-24  183   * nvme_tls_psk_default - Return the preferred PSK to use for TLS ClientHello
501cc6f4aca8dc Hannes Reinecke   2023-08-24  184   */
501cc6f4aca8dc Hannes Reinecke   2023-08-24  185  key_serial_t nvme_tls_psk_default(struct key *keyring,
501cc6f4aca8dc Hannes Reinecke   2023-08-24  186  		      const char *hostnqn, const char *subnqn)
501cc6f4aca8dc Hannes Reinecke   2023-08-24  187  {
501cc6f4aca8dc Hannes Reinecke   2023-08-24  188  	struct key *tls_key;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  189  	key_serial_t tls_key_id;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  190  	int prio;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  191  
501cc6f4aca8dc Hannes Reinecke   2023-08-24  192  	for (prio = 0; prio < ARRAY_SIZE(nvme_tls_psk_prio); prio++) {
501cc6f4aca8dc Hannes Reinecke   2023-08-24  193  		bool generated = nvme_tls_psk_prio[prio].generated;
79559c75332458 Hannes Reinecke   2024-07-22  194  		u8 ver = nvme_tls_psk_prio[prio].psk_ver;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  195  		enum nvme_tcp_tls_cipher cipher = nvme_tls_psk_prio[prio].cipher;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  196  
501cc6f4aca8dc Hannes Reinecke   2023-08-24  197  		tls_key = nvme_tls_psk_lookup(keyring, hostnqn, subnqn,
79559c75332458 Hannes Reinecke   2024-07-22  198  					      cipher, ver, generated);
501cc6f4aca8dc Hannes Reinecke   2023-08-24  199  		if (!IS_ERR(tls_key)) {
501cc6f4aca8dc Hannes Reinecke   2023-08-24  200  			tls_key_id = tls_key->serial;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  201  			key_put(tls_key);
501cc6f4aca8dc Hannes Reinecke   2023-08-24  202  			return tls_key_id;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  203  		}
501cc6f4aca8dc Hannes Reinecke   2023-08-24  204  	}
501cc6f4aca8dc Hannes Reinecke   2023-08-24  205  	return 0;
501cc6f4aca8dc Hannes Reinecke   2023-08-24  206  }
501cc6f4aca8dc Hannes Reinecke   2023-08-24  207  EXPORT_SYMBOL_GPL(nvme_tls_psk_default);
501cc6f4aca8dc Hannes Reinecke   2023-08-24  208  
706add13676da7 Hannes Reinecke   2023-10-26  209  static int __init nvme_keyring_init(void)
9d77eb52778499 Hannes Reinecke   2023-08-24  210  {
9d77eb52778499 Hannes Reinecke   2023-08-24  211  	nvme_keyring = keyring_alloc(".nvme",
9d77eb52778499 Hannes Reinecke   2023-08-24  212  				     GLOBAL_ROOT_UID, GLOBAL_ROOT_GID,
9d77eb52778499 Hannes Reinecke   2023-08-24 @213  				     current_cred(),
9d77eb52778499 Hannes Reinecke   2023-08-24  214  				     (KEY_POS_ALL & ~KEY_POS_SETATTR) |
9d77eb52778499 Hannes Reinecke   2023-08-24  215  				     (KEY_USR_ALL & ~KEY_USR_SETATTR),
9d77eb52778499 Hannes Reinecke   2023-08-24  216  				     KEY_ALLOC_NOT_IN_QUOTA, NULL, NULL);
31d8f09417ed28 Jarkko Sakkinen   2026-11-29  217  	return PTR_ERR_OR_ZERO(nvme_keyring);
9d77eb52778499 Hannes Reinecke   2023-08-24  218  }
9d77eb52778499 Hannes Reinecke   2023-08-24  219  

:::::: The code at line 54 was first introduced by commit
:::::: 3bac969b16b7bc304ba56d030847920fc7073a91 nvme-keyring: define a 'psk' keytype

:::::: TO: Hannes Reinecke <hare@suse.de>
:::::: CC: Keith Busch <kbusch@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
