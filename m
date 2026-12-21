Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1E7606A680
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 00:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t2oS3GID;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyJ6Nier
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GdvwrBVeu3/ZPSGSArXLz6VqxL4Evtok88N7So31Q1Y=; b=t2oS3GIDWn+lWdrKhW/2HpAEhs
	Tu2JMy19/rc0REBHV5fWO4CF987G7kH7GmWQSqBgOjm4KHipI5gue4aeI1MaXdoDkfuHk64rV+DfP
	U8V1KbERNScFC0NREkUcFCWHQNTGxy26eLreQta8chqvzK/k2a1gFjKFhao3pnY1enU8La+N2eLoA
	bHZUZ+1vQgXsz9+tKu3IeoccklxqhRoly4bpQ7IeMvyCewOHRbs2zkWARoyPxl4P3Wwv0XdkVRHhC
	hlpYCt7lFfj9s3iiOWr62B9ZAs40ouVTI2Vr6pk5/0KDKU2EW8drQJF1+BQrGIpuTwdql8vc8EXc6
	b22rSNUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRMd-00000006yjk-1cOY;
	Mon, 21 Dec 2026 00:34:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRMc-00000006yik-1CPA
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 00:34:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B179340C1B;
	Mon, 21 Dec 2026 00:34:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813293;
	b=hGKGTJJVMxkP3+wVwl4oaGEKWZhmbSzgSKicjHS63DEnQxQNhnY8a1HErPOoOVjejdIJ
	 oLas2VgQYHWqJPEwHWy2agmhqEsrnlMoLh09jEArfX59bwY6rRmeo19uRjD9eIfdgu9Xn
	 oOyegn5AsuS8uYE4T2gS2oGseU0rJqxaadf0R3Wpr8ccO43MEkQM/vR6ef47mMzva59ue
	 JjWK1wPyw8H7cNg6AMnT8p2YzBcGG1YB18GupheeFdD95Ab7FdfDYeqv2OT+6lWR5zP6S
	 1X+RzjrXEk3nM9YQoznKehNQuKEq5z3yVA4cRMf+lHvHH+btst/hzWMOFYVqPRovdgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813293;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GdvwrBVeu3/ZPSGSArXLz6VqxL4Evtok88N7So31Q1Y=;
	b=wM5o/BGfinGEtrt1tjNA4fZV+bp4FAD0F00fe9Hzx4RVP/7/oRTSuTRmPxlfJjtKn3dn
	 P8wagUUyiDQKuFdRkz2iN1HSxsbpxAtXgTHUIf3wuEHIud2jmdvhCVyifMzMmsjtvUR1A
	 3dgOxw/yXDGcnOB9JbPTfZppEym5F+l4gCQeYH8iWcnCdZ74zOdnQn93sOQtcHfC4Yhkc
	 owesjKCmqCab+H8z2t+GQSaMELLVZO9QH2netzn2SseRBkrxQ+MDqF+OCgWP9VPUY6R+d
	 ld3hUGsoEEgoPB5LL2xuT027TjOK1ecdoxdu5dVsbIoZmacGQi1UPP0FDOfvIASJACQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ED5651F000DD;
	Mon, 21 Dec 2026 00:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813293;
	bh=GdvwrBVeu3/ZPSGSArXLz6VqxL4Evtok88N7So31Q1Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kyJ6NiersstqmbXLmWz22h1cm/DPJwK6nfr/m5yUjARFCvBGNR8INsT0YmqiU7fzv
	 It+S9ej3O9/O84APTAT73aGCutPLRUHyAVzK5dZKAiBshngNO6XYU2/k860m0BDyFF
	 7Q1H2i6xofCKr14rIIhsaDjzFi77WCjR/F0zdE1Z+04lEJ55+PLyvT51V8k2IT58vo
	 DcwmW6at9o229vriUAIwMLboWOoXUWOkxiFA1p7wuyW4/SNd3Imm5aai2JwN9uIRdF
	 wNiZDyVAP46bDX+EURJb2YvYOb4UShFq+P3yG3zYKepRpKprCLRyR5y8DfR8bp+k8n
	 ytS2O7IdUOWqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7725F55E4E;
	Mon, 21 Dec 2026 00:34:52 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 00:34:52 +0000
Subject: [PATCH v3 3/4] dt-bindings: clock: exynos7: Add MCT, AUD UART and
 SRAM clock IDs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-clk-exynos7-peric-mct-aud-v3-3-b3c769a3b702@gmail.com>
References: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
In-Reply-To: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
To: jbrunet+clk@baylibre.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
 bmasney+clk@redhat.com, robh@kernel.org, peter.griffin@linaro.org, 
 krzk@kernel.org, cw00.choi@samsung.com, conor+dt@kernel.org
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, alim.akhtar@samsung.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813290; l=1127;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=2FtXNQG/gbPCcC+mctetdJWB+irNQ9dpmYYxFp7oyow=;
 b=laq0PC5ZdNjkgOR/P6g3OHpnrb8dVMmjXqjaNLQvkwtW4pWuVCDYw9lmWM1q4NH0JxI9OttLS
 TzIT2njMtN0B2WOEOPOIfTkNkIMevJEl7I8sfZ69VrRZgJPN5/F6ObL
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



