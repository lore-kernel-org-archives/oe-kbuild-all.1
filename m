Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798086177;
	b=uWwleZMK0A1gWWLnYbAmGOFNIYvVCLiOhs3gQ88EIiGj3hcg/RRLP5Q6Uw8zM3gUABDD
	 JxKEABwDvMgJk1vi7/EteJMeE6eQeYDNlzetXWdKyPdcVYCACpnbHMmp8ABMxSb5O+W+3
	 bwvUPaB+/Pwr1lUB33SCqHNQdeF6tDOmRYAJsxJeNR2OuhXZq+/yGisU6kMNHWGAumRbO
	 EC7IXwlrGUqwn327cJCepdzI9L3uFkRV71iqAXEnkZ+JYN32/HnUe0m1NEtS3tezkujG1
	 aDH2iLnuCw5jLCdSwOz3+CvNpLu1GOytmfFS/Y/XtkG+85zz10pl6Av9xknuqjdzMGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798086177;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1s18S9Yx8lNuc2Dph4adeP5Qeu5pe4S5NbVfFzDVV7c=;
	b=gj81MblnPErjsM46+8JiXczOywseXkdhC/CkMPVMxAU+Jns95HnZblvTvIsQt0m9QFwu
	 mGUbwL7+U/XAC5tLd1wBB2UK1bS3Wi4SEuuc+aJQi1ocDaWhiI6NZYQT+IGw2DNygsUkB
	 VK9DZONvAXpyVandgVYMkV72uc3FWjSFLlmadFp5Z9oxqFTkBJe1xT2SMtMfj0j6nDf6y
	 Tg4AQ6AajjU6joVu7nzna9orAtbqGrsrpXynZ29WyLqrJRaj51hI2ZXDzpo9sptsPQ1Du
	 0XItJTlGQRx+Ov7VuFXc+Tp80XNSgFTpFqEuRSld9Z3CM7VjW4XSbjC5fxC7ZwmQaGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NCsmvrYs;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F2B4606A31F
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 04:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F2B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NCsmvrYs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798086175; x=1829622175;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=1s18S9Yx8lNuc2Dph4adeP5Qeu5pe4S5NbVfFzDVV7c=;
  b=NCsmvrYsOXNJWjg+rARMvi/5cjetKpHVzP+yvHM8ZKaVS6cXPrKiReE0
   UgxsSXyF59Z1qmobMWXwZrMcZvPn39mWVNS1guJTM3t03UjKW+mizgJhy
   Yo0k2DYS9JlZ5s0CG1+hgC8wN9V9twoioMiOhNzSog1po3JLKubYsuSSV
   Ctv3q+1bVFkIl0nfEYTT89bHDTglrzx4xqii6ydBMfvEk+ew9uEwhzlGp
   LG5EwX1jQeYmbfjBIhO+0VrL4GmeLj2rNGf0iXXafdVoGuZhy6eKhwrCG
   jvtwTGFcmxFjC4krYi/8NqSzrHbJs6Njf7mI9NH6X0XPD49XtjP0ejefb
   g==;
X-CSE-ConnectionGUID: haHsff3HT7iPW2CqhxDyqw==
X-CSE-MsgGUID: u4QaqG98QsSo/uMnr8bjdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7085184"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7085184"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 20:22:54 -0800
X-CSE-ConnectionGUID: TbI3WeUnR1yKmlmrfjLT8A==
X-CSE-MsgGUID: P17EmGjXSsakwZRQ/Tc0zA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19391901"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 23 Dec 2026 20:22:52 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgaLq-000000001gZ-2TVl;
	Thu, 24 Dec 2026 04:22:50 +0000
Date: Thu, 24 Dec 2026 05:21:58 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18-2026-09 1/1]
 arch/arm64/kvm/hyp/nvhe/pkvm.c:1887:7: warning: assignment to 'const uuid_t
 *' {aka 'const struct <anonymous> *'} from 'int' makes pointer from integer
 without a cast
Message-ID: <20261224051127.fqMuX2t3-lkp@intel.com>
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

Hi Bart=C5=82omiej,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android17-6.18-2026-=
09
head:   82eee82057d8cc5988b3526b36ff144a09e31883
commit: eff36ac2fe9748dfe31b22d00b62f6eaf7323732 [1/1] ANDROID: KVM: arm64:=
 Add TRNG handling for protected guests
config: arm64-randconfig-2006-20261223 (https://download.01.org/0day-ci/arc=
hive/20261224/20261224051127.fqMuX2t3-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 8.5.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261224/20261224051127.fqMuX2t3-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224051127.fqMuX2t3-lkp=
@intel.com/

All warnings (new ones prefixed by >>):

   In file included from arch/arm64/kvm/hyp/nvhe/pkvm.c:23:
   arch/arm64/kvm/hyp/include/nvhe/modules.h:40:6: warning: no previous pro=
totype for 'module_handle_host_perm_fault' [-Wmissing-prototypes]
    bool module_handle_host_perm_fault(struct user_pt_regs *regs, u64 esr, =
u64 addr) { return false; }
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/include/nvhe/modules.h:41:6: warning: no previous pro=
totype for 'module_handle_host_smc' [-Wmissing-prototypes]
    bool module_handle_host_smc(struct user_pt_regs *regs) { return false; }
         ^~~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/include/nvhe/modules.h:42:6: warning: no previous pro=
totype for 'module_handle_guest_smc' [-Wmissing-prototypes]
    bool module_handle_guest_smc(struct arm_smccc_1_2_regs *regs, struct ar=
m_smccc_1_2_regs *res,
         ^~~~~~~~~~~~~~~~~~~~~~~
   arch/arm64/kvm/hyp/nvhe/pkvm.c: In function 'module_handle_guest_trng_rn=
g':
   arch/arm64/kvm/hyp/nvhe/pkvm.c:1868:8: error: implicit declaration of fu=
nction 'module_get_guest_trng_rng'; did you mean 'module_handle_guest_trng_=
rng'? [-Werror=3Dimplicit-function-declaration]
     ret =3D module_get_guest_trng_rng(entropy, nbits);
           ^~~~~~~~~~~~~~~~~~~~~~~~~
           module_handle_guest_trng_rng
   arch/arm64/kvm/hyp/nvhe/pkvm.c: In function 'module_handle_guest_trng':
   arch/arm64/kvm/hyp/nvhe/pkvm.c:1887:9: error: implicit declaration of fu=
nction 'module_get_guest_trng_uuid'; did you mean 'module_handle_guest_trng=
_rng'? [-Werror=3Dimplicit-function-declaration]
     uuid =3D module_get_guest_trng_uuid();
            ^~~~~~~~~~~~~~~~~~~~~~~~~~
            module_handle_guest_trng_rng
>> arch/arm64/kvm/hyp/nvhe/pkvm.c:1887:7: warning: assignment to 'const uui=
d_t *' {aka 'const struct <anonymous> *'} from 'int' makes pointer from int=
eger without a cast [-Wint-conversion]
     uuid =3D module_get_guest_trng_uuid();
          ^
   cc1: some warnings being treated as errors


vim +1887 arch/arm64/kvm/hyp/nvhe/pkvm.c

  1879=09
  1880	static bool module_handle_guest_trng(struct kvm_vcpu *vcpu)
  1881	{
  1882		u32 fn;
  1883		u64 ret =3D SMCCC_RET_NOT_SUPPORTED;
  1884		const uuid_t *uuid;
  1885=09
  1886		fn =3D smccc_get_function(vcpu);
> 1887		uuid =3D module_get_guest_trng_uuid();
  1888		if (!uuid)
  1889			return false;
  1890=09
  1891		switch (fn) {
  1892		case ARM_SMCCC_TRNG_VERSION:
  1893			ret =3D ARM_SMCCC_TRNG_VER_1_0;
  1894			break;
  1895		case ARM_SMCCC_TRNG_FEATURES:
  1896			switch (smccc_get_arg1(vcpu)) {
  1897			case ARM_SMCCC_TRNG_VERSION:
  1898			case ARM_SMCCC_TRNG_FEATURES:
  1899			case ARM_SMCCC_TRNG_GET_UUID:
  1900			case ARM_SMCCC_TRNG_RND64:
  1901				ret =3D SMCCC_RET_SUCCESS;
  1902				break;
  1903			}
  1904			break;
  1905		case ARM_SMCCC_TRNG_GET_UUID:
  1906			smccc_set_retval(vcpu, le32_to_cpu(((u32 *)uuid->b)[0]),
  1907					 le32_to_cpu(((u32 *)uuid->b)[1]),
  1908					 le32_to_cpu(((u32 *)uuid->b)[2]),
  1909					 le32_to_cpu(((u32 *)uuid->b)[3]));
  1910			return true;
  1911		case ARM_SMCCC_TRNG_RND64:
  1912			return module_handle_guest_trng_rng(vcpu);
  1913		default:
  1914			return false;
  1915		}
  1916=09
  1917		smccc_set_retval(vcpu, ret, 0, 0, 0);
  1918		return true;
  1919	}
  1920=09

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
