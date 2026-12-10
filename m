Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305E1606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qv/7+YmI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=m2W1KU3g;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=x6GlKBvs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h0iBSbBHUCAJQhCkLS6CJ2FB+hehkGwj7LmzPtoOFH8=; b=Qv/7+YmIS/fgov
	E/hYn2ReRhyTSstXLL36OTx1RLhgCXvYpSzmjyehgLe/ZVcP461CRnXehduIi/npQOgtvW3AdWgFf
	t/N/i8Wo953QbnlPGgqQ4SNgoJoSyQGBcLMC6vuwkE+2Ux8KJZPduMfPPSsuoo2jGUC8aVfuRa+/7
	WaqFygJ3S4w5xn2mMx0AuGWViRg98Dmw1hsf9oMyfKKrA6agnJj989YwJJA4XmVO5nJa7EkMbDWNj
	RmUS0+l1FfAv/KuHZpX9VCwdMIdLhDZHcCNdu1tUet32QJOFcnKWS/XMPlxSbZea9ueqaHU9ybqnk
	j9kXmgGwmGaPwZ0m1rig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbemO-0000000FPK6-0Gk1;
	Thu, 10 Dec 2026 14:05:52 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbem9-0000000FP2h-1SzM
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 10 Dec 2026 14:05:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=h0iBSbBHUCAJQhCkLS6CJ2FB+hehkGwj7LmzPtoOFH8=; b=m2W1KU3gEn6R9spyWbCnyXeCKD
	WQsiVxMIBHe4eBhW9+7aZame4h9klEItKKMzL4qshiOoV6QHHlOzPTRyb/Stjhr98VOFAXSkDt9Dj
	hyMS612p+e0QvlMWKleUgI+CBvRwNCr5AqzTnF876sdZgmBig30JQ8ktj0AdNd4gcjmJRQ7n+YmfB
	Dky0cpj0NICVb4te+ZJUI0SWb1yrPE3pymHUpA0oRLkh+b1XICYhFT7ON7+CMoCICRjz/osJbHVN9
	8ZQ9FUzPtR8WDkrRyPlZGbeiMaSan8U0e0YmX1uWJ9m19CzXKkVyV/x6pRG1QwzCWdA5W6LXqQiKc
	VuP1C/yw==;
Received: from smtpout-02.galae.net ([185.246.84.56])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbem6-00000001j5H-1CJH
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:05:36 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 72D791A1A12;
	Thu, 10 Dec 2026 14:05:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 46AD0604ED;
	Thu, 10 Dec 2026 14:05:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 411F911ED0DFE;
	Thu, 10 Dec 2026 15:05:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796911525; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=h0iBSbBHUCAJQhCkLS6CJ2FB+hehkGwj7LmzPtoOFH8=;
	b=x6GlKBvsfNyOz0G1TyrG+DFJniTyx4kqqRAiYCU3/uAQkqFS0U72tJs0LriAn3r7v6hUJN
	DkXgvlqNE1Vn+tsaY12+n4Jp72ay9qs/sxSF1QenAq7ul4occMbbjq3XbS9WcZGuCoGy6C
	WQecRK1R27+I6OkRAvslYOOZcy7c45AGU/qVz1zCloJtOi+NMuZVWPcPrHcr4x+IgEa8W3
	+00YSviqx0LMhST0svVf6mji3pTEy46ZzjXB/Oho81a2yyUiLoeUlccCbb2U3qRAxHSdEM
	1ACuK9fw7Jk5FdSCIox0Rpbo5vR3h7Cd4VvpQqlQZSk8jlTUJz8hXAocOHmxPg==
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
Subject: [PATCH v10 2/4] clk: Add helper function clk_find_hw_dev()
Date: Thu, 10 Dec 2026 15:04:54 +0100
Message-ID: <20261210140456.147872-3-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210140456.147872-1-paul.cercueil@bootlin.com>
References: <20261210140456.147872-1-paul.cercueil@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_140534_517865_524631D1 
X-CRM114-Status: GOOD (  14.67  )
X-Spam-Score: -0.2 (/)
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

This helper function works like clk_find_hw() but takes an extra
"struct device" pointer as a parameter.

This new parameter is unused for now, but this helper function will be
extended later to support ACPI clocks.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

v10: New patch
---
 drivers/clk/clk.c    | 2 +-
 drivers/clk/clk.h    | 8 +++++++-
 drivers/clk/clkdev.c | 4 ++--
 3 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4d2cc86bfbeb..95c98d57d88d 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -547,7 +547,7 @@ static struct clk_core *clk_core_get(struct clk_core *core, u8 p_index)
 		 * If the DT search above couldn't find the provider fallback to
 		 * looking up via clkdev based clk_lookups.
 		 */
-		hw = clk_find_hw(dev_id, name);
+		hw = clk_find_hw_dev(dev, dev_id, name);
 	}
 
 	if (IS_ERR(hw))
diff --git a/drivers/clk/clk.h b/drivers/clk/clk.h
index 5009380863a9..bdb48ab333a5 100644
--- a/drivers/clk/clk.h
+++ b/drivers/clk/clk.h
@@ -19,7 +19,13 @@ static inline struct clk_hw *of_clk_get_hw(struct device_node *np,
 }
 #endif
 
-struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id);
+struct clk_hw *clk_find_hw_dev(struct device *dev, const char *dev_id,
+			       const char *con_id);
+
+static inline struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id)
+{
+	return clk_find_hw_dev(NULL, dev_id, con_id);
+}
 
 #ifdef CONFIG_COMMON_CLK
 struct clk *clk_hw_create_clk(struct device *dev, struct clk_hw *hw,
diff --git a/drivers/clk/clkdev.c b/drivers/clk/clkdev.c
index 919fc680ae4d..a09c32bf8207 100644
--- a/drivers/clk/clkdev.c
+++ b/drivers/clk/clkdev.c
@@ -69,7 +69,7 @@ static struct clk_lookup *clk_find(const char *dev_id, const char *con_id)
 	return cl;
 }
 
-struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id)
+struct clk_hw *clk_find_hw_dev(struct device *dev, const char *dev_id, const char *con_id)
 {
 	struct clk_lookup *cl;
 	struct clk_hw *hw = ERR_PTR(-ENOENT);
@@ -86,7 +86,7 @@ struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id)
 static struct clk *__clk_get_sys(struct device *dev, const char *dev_id,
 				 const char *con_id)
 {
-	struct clk_hw *hw = clk_find_hw(dev_id, con_id);
+	struct clk_hw *hw = clk_find_hw_dev(dev, dev_id, con_id);
 
 	return clk_hw_create_clk(dev, hw, dev_id, con_id, NULL);
 }
-- 
2.47.3


