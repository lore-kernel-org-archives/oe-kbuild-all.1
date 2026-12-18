Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602023;
	b=LOKnu/BPXZUbacmybWZsXnKzCi84s7IpxfO0yoNq8RCuyNzLGTEu5nDyfgT8FV1WC5Ub
	 QD0lwxazfnTBkplAHeLfQIZeSnfYDRRBkQKwAQ4O0CjgfghrqhQ6gMmGsOKJ/ZGq/BrHn
	 GijhXklZIpk3a+7uzUt1TCgCp1SwmuqsnZTiUUmyAc8uxbcgzYThDNcEM5HRPsvn+9OSY
	 TudTkf8GPElXhrOlOijfs0D8OiM++LjsTXzX2ZWHZSN27toEBDFmqdyiA4hcoVUPfXFGM
	 d5oLzOwmuAjAMTR3OetI60d9oxA+Opm9tRam4cBrHYF4lkBebDzhfhI2el8KrYfPWrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bL1I/hKzB8/NvrEXURvjhv1GKN7aR6dSdW8QMuP/8sY=;
	b=ZmhM8DfIy2znF+YwxtsPvipk7C8Soz7nD2NK+PInLGPic2hMuiJLQhefzX5a7nfoN7kL
	 fLhN1sRKo6Qges7j9123Xo6SAcRzf+U1lLUCc8KceaZjZ+S9Ye+z+L5s3mVBnJBdu6tAK
	 nV8ODSwRBya9/wLuPlVMxBvfwyPIifSOimtjrTmBzsVZGS0mxFdD8N+x74/xqeaMFQmeu
	 Zbj8CkVOvGVsoDvWQs0Gz3BlN7bwYNQh5cFI5zlM9TJwOfC9ORu+RpxzwtNx6+iSBMz3Z
	 UdRmRozxTh2jQh8hjYTz59KkdkBzAl6J7HdWVX4hkllK/GrJPwjwOzaWFhepL/ymnQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XsOgbM8K;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045FC606A33C
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 13:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 045FC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XsOgbM8K
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so11875045e9.3
        for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 05:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602021; x=1798206821; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bL1I/hKzB8/NvrEXURvjhv1GKN7aR6dSdW8QMuP/8sY=;
        b=XsOgbM8Kt5B/8m2YIwVYEzWgYtNEBu5nLy8xj0l52Agn2We6dJx4Ww3S6bnwo7uTeK
         pUwXJig23AuIspWFq2r4ryYupzlu28wWDhZgGrZ4dj8GpOhWMOAI3EF+IXC0sr5HjNfE
         1Optp+m9JlarG0vROEkcvTszOpIVlQs1v8L6rhduYub4rmbaavrJrDKVAh5UK56eDfje
         6zEi8dCc0dxdYhbgxoehe9P9oN9iCAgWKRSghqjNuHJ8r0h4CqJiIeNdBzKiG+8kbCcU
         VphA4ITUb3d6ap6d7Qz0IFeyAri6okG+bD6EO4hZFpO55zyoBZf+bogtBQGvCWI3eeQf
         2Q2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602021; x=1798206821;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bL1I/hKzB8/NvrEXURvjhv1GKN7aR6dSdW8QMuP/8sY=;
        b=Ec1rcU51eL6gRBuZJQTw46FCsNs9PfHs1vmeFhGP/r364qVujaT1IQubz/kz0NAcgp
         YWFMbQyKOtL+F50u5NyiHNxGRJGJXqWjQbArIKdKdopv/JnyS+mWPVsKQka/UwCRIgY2
         hOiYwejHGyjcrMWpKvj+APtiAxdhNZPXK6sTESyv+Kf+rx7kuXRX4VW/gfXELi/5cTHO
         OSXpHjDHLyZvwQuVbBqeQSh2LP0A3FS8KIzyLNnL8B/Y7g/1IMXqFSa0iTNxP+DBlnZx
         BrS/KYlikK0wGTtsmnj2z/JGfL3y6+lMUZQcbqRKpklfRuj2Y+IkNK1YSC/0dlCAkmz7
         r/Gw==
X-Forwarded-Encrypted: i=1; AL+hErE3c3zyLfxW5V2Pakj1XzhFpp28bn1pHxWwR/qu+vfIqmioSwCO/FcL7V6h6DzkLhCVqQZhmZrIT0svmQJp@lists.linux.dev
X-Gm-Message-State: AB4q+uG+qyZRQIP71nNjXHOj3+Bqx+vHh5ynwY5m9+7I8jCmfjz4pspA
	ujPbzHHe658vKWMU1Jan0OvI4Mh8b5YeQ48OlQTMZJ4VSp0mO4O4tVY0
X-Gm-Gg: AZFdTZc8qC8CDpRbaBdvpJIPc3BNpYKTk4GOWhea89D1t3gAKnHDaa8azXkMxfwyi0S
	i4IBLZDUvVC1M35VpteglJ2QS6P6B8Gqur+eF20bTmGD3tMU0t981NkVGYreE5qkj3dSK0f33DO
	Pp8PYPag+rNCYGeFb28ZJMOGJqC926dENAV9e97mGZJARvdxi5CdO6MLi7jMQwbvyW8iz8uDBcV
	3+mQXvM4L57QES7uMjMuGP/YY+fRnb9qbsMleY7FbutianE0dnpU4WhyeRLcCPWNYVGvTmzPNK9
	1reBJhnYNP8eCgcgux/Ik8KclpAw37ZXzzwIPHxGSte1/tvYl9gR4QAFmW3hui3MQViSgAMICU6
	akhqF+xNWQebos0UFCF0DzcO+w8bhrdjcrIjqNzXxToyWaeMSDJVLHBoY8fKhntLxvpLEqpUkrA
	Wr4GUUeO6HZjHjkg7/KOyAXhgiegS5kFEewW2X+MjMu0VaZs9btrMffz3MgXk32HKwUyBVmfw8E
	A0Oprv7pMUk6nIgrvY2YlMPgh+OZIBUXnhpDuDlfaby3qhI134EOrWlkdpiM455Ie9FoqivhP8f
	ui4Kce0XQfCKhu5zxqZMSltcqRM1WODRbHKxzMOlbCoQKB27l7ESjKFQwQ6z3LluHRfpjjZNvyH
	wvuQZd+fopOWDbuCBYplE0v11X0JK/phOL5Cp7zpDfi9S694jDS6Hr+H4+9VU4A5Ha7t55NxNi7
	kGKQzPcB2Yy3WBBQ==
X-Received: by 2002:a05:600c:46cc:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bd9e139c9amr102549555e9.33.1797602021241;
        Fri, 18 Dec 2026 05:53:41 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm20089114f8f.8.2026.12.18.05.53.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:53:40 -0800 (PST)
Date: Fri, 18 Dec 2026 16:53:36 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev,
	Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>,
	David Airlie <airlied@gmail.com>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev,
	dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
	Dave Airlie <airlied@redhat.com>
Subject: Re: [PATCH 4/4] drm/nouveau: make open/ioctl not always wake card up.
Message-ID: <20261218142141.agMDx3i9-lkp@intel.com>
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
Content-Disposition: inline
In-Reply-To: <20261215-nouveau-no-wake-v1-4-f498cc90a688@redhat.com>

Hi Dave,

kernel test robot noticed the following build warnings:

url:    https://github.com/intel-lab-lkp/linux/commits/Dave-Airlie-via-B4-Relay/drm-nouveau-fifo-add-nvkm_fifo_engine_sclass_get/20261215-161356
base:   0c2bc7e77f8a46125d6da37a048612fe7dd4be24
patch link:    https://lore.kernel.org/r/20261215-nouveau-no-wake-v1-4-f498cc90a688%40redhat.com
patch subject: [PATCH 4/4] drm/nouveau: make open/ioctl not always wake card up.
config: arm64-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218142141.agMDx3i9-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261218142141.agMDx3i9-lkp@intel.com/

smatch warnings:
drivers/gpu/drm/nouveau/nouveau_abi16.c:392 nouveau_abi16_ioctl_channel_alloc() warn: variable dereferenced before check 'abi16' (see line 386)
drivers/gpu/drm/nouveau/nouveau_exec.c:362 nouveau_exec_ioctl_exec() warn: variable dereferenced before check 'abi16' (see line 355)
drivers/gpu/drm/nouveau/nouveau_gem.c:772 nouveau_gem_ioctl_pushbuf() warn: variable dereferenced before check 'abi16' (see line 759)

vim +/abi16 +392 drivers/gpu/drm/nouveau/nouveau_abi16.c

2a259a3d84c440 Ben Skeggs       2012-05-08  380  int
2a259a3d84c440 Ben Skeggs       2012-05-08  381  nouveau_abi16_ioctl_channel_alloc(ABI16_IOCTL_ARGS)
2a259a3d84c440 Ben Skeggs       2012-05-08  382  {
2a259a3d84c440 Ben Skeggs       2012-05-08  383  	struct drm_nouveau_channel_alloc *init = data;
ebb945a94bba2c Ben Skeggs       2012-07-20  384  	struct nouveau_drm *drm = nouveau_drm(dev);
09433f24e6e16e Ben Skeggs       2015-11-03  385  	struct nouveau_abi16 *abi16 = nouveau_abi16_get(file_priv);
20e35759c5c223 Dave Airlie      2026-12-15 @386  	struct nouveau_cli *cli = abi16->cli;
                                                                                  ^^^^^^^^^^^
Patch adds a dereference

ebb945a94bba2c Ben Skeggs       2012-07-20  387  	struct nouveau_abi16_chan *chan;
d075d99ef73bbe Ben Skeggs       2024-07-26  388  	struct nvif_device *device = &cli->device;
6de125383a5cce Ben Skeggs       2022-06-01  389  	u64 engine, runm;
2a259a3d84c440 Ben Skeggs       2012-05-08  390  	int ret;
2a259a3d84c440 Ben Skeggs       2012-05-08  391  
ebb945a94bba2c Ben Skeggs       2012-07-20 @392  	if (unlikely(!abi16))

The ancient code checked for NULL.

ebb945a94bba2c Ben Skeggs       2012-07-20  393  		return -ENOMEM;
bf7e438bcaff4b Marcin Slusarz   2012-11-11  394  
bf7e438bcaff4b Marcin Slusarz   2012-11-11  395  	if (!drm->channel)
bf7e438bcaff4b Marcin Slusarz   2012-11-11  396  		return nouveau_abi16_put(abi16, -ENODEV);
bf7e438bcaff4b Marcin Slusarz   2012-11-11  397  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

