Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4713A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 16:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BHupfAhB;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YUp2rYys
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VAmZJu+JZXVVfHUX+cKKAWQctgBuQHl0DevrLYymPdE=; b=BHupfAhB/lfU4ct9Ytryjb6xk2
	40oDGis0OfOUsJu+0UZLPr/de1IQZtrigDJXtO+JGvfpJNFwSi+MsXziY9sVUU1rG4iTFvO90bb8l
	l3VAT9bgJBDJ9ecaUSYP9gn+CyQV3jF55WtRHS+c2pleaBHrjaXF02sERaWrnglCby6ApkA6zr2Kr
	4mNusl/KF0FPwYCY3Zvc44o4/fEqyUswO3FMtBX7ZrGmHq4jD7Ofwm4bXViFpNIS1dTvBkAvXXFTh
	gSwkHdX4gsaEW5A0T7wdF76BFOKnpeKQUpny1cPcPg9YequWbGABXCPNzWDuhnXw2XlFNtmx9SFJ5
	M6AFepzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJeu-00000006Xvj-1R66;
	Sun, 20 Dec 2026 16:21:16 +0000
Received: from out-56.mta1.migadu.com ([2001:41d0:203:375::38] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJeq-00000006Xv0-2nmi
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 16:21:14 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=7i+eVEFPTevjPkdSLcsrG1Im+vdw7qwAMjqKeryCp9o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797783667; v=1; x=1798388467;
 b=YUp2rYys/8JB/NGfRg9+d6LhzukplJNQp0DZgb9uLUlmpa9pOEvEaRU0UGLJxnsc5HSqOL0B
 ST/RND/DZ9YMVhWt7JOcXZmO6is91suZAT7gBY2CM6UpIgN1S5vKeVADRahPhMIzHS96dx1wZbG
 zn+0qUl+gvJwOY4nq5JgjSGg=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 9784112fd7bb0e11;
	Sun, 20 Dec 2026 16:21:06 +0000
X-Mizu-Trace-ID: 9784112fd7bb0e11
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH] arm64: dts: broadcom: rpi-5: Hog the USB VBUS pins
Date: Mon, 21 Dec 2026 00:19:57 +0800
Message-ID: <20261220162034.15512-1-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_082112_991060_6DFA6227 
X-CRM114-Status: GOOD (  10.25  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The vbus1 pins, GPIO42 and GPIO43, are used by both RP1 USB host
controllers, but only rp1_usb0 claims them. When the dwc3 driver is
unbound from rp1_usb0, the pins are released and every root hub port
of rp1_usb1 reports an over-current condition. That disconnects the
devices on those ports until rp1_usb0 is bound again.

Let the pin controller hold the pins instead, so that they stay set up
when either controller is unbound.

Fixes: 70bab1937e39 ("arm64: dts: broadcom: Enable USB devicetree entries for Rpi5")
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
Tested on a Raspberry Pi 5 by unbinding rp1_usb0 through
/sys/bus/platform/drivers/dwc3/unbind:

- w/o this patch, all three root hub ports of rp1_usb1 reported an
  over-current.
- w/ this patch, no port reported an over-current.

 arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
index 75b262e292cd..1273916bed51 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
@@ -64,6 +64,9 @@ phy1: ethernet-phy@1 {
 };
 
 &rp1_gpio {
+	pinctrl-0 = <&usb_vbus_default_state>;
+	pinctrl-names = "default";
+
 	fan_pwm_default_state: fan-pwm-default-state {
 		function = "pwm1";
 		pins = "gpio45";
@@ -129,8 +132,6 @@ &rp1_pwm1 {
 };
 
 &rp1_usb0 {
-	pinctrl-0 = <&usb_vbus_default_state>;
-	pinctrl-names = "default";
 	status = "okay";
 };
 

base-commit: 5922e72ae0d52c4776094ec1068993d1f1647697
-- 
2.56.0


