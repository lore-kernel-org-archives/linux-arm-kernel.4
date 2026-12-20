Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D34460A2625
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 14:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JlCZVK04;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IoI2uKt/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AHOpU13d/r3pcm2gMmxHNHWHepoT9bAMZkEEFz1COFg=; b=JlCZVK04XwZwJjjTpPPxXgkXZ1
	zpw+07zOA+5y+xQ+8at84VOmcnCnqcNRJ+dLPfe0MpxKpSjkvj5evAPCGFmSIhxQjJ2LnV+XLwXg9
	jxQOuaelqVElh04IEkNhtjbFemCU0dKTQ7gFICjrnXNov0BSW3JRJ/8KglmZkFrvxVE77MtoblQaO
	800TLbqGOvt5cQoMmX6sx2azeNpX9JQ+nUUYnT9WkMUgRLqMjfPpkSauA3UD/m9z2/bhbfF9ReKGW
	4jQvO+jwJXeAdwthbSiYATKjfHNjVmpi8JrUzkMBdmmIcJDq8992ie0RdQ6vfUa9noza1U7ZwI1Zs
	f9RmHWAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIJ9-00000006O9w-2sb8;
	Sun, 20 Dec 2026 14:54:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIJ7-00000006O80-3jy2;
	Sun, 20 Dec 2026 14:54:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A10DC43C67;
	Sun, 20 Dec 2026 14:54:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797778481;
	b=VK9SaSp1Tgp4HoSEvkdstl7vGDl//AFnquioEXVAoh9D4O5ySqR9JcZhIUPcrwkevR7A
	 p0jiTT16jcMrxuAmqXtNHYMbPuRlvWncwQy42nEvnP9bEjjLYMhJqzLCVouYEK4QmggxY
	 T4RdznV7zAo5fiAQgjmlfZ9lakYvQbSPOCZ7lUseI9SRpM7qnYy3t56jB+u8sgEAxLC4C
	 aFhsoqRhxCp4COTvabQ4SIZwPu1wBRDgQBBOyGwJ+3QA3Y09amV7EqoMnT6QMSFlkX299
	 k91z25A4ktHrAXeJdtwYQi/HLYkC2pUwf9KPShcPV98Aw0A62z8jEip8jRjhCd4jLcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797778481;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AHOpU13d/r3pcm2gMmxHNHWHepoT9bAMZkEEFz1COFg=;
	b=FbFQ+XQ07szhY+pZir/Zvo72YwHq6I5qchHlaaFnPxsdX6pNchZValxc8HNusvo4hQJh
	 on5k60mieCzICxJdedHsceQ9ysOKCoaXE/INFPn0xbUNfypsH3AP7FSXGQnMIga2ntRiy
	 rSmYvfpIVXEkFOSG7y7TqbelnKcYT4WmunK9qA+7RsLcKRuIL2knPEoBbYzifU6s/EoLQ
	 Lo4ukBN9lLXOUsy4iBs2B6ClJMPhhB1xUlU7GkpZL1/VK0cSyJk5wqafGWmyH51Atdix1
	 ZjQN8bzn4hHcA7hmw4Xt312PJMI1/dhusYyItjGfTHNKrEfmumSLV4bbNhKMA9JXhRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0FC391F000D9;
	Sun, 20 Dec 2026 14:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778481;
	bh=AHOpU13d/r3pcm2gMmxHNHWHepoT9bAMZkEEFz1COFg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IoI2uKt/XeO/nmoz9CyGyHcPrm/+DCpVSvz4LDlaCuRCFbmVfoIHOR8nJykxeaeDJ
	 owEO1KFIhDjLCG6og7aTmO52SDeepWtXd0vZGd8IhIk/E1ZtfLnv2SsYU2lVeAk/hz
	 sUNR5IiE/aDtc5iziseyvKaQM4H3g2GcaL2bCjO578UKnDCeHTxsSoVSXWO/vCrTXE
	 bPiGkyOCPp/cl1zJwzmsVJOKNU1S3xbNwODAy4nKMuZKehKUikpp7zJoeLgkE90trU
	 ki+83V6ilKA9TCbYAaBX5cvX3IlvHjvxAs6kqthAKcujZ8ryzp3CZsI+b3Iux5AvF2
	 wrDtRqaJ5LVVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9524F55D1F;
	Sun, 20 Dec 2026 14:54:40 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 14:54:39 +0000
Subject: [PATCH v2 1/4] dt-bindings: clock: exynos7: Add FSYS0 USB host and
 HSIC IDs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-1-54976033741d@gmail.com>
References: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com>
In-Reply-To: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com>
To: jbrunet+clk@baylibre.com, robh@kernel.org, peter.griffin@linaro.org, 
 bmasney+clk@redhat.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
 vkoul@kernel.org, conor+dt@kernel.org, krzk+dt@kernel.org, 
 cw00.choi@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, 
 linux-clk@vger.kernel.org, m.szyprowski@samsung.com, 
 devicetree@vger.kernel.org, alim.akhtar@samsung.com, mani@kernel.org, 
 neil.armstrong@linaro.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797778479; l=1191;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=QrdX4SRkI1NIl4dFER7O895KRczkK9uH1ShxhUOWhoc=;
 b=aOPGDJkREA+KDROlRISGHzV35oJT+E8HL3N92TOXW8XiZLhzZIzFgdR+wmrVNogUbBHYvYz0n
 X3KISO1HssfAGzTyF7cQL2fD7wq+Kc8mMrIWEgIE6ZG1GVAsvWa0cUR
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
 include/dt-bindings/clock/exynos7-clk.h | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/include/dt-bindings/clock/exynos7-clk.h b/include/dt-bindings/clock/exynos7-clk.h
index fce33c7..1e61088 100644
--- a/include/dt-bindings/clock/exynos7-clk.h
+++ b/include/dt-bindings/clock/exynos7-clk.h
@@ -138,6 +138,18 @@
 #define OSCCLK_PHY_CLKOUT_USB30_PHY		8
 #define ACLK_PDMA0			9
 #define ACLK_PDMA1			10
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
+/* Legacy count retained for source compatibility. */
 #define FSYS0_NR_CLK			11
 
 /* FSYS1 */

-- 
2.56.1



