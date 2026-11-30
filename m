Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034788;
	b=LK80ACkdG81YhFnuxSYU948ghh1sNoGMGGb8DkPMvFPlxF1UfWimZogchGidNH1nApEf
	 gN78AtybF86Ln9G4uFJ8NqGODCu7YdhlKtZTOWAIkf0HlGd3HPMLwb6gxbd4Kf9zIpxgv
	 mNv5lBrj+C8gPX7D1Vm0mcyWdAgmQijdsnZPRkLZCWDQwNxau7HxZGS04OmqmBGiXz2Ua
	 66Eb3zPQvzlTT9x8g08BiHf2mE3+xHhfA7SaTa26FCH2311ciu/SxhqMEDCevF+++Oewk
	 QD4zZVzsodhQLa8aE8hs9iZ+Z3yZaaHlOWf4drmXeVRiRA7SD0udZx1KaFZUO3ZIIGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034788;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XbdOHjoQpNsaCTTiSstBkid57ab2Q/dfC5eLSV8GNaE=;
	b=nOtxcnhbMCaVAa3aep8ZiOlpEHGQbCA6cVA+0vL3LPcBuQhkZKs1mfhqPpfsz1cHaFZW
	 Jc1ChgAmLxP/LTvJhvUo+J4ONfDv4z5LoKdwlGDujkcDctAnh9ZuP+Hp6R2ccXHV26yTW
	 Q5HUS34uZEuxt4WDUDRVIM5yhV9KvcgEfK6JdD24ckVV5n1riFBbvYOe2hI8JHZxo7fjl
	 2qEF4+kM450Q5iSfjIsQolDXZep0aI+bLFe7gHG1foeraCxelRwF6hPOdFJ5kXzWlqgFO
	 6Mgv7RY80cyBzJnQwSzLS62eKB8gD3eS74MvqRzFlf/LvhGILN81U8ec2ePD9yHiW9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CTVKXKoP;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01790606A331
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 10:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01790606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CTVKXKoP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796034787; x=1827570787;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=XbdOHjoQpNsaCTTiSstBkid57ab2Q/dfC5eLSV8GNaE=;
  b=CTVKXKoPRGXDrke6ovO2d0dwKGdaJ1mCzmzQA334dykzxwmN0sL72B0C
   dhgKJ/9jDKJrEHSes6YxcGJGepDgY/fZXXaN7JbanyELuLP3rwS448rZk
   z+ArVz9BOnS8XeXCVM7Fv708IhEIBZzblY32+AA7ioYrNRnDwlVCOdOGg
   VdrOoJi9Yn8F38B5KMFRdSFgQbxMMYmWJCv9y6FrN1A4mVJO+EZAceUeA
   GWycnO3MmkBQr+KRefEae1Daf2ohLm43R+/yr8SAkvx3PNsTdSOYKmw6E
   HV18p3WqVKjENEgVZ4y9ZS/r0bNvxc+/ircF+2RXzsudpAsVNrSCEgisv
   Q==;
X-CSE-ConnectionGUID: QJD0iplTQHivL15XX59GHQ==
X-CSE-MsgGUID: DgTTQMD6RrmR0NyPz+rFIg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4747630"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4747630"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 02:33:07 -0800
X-CSE-ConnectionGUID: igmQipgdRpmamLzB098pdA==
X-CSE-MsgGUID: q5vH8xZyTJCHbG6cioFVtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12799580"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 30 Nov 2026 02:33:05 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXygw-000000001Le-3xMF;
	Mon, 30 Nov 2026 10:33:02 +0000
Date: Mon, 30 Nov 2026 11:32:37 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:mirror-chromeos-5.10-arcvm 6/6]
 mm/hmm.c:379:14: warning: assignment to 'pte_t *' {aka 'long unsigned int *'}
 from 'int' makes pointer from integer without a cast
Message-ID: <20261130112350.oM1hVt2X-lkp@intel.com>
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

Hi Jihan,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common mirror-chromeos-5.10=
-arcvm
head:   9c511df3c4e8efdafd8096fd3e82040c7fa4edbe
commit: 2ea27b7efa3f6fd0b4fab6a748ab08322280f29b [6/6] ANDROID: GKI: Kconfi=
g.gki: enable CONFIG_HMM_MIRROR with HIDDEN GPU
config: arm-randconfig-r2307-20261130 (https://download.01.org/0day-ci/arch=
ive/20261130/20261130112350.oM1hVt2X-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261130/20261130112350.oM1hVt2X-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130112350.oM1hVt2X-lkp=
@intel.com/

All warnings (new ones prefixed by >>):

     177 |         if (pmd_protnone(pmd))
         |             ^~~~~~~~~~~~
   mm/hmm.c:179:17: error: implicit declaration of function 'pmd_write'; di=
d you mean 'pgd_write'? [-Werror=3Dimplicit-function-declaration]
     179 |         return (pmd_write(pmd) ? (HMM_PFN_VALID | HMM_PFN_WRITE)=
 :
         |                 ^~~~~~~~~
         |                 pgd_write
   mm/hmm.c:181:36: error: 'PMD_SHIFT' undeclared (first use in this functi=
on); did you mean 'PUD_SHIFT'?
     181 |                hmm_pfn_flags_order(PMD_SHIFT - PAGE_SHIFT);
         |                                    ^~~~~~~~~
         |                                    PUD_SHIFT
   mm/hmm.c:181:36: note: each undeclared identifier is reported only once =
for each function it appears in
   mm/hmm.c: In function 'hmm_is_device_private_entry':
   mm/hmm.c:216:16: error: implicit declaration of function 'is_device_priv=
ate_entry'; did you mean 'hmm_is_device_private_entry'? [-Werror=3Dimplicit=
-function-declaration]
     216 |         return is_device_private_entry(entry) &&
         |                ^~~~~~~~~~~~~~~~~~~~~~~
         |                hmm_is_device_private_entry
   mm/hmm.c:217:17: error: implicit declaration of function 'device_private=
_entry_to_page' [-Werror=3Dimplicit-function-declaration]
     217 |                 device_private_entry_to_page(entry)->pgmap->owne=
r =3D=3D
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   mm/hmm.c:217:52: error: invalid type argument of '->' (have 'int')
     217 |                 device_private_entry_to_page(entry)->pgmap->owne=
r =3D=3D
         |                                                    ^~
   mm/hmm.c: In function 'pte_to_hmm_pfn_flags':
   mm/hmm.c:224:13: error: implicit declaration of function 'pte_none'; did=
 you mean 'p4d_none'? [-Werror=3Dimplicit-function-declaration]
     224 |         if (pte_none(pte) || !pte_present(pte) || pte_protnone(p=
te))
         |             ^~~~~~~~
         |             p4d_none
   mm/hmm.c:224:31: error: implicit declaration of function 'pte_present'; =
did you mean 'p4d_present'? [-Werror=3Dimplicit-function-declaration]
     224 |         if (pte_none(pte) || !pte_present(pte) || pte_protnone(p=
te))
         |                               ^~~~~~~~~~~
         |                               p4d_present
   mm/hmm.c:224:51: error: implicit declaration of function 'pte_protnone' =
[-Werror=3Dimplicit-function-declaration]
     224 |         if (pte_none(pte) || !pte_present(pte) || pte_protnone(p=
te))
         |                                                   ^~~~~~~~~~~~
   mm/hmm.c:226:16: error: implicit declaration of function 'pte_write'; di=
d you mean 'pgd_write'? [-Werror=3Dimplicit-function-declaration]
     226 |         return pte_write(pte) ? (HMM_PFN_VALID | HMM_PFN_WRITE) =
: HMM_PFN_VALID;
         |                ^~~~~~~~~
         |                pgd_write
   mm/hmm.c: In function 'hmm_vma_handle_pte':
   mm/hmm.c:250:37: error: implicit declaration of function 'pte_to_swp_ent=
ry' [-Werror=3Dimplicit-function-declaration]
     250 |                 swp_entry_t entry =3D pte_to_swp_entry(pte);
         |                                     ^~~~~~~~~~~~~~~~
   mm/hmm.c:250:37: error: invalid initializer
   mm/hmm.c:258:29: error: implicit declaration of function 'is_write_devic=
e_private_entry'; did you mean 'hmm_is_device_private_entry'? [-Werror=3Dim=
plicit-function-declaration]
     258 |                         if (is_write_device_private_entry(entry))
         |                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                             hmm_is_device_private_entry
   mm/hmm.c:260:36: error: implicit declaration of function 'device_private=
_entry_to_pfn' [-Werror=3Dimplicit-function-declaration]
     260 |                         *hmm_pfn =3D device_private_entry_to_pfn=
(entry) |
         |                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~
   mm/hmm.c:272:22: error: implicit declaration of function 'non_swap_entry=
' [-Werror=3Dimplicit-function-declaration]
     272 |                 if (!non_swap_entry(entry))
         |                      ^~~~~~~~~~~~~~
   mm/hmm.c:275:21: error: implicit declaration of function 'is_migration_e=
ntry' [-Werror=3Dimplicit-function-declaration]
     275 |                 if (is_migration_entry(entry)) {
         |                     ^~~~~~~~~~~~~~~~~~
   mm/hmm.c:276:25: error: implicit declaration of function 'pte_unmap'; di=
d you mean 'memunmap'? [-Werror=3Dimplicit-function-declaration]
     276 |                         pte_unmap(ptep);
         |                         ^~~~~~~~~
         |                         memunmap
   mm/hmm.c:278:25: error: implicit declaration of function 'migration_entr=
y_wait' [-Werror=3Dimplicit-function-declaration]
     278 |                         migration_entry_wait(walk->mm, pmdp, add=
r);
         |                         ^~~~~~~~~~~~~~~~~~~~
   mm/hmm.c:297:46: error: implicit declaration of function 'pte_pfn' [-Wer=
ror=3Dimplicit-function-declaration]
     297 |         if (pte_special(pte) && !is_zero_pfn(pte_pfn(pte))) {
         |                                              ^~~~~~~
   mm/hmm.c: In function 'hmm_vma_walk_pmd':
   mm/hmm.c:331:13: error: implicit declaration of function 'pmd_none'; did=
 you mean 'p4d_none'? [-Werror=3Dimplicit-function-declaration]
     331 |         if (pmd_none(pmd))
         |             ^~~~~~~~
         |             p4d_none
   mm/hmm.c:334:42: error: implicit declaration of function 'is_pmd_migrati=
on_entry' [-Werror=3Dimplicit-function-declaration]
     334 |         if (thp_migration_supported() && is_pmd_migration_entry(=
pmd)) {
         |                                          ^~~~~~~~~~~~~~~~~~~~~~
   mm/hmm.c:337:25: error: implicit declaration of function 'pmd_migration_=
entry_wait' [-Werror=3Dimplicit-function-declaration]
     337 |                         pmd_migration_entry_wait(walk->mm, pmdp);
         |                         ^~~~~~~~~~~~~~~~~~~~~~~~
   mm/hmm.c:343:14: error: implicit declaration of function 'pmd_present'; =
did you mean 'p4d_present'? [-Werror=3Dimplicit-function-declaration]
     343 |         if (!pmd_present(pmd)) {
         |              ^~~~~~~~~~~
         |              p4d_present
   mm/hmm.c:349:13: error: implicit declaration of function 'pmd_devmap'; d=
id you mean 'pte_devmap'? [-Werror=3Dimplicit-function-declaration]
     349 |         if (pmd_devmap(pmd) || pmd_trans_huge(pmd)) {
         |             ^~~~~~~~~~
         |             pte_devmap
   mm/hmm.c:349:32: error: implicit declaration of function 'pmd_trans_huge=
'; did you mean 'pmd_trans_huge_lock'? [-Werror=3Dimplicit-function-declara=
tion]
     349 |         if (pmd_devmap(pmd) || pmd_trans_huge(pmd)) {
         |                                ^~~~~~~~~~~~~~
         |                                pmd_trans_huge_lock
   mm/hmm.c:359:23: error: implicit declaration of function 'pmd_read_atomi=
c' [-Werror=3Dimplicit-function-declaration]
     359 |                 pmd =3D pmd_read_atomic(pmdp);
         |                       ^~~~~~~~~~~~~~~
   mm/hmm.c:373:13: error: implicit declaration of function 'pmd_bad'; did =
you mean 'p4d_bad'? [-Werror=3Dimplicit-function-declaration]
     373 |         if (pmd_bad(pmd)) {
         |             ^~~~~~~
         |             p4d_bad
   mm/hmm.c:379:16: error: implicit declaration of function 'pte_offset_map=
'; did you mean 'pte_offset_map_lock'? [-Werror=3Dimplicit-function-declara=
tion]
     379 |         ptep =3D pte_offset_map(pmdp, addr);
         |                ^~~~~~~~~~~~~~
         |                pte_offset_map_lock
>> mm/hmm.c:379:14: warning: assignment to 'pte_t *' {aka 'long unsigned in=
t *'} from 'int' makes pointer from integer without a cast [-Wint-conversio=
n]
     379 |         ptep =3D pte_offset_map(pmdp, addr);
         |              ^
   cc1: some warnings being treated as errors

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for WIRELESS_EXT
   Depends on [n]: NET [=3Dn] && WIRELESS [=3Dn]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=3Dy]
   WARNING: unmet direct dependencies detected for SND_PCM_ELD
   Depends on [n]: SOUND [=3Dn] && !UML && SND [=3Dn]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=3Dy]
   WARNING: unmet direct dependencies detected for WEXT_PROC
   Depends on [n]: NET [=3Dn] && WIRELESS [=3Dn] && PROC_FS [=3Dn] && WEXT_=
CORE [=3Dy]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=3Dy]
   WARNING: unmet direct dependencies detected for WEXT_PRIV
   Depends on [n]: NET [=3Dn] && WIRELESS [=3Dn]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=3Dy]
   WARNING: unmet direct dependencies detected for PAGE_POOL
   Depends on [n]: NET [=3Dn]
   Selected by [y]:
   - GKI_HIDDEN_NET_CONFIGS [=3Dy]
   WARNING: unmet direct dependencies detected for BALLOON_COMPACTION
   Depends on [n]: COMPACTION [=3Dn] && MEMORY_BALLOON [=3Dy]
   Selected by [y]:
   - GKI_HIDDEN_MM_CONFIGS [=3Dy]
   WARNING: unmet direct dependencies detected for WEXT_SPY
   Depends on [n]: NET [=3Dn] && WIRELESS [=3Dn]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=3Dy]
   WARNING: unmet direct dependencies detected for WEXT_CORE
   Depends on [n]: NET [=3Dn] && WIRELESS [=3Dn] && (CFG80211_WEXT [=3Dn] |=
| WIRELESS_EXT [=3Dy])
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=3Dy]
   WARNING: unmet direct dependencies detected for NET_PTP_CLASSIFY
   Depends on [n]: NET [=3Dn]
   Selected by [y]:
   - GKI_HIDDEN_NET_CONFIGS [=3Dy]
   WARNING: unmet direct dependencies detected for SND_VMASTER
   Depends on [n]: SOUND [=3Dn] && !UML && SND [=3Dn]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=3Dy]
   WARNING: unmet direct dependencies detected for SND_PCM_IEC958
   Depends on [n]: SOUND [=3Dn] && !UML && SND [=3Dn]
   Selected by [y]:
   - GKI_HIDDEN_SND_SOC_CONFIGS [=3Dy]
   WARNING: unmet direct dependencies detected for DRM_TTM
   Depends on [n]: HAS_IOMEM [=3Dy] && DRM [=3Dy] && MMU [=3Dn]
   Selected by [y]:
   - GKI_HIDDEN_DRM_CONFIGS [=3Dy] && HAS_IOMEM [=3Dy] && DRM [=3Dy]
   WARNING: unmet direct dependencies detected for SND_JACK
   Depends on [n]: SOUND [=3Dn] && !UML && SND [=3Dn]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=3Dy]
   WARNING: unmet direct dependencies detected for SND_JACK_INPUT_DEV
   Depends on [n]: SOUND [=3Dn] && !UML && SND [=3Dn] && SND_JACK [=3Dy]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=3Dy]
   WARNING: unmet direct dependencies detected for HMM_MIRROR
   Depends on [n]: MMU [=3Dn]
   Selected by [y]:
   - GKI_HIDDEN_GPU_CONFIGS [=3Dy]


vim +379 mm/hmm.c

53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  314 =20
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  315  static int hmm_v=
ma_walk_pmd(pmd_t *pmdp,
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  316  			    unsigned =
long start,
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  317  			    unsigned =
long end,
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  318  			    struct mm=
_walk *walk)
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  319  {
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  320  	struct hmm_vma_=
walk *hmm_vma_walk =3D walk->private;
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  321  	struct hmm_rang=
e *range =3D hmm_vma_walk->range;
2733ea144dcce78 Jason Gunthorpe 2020-05-01  322  	unsigned long *hmm_pfns =
=3D
2733ea144dcce78 Jason Gunthorpe 2020-05-01  323  		&range->hmm_pfns[(start =
- range->start) >> PAGE_SHIFT];
2288a9a68175cec Jason Gunthorpe 2020-03-05  324  	unsigned long npages =3D =
(end - start) >> PAGE_SHIFT;
2288a9a68175cec Jason Gunthorpe 2020-03-05  325  	unsigned long addr =3D st=
art;
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  326  	pte_t *ptep;
d08faca018c4618 J=C3=A9r=C3=B4me Glisse   2018-10-30  327  	pmd_t pmd;
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  328 =20
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  329  again:
d08faca018c4618 J=C3=A9r=C3=B4me Glisse   2018-10-30  330  	pmd =3D READ_ON=
CE(*pmdp);
d08faca018c4618 J=C3=A9r=C3=B4me Glisse   2018-10-30  331  	if (pmd_none(pm=
d))
b7a16c7ad790d0e Steven Price    2020-02-03  332  		return hmm_vma_walk_hole=
(start, end, -1, walk);
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  333 =20
d08faca018c4618 J=C3=A9r=C3=B4me Glisse   2018-10-30  334  	if (thp_migrati=
on_supported() && is_pmd_migration_entry(pmd)) {
2733ea144dcce78 Jason Gunthorpe 2020-05-01  335  		if (hmm_range_need_fault=
(hmm_vma_walk, hmm_pfns, npages, 0)) {
d08faca018c4618 J=C3=A9r=C3=B4me Glisse   2018-10-30  336  			hmm_vma_walk-=
>last =3D addr;
d2e8d551165ccb6 Ralph Campbell  2019-07-25  337  			pmd_migration_entry_wai=
t(walk->mm, pmdp);
73231612dc7c907 J=C3=A9r=C3=B4me Glisse   2019-05-13  338  			return -EBUSY;
d08faca018c4618 J=C3=A9r=C3=B4me Glisse   2018-10-30  339  		}
2733ea144dcce78 Jason Gunthorpe 2020-05-01  340  		return hmm_pfns_fill(sta=
rt, end, range, 0);
2288a9a68175cec Jason Gunthorpe 2020-03-05  341  	}
2288a9a68175cec Jason Gunthorpe 2020-03-05  342 =20
2288a9a68175cec Jason Gunthorpe 2020-03-05  343  	if (!pmd_present(pmd)) {
2733ea144dcce78 Jason Gunthorpe 2020-05-01  344  		if (hmm_range_need_fault=
(hmm_vma_walk, hmm_pfns, npages, 0))
2288a9a68175cec Jason Gunthorpe 2020-03-05  345  			return -EFAULT;
d28c2c9a487708b Ralph Campbell  2019-11-04  346  		return hmm_pfns_fill(sta=
rt, end, range, HMM_PFN_ERROR);
2288a9a68175cec Jason Gunthorpe 2020-03-05  347  	}
d08faca018c4618 J=C3=A9r=C3=B4me Glisse   2018-10-30  348 =20
d08faca018c4618 J=C3=A9r=C3=B4me Glisse   2018-10-30  349  	if (pmd_devmap(=
pmd) || pmd_trans_huge(pmd)) {
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  350  		/*
d2e8d551165ccb6 Ralph Campbell  2019-07-25  351  		 * No need to take pmd_l=
ock here, even if some other thread
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  352  		 * is splittin=
g the huge pmd we will get that event through
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  353  		 * mmu_notifie=
r callback.
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  354  		 *
d2e8d551165ccb6 Ralph Campbell  2019-07-25  355  		 * So just read pmd valu=
e and check again it's a transparent
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  356  		 * huge or dev=
ice mapping one and compute corresponding pfn
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  357  		 * values.
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  358  		 */
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  359  		pmd =3D pmd_re=
ad_atomic(pmdp);
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  360  		barrier();
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  361  		if (!pmd_devma=
p(pmd) && !pmd_trans_huge(pmd))
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  362  			goto again;
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  363 =20
2733ea144dcce78 Jason Gunthorpe 2020-05-01  364  		return hmm_vma_handle_pm=
d(walk, addr, end, hmm_pfns, pmd);
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  365  	}
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  366 =20
d08faca018c4618 J=C3=A9r=C3=B4me Glisse   2018-10-30  367  	/*
d2e8d551165ccb6 Ralph Campbell  2019-07-25  368  	 * We have handled all th=
e valid cases above ie either none, migration,
d08faca018c4618 J=C3=A9r=C3=B4me Glisse   2018-10-30  369  	 * huge or tran=
sparent huge. At this point either it is a valid pmd
d08faca018c4618 J=C3=A9r=C3=B4me Glisse   2018-10-30  370  	 * entry pointi=
ng to pte directory or it is a bad pmd that will not
d08faca018c4618 J=C3=A9r=C3=B4me Glisse   2018-10-30  371  	 * recover.
d08faca018c4618 J=C3=A9r=C3=B4me Glisse   2018-10-30  372  	 */
2288a9a68175cec Jason Gunthorpe 2020-03-05 @373  	if (pmd_bad(pmd)) {
2733ea144dcce78 Jason Gunthorpe 2020-05-01  374  		if (hmm_range_need_fault=
(hmm_vma_walk, hmm_pfns, npages, 0))
2288a9a68175cec Jason Gunthorpe 2020-03-05  375  			return -EFAULT;
d28c2c9a487708b Ralph Campbell  2019-11-04  376  		return hmm_pfns_fill(sta=
rt, end, range, HMM_PFN_ERROR);
2288a9a68175cec Jason Gunthorpe 2020-03-05  377  	}
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  378 =20
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10 @379  	ptep =3D pte_of=
fset_map(pmdp, addr);
2733ea144dcce78 Jason Gunthorpe 2020-05-01  380  	for (; addr < end; addr +=
=3D PAGE_SIZE, ptep++, hmm_pfns++) {
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  381  		int r;
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  382 =20
2733ea144dcce78 Jason Gunthorpe 2020-05-01  383  		r =3D hmm_vma_handle_pte=
(walk, addr, end, pmdp, ptep, hmm_pfns);
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  384  		if (r) {
dfdc22078f3f064 Jason Gunthorpe 2020-02-28  385  			/* hmm_vma_handle_pte()=
 did pte_unmap() */
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  386  			return r;
53f5c3f489ecddc J=C3=A9r=C3=B4me Glisse   2018-04-10  387  		}
da4c3c735ea4dcc J=C3=A9r=C3=B4me Glisse   2017-09-08  388  	}
da4c3c735ea4dcc J=C3=A9r=C3=B4me Glisse   2017-09-08  389  	pte_unmap(ptep =
- 1);
da4c3c735ea4dcc J=C3=A9r=C3=B4me Glisse   2017-09-08  390  	return 0;
da4c3c735ea4dcc J=C3=A9r=C3=B4me Glisse   2017-09-08  391  }
da4c3c735ea4dcc J=C3=A9r=C3=B4me Glisse   2017-09-08  392 =20

:::::: The code at line 379 was first introduced by commit
:::::: 53f5c3f489ecddc7570a2e2422a6fc5b25007b9d mm/hmm: factor out pte and =
pmd handling to simplify hmm_vma_walk_pmd()

:::::: TO: J=C3=A9r=C3=B4me Glisse <jglisse@redhat.com>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
