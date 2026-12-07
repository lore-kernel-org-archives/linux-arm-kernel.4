Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A755F606A338
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 05:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u8bs41IA;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=V90jpApy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Nx0Ux7TiHyondbBO8s0L4hj18f5heemmOjc0CX4fmKk=; b=u8bs41IAWO2LGD
	VTEOIso8vNjKkentaANsuFebLOCkWPC9lGgqq/Kr90yW1HFHiGJ0O1VYvz5LTTfXV5LgIlMgkPqbN
	SqKdzzBqRfQlcUP9+fEZWuHuvu8vXimWDTU/uEOK0eoKP7fKMcDprQsB4fHDze2IlY+s2B3vN2H7Z
	i+jeslWMkjYsupQiCj6IIe8Tg3ql1CqoLHwzvd41rwufcYxkU8VxczP4ERWSVt9uIJClmWadKkxQY
	Y8Six+UbcZlBaJ1aLcGYtO0FhiCG9DDyQd/+L4eXSBekUNb9lKnvJ+/kq1zbVZ73y5NJjtnb+AhJb
	rjF2bkDudSVgyjz16zUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRSw-00000004fGd-3psn;
	Mon, 07 Dec 2026 05:40:46 +0000
Received: from m16.mail.163.com ([220.197.31.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRSs-00000004fFV-0Y4A
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 05:40:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Nx
	0Ux7TiHyondbBO8s0L4hj18f5heemmOjc0CX4fmKk=; b=V90jpApyR2QEUUaCxf
	lkUpfeoLuP5yyh4fTdEDcioeCOWOl3ps98f8Bggau6GON7SQpq7oyn1eqY8PbFjQ
	QlSvwhYKYaUzUAsUybGbjM36FoKltW8pw2q1OEXhB6M9itczYoLCmeySjYP7E8h8
	uiNaCN+HMxC+ONKEa4Re8g1bM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3n4DIRhZrthygNA--.57008S3;
	Mon, 07 Dec 2026 13:40:26 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: gatien.chevallier@foss.st.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com
Cc: linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH 1/2] bus: etzpc: Unregister the firewall controller on probe failure
Date: Mon,  7 Dec 2026 13:40:22 +0800
Message-Id: <20261207054023.4054360-2-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261207054023.4054360-1-haoxiang_li2024@163.com>
References: <20261207054023.4054360-1-haoxiang_li2024@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3n4DIRhZrthygNA--.57008S3
X-Coremail-Antispam: 1Uf129KBjvJXoWrKr43trykXFyfJFW8Zw45trb_yoW8Jr4DpF
	s3GayayF1jga13KF48Kw12vF9xu3Z7Ga4DZa97Zw1qkw4fZryqkry5Ary8uFy3CFWxKFn0
	yr4YyF48uayUuFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pKYLyiUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7gokkmsWRsptfAAA3y
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_214042_630100_43E47E39 
X-CRM114-Status: GOOD (  11.53  )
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

If ETZPC probe fails after registering the firewall controller, devres
frees the controller while it is still on the firewall controller list.
Unregister the controller before returning the probe error.

Fixes: 2eeb74c449e9 ("bus: etzpc: introduce ETZPC firewall controller driver")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/bus/stm32_etzpc.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/bus/stm32_etzpc.c b/drivers/bus/stm32_etzpc.c
index f5be63c4aaeb..c2fc21fa6064 100644
--- a/drivers/bus/stm32_etzpc.c
+++ b/drivers/bus/stm32_etzpc.c
@@ -113,11 +113,18 @@ static int stm32_etzpc_probe(struct platform_device *pdev)
 	if (rc) {
 		dev_err(etzpc_controller->dev, "Couldn't populate ETZPC bus: %d",
 			rc);
+		stm32_firewall_controller_unregister(etzpc_controller);
 		return rc;
 	}
 
 	/* Populate all allowed nodes */
-	return of_platform_populate(np, NULL, NULL, &pdev->dev);
+	rc = of_platform_populate(np, NULL, NULL, &pdev->dev);
+	if (rc) {
+		stm32_firewall_controller_unregister(etzpc_controller);
+		return rc;
+	}
+
+	return 0;
 }
 
 static const struct of_device_id stm32_etzpc_of_match[] = {
-- 
2.25.1


