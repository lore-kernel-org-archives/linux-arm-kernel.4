Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78B0606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 11:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dif4JqL2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbgmN9oO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PX3MMZQYo/+aabygb4yjw8K71Tgp22k0IJnQ4PbPN1Y=; b=dif4JqL2/OCQiZxrBgCnPnt7U9
	x8HVNy5/tsacOPFlNeEwHbJdt+t2bOKxnzGxS54ezQu6m41sdOfvDDsqgEaiAOCqfHxFN4bka+RZY
	rSX1+GJo2SmE5RF8w0reM8qP3GstqiuA9T5XDY8rl+xWWswFfIuPnRhqMRNPetvaP2z3F6iudW9Uj
	9Cny4GpoHlRabiGJ6G5E3eLCTJLFOKWP2GfvOUzu4OjPaVqAbi5Nm9IDxbyfpo1O2eKKlCpkLyg1X
	VjIvfyQQvMWj/LLlNV5rcbns5STVHvTh2dx/mMu9DE3Z4Nqf864Vyj4ITCq+QLgghJDzepc5mFDGK
	1v4D3Oww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQHR-0000000HOju-3RdE;
	Sat, 26 Dec 2026 11:49:45 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQHO-0000000HOhy-3tge
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 11:49:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AE6F54348D;
	Sat, 26 Dec 2026 11:49:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285782;
	b=StjJKyVS5o/WPIDlVzo2lIiyZtwNiMR7tnSu6YWicn0+6XHJRb7L7YA67kPL5betiqlR
	 +MneO3eDm33a73RqSZJt22VosCObho6obvW6MbXjwNOCwUPya6M+p8AO3+ntGFnbq+5NC
	 pERcC3FQAq+tIBR/d3eM+kE6rqBDOo16Y5OH8AqWekfJYxni9dDbvbOSqRQPruuubLdkh
	 ojXHqaWJXlMGWosdYIv3mAzqpVPrDaEs8sslIZpgjeOsvmCV7radpZxkXFF/gSgujGYlo
	 Cr4+xwTGZuNroLYGjG+1kzbR8mY/R3YGLaQ3llgSunNn8A0Q7uCZNwakK6FFAuHOkPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285782;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PX3MMZQYo/+aabygb4yjw8K71Tgp22k0IJnQ4PbPN1Y=;
	b=jlOu0sOcnK72ZbD7SZgJ6QGjBD34jzERq32MFKd0PaFATdW+l6rrM+zAl8V0csVJzRz9
	 hAU8MBT3iLCHgTxKuMuLjH+5VARI4RgMlsmU7DWGkMT2g4SGNeuD791v3koxIcmVsPzRH
	 y8D0HfXrFpoI/AQfPKB7e8DL2/s/op5bRYCFNPgOC2Udso9fUJFxAbnpYz0/N013u+kZf
	 Kyj/tDSY7+17HIP74wa+mgkE4pBsn/DcTXzGKl5yhH6Fz8mBWffAIHf7fCWFfKmrLV5pH
	 ofOQQ1/welAXQTK0/xUq+4gBZwA3iN6t2nPQaWJeknJBEuemaScBLyTRvAmJKtn621g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 14F141F000E4;
	Sat, 26 Dec 2026 11:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285782;
	bh=PX3MMZQYo/+aabygb4yjw8K71Tgp22k0IJnQ4PbPN1Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nbgmN9oOk4MZr+dppMEBbi8xgo/AzP7XN1y66SWcfiGWwTQf3yOXTXoqKGiug/d7f
	 k730bIWO6qS75pHoN3IfDJ8Nuv7a4z2l2VKB3+FFu91WLyAd8d3NLtIPOaKTVQyLaE
	 /gBPm1SGtaciLJIOTjMggSU6LU4fJ3aQnYwgAgAS1UTjKJWAzlfjny1gfzkc3M5g1O
	 w+X2t60ZZ/WYCTgISlDW3aIbXYMmv4Y7mZQbD/y918MoZgsCYM6No3KuIiI5IPXROc
	 5LNsSnXl1UC+G5yd+3gggOMCmPZvhydRfcGcD3PljVzo7Uprmxs59B1fS3S++VEwnl
	 TG1EP1RUGyU9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 968B357C85;
	Sat, 26 Dec 2026 11:49:41 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:49:42 +0000
Subject: [PATCH v5 3/4] dt-bindings: clock: exynos7: Add MCT, AUD UART and
 SRAM clock IDs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-clk-exynos7-peric-mct-aud-v5-3-7487c87b6e8a@gmail.com>
References: <20261226-clk-exynos7-peric-mct-aud-v5-0-7487c87b6e8a@gmail.com>
In-Reply-To: <20261226-clk-exynos7-peric-mct-aud-v5-0-7487c87b6e8a@gmail.com>
To: krzk@kernel.org, conor+dt@kernel.org, s.nawrocki@samsung.com, 
 peter.griffin@linaro.org, cw00.choi@samsung.com, bmasney+clk@redhat.com, 
 robh@kernel.org, sboyd@kernel.org, jbrunet+clk@baylibre.com
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285779; l=995;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=m1hH5btnz/8KYcA5Oke1zFbyskQIL+zPqsH43wnHEN8=;
 b=3aqTXHQ8qmFkTUbyIU1dBjMARR+7C7EJrLmJoxFFyvdNkuUgLo8DdTYC/4GM6rAa2vwDtPMtd
 +Gj+2lxe2Y7C+sy7VzRDVrHWeJewa9Fnl3WodrdFDDSRf4vv3Xu7GU5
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Append identifiers for the PERIS MCT gate, the AUD UART bus and serial
clocks and the audio SRAM controller. LPASS needs the SRAM clock
alongside the existing audio DMA clock for reset.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 include/dt-bindings/clock/exynos7-clk.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/dt-bindings/clock/exynos7-clk.h b/include/dt-bindings/clock/exynos7-clk.h
index fd13247..9be7716 100644
--- a/include/dt-bindings/clock/exynos7-clk.h
+++ b/include/dt-bindings/clock/exynos7-clk.h
@@ -119,6 +119,7 @@
 #define PCLK_WDT			3
 #define PCLK_TMU			4
 #define SCLK_TMU			5
+#define PCLK_MCT			6
 
 /* FSYS0 */
 #define ACLK_MMC2			1
@@ -190,5 +191,8 @@
 #define PCLK_I2S			3
 #define PCLK_PCM			4
 #define ACLK_ADMA			5
+#define PCLK_UART			6
+#define SCLK_UART			7
+#define ACLK_SRAMC			8
 
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS7_H */

-- 
2.98.0



