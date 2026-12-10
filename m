Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4400606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uT6aYqE1;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=HiZuC9/Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rOeC+d9AHx8yTviIgillKwMxcBlQh4SZVCw6cMonf2g=; b=uT6aYqE13wjDBe
	2n/4Eda7NB3SfzY+B6FVQfJ0cP0bL5FeKGKfcuHlmwv/MPdZLuvV2W79NkL2vsvFFqu5SFfoV/4m+
	uPiEsFoELygCERA4WnJIJrzNtCty0tdjOrxwXlFqWyMm+Xc+5m7U4/wFFooHAqMyyviDrHWFkVETO
	YhDFrijRO0kVTdBZqc97WmNRg+2hCFgqyGBHBSWMjd2mcika/EpyBvipx9Mryw4ZlrhpaFGj+Nfbh
	K/vTuabBXlPNJluTgg7MXR2A/PQq/tuG2PrUvd8h3GWCbXl/lufsomAGFjToAhVbsuyCL0oYIdj/Y
	I6dpPy+guzgOK6vZhGZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdtb-0000000FBb5-1yKV;
	Thu, 10 Dec 2026 13:09:15 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdtV-0000000FBTD-1UTk;
	Thu, 10 Dec 2026 13:09:10 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707726ce8;
	Thu, 10 Dec 2026 21:09:04 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	florian.fainelli@broadcom.com,
	rjui@broadcom.com,
	sbranden@broadcom.com,
	mturquette@baylibre.com,
	eric@anholt.net,
	swarren@wwwdotorg.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	linux-clk@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	masneyb@kernel.org
Subject: [PATCH v2 1/2] clk: bcm2835: aux: Disable manual unbind
Date: Thu, 10 Dec 2026 21:09:00 +0800
Message-ID: <20261210130901.211298-2-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210130901.211298-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210130901.211298-1-liguangshuo@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26012586803a1kunmfeb2d57294816
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDT0kaVkxLT05DSkNJTUJCTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=HiZuC9/Zy4zRrvg6HWBZvpxfOxOFhM95gjDZoDowgtoyfVilR/aexhwL40goKG+B4+fdXuGZW4pMNXd6AvdnQ+nLwTymmlInqt9xjkkpLF/agRQGeWe/3uFwdYvYt0XaLsaa7mKH1W8Ht2I+uBESgkps5tdvNX8JB9NtPwQ5JGE=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=rOeC+d9AHx8yTviIgillKwMxcBlQh4SZVCw6cMonf2g=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050909_596389_0DDEEAE2 
X-CRM114-Status: UNSURE (   8.12  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unbinding the auxiliary clock driver releases the register mapping and
onecell data while the gates and OF clock provider remain registered.

Suppress the bind and unbind attributes for this built-in driver.

Fixes: 5e63dcc74b30 ("clk: bcm2835: Add a driver for the auxiliary peripheral clock gates.")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/clk/bcm/clk-bcm2835-aux.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/bcm/clk-bcm2835-aux.c b/drivers/clk/bcm/clk-bcm2835-aux.c
index 351a63e5cdfc..81193fccd821 100644
--- a/drivers/clk/bcm/clk-bcm2835-aux.c
+++ b/drivers/clk/bcm/clk-bcm2835-aux.c
@@ -59,6 +59,7 @@ static struct platform_driver bcm2835_aux_clk_driver = {
 	.driver = {
 		.name = "bcm2835-aux-clk",
 		.of_match_table = bcm2835_aux_clk_of_match,
+		.suppress_bind_attrs = true,
 	},
 	.probe          = bcm2835_aux_clk_probe,
 };

