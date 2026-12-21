Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2752060A263A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 00:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IcQ0Qxwj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CzqCJkrW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vNJqRjK0f3zVHX/olCn0RDdf4B6eX3vX4SBP0afQTpM=; b=IcQ0Qxwj5TUC0y9qRUnDp+FK2v
	2pD7UkXAsdNgfTH/HOlDZCIf9pDTJCeZntU9ORSwrkhS33I6hEizId7V5nUYC1Wk3T7+Mc93ARbZR
	CgYQQmkBkZT3CVORITQx0zkNNSQ99ZefxYHwAetLSPoMNv5IzcZFnE1hZBo2qnaT/5isWGTx7nRnl
	27ster1YuxGZriMu0d4TSaHMC5vB5Xzd1HeasAHBbxO+nc3LezS9KaBWvedNNZBEBDK34qM/vAWbm
	XgMshufYQF09FIMBminRyqT/r6tMwM0k6Mm33U6Y9JV3SnB486BWSEPcrJTrWteE3t+P0+a/sCvli
	JPJsnZKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRMd-00000006yjP-0kpj;
	Mon, 21 Dec 2026 00:34:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRMb-00000006yif-3a7Q
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 00:34:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9465F4246D;
	Mon, 21 Dec 2026 00:34:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813293;
	b=ZUNaIYXFddLBcOCrT4pPZGsaMRVdI4gXUd4WsTYZvDTbWdiqfEMJ5mtdcLBNCFp4GRHu
	 NcITCRk3gZ37KxbOAOg410sFtqGHDCD/GjMD9BK7IhXFCTWtv7ljmcsNETx/vpPndbx9+
	 hGiNtH303hJ/v5B4nvfoCXQ+ExMUJrzNst4InTYLLMamPAkmkzEHDWBwZSDJg+SMtlJev
	 lz4khGykDDHBbApgDaFv4XTd4v25SBS0JTKDuYDdYoM0I0I9gXaUcHMOLFLDXFQ7vL24s
	 h4IWeQ7sHv8qy/WZAmp00r3blIhvZvRKDJdFbur19jxG5ecTxf2M84HpsLrcq6ryGDQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813293;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vNJqRjK0f3zVHX/olCn0RDdf4B6eX3vX4SBP0afQTpM=;
	b=VVE8n6cMXSEWL7SgIvTc0PC14J9R+R+beYgQwHVWAHb2m5ss+DbEApW0j7GWsOGYWr1T
	 8zbO+9RHRH4BZ89+yIPO5sUOjW58GZH8bO+1j7lNjOhHyj6Jyu1Bo222R9QAqj8msaLkK
	 NGGZdh//9Zlt5xHgK2DYAvgfmMMzb+ZCLQwG5znTXrRadw+P4fL8D9cQD1uSVrOkQOoYQ
	 yG1s5T266KYfGmGq1FLujFQHAmMcuZ0HRAHIyQBYveNzYABhLjB8aalKSFFmOve0cIWFS
	 DxYLOCVWHcv0HxaB5dMiUb8RE+tZEXKht9Dstv9eFTQaGfpkegWHHF4m6t/vG6UDRTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B28C91F000DC;
	Mon, 21 Dec 2026 00:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813293;
	bh=vNJqRjK0f3zVHX/olCn0RDdf4B6eX3vX4SBP0afQTpM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CzqCJkrWib3j03/Pmq30T0HM2eDsLCY9eUkWXv+avphjKlpweKUHaP50ogJ0VvZC0
	 zYSB2pgpGwGY8NCiqDFyhdaV4+UIFIACvITSOGbMl57YNpZrCH2J1rYvm5RQl7TIl0
	 yUdIq00IXoPd1PO2cbhC7lcREuHpF1HnW0cRxFRvTOTg6Ayw6EQ5zJo1Fld2ZJRMH5
	 TLomhurHrWjoXqX/mtblr51gv6hIkK3KreT0b2JTYwH4jCI/t1QDP9ibsmaphf0eho
	 Q2Y1ZymhnM5c0y7uRhiBUP0UjvKiOwRJlbad+zfjF5rSzlnDoqGghLCJdKz+94j0bx
	 qJqLZAzFHxDyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3EB4255E4A;
	Mon, 21 Dec 2026 00:34:52 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 00:34:51 +0000
Subject: [PATCH v3 2/4] clk: samsung: exynos7: Keep the PERIS bus clock
 enabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-clk-exynos7-peric-mct-aud-v3-2-b3c769a3b702@gmail.com>
References: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
In-Reply-To: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
To: jbrunet+clk@baylibre.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
 bmasney+clk@redhat.com, robh@kernel.org, peter.griffin@linaro.org, 
 krzk@kernel.org, cw00.choi@samsung.com, conor+dt@kernel.org
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, alim.akhtar@samsung.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813290; l=1669;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=vt2R4xmK+HcYF8dEEyvaGbHtn8cMZ7IbLXzhsje/usA=;
 b=NJfFJRqn7ndKq5RcT2IWis76RLgYsxPrUXRNg1UnvoRpF035hDUc3p42YInN51NhfM93MBGZF
 srMF9ngpji0DvU5yvRPLkP4UvDawcxLE4/TbLC7KlCcjuU7MitWx7qI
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

The TOPC gate feeding the PERIS user mux can be disabled when the
last peripheral clock is released. If the mux selects this input,
subsequent accesses to the CMU registers can hang. The gate can
also be disabled during unused clock cleanup.

Mark aclk_peris_66 critical and save its enable register across
suspend. This also protects boards using the original PERIS clocks
without any MCT consumer.

Fixes: 2cbb51574557 ("clk: samsung: exynos7: Adds missing clocks gates of CMU_TOPC")
Fixes: 6ce0f5cf11a1 ("clk: samsung: exynos7: Correct CMU_PERIS clocks names")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-exynos7.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index c3fd207..a9108ec 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -82,6 +82,7 @@ static const unsigned long topc_clk_regs[] __initconst = {
 	DIV_TOPC0,
 	DIV_TOPC1,
 	DIV_TOPC3,
+	ENABLE_ACLK_TOPC1,
 };
 
 static const struct samsung_mux_clock topc_mux_clks[] __initconst = {
@@ -146,8 +147,9 @@ static const struct samsung_gate_clock topc_gate_clks[] __initconst = {
 	GATE(ACLK_MSCL_532, "aclk_mscl_532", "dout_aclk_mscl_532",
 		ENABLE_ACLK_TOPC1, 20, 0, 0),
 
+	/* Keep the PERIS register bus accessible after the last user. */
 	GATE(ACLK_PERIS_66, "aclk_peris_66", "dout_aclk_peris_66",
-		ENABLE_ACLK_TOPC1, 24, 0, 0),
+		ENABLE_ACLK_TOPC1, 24, CLK_IS_CRITICAL, 0),
 
 	GATE(SCLK_AUD_PLL, "sclk_aud_pll", "dout_sclk_aud_pll",
 		ENABLE_SCLK_TOPC1, 20, 0, 0),

-- 
2.56.1



