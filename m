Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881641;
	b=2vFvW2irGB2gNqRVK0jBZVNaK0UnCOeVUtX2NK2modb04ZIR7u1ywPW+3hkYBMIPnERa
	 zNnqgsKPmxoxkzE03H5aJG7LRtFs2RndJprBSNvjcNKGRXJib/MUTR24eeChGzw7l0wNG
	 ijxQF+pTW03DLB3rlftNLkF8iDJBsUUD0mTVjRsvVlx9NYugPxmtw+HOMgXJ6MtS+YwdB
	 onM30iFYxrWdvMVKdIFcGtOeRFG0lhzwN1wNDl5ykDAWxDZnSjVwqO5nZ2NiRUfoctVxA
	 Yb8+LKiu5qTGbk9vqGcwjMI0vJUmU9vyY0dAm3rYXlLdWdbZJOzknIYqkVVJWtV3UBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881641;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VkcVmlOGcBp9z++iKj7E0jENUAXzV82k4JxkyZKVpDA=;
	b=DF7Bppuh14xLXEtuxWc3aq44WEVIeX5mHw2pevUicAkuyztc1hYD7nzE5tFuHGhzTiXM
	 LRhPOqVUK3DC7QZntJbU3Qn04jxzOxQRjZCvhT+QagfLDah/2sZXQ4SW+U6mJHvAYPYgF
	 z+WopTNBSDy3RNsBsekretCL/IRNGbLhrejQH1HoYGWo1Z8KfQLf75OfvPT4XdVgYPsZo
	 PCnFEDbfH/KNjqa8U7bmfGSze86giOlIJCmX7+87XYsgzmkWllv001KS952gVoHolXrRe
	 Dscn2Qa07j/saiFRKkiTATrs8l5fXCS28UCzPtYDihch1HCqKfu7OqIym4FHqVR2JOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZZ0Q6gG8;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B331F606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 10 Dec 2026 05:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B331F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZZ0Q6gG8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796881641; x=1828417641;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=VkcVmlOGcBp9z++iKj7E0jENUAXzV82k4JxkyZKVpDA=;
  b=ZZ0Q6gG8Y/OwlOhP9UpB8gC3mPi6sHtX+t3N2NyfvgtQtsTrhIpVuvSj
   aCHUq2LKX0OVsQVwxzBc9K+Y6HRit17bPzBhqPr+30N9eZJfpHGiDyJVh
   +nV6SEuvhMvPcxy44oAg+cDs86fAbyIjsv3ZtkmoanVN0QNiZ/+o83z4X
   ivxTk/Om68LhSKIljmJcKQcPTx8xX9LkebdlaVvNbC4AF55DCvau2Negx
   6UmEjcj3sfCubK2nlVXhHwz8f9T2Qv+j7AWvhVI4mmxfA/+p5K+WxSBT1
   qAx8xmYKZ+9FUxefjAbaZnADQi4jZN4iHGzs/K07Pfs0CYTQi1qTXhCPy
   g==;
X-CSE-ConnectionGUID: /2VWZryZSjShfvv7iiMa3A==
X-CSE-MsgGUID: /hZOOKyZQo+E3UV/yE+zTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5875858"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5875858"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 21:47:20 -0800
X-CSE-ConnectionGUID: Nu3wk0WcTA6CTNVabhR8wQ==
X-CSE-MsgGUID: GOVuosPIRDKWHHuPVBvivQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15449759"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 09 Dec 2026 21:47:19 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbWzs-000000001S3-1nCF;
	Thu, 10 Dec 2026 05:47:16 +0000
Date: Thu, 10 Dec 2026 06:46:19 +0100
From: kernel test robot <lkp@intel.com>
To: "Christian =?utf-8?Q?K=C3=B6nig"?= <christian.koenig@amd.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Alex Deucher <alexander.deucher@amd.com>, chong li <chongli2@amd.com>
Subject: [drm-amdgpu:drm-amdgpu-fixes 14/19]
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c:2682:28: sparse: sparse: incorrect
 type in assignment (different address spaces)
Message-ID: <20261210063935.PGwMv2wj-lkp@intel.com>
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

tree:   https://gitlab.freedesktop.org/drm/amdgpu/kernel drm-amdgpu-fixes
head:   8e81983738d6f3a494e0a7c7b2687f0e3b7ab1cd
commit: 512bf5c2e57d4b4a139fdc3ab055e069630ac897 [14/19] drm/amdgpu: switch=
 vm->tlb_seq to dma_fence_chain handling v4
config: alpha-randconfig-r2306-20261210 (https://download.01.org/0day-ci/ar=
chive/20261210/20261210063935.PGwMv2wj-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261210/20261210063935.PGwMv2wj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210063935.PGwMv2wj-lkp=
@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c:2682:28: sparse: sparse: incorrec=
t type in assignment (different address spaces) @@     expected struct dma_=
fence [noderef] __rcu *last_seq_flush @@     got struct dma_fence * @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c:2682:28: sparse:     expected str=
uct dma_fence [noderef] __rcu *last_seq_flush
   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c:2682:28: sparse:     got struct d=
ma_fence *
>> drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c:2727:25: sparse: sparse: incorrec=
t type in argument 1 (different address spaces) @@     expected struct dma_=
fence *fence @@     got struct dma_fence [noderef] __rcu *last_seq_flush @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c:2727:25: sparse:     expected str=
uct dma_fence *fence
   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c:2727:25: sparse:     got struct d=
ma_fence [noderef] __rcu *last_seq_flush
   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c:2888:25: sparse: sparse: incorrec=
t type in argument 1 (different address spaces) @@     expected struct dma_=
fence *fence @@     got struct dma_fence [noderef] __rcu *last_seq_flush @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c:2888:25: sparse:     expected str=
uct dma_fence *fence
   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c:2888:25: sparse:     got struct d=
ma_fence [noderef] __rcu *last_seq_flush

vim +2682 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c

b8f67b9ddf4f8f Shashank Sharma            2024-01-18  2625 =20
d38ceaf99ed015 Alex Deucher               2015-04-20  2626  /**
d38ceaf99ed015 Alex Deucher               2015-04-20  2627   * amdgpu_vm_in=
it - initialize a vm instance
d38ceaf99ed015 Alex Deucher               2015-04-20  2628   *
d38ceaf99ed015 Alex Deucher               2015-04-20  2629   * @adev: amdgp=
u_device pointer
d38ceaf99ed015 Alex Deucher               2015-04-20  2630   * @vm: request=
ed vm
5003ca63bce63b Guchun Chen                2023-07-13  2631   * @xcp_id: GPU=
 partition selection id
d38ceaf99ed015 Alex Deucher               2015-04-20  2632   *
8843dbbbf34603 Christian K=C3=B6nig            2016-01-26  2633   * Init @v=
m fields.
7fc48e5912795c Andrey Grodzovsky          2018-06-11  2634   *
7fc48e5912795c Andrey Grodzovsky          2018-06-11  2635   * Returns:
7fc48e5912795c Andrey Grodzovsky          2018-06-11  2636   * 0 for succes=
s, error for failure.
d38ceaf99ed015 Alex Deucher               2015-04-20  2637   */
8473bfdcb5b1a3 Christian K=C3=B6nig            2023-10-31  2638  int amdgpu=
_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
66f46209fd5ea6 Srinivasan Shanmugam       2026-07-20  2639  		   int32_t xc=
p_id)
d38ceaf99ed015 Alex Deucher               2015-04-20  2640  {
59276f056fb790 Nirmoy Das                 2021-05-20  2641  	struct amdgpu_=
bo *root_bo;
59276f056fb790 Nirmoy Das                 2021-05-20  2642  	struct amdgpu_=
bo_vm *root;
36bbf3bf9b23a9 Chunming Zhou              2017-04-20  2643  	int r, i;
d38ceaf99ed015 Alex Deucher               2015-04-20  2644 =20
f808c13fd37389 Davidlohr Bueso            2017-09-08  2645  	vm->va =3D RB_=
ROOT_CACHED;
36bbf3bf9b23a9 Chunming Zhou              2017-04-20  2646  	for (i =3D 0; =
i < AMDGPU_MAX_VMHUBS; i++)
36bbf3bf9b23a9 Chunming Zhou              2017-04-20  2647  		vm->reserved_=
vmid[i] =3D NULL;
4cdbba5a16aaf1 Christian K=C3=B6nig            2026-01-20  2648 =20
4cdbba5a16aaf1 Christian K=C3=B6nig            2026-01-20  2649  	amdgpu_vm=
_bo_status_init(&vm->kernel);
4cdbba5a16aaf1 Christian K=C3=B6nig            2026-01-20  2650  	amdgpu_vm=
_bo_status_init(&vm->always_valid);
4cdbba5a16aaf1 Christian K=C3=B6nig            2026-01-20  2651  	spin_lock=
_init(&vm->individual_lock);
4cdbba5a16aaf1 Christian K=C3=B6nig            2026-01-20  2652  	amdgpu_vm=
_bo_status_init(&vm->individual);
d38ceaf99ed015 Alex Deucher               2015-04-20  2653  	INIT_LIST_HEAD=
(&vm->freed);
8473bfdcb5b1a3 Christian K=C3=B6nig            2023-10-31  2654  	INIT_KFIF=
O(vm->faults);
4cdbba5a16aaf1 Christian K=C3=B6nig            2026-01-20  2655  	spin_lock=
_init(&vm->stats_lock);
b3ac17667f115e Nirmoy Das                 2019-12-05  2656 =20
55bf196f60dfc8 Christian K=C3=B6nig            2023-04-18  2657  	r =3D amd=
gpu_vm_init_entities(adev, vm);
2bd9ccfa75e96b Christian K=C3=B6nig            2016-02-01  2658  	if (r)
f566ceb165f8f3 Christian K=C3=B6nig            2016-10-27  2659  		return r;
2bd9ccfa75e96b Christian K=C3=B6nig            2016-02-01  2660 =20
4c44f89c5daee9 Thomas Hellstr=C3=B6m           2024-07-05  2661  	ttm_lru_b=
ulk_move_init(&vm->lru_bulk_move);
4c44f89c5daee9 Thomas Hellstr=C3=B6m           2024-07-05  2662 =20
f43ef951f6c0dd Alex Sierra                2019-11-18  2663  	vm->is_compute=
_context =3D false;
69c5fbd2b93b5c Alex Deucher               2026-03-16  2664  	vm->need_tlb_f=
ence =3D amdgpu_userq_enabled(&adev->ddev);
51ac7eec620b8e Yong Zhao                  2017-07-27  2665 =20
9a4b7d4c769e75 Harish Kasiviswanathan     2017-06-09  2666  	vm->use_cpu_fo=
r_update =3D !!(adev->vm_manager.vm_update_mode &
9a4b7d4c769e75 Harish Kasiviswanathan     2017-06-09  2667  				    AMDGPU_=
VM_USE_CPU_FOR_GFX);
a35455d065c544 Nirmoy Das                 2021-04-22  2668 =20
a3e510fd69c315 Lijo Lazar                 2025-06-24  2669  	dev_dbg(adev->=
dev, "VM update mode is %s\n",
9a4b7d4c769e75 Harish Kasiviswanathan     2017-06-09  2670  		vm->use_cpu_f=
or_update ? "CPU" : "SDMA");
fc39d903eb8055 Christian K=C3=B6nig            2019-09-13  2671  	WARN_ONCE=
((vm->use_cpu_for_update &&
fc39d903eb8055 Christian K=C3=B6nig            2019-09-13  2672  		   !amdg=
pu_gmc_vram_full_visible(&adev->gmc)),
9a4b7d4c769e75 Harish Kasiviswanathan     2017-06-09  2673  		  "CPU update=
 of VM recommended only for large BAR system\n");
6dd09027a22ac7 Christian K=C3=B6nig            2019-03-18  2674 =20
6dd09027a22ac7 Christian K=C3=B6nig            2019-03-18  2675  	if (vm->u=
se_cpu_for_update)
6dd09027a22ac7 Christian K=C3=B6nig            2019-03-18  2676  		vm->upda=
te_funcs =3D &amdgpu_vm_cpu_funcs;
6dd09027a22ac7 Christian K=C3=B6nig            2019-03-18  2677  	else
6dd09027a22ac7 Christian K=C3=B6nig            2019-03-18  2678  		vm->upda=
te_funcs =3D &amdgpu_vm_sdma_funcs;
187916e6ed9d0c Lang Yu                    2023-05-05  2679 =20
187916e6ed9d0c Lang Yu                    2023-05-05  2680  	vm->last_updat=
e =3D dma_fence_get_stub();
9c466bcbda68d7 Christian K=C3=B6nig            2020-04-07  2681  	vm->last_=
unlocked =3D dma_fence_get_stub();
566ed98e48be75 Christian K=C3=B6nig            2026-10-08 @2682  	vm->last_=
seq_flush =3D dma_fence_get_stub();
566ed98e48be75 Christian K=C3=B6nig            2026-10-08  2683  	vm->last_=
tlb_inv =3D dma_fence_get_stub();
5659b0c93a1ea0 ZhenGuo Yin                2024-07-19  2684  	vm->generation=
 =3D amdgpu_vm_generation(adev, NULL);
05906dec7d7daf Bas Nieuwenhuizen          2015-08-14  2685 =20
b4ff0f8a85f3c5 Christian K=C3=B6nig            2019-12-04  2686  	mutex_ini=
t(&vm->eviction_lock);
b4ff0f8a85f3c5 Christian K=C3=B6nig            2019-12-04  2687  	vm->evict=
ing =3D false;
d8a3f0a0348d02 Christian Koenig           2024-03-18  2688  	vm->tlb_fence_=
context =3D dma_fence_context_alloc(1);
b4ff0f8a85f3c5 Christian K=C3=B6nig            2019-12-04  2689 =20
adf6f5c51ea141 Nirmoy Das                 2021-04-22  2690  	r =3D amdgpu_v=
m_pt_create(adev, vm, adev->vm_manager.root_level,
5003ca63bce63b Guchun Chen                2023-07-13  2691  				false, &roo=
t, xcp_id);
d38ceaf99ed015 Alex Deucher               2015-04-20  2692  	if (r)
a2cf324785a6de Christian K=C3=B6nig            2019-07-19  2693  		goto err=
or_free_delayed;
8473bfdcb5b1a3 Christian K=C3=B6nig            2023-10-31  2694 =20
8473bfdcb5b1a3 Christian K=C3=B6nig            2023-10-31  2695  	root_bo =
=3D amdgpu_bo_ref(&root->bo);
59276f056fb790 Nirmoy Das                 2021-05-20  2696  	r =3D amdgpu_b=
o_reserve(root_bo, true);
8473bfdcb5b1a3 Christian K=C3=B6nig            2023-10-31  2697  	if (r) {
8473bfdcb5b1a3 Christian K=C3=B6nig            2023-10-31  2698  		amdgpu_b=
o_unref(&root_bo);
8473bfdcb5b1a3 Christian K=C3=B6nig            2023-10-31  2699  		goto err=
or_free_delayed;
8473bfdcb5b1a3 Christian K=C3=B6nig            2023-10-31  2700  	}
2bd9ccfa75e96b Christian K=C3=B6nig            2016-02-01  2701 =20
8473bfdcb5b1a3 Christian K=C3=B6nig            2023-10-31  2702  	amdgpu_vm=
_bo_base_init(&vm->root, vm, root_bo);
c8d4c18bfbc4ab Christian K=C3=B6nig            2021-11-16  2703  	r =3D dma=
_resv_reserve_fences(root_bo->tbo.base.resv, 1);
0aa7aa24cc1172 Christian K=C3=B6nig            2018-09-21  2704  	if (r)
8473bfdcb5b1a3 Christian K=C3=B6nig            2023-10-31  2705  		goto err=
or_free_root;
1e2930374f5653 Christian K=C3=B6nig            2019-01-30  2706 =20
184a69ca4d4125 Christian K=C3=B6nig            2022-03-15  2707  	r =3D amd=
gpu_vm_pt_clear(adev, vm, root, false);
13307f7e1d0c05 Christian K=C3=B6nig            2018-01-24  2708  	if (r)
8473bfdcb5b1a3 Christian K=C3=B6nig            2023-10-31  2709  		goto err=
or_free_root;
13307f7e1d0c05 Christian K=C3=B6nig            2018-01-24  2710 =20
b8f67b9ddf4f8f Shashank Sharma            2024-01-18  2711  	r =3D amdgpu_v=
m_create_task_info(vm);
b8f67b9ddf4f8f Shashank Sharma            2024-01-18  2712  	if (r)
a3e510fd69c315 Lijo Lazar                 2025-06-24  2713  		dev_dbg(adev-=
>dev, "Failed to create task info for VM\n");
b8f67b9ddf4f8f Shashank Sharma            2024-01-18  2714 =20
391629bdfcb901 Nirmoy Das                 2021-06-15  2715  	amdgpu_bo_unre=
serve(vm->root.bo);
8473bfdcb5b1a3 Christian K=C3=B6nig            2023-10-31  2716  	amdgpu_bo=
_unref(&root_bo);
2bd9ccfa75e96b Christian K=C3=B6nig            2016-02-01  2717 =20
2bd9ccfa75e96b Christian K=C3=B6nig            2016-02-01  2718  	return 0;
2bd9ccfa75e96b Christian K=C3=B6nig            2016-02-01  2719 =20
67003a15b73698 Christian K=C3=B6nig            2016-10-12  2720  error_free=
_root:
8473bfdcb5b1a3 Christian K=C3=B6nig            2023-10-31  2721  	amdgpu_vm=
_pt_free_root(adev, vm);
677cb870c2be35 Pierre-Eric Pelloux-Prayer 2026-10-29  2722  	amdgpu_bo_unre=
serve(root_bo);
59276f056fb790 Nirmoy Das                 2021-05-20  2723  	amdgpu_bo_unre=
f(&root_bo);
d38ceaf99ed015 Alex Deucher               2015-04-20  2724 =20
a2cf324785a6de Christian K=C3=B6nig            2019-07-19  2725  error_free=
_delayed:
e7979c84fc05a1 Wentao Liang               2026-09-16  2726  	dma_fence_put(=
vm->last_update);
566ed98e48be75 Christian K=C3=B6nig            2026-10-08 @2727  	dma_fence=
_put(vm->last_seq_flush);
566ed98e48be75 Christian K=C3=B6nig            2026-10-08  2728  	dma_fence=
_put(vm->last_tlb_inv);
9c466bcbda68d7 Christian K=C3=B6nig            2020-04-07  2729  	dma_fence=
_put(vm->last_unlocked);
4c44f89c5daee9 Thomas Hellstr=C3=B6m           2024-07-05  2730  	ttm_lru_b=
ulk_move_fini(&adev->mman.bdev, &vm->lru_bulk_move);
55bf196f60dfc8 Christian K=C3=B6nig            2023-04-18  2731  	amdgpu_vm=
_fini_entities(vm);
2bd9ccfa75e96b Christian K=C3=B6nig            2016-02-01  2732 =20
2bd9ccfa75e96b Christian K=C3=B6nig            2016-02-01  2733  	return r;
d38ceaf99ed015 Alex Deucher               2015-04-20  2734  }
d38ceaf99ed015 Alex Deucher               2015-04-20  2735 =20

:::::: The code at line 2682 was first introduced by commit
:::::: 566ed98e48be75a76eea34745815a51ba36687a8 drm/amdgpu: fix TLB invalid=
ation fence handling v4

:::::: TO: Christian K=C3=B6nig <christian.koenig@amd.com>
:::::: CC: Alex Deucher <alexander.deucher@amd.com>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
