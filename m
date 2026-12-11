Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E946D606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 12:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y2krYrAl;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GrVWmtuk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=85kdKacGur1GC522Ta6e6CbLpOEnjT1ucFM0WWW0bhI=; b=Y2krYrAlC0qtMx
	5RsB0bn7P3qrL8MBnNZ0rVm6qBWZGIQ95sHJa90yuD4UPcZ0B399hA++pP4yrZprVoaQl8GQzgRPq
	fvVrzIhSptFyris/Bgw7BnveeBO4MZZ+5JsURBj+PgDN07DuYsYJKxsGTPOV2XQvhag3aHdvJQoKc
	KyzFMd0Up7rrIXW8Er4ZCwaW/fqp1rkWIn8xH7uz+WPlLvwgsY5dUfBf6M+pFELMPxgZXnK8SYHfd
	Te39/c0H1O9ZmtBNnU7zIIAy+lfb03XIe4Agdvr+ysNglWvrCbFHoWBXTu66TuEpEduOLQJBKc/xQ
	keOpmnuwCC3VkxYkMgQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbziO-00000000g9G-3Rf4;
	Fri, 11 Dec 2026 12:27:08 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbziM-00000000g7S-27dR
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 12:27:07 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 0337B4E41968;
	Fri, 11 Dec 2026 12:27:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C400860223;
	Fri, 11 Dec 2026 12:27:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C096D11ED00CD;
	Fri, 11 Dec 2026 13:26:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796992019; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=85kdKacGur1GC522Ta6e6CbLpOEnjT1ucFM0WWW0bhI=;
	b=GrVWmtukIqhMPQ8Mdc+bxT47E50i77NMWkHq6HNZdesGOBrxvZrauDvjbq/KVZWQfrosYQ
	CEFeu/JYk5Qml9WfBD2BsF5yOD7G47sp5oN3+7Hcxb/lYpZqXkoeMPcGg00mdJolZc/BD0
	HHjtt9ediHjJh3Fj5JXa5HmkMfsuV0W4DpS9ufjlN+1I3ic/peODUPCFbNQLMQpOFMq6jv
	kkKPmSG/RRkslKD66zNdS9P2OYHyWgovqOkMOzhXBxcR40qyRqn/QQKk/7J43e44yinfMe
	XT05R+rTfbvcFvnmRCOEQrFSOAkw3gTz0VmGP4zPpAGJRQnAqLyXfVVnAN2y2w==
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
Subject: [PATCH v11 3/4] clk: Update clk_find() to support an alt device name
Date: Fri, 11 Dec 2026 13:26:19 +0100
Message-ID: <20261211122620.106367-4-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211122620.106367-1-paul.cercueil@bootlin.com>
References: <20261211122620.106367-1-paul.cercueil@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_042706_688247_10F3120D 
X-CRM114-Status: GOOD (  17.47  )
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

Prepare the introduction of ACPI clocks by updating clk_find() to
support an alternative device name.

If an entry has a device ID, it must match either the dev_id parameter,
or the alt_dev_id parameter (if non-NULL). The order of precedence is
now:

dev+con > alt+con > dev only > alt only > con only.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

v11: No change

v10: New patch
---
 drivers/clk/clkdev.c | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/drivers/clk/clkdev.c b/drivers/clk/clkdev.c
index 9f1cae139828..8e0afe03f7be 100644
--- a/drivers/clk/clkdev.c
+++ b/drivers/clk/clkdev.c
@@ -28,34 +28,41 @@ static DEFINE_MUTEX(clocks_mutex);
  * Find the correct struct clk for the device and connection ID.
  * We do slightly fuzzy matching here:
  *  An entry with a NULL ID is assumed to be a wildcard.
- *  If an entry has a device ID, it must match
+ *  If an entry has a device ID, it must match either @dev_id or
+ *  @alt_dev_id (when non-NULL).
  *  If an entry has a connection ID, it must match
- * Then we take the most specific entry - with the following
- * order of precedence: dev+con > dev only > con only.
+ * Then we take the most specific entry - with the following order of
+ * precedence: dev+con > alt+con > dev only > alt only > con only.
  */
-static struct clk_lookup *clk_find(const char *dev_id, const char *con_id)
+static struct clk_lookup *clk_find(const char *dev_id, const char *alt_dev_id,
+				   const char *con_id)
 {
 	struct clk_lookup *p, *cl = NULL;
 	int match, best_found = 0, best_possible = 0;
 
 	if (dev_id)
-		best_possible += 2;
+		best_possible += 4;
+	else if (alt_dev_id)
+		best_possible += 3;
 	if (con_id)
-		best_possible += 1;
+		best_possible += 2;
 
 	lockdep_assert_held(&clocks_mutex);
 
 	list_for_each_entry(p, &clocks, node) {
 		match = 0;
 		if (p->dev_id) {
-			if (!dev_id || strcmp(p->dev_id, dev_id))
+			if (dev_id && !strcmp(p->dev_id, dev_id))
+				match += 4;
+			else if (alt_dev_id && !strcmp(p->dev_id, alt_dev_id))
+				match += 3;
+			else
 				continue;
-			match += 2;
 		}
 		if (p->con_id) {
 			if (!con_id || strcmp(p->con_id, con_id))
 				continue;
-			match += 1;
+			match += 2;
 		}
 
 		if (match > best_found) {
@@ -75,7 +82,7 @@ struct clk_hw *clk_find_hw(struct device *dev, const char *dev_id, const char *c
 	struct clk_hw *hw = ERR_PTR(-ENOENT);
 
 	mutex_lock(&clocks_mutex);
-	cl = clk_find(dev_id, con_id);
+	cl = clk_find(dev_id, NULL, con_id);
 	if (cl)
 		hw = cl->clk_hw;
 	mutex_unlock(&clocks_mutex);
-- 
2.47.3


