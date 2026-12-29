Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF60606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 16:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KWY/4hu0;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.master header.b=REAaF1kB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bGdc0xtSH4Sg2mb199My5BeeSlM4bui6Y+6R4mS+x1o=; b=KWY/4hu0H3yMvKE5jnl799sNJm
	DqYStk3KHnP40TnU6peozmMcataax554uT9qdr0eX8ou3grk0Ll5XuDRlrSyJk1qvVU1MO29q4ep4
	ZE+yM8LwE74ARyOsYihw/97XTFtFzPW0nbiqOgEJOrxlwTC1RW7GFSgkh89KoZ7FPSeuhRAQednJO
	7D9dOqLvplF95MBaipda0vDlNlBQITnfVcK2p5b9kDR1nMcWCXxHXPKKRo0Pwcw0EocPGRqyKgMFi
	SBleuR8k5UmvxRB5YyEycyoTBxTHXuIB5SHuEV/o78oojHmeUKddqusU07ubjNg1/p6o8lEeywLTM
	CwhyAEcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xia0w-00000004GCR-3AK1;
	Tue, 29 Dec 2026 16:25:30 +0000
Received: from master.debian.org ([2001:41b8:202:deb:216:36ff:fe40:4001])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xia0s-00000004GB9-1EY2;
	Tue, 29 Dec 2026 16:25:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.master; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	In-Reply-To:References; bh=bGdc0xtSH4Sg2mb199My5BeeSlM4bui6Y+6R4mS+x1o=; b=RE
	AaF1kBzjGaB8zBs3UZ4FbuHORb0txiPim/0KpJQTvq+iCXaqsEm2Mcvj2oyazNd9/SNvLwqU6iPpx
	4yS92Rhv4QJd6+7xiNTy5wTi+ouNZeibavkjhWWplGxnzgdMzNXIk7xNJMk2tPngT7MzOmeVHQd78
	b41huhY21F+dpMlvYPBQEZV9gGQbCJDsTPZD+4Qa62a8KxkOAWKC6yT3RH/ugyqyWEu/vU8zB+tOB
	cDx9DaOgdR+z2QbQwhfUl2eoI9Ym9cPiNDV0YAKRZT22V025CBQCpj5e+hfmBSNzU7w2ra6e/DJFF
	xWR5qVbruk7Ec1szphyf1sks8QUn265w==;
Received: from ukleinek by master.debian.org with local (Exim 4.96)
	(envelope-from <ukleinek@master.debian.org>)
	id 1xia0U-00Gpjn-0j;
	Tue, 29 Dec 2026 16:25:02 +0000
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
	stable@vger.kernel.org,
	James Clark <jjc@jclark.com>
Subject: [PATCH v2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: Add fallback compatible for brcm,bcm2712
Date: Tue, 29 Dec 2026 17:24:40 +0100
Message-ID: <20261229162441.2715594-2-ukleinek@debian.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=3388; i=ukleinek@debian.org; h=from:subject; bh=DbyAXelysXqtWkXwou6S0KNISAedQ5IeUkvwTVPggjc=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrM97J84wwRm+XLvq3vFhJS0OctvelKpjACRtCU t3V9OnsEgqJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCazPeyQAKCRCPgPtYfRL+ TmQkB/9U20ghnPDGSaVNu9/a8t02thjfgfq0GL/ts5oh1kJ+Fxrh1AFpVXk53nWPierYSEKVCin G1y6i2PJHVXLwy1r8XDvezjIpn4mjkawLH6ilQZ7zs1pLL3TEij/MnIOB8kYyWBbOmqqYYtHMHz i44ckCHF+qAIMGJErtwHoAy0Vt94Hr4pZ4KYN8xGvfmdA1GSMIh/PIh1ry+OGGgJ3Ddm7fQUrdo CFQDWtTrgEYZDSe+6USlAqenKnjd5Tp4g0Gs7QUEFaFEK0JVavltUEYWGILT2vP4rbyPZ+WLYji tar8v0dm2FdqI0IZ1DsSpF7IRPqByA1CSn6yNK1Lq3uLF5X1
X-Developer-Key: i=ukleinek@debian.org; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_082526_357187_2AA9352C 
X-CRM114-Status: GOOD (  16.44  )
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

Without brcm,bcm2712 in the list of compatibles the bootrom loader on my
rpi5 logs

	...
	 88.65 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
	 88.86 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm2712
	 88.87 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
	 88.80 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm,bcm2712
	 88.87
	 88.88 The installed operating system (OS) does not indicate support for Raspberry Pi 5
	 88.95 Update the OS or set os_check=0 in config.txt to skip this check.

and then fails to boot. Setting os_check=0 didn't work on the bootrom
version I initially used ("Fri 25 Sep 15:59:09 UTC 2026"), but works
after an update (to version "Wed  2 Dec 07:14:07 UTC 2026").

To fix this issue without people having to be aware of that config
switch (and having the right bootrom version), add a fallback compatible
for brcm,bcm2712. This makes the rpi5 boot again irrespective of bootrom
version and the os_check switch.

Fixes: ef76568f5191 ("arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible")
Cc: stable@vger.kernel.org
Tested-by: James Clark <jjc@jclark.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
Signed-off-by: Uwe Kleine-König <ukleinek@debian.org>
---
Hello,

previous submission:
https://lore.kernel.org/all/20261227142537.2488276-2-ukleinek@debian.org/

Changes since then:

 - Update commit log to note that on the September bootrom version
   os_check=0 didn't work
 - Add tags by James, Rob and Stefan
   I hope that's ok for you despite the changes in the commit log

Sashiko nudged to split this patch into a binding change and the
compatible update in the .dts. I ignored that with Rob's blessing, as
then both patches have to be applied and backported together anyhow.

IMHO that os_check switch hurts more than it helps. Typically booting
with a wrong dtb doesn't damage a machine. And then failing to boot
because fearing that booting will fail isn't very cooperative. 🤷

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


