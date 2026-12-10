Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6757606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d6AutQHW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxI+aw54
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n6bdEoWoYR4Mr/zesYK9qdqDD74HjaDqaR/8qnNq76Y=; b=d6AutQHWN7e9pP
	k868Cxy3tvhepJZYX0oFY2vOJqZg0LjbkgM/OG1e6Hy24RZUgM4f+6eJjiocQu4+Md41+w69qXIwH
	YWTwOXhNYrpSSgjHj98uUBmVunyNWSAUT6ffebIoLkt1Yt8cDXu8aIV7HIKr9E20ugyuzptvEUlEM
	H4ax1Cg5clbDSQnfZoCnCL2rM1ooW8kYGfKM2ID4FRL2UxdMBCTrd5kkgg+ANNQwCgiINWxfRD/80
	9rMzCYB0JAZd4aGb5pv6/fsarghE4FUSJB5zMdbJYATHwwwPQ+vRODvkLocrNGvM5HCggYEwD2bI8
	+45R6+ciPuA+guIikrkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeUf-0000000FHvu-3kIW;
	Thu, 10 Dec 2026 13:47:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeUe-0000000FHvB-26cw;
	Thu, 10 Dec 2026 13:47:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C500B62811;
	Thu, 10 Dec 2026 13:47:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AADF91F00A04;
	Thu, 10 Dec 2026 13:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910451;
	bh=n6bdEoWoYR4Mr/zesYK9qdqDD74HjaDqaR/8qnNq76Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JxI+aw54F0dW0Bc2E80DISydGQk6YFhGUsBrkM7XRA76s69f4kMbDaIEI5Q7z5n4n
	 S0hkpl2VguZ4lTEAjUgX70YDAQVi1jlLCjcStepEViSag/ZoD0xSGg8kUaas9S1fRm
	 hUX0dUI/FoH9TQhLZ+a1HUN1oUicnLK+vDHw7YhQKRTl64PFvNxswhfNTfxnK4AoH4
	 J4m/dCK75UfDl9xPY6G6vdAG4ow0dyCfFYZsfHpe8aTN7cRZeb6t8zq/6ATILVIuhp
	 WZjU9f0/R3GC3IasyspmAHn5oAg0GX+63JSq2E12oo0IXqc3/ETzgwZ6FlOSLU8Awz
	 RJjb2DNfcfYyw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Carlo Caione <carlo@endlessm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/9] nvmem: meson-efuse: Reject negative or zero SMC size in meson_efuse_probe()
Date: Thu, 10 Dec 2026 13:46:21 +0000
Message-ID: <20261210134717.2443039-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210134717.2443039-1-lee@kernel.org>
References: <20261210134717.2443039-1-lee@kernel.org>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

meson_sm_call() writes the signed Secure Monitor return value into its
s32 output pointer and returns 0 whenever the command ID is valid.
meson_efuse_probe() passes an unsigned int pointer to meson_sm_call()
and only checks for a negative return value from meson_sm_call() itself.
If firmware returns a negative SMC error code (such as
SMCCC_RET_NOT_SUPPORTED), size wraps to a large unsigned value and is
assigned to econfig->size.

Change size to s32 and reject negative or zero values from
SM_EFUSE_USER_MAX with -EINVAL.

Fixes: ad855eae6caf ("nvmem: amlogic: Add Amlogic Meson EFUSE driver")
Closes: https://sashiko.dev/#/bug/linux-0667e60b-53c5-4a5a-b9b4-bb6f8d7eb500
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvmem/meson-efuse.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/meson-efuse.c b/drivers/nvmem/meson-efuse.c
index 2b2a2c515ce0..029cad70a0af 100644
--- a/drivers/nvmem/meson-efuse.c
+++ b/drivers/nvmem/meson-efuse.c
@@ -51,7 +51,7 @@ static int meson_efuse_probe(struct platform_device *pdev)
 	struct nvmem_device *nvmem;
 	struct nvmem_config *econfig;
 	struct clk *clk;
-	unsigned int size;
+	s32 size;
 	struct device_node *sm_np __free(device_node) =
 			of_parse_phandle(pdev->dev.of_node, "secure-monitor", 0);
 
@@ -68,7 +68,8 @@ static int meson_efuse_probe(struct platform_device *pdev)
 	if (IS_ERR(clk))
 		return dev_err_probe(dev, PTR_ERR(clk), "failed to get efuse gate");
 
-	if (meson_sm_call(fw, SM_EFUSE_USER_MAX, &size, 0, 0, 0, 0, 0) < 0) {
+	if (meson_sm_call(fw, SM_EFUSE_USER_MAX, &size, 0, 0, 0, 0, 0) < 0 ||
+	    size <= 0) {
 		dev_err(dev, "failed to get max user");
 		return -EINVAL;
 	}
-- 
2.56.1.987.g2ec0ab4260-goog


