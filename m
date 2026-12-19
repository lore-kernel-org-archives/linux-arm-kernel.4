Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BCB606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qii2Alw9;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=b4FDLgB9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tRiYUENmuH3MOfnGK/gR9ln/H1tQ9JRzbZ8ZCDzWKnk=; b=Qii2Alw9NZ4MV+
	1xsKh/KYFrlG4DtamzucTwxyUcFO40Q12CmxwQbiI7Vsbxg5txU/KOhazNdTz53E/CULyZi+5q52x
	tbhqjP/6DI6EWV4ikWsfmLt1ELdQPiqRRpD8ChyDMPfaIwwPhetZNzJP9pMggXaP2ggRbHM7teJEN
	+l+vK0WRU4usqrbYILmael3/A5/4QXDN55JYTp0JbWxoXyZ99aJYizQx7POQnAO6ebsrhuiSvfxm9
	P6pZ9pjvMUfte5SGq1kItwst23bGM2gKgxF/fKfmupr9PrNQ5NCZ3tFXVQBVn7ppN2mbh0BgquObS
	gXOgAk3Y38HHQfTQ8n/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesft-00000004gaG-45ca;
	Sat, 19 Dec 2026 11:32:29 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesfi-00000004gQg-1pas
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:32:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680052;
	bh=tRiYUENmuH3MOfnGK/gR9ln/H1tQ9JRzbZ8ZCDzWKnk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=b4FDLgB9FBjWqv2ZBQpV0mSa5xLxzkpZQpepG790vPlzls8ZOdkM9ePRVVC/3T3XQ
	 suLFHvveBZsZtOXdG8qv0EXeCU8DmD85+Yk4mo3L6dvd4cq2gr/vJv5mDYAKd8i4Lo
	 04fMl8rVKP5ewCo637rT+oK4prPe8ED4DyTQvFl1E+D6CGYOVNXvYW1b9l3KaFekXN
	 MWDz1ipcwKruAr2b5HXa4nSQckCRUsIgn+fZMGl4Jf7Loy4zOhwSz9zjn2ixHyqUCP
	 VvwWuHuJlM+Tg7umZvo2JkYZBojhhp6WkwxbWCOJwPFU9mM1zlXydz2ZvQ0ZI4KJG9
	 JpMFVUxta+zxA==
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jelly.jia@cixtech.com,
	joakim.zhang@cixtech.com
Subject: [PATCH v9 06/15] dmaengine: virt-dma: Add an opt-in queued descriptor lookup
Date: Sat, 19 Dec 2026 19:31:03 +0800
Message-ID: <20261219113112.2900649-7-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_033218_686566_FC868028 
X-CRM114-Status: GOOD (  13.05  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A submitted DMA-350 descriptor already has a cookie before issue_pending()
moves it to the issued list. Its status query needs the queued length.

Keep the issued-only semantics of vchan_find_desc(): existing callers may
inspect active hardware or dereference an active descriptor after a match.
Provide a separate shared queued lookup and opt DMA-350 into it.

Link: https://lore.kernel.org/all/sashiko-outbox-268391@kernel.org/
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 13 ++++++++-----
 drivers/dma/virt-dma.c   | 24 ++++++++++++++++++++++++
 drivers/dma/virt-dma.h   |  2 ++
 3 files changed, 34 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 4c9ddfe0ddfe529277fae78292e0fee440aa7061..fff457997b866a2bb556eed7e405605458d49678 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -420,11 +420,14 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
 		if (status == DMA_IN_PROGRESS || status == DMA_PAUSED)
 			dch->residue = d350_get_residue(dch);
 		residue = dch->residue;
-	} else if ((vd = vchan_find_desc(&dch->vc, cookie))) {
-		residue = d350_desc_bytes(to_d350_desc(vd));
-	} else if (status == DMA_IN_PROGRESS) {
-		/* Somebody else terminated it? */
-		status = DMA_ERROR;
+	} else {
+		vd = vchan_find_queued_desc(&dch->vc, cookie);
+		if (vd) {
+			residue = d350_desc_bytes(to_d350_desc(vd));
+		} else if (status == DMA_IN_PROGRESS) {
+			/* Somebody else terminated it? */
+			status = DMA_ERROR;
+		}
 	}
 	spin_unlock_irqrestore(&dch->vc.lock, flags);
 
diff --git a/drivers/dma/virt-dma.c b/drivers/dma/virt-dma.c
index 7961172a780dd0f84893db1e4cd5982ee5a85278..6de6aaf821f24bcf4cf342e5186cc845049dcf13 100644
--- a/drivers/dma/virt-dma.c
+++ b/drivers/dma/virt-dma.c
@@ -76,6 +76,30 @@ struct virt_dma_desc *vchan_find_desc(struct virt_dma_chan *vc,
 }
 EXPORT_SYMBOL_GPL(vchan_find_desc);
 
+/**
+ * vchan_find_queued_desc - find an issued or submitted cookie
+ * @vc: virtual channel, with vc->lock held
+ * @cookie: cookie to find
+ *
+ * Unlike vchan_find_desc(), this also returns work not yet issued. Callers
+ * must not assume a returned descriptor has active hardware state.
+ */
+struct virt_dma_desc *vchan_find_queued_desc(struct virt_dma_chan *vc,
+					     dma_cookie_t cookie)
+{
+	struct virt_dma_desc *vd = vchan_find_desc(vc, cookie);
+
+	if (vd)
+		return vd;
+
+	list_for_each_entry(vd, &vc->desc_submitted, node)
+		if (vd->tx.cookie == cookie)
+			return vd;
+
+	return NULL;
+}
+EXPORT_SYMBOL_GPL(vchan_find_queued_desc);
+
 /*
  * This tasklet handles the completion of a DMA descriptor by
  * calling its callback and freeing it.
diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30cb3ef4485cb246868b3dfc305cdf..472f8494397a29b53102b136d114f3c3d58817b2 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -47,6 +47,8 @@ static inline struct device *vchan_chan_dev(struct virt_dma_chan *vc)
 }
 
 void vchan_dma_desc_free_list(struct virt_dma_chan *vc, struct list_head *head);
+struct virt_dma_desc *vchan_find_queued_desc(struct virt_dma_chan *vc,
+					     dma_cookie_t cookie);
 void vchan_init(struct virt_dma_chan *vc, struct dma_device *dmadev);
 struct virt_dma_desc *vchan_find_desc(struct virt_dma_chan *, dma_cookie_t);
 extern dma_cookie_t vchan_tx_submit(struct dma_async_tx_descriptor *);
-- 
2.54.0


