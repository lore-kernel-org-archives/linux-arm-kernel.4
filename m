Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56820606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 03:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MM5IshaB;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=b8AswlfP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vnpmAoRf0+mOvz7l5c+YXPQX1r+0bjg7yxse4kVqhiY=; b=MM5IshaBSKwdlqPV8f9ILSlqg1
	CufaDCLJ41DS1mrmQYigJOQJwMnRx17xVyzYkZREQ9N8asqMOOk7bMd1qROvsZuXzqkKs8vuFNW+0
	dGH9BnkFt8u6d0/6+ZUIkKlWGjQLtqJnpxItNdRZ7/p5avI9oCa2u2SRnuDBy9JEXg1mhTtJ7aW1q
	jywSNwWKTZH/j1TtMVCNZlPkIoNMXPQZMyjrZlxZjWAvqq7vCe+PDQMrqh6xAGIKQNdRyQnYAGCOL
	DtOhTh19IqueZlhM5hdjrq/MwDF4Gt/QvolakBG6PN6WX8U8ugga55pMKzRPZOa7NHrBv1LtFKqK3
	Qg9CYviQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDLP-00000002Lx4-3O1S;
	Sat, 12 Dec 2026 03:00:19 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDLJ-00000002LwV-2cH1
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 03:00:18 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a8c8a03;
	Sat, 12 Dec 2026 11:00:06 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Olivier Moysan <olivier.moysan@foss.st.com>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	linux-sound@vger.kernel.org
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: stm32: i2s: register mclk after the regmap
Date: Sat, 12 Dec 2026 11:00:03 +0800
Message-ID: <20261212030004.2796758-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26831875903a1kunm7800788dfe317
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHkgfVkNJTUNMTUofSU1LS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=b8AswlfPjRp7YeR5V7NT0ODWbAQnVF/0R86rsPRvGD3B8DfdxhYBvxxxqPuiRppT/UKGD0/8rCGoCyMCshuDHVczZz+QNU7Tg4hT2VZCOen6Ouk/femEOJ2FiswwbkHsO42dfmWHjFO0b5kUWoxFSd0FJnEEMwjTF0z4/pQs5Ic=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=vnpmAoRf0+mOvz7l5c+YXPQX1r+0bjg7yxse4kVqhiY=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_190014_528609_C7B6A35D 
X-CRM114-Status: GOOD (  18.42  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

stm32_i2s_parse_dt() registers the master clock provider as soon as the
device tree node has a #clock-cells property:

  /* Register mclk provider if requested */
  if (of_property_present(np, "#clock-cells")) {
      ret = stm32_i2s_add_mclk_provider(i2s);
      if (ret < 0)
          return ret;
  }

stm32_i2s_add_mclk_provider() calls devm_clk_hw_register() and then
devm_of_clk_add_hw_provider(), which links the provider into the global
of_clk_providers list under of_clk_mutex and returns with that lock
released. From that point on any clock consumer can look the mclk up and
enable it. i2s->regmap is only assigned later in stm32_i2s_probe() by
devm_regmap_init_mmio_clk(), and stm32_i2s_data comes from a zeroing
allocator, so regmap is NULL while the provider is already visible.

stm32_i2smclk_enable() and stm32_i2smclk_disable() use i2s->regmap
directly:

  return regmap_update_bits(i2s->regmap, STM32_I2S_CGFR_REG,
                            I2S_CGFR_MCKOE, I2S_CGFR_MCKOE);

A consumer that calls clk_prepare_enable() on the mclk before probe
reaches the regmap assignment therefore dereferences a NULL regmap in
regmap_update_bits_base(). The trace below is from a 7.4-rc6 KASAN test
kernel with the unmodified driver module; a test module held probe at the
provider registration for 1.5 s and a kernel thread called
clk_prepare_enable() on the mclk in that window, as a device tree
consumer would:

  BUG: KASAN: null-ptr-deref in regmap_update_bits_base+0x45/0xf0
  Read of size 8 at addr 0000000000000090 by task repro/86
  Call Trace:
  <TASK>
  regmap_update_bits_base+0x45/0xf0
  stm32_i2smclk_enable+0x43/0x50 [snd_soc_stm32_i2s]
  clk_core_enable+0x110/0x340
  clk_enable+0x30/0x50
  </TASK>
  BUG: kernel NULL pointer dereference, address: 0000000000000090

0x90 is the offset of lock in struct regmap. The consumer runs on another
CPU, and probe holds only the per-device device_lock() while the clock
core takes its own prepare_lock and enable_lock, so nothing serializes
the two.

Move the provider registration out of stm32_i2s_parse_dt() to the point in
stm32_i2s_probe() right after devm_regmap_init_mmio_clk() has succeeded,
so the mclk never becomes visible to consumers before the regmap it needs
exists. The registration is still devres managed: a failure there returns
before probe registers anything else, and the resources taken so far are
released by devres as before.

Fixes: 8a262e614ef8 ("ASoC: stm32: i2s: add master clock provider")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 sound/soc/stm/stm32_i2s.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

Tested in a QEMU guest on a 7.4-rc6 KASAN + lockdep kernel, with the
stm32_i2s module built from unmodified v7.3 source: a test module
registered a platform device whose node has #clock-cells, held probe at
devm_of_clk_add_hw_provider() for 1.5 s with a kretprobe, and called
clk_prepare_enable() on the mclk from a kernel thread on the other CPU in
that window. The report above appeared in 4/4 runs; with the same change
applied to the v7.3 source the test gave no report in 2/2 runs and
clk_prepare_enable() returned 0.
The patched module built with no new warnings and checkpatch --strict is
clean. On master b3b75d4f18c4 only git am and checkpatch were run, not a
build or a boot: the hunk context was adjusted there because 1b207c85551f
moved the IRQ request out of stm32_i2s_parse_dt(). The 0x90 in the trace
is the offset of lock in struct regmap in that kernel's layout; it moves
with the config, for example with DEBUG_LOCK_ALLOC.
A reproducer is available privately on request.


diff --git a/sound/soc/stm/stm32_i2s.c b/sound/soc/stm/stm32_i2s.c
index 79465be82cb8..d1d04ee25fc8 100644
--- a/sound/soc/stm/stm32_i2s.c
+++ b/sound/soc/stm/stm32_i2s.c
@@ -1235,13 +1235,6 @@ static int stm32_i2s_parse_dt(struct platform_device *pdev,
 			return ret;
 	}
 
-	/* Register mclk provider if requested */
-	if (of_property_present(np, "#clock-cells")) {
-		ret = stm32_i2s_add_mclk_provider(i2s);
-		if (ret < 0)
-			return ret;
-	}
-
 	/* Reset */
 	rst = devm_reset_control_get_optional_exclusive(&pdev->dev, NULL);
 	if (IS_ERR(rst))
@@ -1292,6 +1285,13 @@ static int stm32_i2s_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, PTR_ERR(i2s->regmap),
 				     "Regmap init error\n");
 
+	/* Register mclk provider if requested */
+	if (of_property_present(pdev->dev.of_node, "#clock-cells")) {
+		ret = stm32_i2s_add_mclk_provider(i2s);
+		if (ret < 0)
+			return ret;
+	}
+
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
-- 
2.43.0



