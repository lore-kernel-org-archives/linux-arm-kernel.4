Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B6E606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zfNfK2FF;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=NhavdqqY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZeFrXB8+K99iqEe9l5jao1YWLFY5awO9yn+v5LJxr9A=; b=zfNfK2FFKOoMJqqGC5FmDX9woE
	yNj3hXKIaKThGP8tJInDspcHvKj3AeB0z4YzSOp1s3snuZlkmvQwsCvlztJp5/+caYnDa9V4lcLw3
	7qhsN91MeaJ46ZuzFKeX4K3URRPJKddxmNzzp2uII2onKxk8ONoEO8PNgh1rdjjS646d/hvvCdS0c
	N4Y/dExffIJa+y66Qx7543hLg2IUfUbbjbyc7/Yd7gMJ/RD4egwgOe3yjRo8fxzmHieNIf6WRqREq
	KfesuCYy8p4evzfNc8zWW3YIKAO7czz+2k/OZa0gRWnbxICHdUQDnmrtcsiGjf+5Sj6Rp/y/FL5hc
	L138rmLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeoSF-00000004Fvr-0WJg;
	Sat, 19 Dec 2026 07:02:07 +0000
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeoSC-00000004Fv2-37zA
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 07:02:06 +0000
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso1443692a12.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 23:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663723; x=1798268523; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZeFrXB8+K99iqEe9l5jao1YWLFY5awO9yn+v5LJxr9A=;
        b=NhavdqqYumhmD9+PM6eJvGH9zb1xkcP9x4NKizE0RL/N+Lnp9GciWZxPLHCQU/DnWW
         rtEvD1mFmACGtSxugPclonwRO2EDiH9XcucMaZNf0rwOkykN8B18b4uuKLcNqHCaQ1ja
         bfaAV62zWSdT6J+Pn1vGdn/ZsUiIsyGWAC6jwAI1xd4QIuRCYY/w7hY+uQ0iWjI4o0ek
         TXETB6qlU9Xq1gIJKSJkP4I0wsmymHQrEG+qRM9h1cKRR1Ox5t2tplSxSE5SbJxfXFNu
         MH5SqR+B0PtbXYE0bYQeA18LtKlkS9fDJ7E3tbe3p0eRhC4fDwwUcmvH9tWpe0AGPuI5
         UzJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663723; x=1798268523;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZeFrXB8+K99iqEe9l5jao1YWLFY5awO9yn+v5LJxr9A=;
        b=SOb0tz40mVHf5urFglE09fCAsYxrYo8LDPIqF2WH238qhSUKefW77E/7HQBa/TCYbG
         +C6zVPZmpx85oZsMdCz1c/YnEYkjp0kCoNURySFrj9ptosZ0/Vi7YFGgRlGTau2yXVgQ
         OKsd7cps4BELXSax8ZRGHu8LgoSELCZs8GGH8m1OyNzACGRM+ZYjb7LCNOzTWeBTGC5b
         mgG1VNSC7zXcypcTaY0RZ7Fw7Ls1cRKOnSYFY2OdGZHfLkKbvQL+RGQ7nTGn/PgGW9fw
         PZrKW9xCKaRJGRadecKxB/dRAMz9fLv8Fnh/REd02eI7jfzRsY4LzhR7dBtaSe2R2LPn
         YHvQ==
X-Forwarded-Encrypted: i=1; AL+hErHDpci5+X+jRp4W6uAyqds4YR6o+QWebiwFwUhkPxoA+UUQ2d+6tVyRJnJv9MH20lBFz1bQqd+BPJUVkEyqtQD0@lists.infradead.org
X-Gm-Message-State: AB4q+uETb3A1VQ3WyWiSMCtHG0Ci0NPUHkIM7QQt9TzwWqYfTuE63mZ9
	yCif2DywsRV69NwB20V9SHMrwga8wQ6EDjQsHbGYCKbjuS/6tdng3XsIlCw9JgqSK4o=
X-Gm-Gg: AZFdTZcXKlL7I80xKzt+5nFnY1HzQE2PRddjBi3wQsYwe5MG2Tsy4VbupCAMRgc+YhQ
	WWY+W1lulc+jVWiKA6FPjaNHaqE9++NxdOT9NzhI3gvnS8j4NVG11jcf9iklxDJ8Zu5cuamm6wH
	DmTXx7YchnTk32hTlv0hLmKGI5o2PCndKA6Jyt+BsnGlTKS8g5UEzjF6/7a4ufUHfCuowxICos+
	etlKas3JZat1HL6lXywqkUTtbftVZL57Oe55V7Tl1lQZKPwlvr2zGR/ADXr8ZxdU/OptgJixXfG
	K9FqxBj0oYsSRnMl5cdf10iYVWFvfuRIQv1AS9yOHFPnKrMUD/tUPqHyiN1t5Xvlwl1Nwj1588J
	ox0IJH6CPnsl1bfqV/un9WNx5SKVjHjezCArsAxoQoDIEtaFWDMIBTFlimUzbM02aqLDEeuUaWS
	rfFAxX5Z+9Y3N6jWgfxDTHG/pPli4W9tZBTg1pK6s3Z0UlkUf3tR/kkTAvMs27ZEbxib9FsyG70
	3tSILesB7jbCzHPTwK2IdMIFXBEHSnrmLJ7pFgfkE06RuGTbwJSVTD42/E05BaJJ/pwd3tNttwy
	DGA6FYftTPtHVpGeWRvlPf+m9Ltbx09ahpHIM4nMIR1+d4NQ0cMhQCpMViTFbkbKdF6VRLjf/v4
	dVqO66Uz+dpAwQOVs5W+uXALhv7bvaCtJfKc=
X-Received: by 2002:a17:90b:2643:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b9b654a842mr685463a91.3.1797663723572;
        Fri, 18 Dec 2026 23:02:03 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm1549924a91.6.2026.12.18.23.02.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:02:03 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Michael Turquette <mturquette@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] clk: aspeed: Add dummy read after reset deassert and clock ungate
Date: Sat, 19 Dec 2026 07:02:02 +0000
Message-ID: <20261219070202.2229098-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_230204_933888_5F6C0CFF 
X-CRM114-Status: GOOD (  15.82  )
X-Spam-Score: 1.2 (+)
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aspeed_clk_enable(), aspeed_reset_deassert(), aspeed_g6_clk_enable(),
aspeed_g6_reset_deassert(), and ast2700_clk_enable() clear SCU reset or
clock-stop bits via a posted write without reading back the SCU
register. Immediate peripheral MMIO writes issued right after
clk_prepare_enable() or reset_control_deassert() can race with the
in-flight posted SCU write across peripheral slaves and be dropped while
the IP block is still gated or exiting reset.

Add a dummy read of the readable SCU control register after each
reset-clear or clock-ungate write in clk-aspeed.c, clk-ast2600.c, and
clk-ast2700.c to ensure the SCU transfer completes before returning.

Fixes: 15ed8ce5f84e ("clk: aspeed: Register gated clocks")
Fixes: f79898398238 ("clk: aspeed: Add reset controller")
Fixes: d3d04f6c330a ("clk: Add support for AST2600 SoC")
Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Changes in v2:
- Added clock-ungate readbacks for gates without an associated reset
  line (reset_idx < 0) in aspeed_clk_enable() and
  aspeed_g6_clk_enable().
- Added dummy readl(gate->reg) in ast2700_clk_enable() for AST2700.
- Paired with companion patch "reset: aspeed: Add dummy read after
  reset deassert" for drivers/reset/reset-aspeed.c.

v1: https://lore.kernel.org/linux-clk/20261218084215.3874832-1-william@wkennington.com/

 drivers/clk/aspeed/clk-aspeed.c  | 16 +++++++++++++++-
 drivers/clk/aspeed/clk-ast2600.c | 16 +++++++++++++++-
 drivers/clk/aspeed/clk-ast2700.c |  5 ++++-
 3 files changed, 34 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/aspeed/clk-aspeed.c b/drivers/clk/aspeed/clk-aspeed.c
index fe9058edd9e8c..ecdd8b4eb967f 100644
--- a/drivers/clk/aspeed/clk-aspeed.c
+++ b/drivers/clk/aspeed/clk-aspeed.c
@@ -234,11 +234,20 @@ static int aspeed_clk_enable(struct clk_hw *hw)
 	regmap_update_bits(gate->map, ASPEED_CLK_STOP_CTRL, clk, enval);
 
 	if (gate->reset_idx >= 0) {
+		u32 val;
+
 		/* A delay of 10ms is specified by the ASPEED docs */
 		mdelay(10);
 
 		/* Take IP out of reset */
 		regmap_update_bits(gate->map, ASPEED_RESET_CTRL, rst, 0);
+		/* Dummy read to ensure the reset clear transfer completes */
+		regmap_read(gate->map, ASPEED_RESET_CTRL, &val);
+	} else {
+		u32 val;
+
+		/* Dummy read to ensure the clock ungate transfer completes */
+		regmap_read(gate->map, ASPEED_CLK_STOP_CTRL, &val);
 	}
 
 	spin_unlock_irqrestore(gate->lock, flags);
@@ -294,13 +303,18 @@ static int aspeed_reset_deassert(struct reset_controller_dev *rcdev,
 	struct aspeed_reset *ar = to_aspeed_reset(rcdev);
 	u32 reg = ASPEED_RESET_CTRL;
 	u32 bit = aspeed_resets[id];
+	u32 val;
+	int ret;
 
 	if (bit >= ASPEED_RESET2_OFFSET) {
 		bit -= ASPEED_RESET2_OFFSET;
 		reg = ASPEED_RESET_CTRL2;
 	}
 
-	return regmap_update_bits(ar->map, reg, BIT(bit), 0);
+	ret = regmap_update_bits(ar->map, reg, BIT(bit), 0);
+	/* Dummy read to ensure the reset clear transfer completes */
+	regmap_read(ar->map, reg, &val);
+	return ret;
 }
 
 static int aspeed_reset_assert(struct reset_controller_dev *rcdev,
diff --git a/drivers/clk/aspeed/clk-ast2600.c b/drivers/clk/aspeed/clk-ast2600.c
index 5ae7b775812f5..05d01d3498c1e 100644
--- a/drivers/clk/aspeed/clk-ast2600.c
+++ b/drivers/clk/aspeed/clk-ast2600.c
@@ -342,10 +342,19 @@ static int aspeed_g6_clk_enable(struct clk_hw *hw)
 	}
 
 	if (gate->reset_idx >= 0) {
+		u32 val;
+
 		/* A delay of 10ms is specified by the ASPEED docs */
 		mdelay(10);
 		/* Take IP out of reset */
 		regmap_write(gate->map, get_reset_reg(gate) + 0x4, rst);
+		/* Dummy read to ensure the reset clear transfer completes */
+		regmap_read(gate->map, get_reset_reg(gate), &val);
+	} else {
+		u32 val;
+
+		/* Dummy read to ensure the clock ungate transfer completes */
+		regmap_read(gate->map, get_clock_reg(gate), &val);
 	}
 
 	spin_unlock_irqrestore(gate->lock, flags);
@@ -383,9 +392,14 @@ static int aspeed_g6_reset_deassert(struct reset_controller_dev *rcdev,
 	struct aspeed_reset *ar = to_aspeed_reset(rcdev);
 	u32 rst = get_bit(id);
 	u32 reg = id >= 32 ? ASPEED_G6_RESET_CTRL2 : ASPEED_G6_RESET_CTRL;
+	u32 val;
+	int ret;
 
 	/* Use set to clear register */
-	return regmap_write(ar->map, reg + 0x04, rst);
+	ret = regmap_write(ar->map, reg + 0x04, rst);
+	/* Dummy read to ensure the reset clear transfer completes */
+	regmap_read(ar->map, reg, &val);
+	return ret;
 }
 
 static int aspeed_g6_reset_assert(struct reset_controller_dev *rcdev,
diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
index 62f490d9e188f..3fc5237ab52fb 100644
--- a/drivers/clk/aspeed/clk-ast2700.c
+++ b/drivers/clk/aspeed/clk-ast2700.c
@@ -798,8 +798,11 @@ static int ast2700_clk_enable(struct clk_hw *hw)
 	struct clk_gate *gate = to_clk_gate(hw);
 	u32 clk = BIT(gate->bit_idx);
 
-	if (readl(gate->reg) & clk)
+	if (readl(gate->reg) & clk) {
 		writel(clk, gate->reg + 0x04);
+		/* Dummy read to ensure the clock ungate transfer completes */
+		readl(gate->reg);
+	}
 
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog


