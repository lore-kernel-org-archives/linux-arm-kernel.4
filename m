Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AAD160A383C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 14:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AzC+aNtP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZdIhBuG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GdvwrBVeu3/ZPSGSArXLz6VqxL4Evtok88N7So31Q1Y=; b=AzC+aNtPpw/ExUFvA+k6ucfQup
	UCYN0ZMVfuZlWq2OAD7cX20TJWD+g6O+U8xcyvftijy74O4a/hnDH5RQSrZv6qOF6Og8fmAPklW9j
	kJ+vGH5Z5pvjXVvHgzPKYAl3VHTg2wD/MhysS0Cq2IrXoqjkTTc9MqNQT5DoFDR/kZHMR3cZaYX9E
	siI8lkqe+JXatWsxOekJBFK4zLa1okeNY4zstz20P+TkWwOzIXUlybi9rC7nG2EU2AUikYgqkK06T
	3j99froaMlezUpsgcg2O4xRwLJ3Tb1ZLR9wKjQzlxgmFwAl16g4VJF28vQ/zP6BFwy+4neG3SImL9
	gBW64Ffg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIIt-00000006O0U-2I8A;
	Sun, 20 Dec 2026 14:54:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIIY-00000006Nsl-1DnY
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 14:54:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 716EF61438;
	Sun, 20 Dec 2026 14:54:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797778445;
	b=DFvXerk8VJHoYPmUkcw4m4GVyySCxqUEeMcQakuGcA4Wrp8oyPeYx3BvMgDPxx/yoap3
	 4vnK74OCE0n1W8wvQQB4KJ6bS3WSXWnPf3o42ADFu6JoXg2xACgEhWARUVYCpyz+0ptxE
	 StfqdsoDV+mDW81zONP4OC4i0kqzTsPfyqJEUY718CjGAecWDFF/RtHGsobUwQpSAEtic
	 SGTDI1RjjvZXqrmCd9LT+et5SuSpy81JYuYw6MU7Cacx+uA+MKxub6h0yFL+MQFiyQf8c
	 RFGG7XG6fxaaQikH3mp5XrFgQFO3TYzqzFrEkdlN8vMMxwF+I7/0T7j9Wx0g3tuJE4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797778445;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GdvwrBVeu3/ZPSGSArXLz6VqxL4Evtok88N7So31Q1Y=;
	b=nq4ACRQnTCeHsnuQGfvhWcTmUE4UywGBQ215xqNbGTTy5c/eWG9wi4mRlte2xCUXox4s
	 Cg2Sl9/EktU9NXscc3M9Y2PUKsP4OJpGaNmWZoG56xSdf7K66VHr82VrwRLQ9sPaWaPYL
	 82M/uvaS9IXlqLcpqqYzoIXKQf/kMRDOTqG0GgVMSufGW88nbkNks0gtmHiPW6q8zx9Gx
	 FOe7UqhkEgyETMVdgHhkGTdtYIORfJuBX8P05msCSTyO+mhW9J9etPnGwU+2rH0dCjjSB
	 t7xoOeEla+EeH4OKyAyVEXDmqGGXDpLS+pNwnjVYephACiuIXj2lpQ+p7zvcME03BdA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 84C9D1F000DB;
	Sun, 20 Dec 2026 14:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778445;
	bh=GdvwrBVeu3/ZPSGSArXLz6VqxL4Evtok88N7So31Q1Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CZdIhBuGT+O5unH2DpZbdBGTEMDfgcUNsyuBjdsdvRp7CwADd2bwcAwIe2cHV0i+r
	 SHsqIfGkiGDkrYlOKo1EMnUi7so9t3LddS65k4g7nKsSOYZffGv4MriYH6z+8PsCPS
	 Ss5O456GG20f10c1NLwbTi3JrXt2fo0bIWah01W8rBFQ2LM9uXu2cmeZEAqCV+kSuB
	 ldkQnZSM29iTdIe0JOoZi5T+0vv5OjPyxqnVBb8Mf0r1mLhcUxR6DmZVSFdxLozt7C
	 c0YyXO05tgCm3HcVNx9pYpxv9Yu02U1tzunxTLV4F8KKAE8Pzty0ujXydl0OagHU1K
	 fI0mrLOacx+tA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0F69155CFA;
	Sun, 20 Dec 2026 14:54:04 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 14:54:03 +0000
Subject: [PATCH v2 2/3] dt-bindings: clock: exynos7: Add MCT, AUD UART and
 SRAM clock IDs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-clk-exynos7-peric-mct-aud-v2-2-391eae0b2f32@gmail.com>
References: <20261220-clk-exynos7-peric-mct-aud-v2-0-391eae0b2f32@gmail.com>
In-Reply-To: <20261220-clk-exynos7-peric-mct-aud-v2-0-391eae0b2f32@gmail.com>
To: cw00.choi@samsung.com, krzk@kernel.org, sboyd@kernel.org, 
 s.nawrocki@samsung.com, conor+dt@kernel.org, bmasney+clk@redhat.com, 
 jbrunet+clk@baylibre.com, robh@kernel.org, peter.griffin@linaro.org
Cc: devicetree@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797778441; l=1127;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=2FtXNQG/gbPCcC+mctetdJWB+irNQ9dpmYYxFp7oyow=;
 b=Kr4UqQGZFuWiEb6jr1Zbmp8L9JZxSw6RKSwbqOonKwe+QGRuy0twX0cE5Ccd+olOjMacDMbak
 StndGtnP6B8C2wcZyhsyoc0SytXxV4GGvz0ZIO8aVPEqRHuylwfDkcH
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

Append identifiers for the PERIS MCT gate, the AUD UART bus and serial
clocks and the audio SRAM controller. LPASS needs the SRAM clock
alongside the existing audio DMA clock for reset. Keep all previously
published IDs unchanged.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 include/dt-bindings/clock/exynos7-clk.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/dt-bindings/clock/exynos7-clk.h b/include/dt-bindings/clock/exynos7-clk.h
index fce33c7..630c32c 100644
--- a/include/dt-bindings/clock/exynos7-clk.h
+++ b/include/dt-bindings/clock/exynos7-clk.h
@@ -125,6 +125,8 @@
 #define PCLK_WDT			3
 #define PCLK_TMU			4
 #define SCLK_TMU			5
+#define PCLK_MCT			6
+/* Legacy count retained for source compatibility. */
 #define PERIS_NR_CLK			6
 
 /* FSYS0 */
@@ -200,5 +202,9 @@
 #define PCLK_I2S			3
 #define PCLK_PCM			4
 #define ACLK_ADMA			5
+#define PCLK_UART			6
+#define SCLK_UART			7
+#define ACLK_SRAMC			8
+/* Legacy count retained for source compatibility. */
 #define AUD_NR_CLK			6
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS7_H */

-- 
2.56.1



