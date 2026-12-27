Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76840606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 14:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sAvS7dpO;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.master header.b=F2GIx+PA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yV+pzN002/1LCn+pOuXp/an7LlRU5yyU2RCmCsn49b0=; b=sAvS7dpOJJogNOIv2SWheF6If1
	62C5WtCDYqzQjt/wW8prwF0TXkIPAxfhW43CO7cZl4lvgtIrwrcMlJ5j5ITUJ5k99DyRhIwI3w81Y
	KuIr4Lfn1Khn5wPWmnHpS97KnhzMrSdm2hL3m56mxaQ5E2gO0a4o/B7d07GTnxjLn2bPD+aoBVGZR
	rPW+Gw26Ba4B5WuwIU68+2e1+sQoqTNvhIMBMMIBbYel0WQtb5znmZktLCJejiO9ZJKemvMIUI5It
	YJ7c56HeK/P3XcA0V9TT/leilPTmaBliMcTUmQBS49JJILaWyFz67YdfHgb8pAOIEoZ6yB+GMvYHA
	lDqyPrKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhpCX-00000000lXH-0uLF;
	Sun, 27 Dec 2026 14:26:21 +0000
Received: from master.debian.org ([2001:41b8:202:deb:216:36ff:fe40:4001])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhpCS-00000000lWF-2nBN;
	Sun, 27 Dec 2026 14:26:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.master; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	In-Reply-To:References; bh=yV+pzN002/1LCn+pOuXp/an7LlRU5yyU2RCmCsn49b0=; b=F2
	GIx+PA4kHSJMDEf3zPwtSJGglE6bbGdyc+5VDLkSakWSgc5H+eyXnTs0Lhm6jtfDmIYTPK6o7tYcP
	SfprGuXvw6j5ygjTIfd+6tE8YIwvj7kgknop2tBoOu8+a7CX5NkU2b554Ror8xiQ/78b5+V7ZXaoU
	3jHn+DkZ/SbJ5FdnxWvL5KoeIOTYTY7fSunRYTKWahQWQnZS2kT3h3S/J36fXAKhvOyZqd0gGL3U8
	Rl4x0sj2b0rcmvIIrazfAq8H30/l7BwkUfV4uA8bYzvmkHyjWNyztmRszUL6wjR4DsNEMmKTrsb82
	LFRmW9GGtV5BAHiJLa7TsbQLw97Qkm5w==;
Received: from ukleinek by master.debian.org with local (Exim 4.96)
	(envelope-from <ukleinek@master.debian.org>)
	id 1xhpC9-00Dn7U-1I;
	Sun, 27 Dec 2026 14:25:57 +0000
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@debian.org>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	Stefan Wahren <wahrenst@gmx.net>,
	Eric Anholt <eric@anholt.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Artem Martus <artemmartus2012@gmail.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Arnd Bergmann <arnd@arndb.de>,
	stable@vger.kernel.org
Subject: [PATCH] arm64: dts: broadcom: bcm2712-d-rpi-5-b: Add fallback compatible for brcm,bcm2712
Date: Sun, 27 Dec 2026 15:25:37 +0100
Message-ID: <20261227142537.2488276-2-ukleinek@debian.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=2489; i=ukleinek@debian.org; h=from:subject; bh=Yo+W0KJYMp0fb2DOlSpFOzggFSe3/hXU0zv1c9JCEVM=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrMR/hhgPCz6LzSl1X2ny9uKA0p0285QB+23/7h bj5sbb+AryJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCazEf4QAKCRCPgPtYfRL+ TnpKB/41deNj2QYGqI8vNNToTQoPLlcpLj3QrerxPo7g032G6iqkMbpi20P3i3qO+iUHw66YBVp VlxqADRJUAa84SHVMLEW+YSXoshJgjFeLCl/JRpQOp6QWzrAFKUpWiU5yFoJ8NBgx73WTLZ7Jou MVtzX1HyonpZg5+hJ8WI/7Rs7W9hb40ZBLhETaAKQXapgn3DV1IKhX/oxCT0QrKf26tdxVg7ccD T3mKrkLlSaYo/SPdbcDcfIcwOKKKGD75fsW8f3/t19szbVBXkae5rFGiod+R8svIQ8KtTVfGbIV 0vHWvH1uezIZ7p+efS6Lx1eQ9OHxWWs+L8xbkSvWJ1q+e2HA
X-Developer-Key: i=ukleinek@debian.org; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_062616_711571_26778F24 
X-CRM114-Status: GOOD (  14.10  )
X-Spam-Score: -4.3 (----)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without brcm,bcm2712 the bootrom loader on my rpi5 logs

	...
	 88.65 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
	 88.86 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm2712
	 88.87 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
	 88.80 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm,bcm2712
	 88.87
	 88.88 The installed operating system (OS) does not indicate support for Raspberry Pi 5
	 88.95 Update the OS or set os_check=0 in config.txt to skip this check.

and then fails to boot. While some people report that os_check=0 makes
the machine boot, it doesn't for me. Instead of reverting the commit
that switched from brcm,bcm2712 to brcm,bcm2712-d0 add the former as
fallback.

Fixes: ef76568f5191 ("arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible")
Closes: https://lore.kernel.org/all/ay5oircIf0RCLGqV@monoceros
Cc: stable@vger.kernel.org
Signed-off-by: Uwe Kleine-König <ukleinek@debian.org>
---
Hello,

I'm unsure if the binding change should be in a separate change, but as
then both commits should go in together, it feels right to update both
binding and dts in lockstep.

Best regards
Uwe


 Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml | 1 +
 arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts     | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml b/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml
index 7ad6583f7fae..a0f61ede0065 100644
--- a/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml
@@ -34,6 +34,7 @@ properties:
           - enum:
               - raspberrypi,5-model-b-d0
           - const: brcm,bcm2712-d0
+          - const: brcm,bcm2712
 
       - description: BCM2835 based Boards
         items:
diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
index ae4b7c587dbc..b8ebf75a4bd4 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
@@ -4,7 +4,7 @@
 #include "bcm2712-rpi-5-b.dts"
 
 / {
-	compatible = "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0";
+	compatible = "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0", "brcm,bcm2712";
 	model = "Raspberry Pi 5 d0 Stepping";
 };
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.53.0


