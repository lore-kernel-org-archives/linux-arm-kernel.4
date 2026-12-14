Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B7C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aLW190ff;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=Fiax8QOG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9ZGZpFQ+jxq78nzpIAXQHv8BxLjE6gQpUWNYO4Iw5HM=; b=aLW190ffAHmZPr
	Vroair1Mje+8xbPoOZYP8LPi5wXEj1H7RTz4hM9U1BWHJiv5P6NWND58eKdObmslZBmjxuJOnl5K3
	Zhk39BUGzz0VxiqxqagIdQkYPuhvPGJwsFiKSaYYmmNSho1bAYTkKCBjcpjQSc6su96y/+XKYQ2Xw
	DtqW33qAzbfF2dvtjWP8zqcSdEH9zvgDuK9c3GknqzJENRghOLkf3chL5XkkKYazifYXzTRYq1gPA
	3huqStoyGJl1tCJEt5AzSUPUMfYOwzpEmMQeedP2b7fLcezwqSoLaV3Jm4NTTuBiJ2N8gEgGNI787
	tDeh239pe+/j/izBjI0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3ju-00000007D0q-2tcq;
	Mon, 14 Dec 2026 10:57:06 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3ji-00000007CmF-0lxI
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:56:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245918;
	bh=9ZGZpFQ+jxq78nzpIAXQHv8BxLjE6gQpUWNYO4Iw5HM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Fiax8QOGXEZraq3tlslluiwI1XPsay6WHmOIkw5AAQXPBbquhLKhvb7ztBvh4V+Li
	 CTKDxhEZ4laH1js4AFszVimYqeQzZ8Mw0w3mT9nLx9ABqJgnQUj81KEyorTSziyYAG
	 TPX4WgYCdP4+jL6TafGXay05hLntcHGdWjowFZcM0fFgYDQ4FwrJS2UzsiFdIjLeNc
	 OCZLpx9EO6OctAmMmzCW37vED0ohLDQxAFcJtlNjXywMIGd9xlxPSeIys/rcGz4fpn
	 3/rl6pJZJc/cid1hOUebEq/Ti5Hl/p9payYqynadwdjPT2EbVplHaP2TZeSnhaYsUS
	 YB9yk9OBPxCZw==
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
Subject: [PATCH v8 04/15] dmaengine: arm-dma350: Initialize channel coherency
Date: Mon, 14 Dec 2026 18:56:21 +0800
Message-ID: <20261214105632.1938335-5-jelly.jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214105632.1938335-1-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_025654_887650_D8B408E1 
X-CRM114-Status: UNSURE (   8.38  )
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

Command preparation chooses memory attributes from dch->coherent, but probe
only uses the device's coherency for the command-link attributes. The zero-
initialized channel field therefore selects noncoherent memory attributes
even for a coherent controller.

Initialize each usable channel's coherency from the DMA device attribute.

Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 8f1146086754..78253460d241 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -625,6 +625,7 @@ static int d350_probe(struct platform_device *pdev)
 		reg |= FIELD_PREP(CH_LINK_MEMATTR, coherent ? MEMATTR_WB : MEMATTR_NC);
 		writel_relaxed(reg, dch->base + CH_LINKATTR);
 
+		dch->coherent = coherent;
 		dch->vc.desc_free = d350_desc_free;
 		vchan_init(&dch->vc, &dmac->dma);
 	}
-- 
2.54.0


