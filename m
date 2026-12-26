Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839B9606A331
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 11:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f7xzMNPH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goc8+Kab
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ppE/qUp7viQUEGPG5QbE4JhinEe+sS+Gn5MzcXqFcN0=; b=f7xzMNPHwvLOyAPgwq0PZI8Xhn
	JSNshrInbDFrb+EG0pbpbxr7x8bXqYbACrJCPI/oXZgHX+upi80sOaVj0z2L2NuQmwT2+/0c+w8q/
	IYOB6fBapO1iC+fWPIycB+5S+cRmbg7bebUwe3KW04cWheTe5mIW8WqmtZh2GoxIBRLMvl6NhQAdc
	W04iR54OWa0NFnE6u4uSD7aM9CblyqP/Ecir05M+GOgkWfSbPZ8lrg+LOcYFv8xRpdn1cY8fRpLpS
	gFVJriW61XxpQsZnoOgESWiRj15XcEBAXfTi53PBL8NR2IgElZiTP7t32nRZoUcvATIV17xO6WgtM
	cEf3uKoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQHR-0000000HOjI-1u5U;
	Sat, 26 Dec 2026 11:49:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQHO-0000000HOhk-2BPO
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 11:49:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3B6F244492;
	Sat, 26 Dec 2026 11:49:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285782;
	b=UtOno0RKuRVwqmMQGXBPAOMStUoUT/BO4iUTbqDb82bnFPoon92sfNGtBdWpyTuWHDLk
	 +Nw5G5R6M9pBO8CFJl2AXHbTiN98R/4+wjNszfWZ8vH2XNcX9ZiqBihcnQ/ZyJv9RlGJ8
	 eYci6nHIndV4WnDeAX8i9W7X0u4HUK+7lYofJ3GMpOvjs3EDXCcn4TwVE1LOnnLQGJONk
	 DB++IRIibrhhaCtPIbggjNTzOSxVQWrOn0R2Sjo/zgUjcOJeUyDO/E/EaoGjKob4j4eLA
	 yb2SUeMszx+5EodtWSfI8Z/NLZo7usuFx4yMABwWZ+hbl38PQ1vUbm7AYjxJWr3vzVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285782;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ppE/qUp7viQUEGPG5QbE4JhinEe+sS+Gn5MzcXqFcN0=;
	b=K4MgTvluXAJ3DBPgz35hYnabWZEGwgkYR2MYyS+PvKC2YQaXzu9tSyW4KF72nxeGrjRb
	 /XDzhUsIKCMBCAq3rauqE3VzXGNQVjJhqjbWzsu99xpcHngIpqt/Opmf1dgEb7KtB85+7
	 V2ZyBvxo7SBH9nmf7pXleTitQ3h1nIO2xwxHH6YT4ysNp0LgOFBYcSO91IEvFb1xQZrKm
	 hLmaYJ9pIkwRVLhnyhju1fc4rb6te5ZZUN8dOJOg5PuM7LUcTctGnziUVJgCQmbGl7oY+
	 U0HUoAhcM6JnLPqD67O77N7hp5wi2avaCACk0FBfY+yIg37p8QP2bu4x6j4MHLU4gCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8A97E1F000DA;
	Sat, 26 Dec 2026 11:49:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285782;
	bh=ppE/qUp7viQUEGPG5QbE4JhinEe+sS+Gn5MzcXqFcN0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=goc8+Kabzmoq1wbNAHIUYlyktW8tJAOY/nadNm0zoaDc8WgmwKaVzN7k8HnHc3GUK
	 xwN+hpO4ffiqtM3/YpQVRvYsCUhy0fktF4nzhKD1rihasSCl1eEwrj1p0JsXo9krNR
	 wgihB3XaTauCbOcZQL2zvNs6/ppTozI58F7p51riIhnogDfmkSjLzmRxDVrE3kLtOF
	 zsCg0h9YS35kqVNPbr51Gjw5NbAE7bZ0WO87bH1fWqxxRkVSbi2JU/NfLTDkYb65Q3
	 Wcu+cw10n1dlkH2mg3FItQnjTkG0T1i4188P/2x2tvIUojmtKIO9/5DqjilVAst25r
	 +bTKYzX8juHkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 17B1557C7E;
	Sat, 26 Dec 2026 11:49:41 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:49:40 +0000
Subject: [PATCH v5 1/4] clk: samsung: exynos7: Keep the PERIC bus clocks
 enabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-clk-exynos7-peric-mct-aud-v5-1-7487c87b6e8a@gmail.com>
References: <20261226-clk-exynos7-peric-mct-aud-v5-0-7487c87b6e8a@gmail.com>
In-Reply-To: <20261226-clk-exynos7-peric-mct-aud-v5-0-7487c87b6e8a@gmail.com>
To: krzk@kernel.org, conor+dt@kernel.org, s.nawrocki@samsung.com, 
 peter.griffin@linaro.org, cw00.choi@samsung.com, bmasney+clk@redhat.com, 
 robh@kernel.org, sboyd@kernel.org, jbrunet+clk@baylibre.com
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285779; l=2227;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=cqmvk+3V9MQp+p49r8DwUy1cwFY+YBEO9aEesrE8W1k=;
 b=Zhzz+J4kL1Mdyh4VZI4ULSh3o+S4+p+G8S9C1T77KOxsJXhlpdMaTeDIX4xY7ri/hZl7VSQ83
 DmMDwiBy3SHDkARb1Q5h7DpUvp39dfC8jr4RwRQIKpeeXJQ3RYQfSjU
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

When a PERIC user mux selects its bus clock, releasing the last
peripheral clock (for example, when suspending a UART or I2C controller)
can propagate a disable to aclk_peric0_66 or aclk_peric1_66. The next
register access to that CMU can then hang. Skipping unused clock cleanup
alone does not prevent this last-user transition.

These CMUs are registered through CLK_OF_DECLARE via
samsung_clk_init(NULL, ...) and have no runtime PM device. Keep both
TOP0 gates critical, matching aclk_ccore_133 and clk-exynos5433, while
retaining rate propagation as for the other bus clocks. Include their
enable register in the TOP0 sleep state so a restore also covers the
two gates.

Fixes: 3f54fb1e09da ("clk: samsung: exynos7: Correct CMU_PERIC0 clocks names")
Fixes: 33b8b739ef5e ("clk: samsung: exynos7: Correct CMU_PERIC1 clocks names")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-exynos7.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index 99e3095..15f4e28 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -277,6 +277,7 @@ static const unsigned long top0_clk_regs[] __initconst = {
 	DIV_TOP0_PERIC1,
 	DIV_TOP0_PERIC2,
 	DIV_TOP0_PERIC3,
+	ENABLE_ACLK_TOP03,
 	ENABLE_SCLK_TOP0_PERIC0,
 	ENABLE_SCLK_TOP0_PERIC1,
 	ENABLE_SCLK_TOP0_PERIC2,
@@ -347,10 +348,13 @@ static const struct samsung_div_clock top0_div_clks[] __initconst = {
 };
 
 static const struct samsung_gate_clock top0_gate_clks[] __initconst = {
+	/* CLK_OF_DECLARE CMUs have no runtime PM; keep their bus clocks on. */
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
2.98.0



