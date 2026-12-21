Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A9760A6F5E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pFKiBtDF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=My2TxUFe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=brk/e893SiDwBJ1U20f5qsWz3iyC2iu7YqJhKS6bfkc=; b=pFKiBtDFyNYAcRc7Ki6lqlSVs+
	3FGiYp3AnJixr2qtEPpTn5x+4i2jQ3UIN3hV3EevsQxSeEe3Oz0+J/omvMQfi4dq90qTWVv0DcbC+
	BO8m6BlEMHqma3YzwG2S7CNLz75kdfc48FjQDqkGS8CMX4tD/m8JgQ8Sn6lfLfkgvWudpEP5zgUTb
	7M7qtlezliinXsM52jTvb6WcyXqFTvwvo6MvzezRNIs8LSnyNYrc79zIxszaJV181VN5MgW/4oUpZ
	fNIIRjP4kTkbWM/8bEPrZQMddnSyygorMS2TC25g1VrXYwRvvxmBdK+as2lHoQyLZTZOs+7iBERKJ
	jpleKS1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdQT-000000087gX-36QC;
	Mon, 21 Dec 2026 13:27:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdQC-000000087XM-0dyk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:27:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E0FC44228C;
	Mon, 21 Dec 2026 13:27:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859643;
	b=HNdkbJE5WmupyZ+PQ2pRhovf5c4lKCs8XcrB8gvKVzNE8Hxna5rfeEUlNr/5FbxqHxk3
	 i4ebWfts9TEOqN+yPBye1ztzjF1M97xFJeq415Cw49iLYdjHgrrVQYD1vmhbaacbL6eUy
	 Qx/zhzEOblKNZ/GeFh/6YVPCihpOAWzJWKIUmFj1XIB6ezg8gGYGunB3cVK4HEFOB/j3T
	 rqJeebhr0bbiAgmwYKrKhlLRXGk0oIQ1C7PSomTpzRMsonjr6qEmC7dDYlGHe9849YSFr
	 ks8oWO3X1daWF5l0T5R56vrGe0wzmCBh5TQqcSGFSHEWT10CRmFbrFU6id9dZ8FkDKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859643;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=brk/e893SiDwBJ1U20f5qsWz3iyC2iu7YqJhKS6bfkc=;
	b=03qairvaVKPTIJ8EIzr7RJm5TrJqINM+SrwigFhKkz6VOAYj8+AjGZ4SqRrH8O9fyE/Z
	 EFDUYQLqRN3rGPo3gdJZGx2rlZJhaBdiB9TD/0Mte9jlTZl6R9BSIahSjwS18s7bpG1tD
	 T8jjvESejobKgymrqF6EjMmwEG/3cBUTjS0RWEzpw0aAhtKWVtT4prwTGNoEGnOcaFGVP
	 XTVh1sm5LhAfIddrFONZFMhP7E6VsdSiEzGEq8qqcbeByhguaS3RbpUdRM7bQH9+BcsvN
	 8OUg52F/iDJ8hmEteCsbFXM9Vcf1t7SPnGfz2nzf4E+WThAu0Qw4o3hi+wl/3TmXDUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0067E1F000DD;
	Mon, 21 Dec 2026 13:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859643;
	bh=brk/e893SiDwBJ1U20f5qsWz3iyC2iu7YqJhKS6bfkc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=My2TxUFe0unW1lVXLO+LQrJfWuuXQ/e/PlrpZBCybNvEJcy4DjSdbVFVMKy0mpvr4
	 B7oQso7TBcxaoJ2XJ/rwA0VnNsO7bQNs+AdBeoTi275sSX6SRss0CHl/fslbbctrAI
	 yp9DbZfy4rOlzF+0OAFSOZOHZuovZ8KrM5+2MMaA5F7PjYJIed3FP5Wi5wbkoePWIw
	 9m0B0tYmqSW8PqFioU33SvutP+kP6tn3DSwEAY03a0O357jp6l0ZjTJPMQZDq062Kq
	 xzlwADBb57of+9CICMNT17N3nkAOh+u8NgTHDqV61uShEyLDLS/vUAo7hG64+6iYdI
	 RQuK6+OFSdLuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 814A156276;
	Mon, 21 Dec 2026 13:27:22 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 13:27:21 +0000
Subject: [PATCH v4 2/4] clk: samsung: exynos7: Keep the PERIS bus clock
 enabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-clk-exynos7-peric-mct-aud-v4-2-9de60e4c7917@gmail.com>
References: <20261221-clk-exynos7-peric-mct-aud-v4-0-9de60e4c7917@gmail.com>
In-Reply-To: <20261221-clk-exynos7-peric-mct-aud-v4-0-9de60e4c7917@gmail.com>
To: bmasney+clk@redhat.com, s.nawrocki@samsung.com, 
 jbrunet+clk@baylibre.com, krzk@kernel.org, conor+dt@kernel.org, 
 sboyd@kernel.org, cw00.choi@samsung.com, robh@kernel.org, 
 peter.griffin@linaro.org
Cc: linux-samsung-soc@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859639; l=1669;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=SR/38r+VotyszICo9dmIQTYxK6HrWj7lgnAlyVs7ETc=;
 b=eTs2IGAmSX59ZhkCE4/ZahaBPlkBvBErSSQWOnXqu6jlGKHlSvwoQweNwVJttJNyHDh4iQhrt
 VQiE2hSryI9CxYQVL1uW20n/I22C8eYF1cZ4ZUBq+YFh81P3pw8nkip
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index cea010e..cd86196 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -95,6 +95,7 @@ static const unsigned long topc_clk_regs[] __initconst = {
 	DIV_TOPC0,
 	DIV_TOPC1,
 	DIV_TOPC3,
+	ENABLE_ACLK_TOPC1,
 };
 
 static const struct samsung_mux_clock topc_mux_clks[] __initconst = {
@@ -159,8 +160,9 @@ static const struct samsung_gate_clock topc_gate_clks[] __initconst = {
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



