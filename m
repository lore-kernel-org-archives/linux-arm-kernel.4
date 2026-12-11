Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44ED606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 12:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tuWirfJe;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TUv0D302
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PQBOaa0Rtwz0iG/kCna2+oygGEHn9Q/Wk45tZ+pxtDw=; b=tuWirfJeK2G83q
	RVY2C0FgnGPUzQIQ3h831ywHYG1aX1XqdubrmJS5YmW4egDt49YkQ13ERdJpvRJ6qRbfPinGS+/Ny
	4S+BBj90L06Dt9+FhTo8O2/gRCQM2ApfhFmjWgJVY0OvJuK/KIYbpELblpTS4/pS8ftBiHMiAynN3
	YebMYpEiueOx14xnG3k7UShaO3Hh9smFMPryEths1mmNyBjyG9TIwvIQugjHyXJpopHfT7gTqICVM
	eLGJp9NURf0ki2adL8NbqDV4YI1RJEgtvPbnxceD88q3WhylKkhgRfv+GAn5d/+jH1X8VaMneKIY5
	gTfH9MmklEJcgoR62AtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbziO-00000000g8w-2wJW;
	Fri, 11 Dec 2026 12:27:08 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbziG-00000000g4l-29Ja
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 12:27:02 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id CCDB54E41968;
	Fri, 11 Dec 2026 12:26:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 95C8760223;
	Fri, 11 Dec 2026 12:26:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DBDF211ED0066;
	Fri, 11 Dec 2026 13:26:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796992017; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=PQBOaa0Rtwz0iG/kCna2+oygGEHn9Q/Wk45tZ+pxtDw=;
	b=TUv0D302cPA5DXUOnTuZM5ztVQLdDDxSyu+2DdrxMrv0imiuIk3yWJcaKJjaz1mxEGDfbd
	j1V7rYmAgC2beoid3IuHFev0aNCaJF8/5MPvN+m/j43Rzic+08rJkIDYZ0HgDW/DJiUMEh
	9p3m/mc4s+KeLfrGVyojxeg+8N5z8XTVuserKdklPHovBvfSkE3OKQf4XJpf+w9XpErXWW
	utSstEQ6e29cAmDKXEAuGZL5sWsDbEZQRYlpUBOx6jxvqPwyKyPO1KOMNP5V76IXWtzo+0
	QuUdv87/S3PNjMqxDnmKiYqTnsHK1hHp1AlghSc2z7TnrkACkIUDHhRkhppPAQ==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>
Cc: linux-acpi@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	acpica-devel@lists.linux.dev,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v11 2/4] clk: Pass struct device to clk_find_hw()
Date: Fri, 11 Dec 2026 13:26:18 +0100
Message-ID: <20261211122620.106367-3-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211122620.106367-1-paul.cercueil@bootlin.com>
References: <20261211122620.106367-1-paul.cercueil@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_042701_666204_CEEB613E 
X-CRM114-Status: GOOD (  13.75  )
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

This new parameter is unused for now, but this helper function will be
extended later to support ACPI clocks.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

v11: Instead of adding a new helper clk_find_hw_dev(), reuse
     clk_find_hw() and pass it a new parameter.

v10: New patch
---
 drivers/clk/clk.c    | 2 +-
 drivers/clk/clk.h    | 3 ++-
 drivers/clk/clkdev.c | 4 ++--
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4d2cc86bfbeb..e2388210c47a 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -547,7 +547,7 @@ static struct clk_core *clk_core_get(struct clk_core *core, u8 p_index)
 		 * If the DT search above couldn't find the provider fallback to
 		 * looking up via clkdev based clk_lookups.
 		 */
-		hw = clk_find_hw(dev_id, name);
+		hw = clk_find_hw(dev, dev_id, name);
 	}
 
 	if (IS_ERR(hw))
diff --git a/drivers/clk/clk.h b/drivers/clk/clk.h
index 5009380863a9..a021bb7e862c 100644
--- a/drivers/clk/clk.h
+++ b/drivers/clk/clk.h
@@ -19,7 +19,8 @@ static inline struct clk_hw *of_clk_get_hw(struct device_node *np,
 }
 #endif
 
-struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id);
+struct clk_hw *clk_find_hw(struct device *dev, const char *dev_id,
+			   const char *con_id);
 
 #ifdef CONFIG_COMMON_CLK
 struct clk *clk_hw_create_clk(struct device *dev, struct clk_hw *hw,
diff --git a/drivers/clk/clkdev.c b/drivers/clk/clkdev.c
index 919fc680ae4d..9f1cae139828 100644
--- a/drivers/clk/clkdev.c
+++ b/drivers/clk/clkdev.c
@@ -69,7 +69,7 @@ static struct clk_lookup *clk_find(const char *dev_id, const char *con_id)
 	return cl;
 }
 
-struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id)
+struct clk_hw *clk_find_hw(struct device *dev, const char *dev_id, const char *con_id)
 {
 	struct clk_lookup *cl;
 	struct clk_hw *hw = ERR_PTR(-ENOENT);
@@ -86,7 +86,7 @@ struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id)
 static struct clk *__clk_get_sys(struct device *dev, const char *dev_id,
 				 const char *con_id)
 {
-	struct clk_hw *hw = clk_find_hw(dev_id, con_id);
+	struct clk_hw *hw = clk_find_hw(dev, dev_id, con_id);
 
 	return clk_hw_create_clk(dev, hw, dev_id, con_id, NULL);
 }
-- 
2.47.3


