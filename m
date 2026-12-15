Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCC4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 11:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wp/I+WTk;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dz1qDwdN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OXnKdij54pS+0JUsh/HFYN2dweI2ayy1TJJ/KDzv1G0=; b=wp/I+WTkatqrethcgz3UZcaLPe
	t+RPNr+LGwYJ4sdx73RAjZVJnM5XpThW6gj0ywPMyyZ5BYT8ayU0Vj81Qa2ZHZuz4hJD2kfSNum7Y
	hB68OHMZcUuRPa/4YaKPnYPKyIMiMVhG6uyUq+gaG2Ig8V8coIwpmyo2MIJt8g7asau26O8HzlNAJ
	5oo/uVuZfcNgOUzEFW3faFjea1Lm6iDXV66sl3Yep4xEyZZszU9QTmzokJUedbfI1BAYLlJ7QZwbR
	r+lUs5aFQo4xOIrvjcnxWhoa7GtLBTCdsXgvz9TJMeNrnMOvAOqc6FVMPbZDcIWnYnvKIb8ZmN1xF
	URNmOkFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQWy-0000000AIxB-1P0t;
	Tue, 15 Dec 2026 11:17:16 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQWu-0000000AIwP-36N1;
	Tue, 15 Dec 2026 11:17:14 +0000
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 35C722006B6;
	Tue, 15 Dec 2026 12:17:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333428;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=OXnKdij54pS+0JUsh/HFYN2dweI2ayy1TJJ/KDzv1G0=;
	b=dz1qDwdNSwz++2tFTnHyG7lNjPvnC961nORCipgQv9hTFQfJiDyW3VVO5dvDxAxAXNmHS1
	eJJBjHvKv6YjJLUf9hmVFLQuboEKxf5m0MNRN1h77FzfyWJkNT2VPnHzGHeGaD/eo5Xwjs
	BbWsk+1PGV72CngD1yuszOmQZTWQzJB3weaJjJLV725n8SQdocOS0HZJIbObLL6vxUmeMp
	3GZwsYBdAnyj8buMbh0x+c/aL5bZ8lhFrjZpD5jpados3nYZJWW7WDCg04vxHaT25eAEre
	PfgCV4npiIYe5KNzOgY+vhteWQF/H/CxGZkBKlq1cLMZ2b4qs//y/PZCq/Pv0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333428;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=OXnKdij54pS+0JUsh/HFYN2dweI2ayy1TJJ/KDzv1G0=;
	b=A0qYZt4z63DLmnOE1iQZvyUwkUhDx6TpebRZ1Q3J/liId9aU8XfmqRkfPqSU8/84I/3n49
	mbgkbjVwv+a+qqNFzkFFzylwuZL/Tht4UBoQX0gSF4HUMiLx1fauQ5rTS08ulVCW1Cu5XP
	3FRK12nazxcuXc55C+l7l63A75SAVnY3duiQjy94K9BBJBqOL3Kg5/IEY/+P6mdFu0cYEo
	vxYea1aIw3BsW9HRuT/jLkSkCiUNafS1xbhEKlmTfU4T+ljmD00Qzxblu2jxKHhzsksloo
	S1TrBJIxCpN4vxi3rEemp4kQGXklXx0SCVVY1mHx+t2KyYGy0BgyAGX2cQl8Ag==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797333428; a=rsa-sha256;
	cv=none;
	b=gDYAO4ZHLg4NdY4wX9h6RwOdQO0JokmshdME2C+hPHVTxP2eqj5u368K0pIYkOPJj2DPGW
	Lcptm8PR+Q9cy4k58DFtkSF8JFxY+wyUCC0XDAbJ/F7MalErd7qO7Goen44hcuYkey0dZc
	cpPxwhjhCarfnIigDyViJ80ZSm1S9sPS+OEkVMNSw5+gbbAVN8BdwFX88Lq6b+wa6v0LHc
	QuM14WgH3O4y+L5L5MbCmo/ojxeQOlaCpx2DcAuaphTyS7ocZoBCdcP+0Ba3S7bymC9lDh
	XRQFMqvP/od6HsP0PFCJuFDA5fsTAbhVqlfASNpkwS680dDeGgtdGvMdEe0Fww==
Received: from ptz.office.stw.pengutronix.de ([2a0a:edc0:0:900:1d::77] helo=[127.0.0.2])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <f.diener@pengutronix.de>)
	id 1xdQWq-000xXO-0J;
	Tue, 15 Dec 2026 12:17:08 +0100
From: Freimut Diener <f.diener@pengutronix.de>
Date: Tue, 15 Dec 2026 12:17:07 +0100
Subject: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK
 5B/5B+/5T
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNMQ7CMAwAv1J5xlITUUCsSDyAFTGkwYYAjZHdV
 pWq/p0A491wN4ORJjLYVzMojcmS5AJuVUG8h3wjTNfC4Gu/cd7VqBKfzYRKnYyEQ9AeWaXDKNn
 kRbjbBubI69b5BkrlrcRp+h3OcDoe4PKXNrQPiv23DcvyAfkW+m6IAAAA
X-Change-ID: 20261210-rock5x-remove-uart-from-console-87affcf4b125
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Freimut Diener <f.diener@pengutronix.de>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_031713_220816_A63D8B9C 
X-CRM114-Status: GOOD (  13.75  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove the DMA properties inherited from the SoC device tree
to avoid unnecessary DMA setup for the designated serial console.

UART2 is routed to the debug UART pins on the GPIO header of
these boards and selected as the serial console via the
stdout-path property in the chosen node.

The 8250 driver deliberately disables DMA for kernel console
ports, resulting in the following warning during boot on the
ROCK 5T:

  dw-apb-uart feb50000.serial: forbid DMA for kernel console

Signed-off-by: Freimut Diener <f.diener@pengutronix.de>
---
While UART2 is designated as the serial console in the board
device tree, it can also be repurposed as a regular UART, in
which case the DMA properties would need to be restored to
make use of DMA.

Is the designated use of UART2 sufficient justification for
removing its DMA properties at board level, or should these
resources remain described regardless of its intended use?

Avoiding the warning requires the separately submitted 8250_dw
patch [1], which is currently under review.

Tested on the ROCK 5T with both patches applied.

[1] https://lore.kernel.org/r/20261214-8250_dw-skip-undescribed-dma-v1-1-6557b6dd6617@pengutronix.de/
---
 arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi
index b8d90936fc20..44770b2b6b37 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi
@@ -1013,6 +1013,12 @@ &u2phy3_host {
 	status = "okay";
 };
 
+&uart2 {
+	/* Disable DMA for the default serial console */
+	/delete-property/ dmas;
+	/delete-property/ dma-names;
+};
+
 &usbdp_phy0 {
 	mode-switch;
 	orientation-switch;

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261210-rock5x-remove-uart-from-console-87affcf4b125

Best regards,
--  
Freimut Diener <f.diener@pengutronix.de>


