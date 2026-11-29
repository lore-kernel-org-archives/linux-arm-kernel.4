Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA30606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 07:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wv7o3Y30;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kop9hqhC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MZjCwHyRbthEcNPz5OPM0a2U0hk5cBrQ+vmHdb+yr8U=; b=Wv7o3Y30eOJB5o9JU8XPsXLnfr
	EkCMlnSN7OpwsK9nDKrYD33WMhPO1r7cX5M94Xe9PNFA5k+1d/xJ5BVhb8k9OqMUDJQ9dWBqsWvYG
	3CNZckVr1qF9naW08m+Yi/A0JAT1xzm3UkoZMW5Y5TM0ETJ4l6EEz3QhT48aXrAAR1U89UFHJzSz6
	qsXGWZ3+UVF58kwtdI3C46PWSevZDf8glvBk7VV+hXI4HHrXfSzbCKb5tMN3n8ef4ehzfgfK37c5W
	zcIrw3NvR20D+/jlu7gna5AOXmlYq75/NEfigdNtmLqRsv3BrSUfgIpDoMEuEVd839sKCX6ifvCWf
	xJJ8PE0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZJP-00000001efp-2fFE;
	Sun, 29 Nov 2026 07:27:03 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZJN-00000001efi-2fua
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 07:27:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1A8CE434DD;
	Sun, 29 Nov 2026 07:27:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937221;
	b=BHn9gijw7buOxMkZZhbaRYHHsKcl2mnSKTSyisy8zOiMhYE6QPdJT/VE0nmYPAkjLi/W
	 TujmOAQT9WBm4UrUgTmzvFr3eBFsi8z2gk+knWGEPdSPh7sroAD+xEV7bMpD6Zj6ccBKC
	 mr1m6eA8GRdT+v71M84nG4d4388EOKrQW57bn/jGHlDP0DJ4pbhQKIXWHlgDH+rNxRdgj
	 NbO5iIM4T971Gv8b92uNbJvZ64VsMBvFEJo2z11uss/SCEbq76wJWNGn+P5ij0UQQT5hk
	 51kwq54NjKWFsDfF7rmk9DwAweCoPUxWV45f0tmpeB0dmeaFOmfd3JEEJLEK+tfagwg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937221;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MZjCwHyRbthEcNPz5OPM0a2U0hk5cBrQ+vmHdb+yr8U=;
	b=fXjKrl9AaHCBNQfO8ipbzQ0SOf0SATA9pK5fH5SSqk5a+/2X3WWXfTXWCpSeT55ON0tC
	 85hzApEdjSBOvWgL0p+AqLI4OEZeyPY4daUKdKbMsio4yFF6iiI4R9nZhWvnbd/8JB7eI
	 D4cO45yyPAqqY06a8uspOqna9b5S0ZlDfMjp12UkOi9scX0I/mkr6cmBv2B3tW95sw31f
	 P7T5AftJoESZHm3bwma+AHqv2SnsrbnGgH2rC0EmbdDejFlre5hOFHbNuzoN1clybhRAH
	 TBM9eri1063MpaFDlaeYBOy3mPekvoNrGwjwXDzSKIAKVqihMh8Mqs5pLhuumsLCd2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9AC641F0089A;
	Sun, 29 Nov 2026 07:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937220;
	bh=MZjCwHyRbthEcNPz5OPM0a2U0hk5cBrQ+vmHdb+yr8U=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kop9hqhCagmxGuE9pDWhhTPcSZcNELfcINQEywXCjPSL7LyjjC4TVNTD6SI+rzfqt
	 IhPfVZMC6zeF6yWWbPeLEXd0zdGjqcW4KP7VDbuSBYRiiE+KzSaA4lUPOP6ldWqSx0
	 JyxPOXLmLVYXsCFUrfkWEQdX7anGep+MRReYsi4yNjhQ0NpVcXaFy7B68V6nkY3WJN
	 0GFYHLHDDajOpCSX4Cb4qSuDH/s8gM3406FnoU+WP662ejr2NnTg8wU/6lTyDtOnkT
	 4Bth28vN2yJmAMHfq2gNCxAmWGVmZhz1RASF1UMwgKgYODsrdjEf7cuo2JqB19NUTV
	 P27ujuMTuYLRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 25D044E393;
	Sun, 29 Nov 2026 07:26:50 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:26:48 +0400
Subject: [PATCH] spi: stm32-ospi: Fix runtime PM leak on resume error
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-s2p-c25-v1-1-6630ecdf4660@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyNL3WKjAt1kI1Ndk5REy2QTi2RzY5MUJaDqgqLUtMwKsEnRsRB+cWl
 SVmpyCUi7Um0tABIDodNrAAAA
X-Change-ID: 20261129-s2p-c25-4da9c48c734d
To: Mark Brown <broonie@kernel.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-spi@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937209; l=1249;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=KefyBHxRJmHCuMXgMGdcYc0MTKAwjNhH5S+mFor9Qec=;
 b=RwP+masvBr+noF1+QlWvH8vvh8ov7f9MkNaMyDIdLpfTe8E5wAAkqT3J+R9o1EJbQKxuCkwLL
 M6TGtGH1GYlAjbOdHFQ3uiQqOlrSDaqUUxMH00+dmXztfYJeWZrfh2B
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

stm32_ospi_resume() returns when reset_control_acquire() fails, after
pm_runtime_resume_and_get() has taken a reference. The reference is not
dropped, so each failed resume leaks one usage count.

Drop the reference on that error path.

Fixes: cf2c3eceb757 ("spi: stm32-ospi: Make usage of reset_control_acquire/release() API")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/spi/spi-stm32-ospi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/spi/spi-stm32-ospi.c b/drivers/spi/spi-stm32-ospi.c
index fa0e8e83cb1b..21fe0fbc9cfa 100644
--- a/drivers/spi/spi-stm32-ospi.c
+++ b/drivers/spi/spi-stm32-ospi.c
@@ -1035,6 +1035,7 @@ static int stm32_ospi_resume(struct device *dev)
 	ret = reset_control_acquire(ospi->rstc);
 	if (ret) {
 		dev_err(dev, "Can not acquire reset\n");
+		pm_runtime_put_autosuspend(ospi->dev);
 		return ret;
 	}
 

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-c25-4da9c48c734d

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>



