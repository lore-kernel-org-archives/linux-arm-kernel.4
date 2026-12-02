Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF1C606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xzr0qz/5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KoTdGgF/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NCLiS9LgUVdG9FAruWxYKr9aVsT1S5OhT1sg7IP05kQ=; b=xzr0qz/5ht1XOW
	lfdoIDKwVyU3Ln/0A1jkcubUXs1Lhnwo9Co9cPCA9fRfz5SWbpCKLaalYOHMMbgfCRWpRhGFeJ6xS
	kqGTWEfVYJZdHl+sW089ttgzKfOIOYkE+8uW1RK1XLe4iVKFCQAhP7ZUfmnUNAdHUCMlzscZsxoSH
	Xfc/Tgipf9bnRvECBGdh6+I/6dGcmlPIsa90VIeBgC+t0A/QDoe/JNQJu7ZjmGNjZ12yISZfourAW
	o7rJDGK2pCjf3dbOe71d8IrW8j9ppjlhWpapbE5RiLS390U7fcrUfyDfgenv4HXw6zqNbWa5tBxXs
	J8c69SDWH8ZEC2PAXJUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgjw-0000000ArMg-40Ml;
	Wed, 02 Dec 2026 09:35:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgjv-0000000ArMI-47Ud
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:35:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B5C3245424;
	Wed,  2 Dec 2026 09:35:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4C8E1F000C1;
	Wed,  2 Dec 2026 09:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204103;
	bh=NCLiS9LgUVdG9FAruWxYKr9aVsT1S5OhT1sg7IP05kQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KoTdGgF//kUIgCr+R9C3ri7blQvU/2ek9nCSBz2MXoGuYckJarnrQnDXXBitjP0PV
	 dSVD7zGlO9787VCCMRsqWfaHOGbEduvl6zvz95A3vpEfz3J+cM3hTILQuG2aDDjOaS
	 XPfJ3xdXgA0mvdoRmxyfOjtJMR62C9O7+z8WN34huAcdLDZCXo9DAKJ/Tgv5wt+KGE
	 S52BX/nU+K1yVUZIuO0gFt2ZTRmigfPPRWiyZR1qAYyCo2pKdRCk8UUotkdQmT+twb
	 jUGOtm7Ow/s724Oga/15ITpOyEcvDpyxLMO4UrxE7HdJq8R5P6gCPXPxwQyLAYXweT
	 91574pVXQ2D9Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Christophe Kerello <christophe.kerello@foss.st.com>,
	linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Cc: stable@vger.kernel.org
Subject: [PATCH 3/8] memory: stm32_omm: Depopulate child devices before disabling clocks
Date: Wed,  2 Dec 2026 09:33:50 +0000
Message-ID: <a7f884f8ebfd8b80acfdb14ed77ee8c1d652bc84.1796203994.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796203994.git.lee@kernel.org>
References: <cover.1796203994.git.lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

stm32_omm_probe() registers child OSPI devices via
devm_of_platform_populate(), whose devres cleanup runs after
stm32_omm_remove() returns.  When CR_MUXEN is set, stm32_omm_remove()
disables the OSPI child clocks while the child drivers are still bound
and may access their hardware during removal.

Populate child devices with of_platform_populate() and explicitly call
of_platform_depopulate() on partial population failure and at the start
of stm32_omm_remove() before disabling the child clocks.

Fixes: 8181d061dcff ("memory: Add STM32 Octo Memory Manager driver")
Closes: https://sashiko.dev/#/bug/linux-24c34b63-4c84-4d67-8ee1-eb7964079c44
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/memory/stm32_omm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/memory/stm32_omm.c b/drivers/memory/stm32_omm.c
index 3599683ab04a..5ff63870421f 100644
--- a/drivers/memory/stm32_omm.c
+++ b/drivers/memory/stm32_omm.c
@@ -368,8 +368,9 @@ static int stm32_omm_probe(struct platform_device *pdev)
 			return ret;
 	}
 
-	ret = devm_of_platform_populate(dev);
+	ret = of_platform_populate(dev->of_node, NULL, NULL, dev);
 	if (ret) {
+		of_platform_depopulate(dev);
 		if (omm->cr & CR_MUXEN)
 			stm32_omm_toggle_child_clock(&pdev->dev, false);
 
@@ -383,6 +384,8 @@ static void stm32_omm_remove(struct platform_device *pdev)
 {
 	struct stm32_omm *omm = platform_get_drvdata(pdev);
 
+	of_platform_depopulate(&pdev->dev);
+
 	if (omm->cr & CR_MUXEN)
 		stm32_omm_toggle_child_clock(&pdev->dev, false);
 }
-- 
2.56.1.911.g883d8bcb20-goog


