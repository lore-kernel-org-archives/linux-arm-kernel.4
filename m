Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBBEE606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 05:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NWLnBzJM;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BqJJx1PX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cBpFg7rEic848NTaH7wDmvoFeoa5aslsM9+fzI2oBCk=; b=NWLnBzJMgSb7yc
	EymrTflb/SwooP0jLc2AafvI2t3JXh47SYjh0fNk5FVRQFN8fQVjDFt1fn3Qdy+MhR+82oScPNGdi
	CqY8iwehu/y60N9PdZmo40L2cfXJPxF/jbtpsJo0dB368tcZTR/D9Xr4RapvWApjyklTM+I9BW+lm
	mOue6u/IBoc79Nak6iimX8uNviI4bSz/GUaw1Y5WYOZWgjmBT2IFm+lF+nhWS3MI5QdFO55yCvic1
	O9IxAWz0UdliAa7+2HcAJx3JBsb7X4PbQNxlKat9i04JopiE1DbSwO6EMmnmSQEsIxD4tAOi9+yeb
	tDTy9r7jAWyTpVxzqqNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRT4-00000004fHh-01Ox;
	Mon, 07 Dec 2026 05:40:54 +0000
Received: from m16.mail.163.com ([117.135.210.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRSs-00000004fFX-0p9q
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 05:40:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=cB
	pFg7rEic848NTaH7wDmvoFeoa5aslsM9+fzI2oBCk=; b=BqJJx1PXvRxuCwWyFg
	mgN8QifN6Mdnsf15BpJBKMlyIdDan6EKy8PY32Q/1Jonb1Cde2I3X03EDN/ZJl2g
	fhKtkMkytGxblZ0W+V/uniWMojBytsUb5oXG2z+/UFkcmMd1jFU4A3nYpLTgxNFJ
	fddpX8MPKd83deepqNibJmAUk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3n4DIRhZrthygNA--.57008S4;
	Mon, 07 Dec 2026 13:40:27 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: gatien.chevallier@foss.st.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com
Cc: linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH 2/2] bus: rifsc: Unregister the firewall controller on probe failure
Date: Mon,  7 Dec 2026 13:40:23 +0800
Message-Id: <20261207054023.4054360-3-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261207054023.4054360-1-haoxiang_li2024@163.com>
References: <20261207054023.4054360-1-haoxiang_li2024@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3n4DIRhZrthygNA--.57008S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZFyUXFW3ur1xurW8CFWDtwb_yoW8WFWUp3
	Z5CayayF10ya15JF4Yk3WYvrnagFs7Gas8ZrZ7u34UC3yfJryqgrW5Jry0vFy7AFWIgrWF
	yrWYq3W8u3WDuF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zR8hL8UUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7QskkmsWRstkhwAA3D
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_214042_642076_03034746 
X-CRM114-Status: GOOD (  11.33  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If RIFSC probe fails after registering the firewall controller, devres
frees the controller while it is still on the firewall controller list.
Unregister the controller before returning the probe error.

Fixes: a18208457253 ("bus: rifsc: introduce RIFSC firewall controller driver")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/bus/stm32_rifsc.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/bus/stm32_rifsc.c b/drivers/bus/stm32_rifsc.c
index 842c8541ed2f..ace02b97f33e 100644
--- a/drivers/bus/stm32_rifsc.c
+++ b/drivers/bus/stm32_rifsc.c
@@ -780,17 +780,27 @@ static int stm32_rifsc_probe(struct platform_device *pdev)
 	if (rc) {
 		dev_err(rifsc_controller->dev, "Couldn't populate RIFSC bus: %d",
 			rc);
+		stm32_firewall_controller_unregister(rifsc_controller);
 		return rc;
 	}
 
 #if defined(CONFIG_DEBUG_FS)
 	rc = stm32_rifsc_register_debugfs(rifsc_controller, nb_risup, nb_rimu, nb_risal);
-	if (rc)
-		return dev_err_probe(rifsc_controller->dev, rc, "Failed creating debugfs entry\n");
+	if (rc) {
+		dev_err_probe(rifsc_controller->dev, rc, "Failed creating debugfs entry\n");
+		stm32_firewall_controller_unregister(rifsc_controller);
+		return rc;
+	}
 #endif
 
 	/* Populate all allowed nodes */
-	return of_platform_populate(np, NULL, NULL, &pdev->dev);
+	rc = of_platform_populate(np, NULL, NULL, &pdev->dev);
+	if (rc) {
+		stm32_firewall_controller_unregister(rifsc_controller);
+		return rc;
+	}
+
+	return 0;
 }
 
 static const struct of_device_id stm32_rifsc_of_match[] = {
-- 
2.25.1


