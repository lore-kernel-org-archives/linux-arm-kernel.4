Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5E3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bNDV18ya;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=DK4Sk8F3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SLeqQhoG7HTV9fQuRqjCb618kU7y+gFHno2lCJHAX6U=; b=bNDV18yan/VdUw
	GKWKntLagfaIlYGG2QfvpJGQ/PP/nvxDYhbBA3vhlTyhcxOLPlUhGNG99BczDlHtHOwI5czLBZjY2
	rzdGL24gUe8RvVXkvMRdQooXizD1jFUxfeb7ZeD+tLI0LRuveVYcEZ57IgR8QCwGMUbnoXAINvg0o
	G3mz7MtdGwRZAkw7qXY5j5SbCrUIbRyhsiql9Bzqsn+hKnr/s7NhyEXUPyrZT0bG0LBbcLcvT1axj
	MWwWzb99iBVw3mVOoBfklPrcZMuzIkG1njbTFh574WTVjNXgUKnO0M4hdKFOw6GVyyMXTh0hLXCvo
	yHKUoGZOe3Flfc3j0SWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3jv-00000007D3L-3FSC;
	Mon, 14 Dec 2026 10:57:07 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3jm-00000007CsY-1dlZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:57:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245919;
	bh=SLeqQhoG7HTV9fQuRqjCb618kU7y+gFHno2lCJHAX6U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=DK4Sk8F3HO8Sq2vcycbekHaLvt13PQQnUsHdfIlIiYEe2SXkdaphuvbl03ck8MO1/
	 6HGS+eeKvPPLfGu6kOaFdn9N6hFOesjHDl0+ZbErFTkIYJ4UTPUfTrGqzraOxABjyM
	 10okxmc5yXLM9LfrZTuhVDIUO/F50QjAgQ1J5/ozMxJwQlf58Loor9qqyAVqh73WNw
	 JOqi9ZHZBIwaayk0le6yQBrJXGRHgYBxmtwx4DMSfirTz841eFz+80IeAVccCi1Gkr
	 9s1x3WmGtYva0ccX/GjN107KYpqw/moHLaHPa+F/cqQJ1aRbQ9d3wDeqSDZxVSQdeE
	 Aad0hNNugJVeQ==
From: Jelly Jia <jelly.jia@cixtech.com>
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
	jelly.jia@cixtech.com
Subject: [PATCH v8 06/15] dmaengine: virt-dma: Find submitted descriptors by cookie
Date: Mon, 14 Dec 2026 18:56:23 +0800
Message-ID: <20261214105632.1938335-7-jelly.jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214105632.1938335-1-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_025658_611646_6AE149A9 
X-CRM114-Status: UNSURE (   8.34  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jelly Jia <Jelly.Jia@cixtech.com>

Submitted descriptors have a valid cookie before issue_pending() moves
them to the issued list. Searching only issued work makes drivers miss
queued transactions when reporting their status.

Search both queues in the common helper rather than duplicating the
submitted-queue lookup in individual drivers.

Fixes: fe045874aaf4 ("dmaengine: virt-dma: vchan_find_desc()")
Link: https://lore.kernel.org/axMSOE878y14TYUM@SMW015318/
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/virt-dma.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/dma/virt-dma.c b/drivers/dma/virt-dma.c
index 7961172a780d..05a32a907958 100644
--- a/drivers/dma/virt-dma.c
+++ b/drivers/dma/virt-dma.c
@@ -72,6 +72,10 @@ struct virt_dma_desc *vchan_find_desc(struct virt_dma_chan *vc,
 		if (vd->tx.cookie == cookie)
 			return vd;
 
+	list_for_each_entry(vd, &vc->desc_submitted, node)
+		if (vd->tx.cookie == cookie)
+			return vd;
+
 	return NULL;
 }
 EXPORT_SYMBOL_GPL(vchan_find_desc);
-- 
2.54.0


