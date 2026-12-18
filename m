Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A78606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mju/+CtT;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=3V8bWP94
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oEFmce/FIm81bRcuvhlXn3iv8FgFhfj/d921j6JPtHs=; b=mju/+CtTOKbUtE9SuYuwOebKrD
	6oofczaFJ6Sz+UNhgUpFUVNaGkTspyyfWwXbx1s8mZnR034mayf7p693wedLhVl5liCDsBP/TGR6C
	8+a5AttBXc3Mbfk5hV9g0Ja9xuFeFkT3Z1uzhDoer/JQCtNe15uvH+aNOLZ5nibsByFcv7jEdHmzm
	K4Slw9Iq3r7NYo/7CvGXorj8VNXB4ZRkAXRfBVnGSOAfudicj4Y4F6DzH0/A5cF0KpyEaajTfLmnK
	GqPf23sG8pc8MQ+2PGvbhmkuqXerj5NR6rBXN8lv1AIScIhM+NhYBaOof3jFZmsHRR90W4RQCbxca
	dsgfmV0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTXj-00000001eXm-1ZmL;
	Fri, 18 Dec 2026 08:42:23 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTXg-00000001eXO-02vL
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 08:42:21 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3b413997581so886995a91.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 00:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797583339; x=1798188139; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oEFmce/FIm81bRcuvhlXn3iv8FgFhfj/d921j6JPtHs=;
        b=3V8bWP945t1i4oErafBQGR27JFi4YzBB8iNMQZjW86yub45araFUL4LKIJayyCBP5X
         A940GAALp9URF+SAgUiKXPoiGc99Y15aDnByWNrvyTy3Xeq+2PPORMMQ2aV6wDJbir8Y
         lR7L2bDnm1IP/mdxjVtMcmuZvNWAJW4QUZliKGmrxMcuq1znErLX/KcXOAqNuW2A8xWc
         rp9ORVFnkufo8CVqYX694Qztqe4xKB3EOyFFpigaYxiBAY6wkjSenG7rhC/vAUXOQGVX
         AJbeGd1kO/1+8C+XBWa/WbUDcGaJ9yVI7MAjtHWirfofUh2UNlw8PCOAy+5taE6ZBVW1
         OSSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583339; x=1798188139;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oEFmce/FIm81bRcuvhlXn3iv8FgFhfj/d921j6JPtHs=;
        b=dp4iL8lbroAiUdGySnWXUiiYafc9DPblQrfCt6Z5Gcnp69oE+8jc78koXkUoGZbcQO
         xHE+59wXopMAs9/J3gADssbtutqZYF8pUi/ETVksIwhDW2nwDAm98Cv/BEfmpE/hpn9V
         WIKaj69HhQbuLoy+cjprawimxNPb+CgcbUlXMesE4wHvntcprqEEGjMFT1gYN56JSlQp
         eZD5cOhCd39H0JGYQBHOssD2TZUapzrAmmqIt7AqBE7MPMo9HAmgnswhOdPiW6mlFujR
         kiXVWBJHeAfJcpUqvTcMldWH1kPcSrPCdMi7FDvSWt+4LanYShwg6xBFdPiSI0XzXATe
         rSDA==
X-Forwarded-Encrypted: i=1; AL+hErHi7e9oOdYAcdiI/TKdDwHRYd0vQzLWfywxGnKFUz1bMpWAFbteDqZ0gU9/4b8pSkAdLdIYHoNAlKTJfVZ7EZ8C@lists.infradead.org
X-Gm-Message-State: AB4q+uFJ/ff2TYKzjGhF85LKulQO2gvm3CHvGZO9cl6xTsOWfLpqqCh/
	YHz9pqLhWTkMAI1NfDVn//BfoOf673BRm7LEaoy++iI/5YOXelJxMh4oIhxIC8QWiPI=
X-Gm-Gg: AZFdTZefvFn7fTuIPpTjYxc+7hjhB+y6dEhxOegWuLtbES9kdoPYDT957MlSHcarXJZ
	AlGHKxFmCBZPCOfoVwQWlVs1B9/W4KAQpXTz5UvmVzl511Nb/n3cQwNYoAi91bvs71uxxGV3+JN
	bvTCq3owtG1Xdh4+PzMcavNB9Krio2iMd0pY5M24TjzlRlqIVyy3n2RFAtNZxSxJ4aZS7l9eozf
	pxo7k15IilAH+EG0bq4LU7alEWLiSw3eJXiZKnaGVasOaZmy4JwSdbZHyabu+wZJk7Tfb7sgU24
	ZTaMgtAOwL5jbM3o+mp+U/apDeZLG9l9M3UmKWl+FoQXZSZoan6KJnwOgJTK7Zo73tXoUhZje1n
	pJEhcv1gjP3rJaTentHEkRbitBZS7XCRxKyjjfL+4kBHwwkZxRnWULtoBYqBxDTxqQ3S0DAR11j
	x/qw/jFhSxYMfFwhMq/vYCdSXBcLI0XzNVjAotnVk+mohTO+YzZlUjpiIyePCbUB39TCaH4c/aj
	jIf4ESXzrHkXCQlXFqIH1aQy7ndwgNxErLKazSJkxD1hos3DtImfl8/T1xQr3nFv9D/850bBjDb
	SwA4TQex3YgHbxXu1aTGGNT9pgl9Z4lX+CNxQV3k1vlEnvt7DHulqjr8h+7/W92MSQurJuhUPj7
	kRDh0FUHQf/UgseG4suXAVUojXcpbP5CP1bvg
X-Received: by 2002:a17:90a:616:b0:3b9:7106:285c with SMTP id 98e67ed59e1d1-3b971062986mr2751635a91.39.1797583338955;
        Fri, 18 Dec 2026 00:42:18 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm20416895a91.13.2026.12.18.00.42.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:42:18 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] clk: aspeed: Add dummy read after reset deassert
Date: Fri, 18 Dec 2026 08:42:15 +0000
Message-ID: <20261218084215.3874832-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_004220_446983_65C21280 
X-CRM114-Status: GOOD (  12.84  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aspeed_clk_enable(), aspeed_reset_deassert(), aspeed_g6_clk_enable(),
and aspeed_g6_reset_deassert() clear SCU reset bits via a posted APB
regmap write without reading back the SCU register. Immediate
peripheral AHB MMIO writes issued right after clk_prepare_enable() or
reset_control_deassert() can race with the in-flight posted SCU write
and be dropped while the IP block is still exiting reset.

Add a dummy regmap_read() of the readable reset control register after
each reset-clear write in clk-aspeed.c and clk-ast2600.c to ensure the
SCU reset deassertion completes before returning.

Fixes: 15ed8ce5f84e ("clk: aspeed: Register gated clocks")
Fixes: f79898398238 ("clk: aspeed: Add reset controller")
Fixes: d3d04f6c330a ("clk: Add support for AST2600 SoC")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/clk/aspeed/clk-aspeed.c  | 11 ++++++++++-
 drivers/clk/aspeed/clk-ast2600.c | 11 ++++++++++-
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/aspeed/clk-aspeed.c b/drivers/clk/aspeed/clk-aspeed.c
index fe9058edd9e8c..b3c658e74b578 100644
--- a/drivers/clk/aspeed/clk-aspeed.c
+++ b/drivers/clk/aspeed/clk-aspeed.c
@@ -234,11 +234,15 @@ static int aspeed_clk_enable(struct clk_hw *hw)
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
 	}
 
 	spin_unlock_irqrestore(gate->lock, flags);
@@ -294,13 +298,18 @@ static int aspeed_reset_deassert(struct reset_controller_dev *rcdev,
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
index 5ae7b775812f5..4b7abb4237a3c 100644
--- a/drivers/clk/aspeed/clk-ast2600.c
+++ b/drivers/clk/aspeed/clk-ast2600.c
@@ -342,10 +342,14 @@ static int aspeed_g6_clk_enable(struct clk_hw *hw)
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
 	}
 
 	spin_unlock_irqrestore(gate->lock, flags);
@@ -383,9 +387,14 @@ static int aspeed_g6_reset_deassert(struct reset_controller_dev *rcdev,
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
-- 
2.98.0.rc1.299.g237ac43ce3-goog


