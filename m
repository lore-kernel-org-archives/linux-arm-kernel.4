Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BE4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 17:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dUsGCg6K;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=vHedkSJ2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:Message-ID:Cc:To:From:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YxEPAw486fsrAK7T+Cgo9p8huK+qD2Vuu6T5VzEsUuo=; b=dUsGCg6KBdi3a7LLM36lvNxqJ8
	mSm0xjIBFVLoY2CYmjMXYBei90GCobkxy11YshgCkfJW2goXpe9oNjyqXcYL97y0OugnpvZc2cFd9
	jyAbncWqulnY/jSP3KW1Rt5jt1wzMI1Jqfc6JEM083S280zenisXlTC4H9ZcsHHAsbJWQ3WM1bWRJ
	ueFEG3aHXQkoKmx0ed9GMe78AXTbi5V/eBjB0lS69q9qX1F4MBtXMLZO88Hh+VbYFRuxu75icX8/p
	0hbJrJ1tAOHSBABB08Oek2UyTJVQ4APkbvSbParSe83QhgJrPTamDVrXAT7ua8PNGJqRy0Omoj4af
	FXh40S8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3VK-0000000BBqJ-19bW;
	Tue, 22 Dec 2026 17:18:26 +0000
Received: from mout-p-101.mailbox.org ([2001:67c:2050:0:465::101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3VH-0000000BBpc-3tH0;
	Tue, 22 Dec 2026 17:18:25 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jv1zs55s9z8vqr;
	Tue, 22 Dec 2026 18:18:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797959897;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=YxEPAw486fsrAK7T+Cgo9p8huK+qD2Vuu6T5VzEsUuo=;
	b=vHedkSJ2k04UKNFZp+ofFteDGJhMcCyWEH22Fln6WHVvYr8lB9Aq6icY9qF/onobyLAZAL
	Yppqlu0cg6CqzdiNJbPMbzw1NF9kRQ8Ng3y6zkcCDZD+/Tg5bFOpMP6Fxvq8IFNGF4pAnt
	9BLs5NMkBUYOsJz6P1r5gU55E8+H253v+vNUlTeKzDmeW+xhqiz0zv2eoVFVxMKRZiYIhQ
	ue315MGqK9O0bd85J+NqUJRh1QGIrw1zcm45XCvA6X1QTE3dn/9pDuN7DzixkwMbxLQVhr
	D92IGMN7fKWLgRem0+OOxGYc5O85V+CaB7F4veCOOrjGixBHlIfhmXN78Vv72A==
Date: Tue, 22 Dec 2026 18:18:16 +0100 (CET)
From: mr-kernel@mailbox.org
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
	"linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>
Message-ID: <1100385695.374079.1797959896732@app.mailbox.org>
Subject: [PATCH] arm64: dts: rockchip: add gpio-line-names to rk3568-rock-3a
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.54.538
X-Originating-Client: open-xchange-appsuite
X-MBO-RS-ID: 3539135d51d73ac7a86
X-MBO-RS-META: rk3a7f8wckrf7r86awctt4yk5pszkssn
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_091824_120174_6564380F 
X-CRM114-Status: UNSURE (   9.41  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Maximilian Riedl <mr-kernel@mailbox.org>

Add general-purpose header pin names as described in the
Radxa documentation[1]. Tools like 'gpioinfo' show these
which will increase convenience for users.

The names follow the pin layout for board revision v1.3+.
On the following pins routing differs for boards labeled v1.2:
7, 16, 17, 22, 27, 28 and 37.

[1] https://docs.radxa.com/en/rock3/rock3a/hardware-design/hardware-interface

Signed-off-by: Maximilian Riedl <mr-kernel@mailbox.org>
---
checkpatch --strict showed a warning for the URL line.
W=1 dtb build and dtbs_check are clean.
gpioinfo shows the named lines as described in the DT.
dt-check-style adds no new warning.
The patch was written and tested on hw by myself, an
AI assistant reviewed the changes and ran the checks.

 .../boot/dts/rockchip/rk3568-rock-3a.dts      | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3a.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3a.dts
index 9214e38648f25..a7fd8a15e4e70 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3a.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3a.dts
@@ -272,6 +272,78 @@ &gmac1m1_clkinout
 	status = "okay";
 };
 
+&gpio0 {
+	gpio-line-names =
+		/* GPIO0_A0 - A7 */
+		"", "", "", "", "", "", "", "",
+		/* GPIO0_B0 - B7 */
+		"",                  "",                  "",
+		"pin-28 [GPIO0_B3]", "pin-27 [GPIO0_B4]", "pin-07 [GPIO0_B5]",
+		"pin-16 [GPIO0_B6]", "",
+		/* GPIO0_C0 - C7 */
+		"pin-15 [GPIO0_C0]", "pin-22 [GPIO0_C1]", "",
+		"", "", "", "", "",
+		/* GPIO0_D0 - D7 */
+		"pin-10 [GPIO0_D0]", "pin-08 [GPIO0_D1]", "",
+		"", "", "", "", "";
+};
+
+&gpio1 {
+	gpio-line-names =
+		/* GPIO1_A0 - A7 */
+		"pin-03 [GPIO1_A0]", "pin-05 [GPIO1_A1]", "", "",
+		"",                  "",                  "", "",
+		/* GPIO1_B0 - B7 */
+		"", "", "", "", "", "", "", "",
+		/* GPIO1_C0 - C7 */
+		"", "", "", "", "", "", "", "",
+		/* GPIO1_D0 - D7 */
+		"", "", "", "", "", "", "", "";
+};
+
+&gpio2 {
+	gpio-line-names =
+		/* GPIO2_A0 - A7 */
+		"", "", "", "", "", "", "", "",
+		/* GPIO2_B0 - B7 */
+		"", "", "", "", "", "", "", "",
+		/* GPIO2_C0 - C7 */
+		"", "", "", "", "", "", "", "",
+		/* GPIO2_D0 - D7 */
+		"", "", "", "",
+		"", "", "", "pin-29 [GPIO2_D7]";
+};
+
+&gpio3 {
+	gpio-line-names =
+		/* GPIO3_A0 - A7 */
+		"pin-31 [GPIO3_A0]", "",                  "pin-36 [GPIO3_A2]",
+		"pin-12 [GPIO3_A3]", "pin-35 [GPIO3_A4]", "pin-40 [GPIO3_A5]",
+		"pin-38 [GPIO3_A6]", "",
+		/* GPIO3_B0 - B7 */
+		"", "", "pin-18 [GPIO3_B2]", "", "", "", "", "",
+		/* GPIO3_C0 - C7 */
+		"",                  "",                  "pin-32 [GPIO3_C2]",
+		"pin-33 [GPIO3_C3]", "pin-11 [GPIO3_C4]", "pin-13 [GPIO3_C5]",
+		"", "",
+		/* GPIO3_D0 - D7 */
+		"", "", "", "", "", "", "", "";
+};
+
+&gpio4 {
+	gpio-line-names =
+		/* GPIO4_A0 - A7 */
+		"", "", "", "", "", "", "", "",
+		/* GPIO4_B0 - B7 */
+		"", "", "", "", "", "", "", "",
+		/* GPIO4_C0 - C7 */
+		"",                  "", "pin-23 [GPIO4_C2]",
+		"pin-19 [GPIO4_C3]", "", "pin-21 [GPIO4_C5]",
+		"pin-24 [GPIO4_C6]", "",
+		/* GPIO4_D0 - D7 */
+		"", "pin-26 [GPIO4_D1]", "", "", "", "", "", "";
+};
+
 &gpu {
 	mali-supply = <&vdd_gpu>;
 	status = "okay";

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.43.0

