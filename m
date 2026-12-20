Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96DBA606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 14:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aDCkotss;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJCw5KTe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6Du0Hdrx2HPFn1H3daRP4REnzvCZ8dg11dtz1ONyY3A=; b=aDCkotss6nrqc3vaq+DZGV8jCk
	mKREP8U8YVhGbaKYpLxE45Q5uBXcpPOwoibEmo/yq4eTZcyzlp1tNwG/tGBi8yBRZVYb9r1F2/zUw
	oORPX7a9Aw/xyyZ8S2OboInyD9Zfbv0GxEPwXA0ryBzWXE3izgweSE+Martap9pOOwwQJUjTLWKbr
	8mCk7ChM6TtgYV/amZYwADMkAJ6uAnuL4h9t6qP1ubISpWJ8DlvTDof7d0k9+dQRXmUJucJJy4KLo
	GYJcdXcolNhdV3G2GeVqPzdobPIrLtnWfoB4gK41QFBEjegljW7eH8fUPh3iSmzP6+9854+vKrh1n
	VNtuOI0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIIZ-00000006Nt4-1Bbz;
	Sun, 20 Dec 2026 14:54:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIIX-00000006NsZ-29kU
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 14:54:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DE684432DA;
	Sun, 20 Dec 2026 14:54:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797778444;
	b=LI3VmxOFcqPPXsaJfwziOwl/GjreDpuRnHVQ6cVWZ/QPJ4JUKnIdbBSiIRl2LNojfMwW
	 RUdmJyygeexgwzg6eRGHjZrcnphkvGmv8+neiGbT/Vi/ZiDkQmkAFJCo3/87z1B+Dcwn7
	 ZEYYUXLx9BoUGWNEwKT8N11FvKyUqoUkU+ytYFLHQPq61ADDJ3rzEoHGL98/Nq6/MCYO8
	 Shntqx++Yd8U5zmc4+s07JVuJcKxtQ3bLOhfW7p1vEh9zQZlr1yiXNeh1ztqRxnbh8qvg
	 X8Vc2grWwdWhYGYlOM2vUT3K8Ucwn77IshyX4x0EHhn3vmyYpSyZ93KKV0edJkoRVhA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797778444;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6Du0Hdrx2HPFn1H3daRP4REnzvCZ8dg11dtz1ONyY3A=;
	b=ccjLSyl2MIHGF2WsKW75H7Fjuo+x+JBLBniat+kJ9fAWMNonuLi60KHtmoD226W6hsFi
	 FdUESOXt6rzGEA2WvezZIEN99kNthQKiSjJQGKZwEY0u2/pp8ekec+9mPJmD46Qf54KOT
	 QHQc0m2JBwCyF97vu7nvY66MQGS1b2m+Gs0ir6RZdMxpDx8I4rRpPTZodYJI/0mNFJ+Ri
	 CJYWTg0ouiHZdSR1yoNFipPA8rS7TdBpvm5WjBvCATIsJ9tYh9/ncrrkJ4KIQlxVO4sRu
	 Jg4ip0jiqxszI8P5XEYQl8aVDAzjdy5eJGqXjWdHeJOZxX4Iv9kGw3agzTjfzhy7pMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 413D81F000DA;
	Sun, 20 Dec 2026 14:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778444;
	bh=6Du0Hdrx2HPFn1H3daRP4REnzvCZ8dg11dtz1ONyY3A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AJCw5KTeubyp0jTmJoZ517YZO5CiQkSBmdd8wjmwX1BtwSs3OCnuI42p2IcbkJiFq
	 VjfYGf12dsvdKs+fyr+8VPgjd36MSExfuI+v4yMlKLs7yx78KML8Oa6khGQoCfBMN5
	 qCsiDjj1ySaeK40x3F8VpX+GgRsV9ZdSS9CzDsWhsdusyP0l+D1AlRnwCTlVAvuv+c
	 OHTzQqGsxZ+HnsGh63ugbl+DLZpgLpyIZrza7Pz/ccGJSjeifn9ScWnyiijMh544YU
	 AtEd118ray7km7bUCE3Q/SekLsCa0Eh5u/FrxpS9vZkDeKVa9e8Ank+VRCA3Hg2DQL
	 bNFFNl3EzqkbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C030A55CEE;
	Sun, 20 Dec 2026 14:54:03 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 14:54:02 +0000
Subject: [PATCH v2 1/3] clk: samsung: exynos7: Keep the PERIC bus clocks
 enabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-clk-exynos7-peric-mct-aud-v2-1-391eae0b2f32@gmail.com>
References: <20261220-clk-exynos7-peric-mct-aud-v2-0-391eae0b2f32@gmail.com>
In-Reply-To: <20261220-clk-exynos7-peric-mct-aud-v2-0-391eae0b2f32@gmail.com>
To: cw00.choi@samsung.com, krzk@kernel.org, sboyd@kernel.org, 
 s.nawrocki@samsung.com, conor+dt@kernel.org, bmasney+clk@redhat.com, 
 jbrunet+clk@baylibre.com, robh@kernel.org, peter.griffin@linaro.org
Cc: devicetree@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797778441; l=2136;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=6qXo92+qwMHE4ytN+ROvuHtRn0PGsWfs7hfw4uzuLGg=;
 b=KxzY7hl5yiJ6Gi7gkmT7mDkT14Ir78+1oX8CU/X8zseAX+wk3hYHQvntTOWJUsAx/h2sBJqbe
 bZ+58+AJv4LAgrjVNX8S9HQh9hsVTSN0lig4pRFRwFqUOsVUJOZV7dw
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

When a PERIC user mux selects its bus clock, releasing the last
peripheral clock (for example, when suspending a UART or I2C controller)
can propagate a disable to aclk_peric0_66 or aclk_peric1_66. The next
register access to that CMU can then hang. Skipping unused clock cleanup
alone does not prevent this last-user transition.

Keep both TOP0 gates critical, retaining rate propagation as for the
other bus clocks. Include their enable register in the TOP0 sleep state
so a restore also covers the two gates.

Fixes: 3f54fb1e09da ("clk: samsung: exynos7: Correct CMU_PERIC0 clocks names")
Fixes: 33b8b739ef5e ("clk: samsung: exynos7: Correct CMU_PERIC1 clocks names")

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-exynos7.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index fe0fa5b..c3fd207 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -264,6 +264,7 @@ static const unsigned long top0_clk_regs[] __initconst = {
 	DIV_TOP0_PERIC1,
 	DIV_TOP0_PERIC2,
 	DIV_TOP0_PERIC3,
+	ENABLE_ACLK_TOP03,
 	ENABLE_SCLK_TOP0_PERIC0,
 	ENABLE_SCLK_TOP0_PERIC1,
 	ENABLE_SCLK_TOP0_PERIC2,
@@ -334,10 +335,16 @@ static const struct samsung_div_clock top0_div_clks[] __initconst = {
 };
 
 static const struct samsung_gate_clock top0_gate_clks[] __initconst = {
+	/*
+	 * These clocks are required for CMU_PERIC0/1 register access.
+	 * Keep them enabled until runtime PM can manage these CMUs.
+	 */
 	GATE(CLK_ACLK_PERIC0_66, "aclk_peric0_66", "dout_aclk_peric0_66",
-		ENABLE_ACLK_TOP03, 20, CLK_SET_RATE_PARENT, 0),
+		ENABLE_ACLK_TOP03, 20, CLK_SET_RATE_PARENT |
+		CLK_IS_CRITICAL, 0),
 	GATE(CLK_ACLK_PERIC1_66, "aclk_peric1_66", "dout_aclk_peric1_66",
-		ENABLE_ACLK_TOP03, 12, CLK_SET_RATE_PARENT, 0),
+		ENABLE_ACLK_TOP03, 12, CLK_SET_RATE_PARENT |
+		CLK_IS_CRITICAL, 0),
 
 	GATE(CLK_SCLK_SPDIF, "sclk_spdif", "dout_sclk_spdif",
 		ENABLE_SCLK_TOP0_PERIC0, 4, CLK_SET_RATE_PARENT, 0),

-- 
2.56.1



