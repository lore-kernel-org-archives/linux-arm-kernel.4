Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A988606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 09:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QB7r/7uz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lU976JOU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MdKfydRvNqDHRYEbvmyANgErQFppnT6lGxuo7W6SbAA=; b=QB7r/7uzGq11rdABY+5C06rEz0
	eL6omkx+7ysLBOPbyiJ74kGJse4a+oFT979e6OeUEVV4e2XqCZE/hwI/QLSYw4xQqLF7IftSuSjC3
	Els9Yi2kW9orSRomeKxluiAsXTZMGbA85XRqDkj2g5OQrjbpFFBpwuGgl1By2TlwC0U8B/gcpy5Pc
	Vr1RVTxfugACfoC6FNDSt5iOClTKM92qczDQcvI6nmDBW9xqejR1DX1MtIxdv5chsM11Rcv4RkZPB
	MYVpey7H+ce7b1hBunLhl2u6Fel7XrMi4fw//fV1QrK0XmUoPWvoHsiL8x4TCBQrNx1VL8NPs4j8q
	CA119HjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCrn-00000005tTz-0k2g;
	Sun, 20 Dec 2026 09:06:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCrM-00000005tAx-0EU2;
	Sun, 20 Dec 2026 09:05:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 74AF260172;
	Sun, 20 Dec 2026 09:05:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757539;
	b=kOPAG8TnaXLUur2lCEqcuiAkqOMHZYQK6qmSFwvJ58m1aIIB1RypCaQs23zL2KKiA6ev
	 bgEoM7wFW1IGIYhJMIIxDVn7pfOeYk0+sVxt76l5gQPM6L3YLJPbL7KBpkjHHNzT4cav5
	 is5i/Tj4nSKCLU/GuwFn2b4SEwa7/aXXhPkb/9yRzCJHHspXqAafYpQaSRkxRXSZrnZfr
	 IBpSlhg+0Yf5Mdq3KHLit5GzMIHVvYAu6/I4MnzY/gPTmcz096lOPAChBk9H7ihAA+6Lb
	 YkKktUn2O5VJLlMotSQpOn+44xKkZhKMS9SvMzcxe0jxkoItPr66UScBFuI5Eqf1OFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757539;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MdKfydRvNqDHRYEbvmyANgErQFppnT6lGxuo7W6SbAA=;
	b=owD7YqM/ONZNWmfv+fl5XmSV3rVlFXmNM/DzwXVrEJkIocLJL0asP/XY+c7tlxjT8oOt
	 Bx1DfRVdjrhajCNC58AJ/5ZoUH/DfJ0BH1GCzI8lDKOBARPau6xggiPW4ed+Gq/FpmyuG
	 pSJElYZkpn0og/TKoUgyvVxcvAWqbHIs4M1a9ioka7XVg+ciD5qtdSaPWPHhCGsM1rUf8
	 p2vRVc1BETYqwrvj8ma5Q84SPOCX1TkQlDXSkRaG0xkCbmC2aleiVg7X8ZukkHyDsVO/W
	 3nyaY4E3cOPx11MvCcHUdExXDhSM9szaSnQVQcT/5d6Kaf0QmOS+O7Hs6Bv79yTJY/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 85B9D1F000E8;
	Sun, 20 Dec 2026 09:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757539;
	bh=MdKfydRvNqDHRYEbvmyANgErQFppnT6lGxuo7W6SbAA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lU976JOUXbTfzOO7X6JLv+aBBSo8NqxVHHklTzp0CTsSCODujaJFuy62Es912Y7LD
	 sbJZwtoujv2/PnEk22Ktz4TcHe1FhGtA76HyzdwkLNbrTgMj+DqJtC+cCP1UIq1Tws
	 9LUXnbO1EPqdL3g6T1D+Epey/V5AeT7crlZLXozF3IGbtd4jF7f5TanDt0BJpA5xY0
	 3E9HQLjKZI260uY1NqQp4vLSEkAtVcH74ncezvFnQXrKr6yZynDwx0ALiQL9T9+YD1
	 vNK5OhzkV9aaVIG8iWu1DcsLzqEorg3irhDUXWTjFt3EBXyafZ+rnJ2HZdreihYkx6
	 OFYPJRK+j7nkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 128D055C0B;
	Sun, 20 Dec 2026 09:05:35 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:05:34 +0000
Subject: [PATCH 1/4] dt-bindings: clock: exynos7: Add FSYS0 USB host and
 HSIC IDs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-1-42e5517ef001@gmail.com>
References: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com>
In-Reply-To: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com>
To: robh@kernel.org, jbrunet+clk@baylibre.com, krzk+dt@kernel.org, 
 vkoul@kernel.org, sboyd@kernel.org, s.nawrocki@samsung.com, 
 cw00.choi@samsung.com, conor+dt@kernel.org, bmasney+clk@redhat.com, 
 peter.griffin@linaro.org
Cc: neil.armstrong@linaro.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, m.szyprowski@samsung.com, 
 alim.akhtar@samsung.com, linux-clk@vger.kernel.org, mani@kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757533; l=1203;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=CjlfSPiu6+60WrEvQxksy31AztFYMaE5XJ2oRYsc2wM=;
 b=v5y8SQYBFASZVDqxM7rZqkA2YLclIhDCqh1w2CLO2+t2o7JAzfYGLAvK5Uo4itzD7kh+ilf7X
 q4OYLUk4ymCALZ5/YX4/sOEcSFHjYeYkDY91JYcp0+fFIuGqyBMFkZa
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: jiangtianyou189@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Append the HSIC PLL, USB host and bridge gates, both PHY user clocks and
the 48 MHz, 480 MHz and reference outputs. Keep the existing USB3 and
MMC clock indices stable.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 include/dt-bindings/clock/exynos7-clk.h | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/include/dt-bindings/clock/exynos7-clk.h b/include/dt-bindings/clock/exynos7-clk.h
index fce33c7..79fddc2 100644
--- a/include/dt-bindings/clock/exynos7-clk.h
+++ b/include/dt-bindings/clock/exynos7-clk.h
@@ -138,7 +138,18 @@
 #define OSCCLK_PHY_CLKOUT_USB30_PHY		8
 #define ACLK_PDMA0			9
 #define ACLK_PDMA1			10
-#define FSYS0_NR_CLK			11
+/* USB 2.0 host and HSIC */
+#define FOUT_HSIC_PLL			11
+#define ACLK_AHB_USBHS			12
+#define ACLK_AHB2AXI_USBHS		13
+#define ACLK_AXIUS_USBHS_FSYS0X		14
+#define ACLK_USBHOST20			15
+#define PHYCLK_USBHOST20_FREECLK_HSIC1_USER	16
+#define PHYCLK_USBHOST20_PHYCLOCK_HSIC1_USER	17
+#define SCLK_USBHOST20_48M		18
+#define SCLK_USBHOST20_HSIC_480M	19
+#define OSCCLK_PHY_CLKOUT_USB20_HSIC_PHY	20
+#define FSYS0_NR_CLK			21
 
 /* FSYS1 */
 #define ACLK_MMC1			1

-- 
2.56.1



