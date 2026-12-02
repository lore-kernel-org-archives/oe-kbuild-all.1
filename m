Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209237;
	b=LILC0YWmC294WeCUF6W5Qrf5r5DutlWnGJqlbteqq32Oa7pXfqxEmTatr5ZY4o68H1zB
	 ET0H3un+8Noj88YVV23k0z55b/lQxcD/K4z8qIMV6M8OufojXc+FtAq4px2Di0cBg5W28
	 2Vzp3PKDH7XfnRz1/QS5wMtb8I3mBfuj7+1F3OHujH5Yc5TCIqoPllrYu80hzjNnyhFhk
	 lP1LjjYLTIfCjVRW6en1PV72FCpuQaFKfJxAxkXVcp/bhey9EW2/xlrXdeefvfBfRjYAv
	 3QHasHVYtmv7K5g/u/wzKQEPYR257h/g9hYvKBCme6/YUnY0J/3OR8RwKqrdwd9iGOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209237;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=jZDBrsFKbxUNwXdL67gwgSrTc8nDA4QSopF6cp18i2o=;
	b=KH+yu4y/IyZY1XcFoRUuAnyiDbLFdPo0looFS1wf9jO5s1d9vQlmVizlHzIUFP2wg0tI
	 po4sxj5Qq5l1oako2LFOktqoYauhF8U4L5iaW11A+VIrCBLv9PJVagOrabgfuoW2Pw08y
	 7kGijMas4AePzEpa8xcX2FsaEr18DgKAgL1FTFNTirbucN6aqZCSx7+dt5FSr1mjsu3kL
	 RXPNpbtvnJfzOodsWXIA6MYZEJ+OpRUtpDwof6OQV0KSmDk3QErKbcNSQOSqIFfnkSg74
	 orF2gv/V+ayPSP5B1zjbesXFJpfwoVex6gnla5kwv5OMMR/QLiFueW8Snk3PLpKPBRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ae7mwl0i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4571606A322
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 11:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ae7mwl0i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BEEA1F000C1;
	Wed,  2 Dec 2026 11:00:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796209237;
	bh=jZDBrsFKbxUNwXdL67gwgSrTc8nDA4QSopF6cp18i2o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ae7mwl0iJ31O12q7EJL5ps9t+mJPfnfQg2zHzgiA8t5D6HuqCi++raYpn7YtoKhp/
	 mChkE5HCpyVuPABTSrSpAp71cjJtToKeZRcAJDdnugbrIIoiTjsuWQIlJ7iz6CqBqp
	 WPpTql6SkNrwHh/uyHKbtGVUELy0e1xTX5mZ4RixNzN+NBgZ20askX2oxr+2IEkisI
	 vUJW8ugMSB8lOtYTp4uIEThwUtgvfktFk0JkJkh1Pq/dVhvKpDWTWzkijO+Q/4RFyY
	 tuCl2+vdARuO7cIcEHJy6/ra87T3G0XIPGpG2EK3nPaasww/dK7YJdxOq3uZNHbs4a
	 CzmZxZOPeOh4Q==
Message-ID: <ad7f1eaa-becd-4e30-92ff-fae19e86d6bb@kernel.org>
Date: Wed, 2 Dec 2026 12:00:34 +0100
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [mm-slab:slab/for-next 1/2] mm/slab_common.c:1012
 new_kmalloc_cache() warn: always true condition '(type >= 0) => (0-u32max >=
 0)'
Content-Language: en-US
To: kernel test robot <lkp@intel.com>, Hao Li <hao.li@linux.dev>
Cc: oe-kbuild-all@lists.linux.dev, Harry Yoo <harry@kernel.org>
References: <20261120153115.isoaU88H-lkp@intel.com>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261120153115.isoaU88H-lkp@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/20/26 15:32, kernel test robot wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git slab/for-next
> head:   c6e6bf9b097d69a06974b2f8b5400b33e1faeb31
> commit: ec81fa8f7dbcf89d9b4112544f76f47c8eb5c725 [1/2] mm/slab: don't set SLAB_MAY_ACCOUNT for KMALLOC_PARTITION_CACHES
> config: um-randconfig-2200-20261120 (https://download.01.org/0day-ci/archive/20261120/20261120153115.isoaU88H-lkp@intel.com/config)
> compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 8db60b003f961f25c5cafe91ee44176f61374279)
> smatch: v0.5.0-9187-g5189e3fb
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261120153115.isoaU88H-lkp@intel.com/
> 
> smatch warnings:
> mm/slab_common.c:1012 new_kmalloc_cache() warn: always true condition '(type >= 0) => (0-u32max >= 0)'

While the condition can become tautology in certain configs, I'm not sure if
it's worth complicating the code just to silence smatch, hm. AFAIU the
recommendation is "don't".
If we had more tests like this that could make adding a
"is_kmalloc_partition_type" helper useful on its own, then perhaps.

> vim +1012 mm/slab_common.c
> 
>   1001	
>   1002		/*
>   1003		 * If memcg_kmem is enabled and this is a KMALLOC_NORMAL or
>   1004		 * KMALLOC_PARTITION_CACHES cache and not aliased with any other type,
>   1005		 * make sure it's never merged with any other cache.
>   1006		 *
>   1007		 * In other cases the kmalloc cache may end up being used for a
>   1008		 * __GFP_ACCOUNT allocation so mark it as such. The exception is a
>   1009		 * KMALLOC_NO_OBJ_EXT cache.
>   1010		 */
>   1011		if (!mem_cgroup_kmem_disabled()) {
>> 1012			if (type >= KMALLOC_PARTITION_START &&
>   1013			    type <= KMALLOC_PARTITION_END &&
>   1014			    KMALLOC_RECLAIM != KMALLOC_NORMAL)
>   1015				flags |= SLAB_NO_MERGE;
>   1016			else if (!(flags & SLAB_NO_OBJ_EXT))
>   1017				flags |= SLAB_MAY_ACCOUNT;
>   1018		}
>   1019	
>   1020		if (minalign > ARCH_KMALLOC_MINALIGN) {
>   1021			aligned_size = ALIGN(aligned_size, minalign);
>   1022			aligned_idx = __kmalloc_index(aligned_size, false);
>   1023		}
>   1024	
>   1025		if (!kmalloc_caches[type][aligned_idx])
>   1026			kmalloc_caches[type][aligned_idx] = create_kmalloc_cache(
>   1027						kmalloc_info[aligned_idx].name[type],
>   1028						aligned_size, flags);
>   1029		if (idx != aligned_idx)
>   1030			kmalloc_caches[type][idx] = kmalloc_caches[type][aligned_idx];
>   1031	}
>   1032	
> 

