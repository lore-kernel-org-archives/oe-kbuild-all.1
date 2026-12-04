Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402252;
	b=y3vG2AAyNBBfCf5GCyH+ov4fMLZIkGBppb7a5KblQ0ZwUGyVWN0/1ykkDoioBo2nnuZE
	 90+RCmr/whRDUtwLq3+UW+bTtV6DJeYhAPcQmmyes+0bjk9WV6Z4jy81Q8CyUMveIq6kx
	 NDjlWt7aA7UcTmUAoevzQIeZjd4nvyDPw6Ww4ABLWEJ3nSvlOg9UP0D8JpXGu7tMgeIoJ
	 Sy1inRZwHKX+iKaA7jjbR1ow/4QLaXQpPKn9TZ50fHbpmsJXcta7X+RdnSrzhgUOIxh5r
	 XpCDLp1mUYr6YNdXxMP/KI/wmc7RbCJ8Cc/2XPdCd21E1+Fg7etf9CYiWpQSYWjv3EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402252;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:MIME-Version:
	 Content-Type:X-Last-TLS-Session-Version;
	bh=yTCMHnSxaW+Ie3rliiIFHmOJDhkkdHQFsw+rCNsCQ8M=;
	b=QNfEk36V+geAF5StD8AIiy1L6qUzB1slb6QjN1H/iVsMs6vULlIkEN/GU8nVlgpaGRI/
	 40g3Ya/2wnLn4Px+HkctD+r2dst86qJ8FGBPmLVvB673tjYhVMzr68drXTAi+1jK1IANl
	 hAnE9zNOdPLS3cSCQQY0mQlqo/OtU8vqeveN9Br78GzoQSvE3tletqmJzRXj04RdCApiD
	 lcoZoBqgWOCv4s0KZIf3pnMaTCm/zL8QBmDgpZ7ZgAS5+HfrmYi/JaigZYdUxUL9PBQ6Q
	 76cq8aCVlCeyIyr1SI9B+Z+MHLYlWc0+jmkWUaB3c0GnPtqtMtXRvfO3m6Ye1zlS2uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=V9PLTTbq;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8508F606A32D
	for <oe-kbuild-all@lists.linux.dev>; Fri,  4 Dec 2026 16:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8508F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=V9PLTTbq
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9C96DC026D3;
	Fri,  4 Dec 2026 16:37:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B0535603C4;
	Fri,  4 Dec 2026 16:37:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9B6C511EA04FF;
	Fri, 04 Dec 2026 17:37:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796402242; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=yTCMHnSxaW+Ie3rliiIFHmOJDhkkdHQFsw+rCNsCQ8M=;
	b=V9PLTTbqLXaqEvT8OHuRHjG3zRTDTcnfFnqeSkQ5947vNHWu5BmFmPRvKNKFRHkBoSuBzn
	9ZKChWeXboRlaeohKkFAC3ogd3gd7RHISy3eHiiefk2Xq3AykCG/QydVsE3+Qc53tQ0rIH
	j9rYra316ZpposPrOi2JvfkRR+8Rs0WEYRhELgQP4Qwb82pydxBBoHh/zWlVJrJfnwNCw8
	WaOz2fZZhz9zZ7v7rJRKdOwiH81COv8TutwCSHK9RtLLkUeOhF3oPEoemBpEHCxKfYN401
	TIng2OSP5W7K9OlekiQTm3DcXO88AK1OVPrebARqxS766glXG8v1bsddFwXWFw==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: kernel test robot <lkp@intel.com>, Georgi Valkov <gvalkov@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: Re: [linux-next:master 10775/14229]
 arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sdhci@d8000
 (marvell,armada-380-sdhci): Unevaluated properties are not allowed
 ('#address-cells', '#size-cells', 'bus-width', 'no-1-8-v',
 'non-removable', 'wifi@1', 'wp-inverted' were unexpected)
In-Reply-To: <20261203232919.g1yXOQod-lkp@intel.com>
References: <20261203232919.g1yXOQod-lkp@intel.com>
Date: Fri, 04 Dec 2026 17:37:20 +0100
Message-ID: <87mrql9f3z.fsf@BLaptop.bootlin.com>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="=-=-="
X-Last-TLS-Session-Version: TLSv1.3

--=-=-=
Content-Type: text/plain

Hello,

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
> head:   799dd936553182df5770dde7f38d94c8337df75a
> commit: 76546bd86e9500705a0121dc7c38894917af6970 [10775/14229] ARM: dts: armada: WRT3200ACM: add marvell,invalid-reg-hint-in-rom
> config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261203/20261203232919.g1yXOQod-lkp@intel.com/config)
> compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
> dtschema: 2026.10.dev9+g7453fd0b0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203232919.g1yXOQod-lkp@intel.com/reproduce)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261203232919.g1yXOQod-lkp@intel.com/
>
> dtcheck warnings: (new ones prefixed by >>)
>    	from schema $id: http://devicetree.org/schemas/phy/marvell,armada-380-comphy.yaml
>    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/mbus-controller@20000: failed to match any schema with compatible: ['marvell,mbus-controller']
>    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/cpurst@20800: failed to match any schema with compatible: ['marvell,armada-370-cpu-reset']
>    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/mpcore-soc-ctrl@20d20: failed to match any schema with compatible: ['marvell,armada-380-mpcore-soc-ctrl']
>    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/coherency-fabric@21010: failed to match any schema with compatible: ['marvell,armada-380-coherency-fabric']
>    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/pmsu@22000: failed to match any schema with compatible: ['marvell,armada-380-pmsu']
>    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/sata@a8000: failed to match any schema with compatible: ['marvell,armada-380-ahci']
>    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-regs/sata@e0000: failed to match any schema with compatible: ['marvell,armada-380-ahci']
>    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sdhci@d8000 (marvell,armada-380-sdhci): $nodename:0: 'sdhci@d8000' does not match '^mmc(@.*)?$'
>    	from schema $id: http://devicetree.org/schemas/mmc/sdhci-pxa.yaml
>>> arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sdhci@d8000
(marvell,armada-380-sdhci): Unevaluated properties are not allowed
('#address-cells', '#size-cells', 'bus-width', 'no-1-8-v',
'non-removable', 'wifi@1', 'wp-inverted' were unexpected)

Actually this issue is not related to this patch but it just triggered
an existing issue. So I propose to add the following patch to the
mvebu/fixes branch.


--=-=-=
Content-Type: text/x-diff
Content-Disposition: inline;
 filename=0001-ARM-dts-armada-38x-rename-sdhci-d8000-node-to-mmc-d8.patch

From c4ed2d0162282f49aab6763eaa2f857622b0c0ca Mon Sep 17 00:00:00 2001
From: Gregory CLEMENT <gregory.clement@bootlin.com>
Date: Fri, 4 Dec 2026 17:20:54 +0100
Subject: [PATCH] ARM: dts: armada-38x: rename sdhci@d8000 node to mmc@d8000

The MMC controller node name does not match the ^mmc(@.*)?$ pattern of
mmc-controller.yaml. sdhci-pxa.yaml references that schema and sets
unevaluatedProperties: false. Because this reference fails, the
validation reports the MMC common properties and child nodes as
unevaluated.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261203232919.g1yXOQod-lkp@intel.com/
Signed-off-by: Gregory CLEMENT <gregory.clement@bootlin.com>
---
 arch/arm/boot/dts/marvell/armada-385-clearfog-gtr.dtsi | 2 +-
 arch/arm/boot/dts/marvell/armada-385-turris-omnia.dts  | 2 +-
 arch/arm/boot/dts/marvell/armada-388-clearfog.dtsi     | 2 +-
 arch/arm/boot/dts/marvell/armada-388-db.dts            | 2 +-
 arch/arm/boot/dts/marvell/armada-388-gp.dts            | 2 +-
 arch/arm/boot/dts/marvell/armada-388-helios4.dts       | 2 +-
 arch/arm/boot/dts/marvell/armada-388-rd.dts            | 2 +-
 arch/arm/boot/dts/marvell/armada-38x.dtsi              | 2 +-
 8 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/arm/boot/dts/marvell/armada-385-clearfog-gtr.dtsi b/arch/arm/boot/dts/marvell/armada-385-clearfog-gtr.dtsi
index 16e9a258876c..edddea9bc3d5 100644
--- a/arch/arm/boot/dts/marvell/armada-385-clearfog-gtr.dtsi
+++ b/arch/arm/boot/dts/marvell/armada-385-clearfog-gtr.dtsi
@@ -228,7 +228,7 @@ cf_gtr_wifi_disable_pins: wifi-disable-pins {
 				};
 			};
 
-			sdhci@d8000 {
+			mmc@d8000 {
 				bus-width = <4>;
 				no-1-8-v;
 				non-removable;
diff --git a/arch/arm/boot/dts/marvell/armada-385-turris-omnia.dts b/arch/arm/boot/dts/marvell/armada-385-turris-omnia.dts
index 83fe00abd652..7562bf067d68 100644
--- a/arch/arm/boot/dts/marvell/armada-385-turris-omnia.dts
+++ b/arch/arm/boot/dts/marvell/armada-385-turris-omnia.dts
@@ -52,7 +52,7 @@ sata@a8000 {
 				status = "okay";
 			};
 
-			sdhci@d8000 {
+			mmc@d8000 {
 				pinctrl-names = "default";
 				pinctrl-0 = <&sdhci_pins>;
 				status = "okay";
diff --git a/arch/arm/boot/dts/marvell/armada-388-clearfog.dtsi b/arch/arm/boot/dts/marvell/armada-388-clearfog.dtsi
index f8a06ae4a3c9..b75dbce844cf 100644
--- a/arch/arm/boot/dts/marvell/armada-388-clearfog.dtsi
+++ b/arch/arm/boot/dts/marvell/armada-388-clearfog.dtsi
@@ -40,7 +40,7 @@ sata@e0000 {
 				status = "okay";
 			};
 
-			sdhci@d8000 {
+			mmc@d8000 {
 				bus-width = <4>;
 				cd-gpios = <&gpio0 20 GPIO_ACTIVE_LOW>;
 				no-1-8-v;
diff --git a/arch/arm/boot/dts/marvell/armada-388-db.dts b/arch/arm/boot/dts/marvell/armada-388-db.dts
index 45cc784659fd..9768b0d29a85 100644
--- a/arch/arm/boot/dts/marvell/armada-388-db.dts
+++ b/arch/arm/boot/dts/marvell/armada-388-db.dts
@@ -96,7 +96,7 @@ bm@c8000 {
 				status = "okay";
 			};
 
-			sdhci@d8000 {
+			mmc@d8000 {
 				broken-cd;
 				wp-inverted;
 				bus-width = <8>;
diff --git a/arch/arm/boot/dts/marvell/armada-388-gp.dts b/arch/arm/boot/dts/marvell/armada-388-gp.dts
index 1de0a172aa5f..94c7bb7f40d2 100644
--- a/arch/arm/boot/dts/marvell/armada-388-gp.dts
+++ b/arch/arm/boot/dts/marvell/armada-388-gp.dts
@@ -169,7 +169,7 @@ sata3: sata-port@1 {
 				};
 			};
 
-			sdhci@d8000 {
+			mmc@d8000 {
 				pinctrl-names = "default";
 				pinctrl-0 = <&sdhci_pins>;
 				no-1-8-v;
diff --git a/arch/arm/boot/dts/marvell/armada-388-helios4.dts b/arch/arm/boot/dts/marvell/armada-388-helios4.dts
index 782688331801..a6baa9f66800 100644
--- a/arch/arm/boot/dts/marvell/armada-388-helios4.dts
+++ b/arch/arm/boot/dts/marvell/armada-388-helios4.dts
@@ -256,7 +256,7 @@ sata3: sata-port@1 {
 				};
 			};
 
-			sdhci@d8000 {
+			mmc@d8000 {
 				bus-width = <4>;
 				cd-gpios = <&gpio0 20 GPIO_ACTIVE_LOW>;
 				no-1-8-v;
diff --git a/arch/arm/boot/dts/marvell/armada-388-rd.dts b/arch/arm/boot/dts/marvell/armada-388-rd.dts
index c0efafd45b33..d827543e9960 100644
--- a/arch/arm/boot/dts/marvell/armada-388-rd.dts
+++ b/arch/arm/boot/dts/marvell/armada-388-rd.dts
@@ -38,7 +38,7 @@ i2c@11000 {
 				clock-frequency = <100000>;
 			};
 
-			sdhci@d8000 {
+			mmc@d8000 {
 				pinctrl-names = "default";
 				pinctrl-0 = <&sdhci_pins>;
 				broken-cd;
diff --git a/arch/arm/boot/dts/marvell/armada-38x.dtsi b/arch/arm/boot/dts/marvell/armada-38x.dtsi
index 0618779090d0..598022645dd2 100644
--- a/arch/arm/boot/dts/marvell/armada-38x.dtsi
+++ b/arch/arm/boot/dts/marvell/armada-38x.dtsi
@@ -619,7 +619,7 @@ nand_controller: nand-controller@d0000 {
 				status = "disabled";
 			};
 
-			sdhci: sdhci@d8000 {
+			sdhci: mmc@d8000 {
 				compatible = "marvell,armada-380-sdhci";
 				reg-names = "sdhci", "mbus", "conf-sdio3";
 				reg = <0xd8000 0x1000>,
-- 
2.53.0


--=-=-=
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable





>    	from schema $id: http://devicetree.org/schemas/mmc/sdhci-pxa.yaml
>    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: /soc/internal-=
regs/audio-controller@e8000: failed to match any schema with compatible: ['=
marvell,armada-380-audio']
>    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: usb3@f0000 (ma=
rvell,armada-380-xhci): reg: [[983040, 16384], [999424, 16384]] is too long
>    	from schema $id: http://devicetree.org/schemas/usb/generic-xhci.yaml
>    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: usb3@f8000 (ma=
rvell,armada-380-xhci): reg: [[1015808, 16384], [1032192, 16384]] is too lo=
ng
>    	from schema $id: http://devicetree.org/schemas/usb/generic-xhci.yaml
>    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sa-sram0 (mmio=
-sram): $nodename:0: 'sa-sram0' does not match '^sram(@.*)?'
>    	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
>    arch/arm/boot/dts/marvell/armada-385-linksys-rango.dtb: sa-sram1 (mmio=
-sram): $nodename:0: 'sa-sram1' does not match '^sram(@.*)?'
>    	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
>
> --=20
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki

--=20
Gr=C3=A9gory CLEMENT, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

--=-=-=--
