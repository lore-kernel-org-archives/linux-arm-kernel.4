Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED625606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UasrG75/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOvVX8L6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OFKH3FBbgkk008Pzq2rGSG6qkKsFlg7X+eE30uy/ElY=; b=UasrG75/L2tgEy
	4X9sIOjObNkKl0HntTipHw3mU1MPjENPPniYIa6FD/V9gDCdfSpMqodXodstDeIjjyI1gsY499kyw
	I/KhAhqsSnZqJW9iAYi3g95FUjzeud57rOCb0ojTcKjzqKNsrbOUvK7uhGGKQVuwgI+bj0ah410Pl
	qToPMZHg458+G7ncKo5hI/cFFhjSzUL0n+CaHfRvRw7C3M5OPtIDk/S4O9BZTKP/aS3bIqtx59tbO
	JiWoxp69kPFXBZPkIh/0fKpTgEuJNm6wB3kYmjL12+zlhn68Befvzp54OZQQFI8AUmpnAgg0QPPHq
	LnZenpZO5iAlaZZXRx4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgkH-0000000ArW4-1bIV;
	Wed, 02 Dec 2026 09:35:25 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgkG-0000000ArV8-1ttT
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:35:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DE214626DC;
	Wed,  2 Dec 2026 09:35:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3B751F00923;
	Wed,  2 Dec 2026 09:35:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204123;
	bh=OFKH3FBbgkk008Pzq2rGSG6qkKsFlg7X+eE30uy/ElY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UOvVX8L6kkgumarEArQjDEhWQcBn6DbCQbun8lSDvIbAW42Tepe7dhXRDNOWE0mce
	 iTQi/4XBMRq36j0eiH/7GZYTgp4wzpw+zW1yYmyQWsxpPOgAL2hIX0333gHwTvzikc
	 hNDRZsruGpCxxy9+8VRBXY0z/JdrLcc7IthosweuneAct+TqVcDjrsKJYPdF7s3mm8
	 kLPr98vJvBxyrxDG1xZma3/bFv0T8r7koNaZee+SIMWXWMOPlnqy2kmvfgYF1TmUt4
	 U+e7jky2SOJfhKqPKwBZnMEEApwXsyBRs9xxPPUWejwxp7n+LKIeL2YsDXyY3zmci8
	 go/KDI773XYgg==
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
Subject: [PATCH 6/8] memory: stm32_omm: Shift and mask AMCR value in stm32_omm_set_amcr()
Date: Wed,  2 Dec 2026 09:33:53 +0000
Message-ID: <38de9a4431c4d997fc56cefda75ca8d6ae01c56c.1796203994.git.lee@kernel.org>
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

stm32_omm_set_amcr() passes the unshifted amcr value to
regmap_update_bits() and reads back the register without masking
against syscon_args[1] before shifting right.  In addition, if
syscon_args[1] is zero, ffs(syscon_args[1]) - 1 evaluates to -1 and
causes an undefined shift.

Reject a zero AMCR mask, shift amcr by ffs(syscon_args[1]) - 1 when
updating the register, and mask read_amcr with syscon_args[1] before
shifting it right.

Fixes: 8181d061dcff ("memory: Add STM32 Octo Memory Manager driver")
Closes: https://sashiko.dev/#/bug/linux-c5113484-83da-4bf2-9016-a95d3bd37a5b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/memory/stm32_omm.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/memory/stm32_omm.c b/drivers/memory/stm32_omm.c
index c6f605531239..211ef9bc59b6 100644
--- a/drivers/memory/stm32_omm.c
+++ b/drivers/memory/stm32_omm.c
@@ -49,7 +49,7 @@ static int stm32_omm_set_amcr(struct device *dev, bool set)
 	struct resource res, res1;
 	unsigned int syscon_args[2];
 	int ret = 0, idx;
-	unsigned int i, amcr, read_amcr;
+	unsigned int i, amcr, read_amcr, shift;
 
 	for (i = 0; i < omm->nb_child; i++) {
 		idx = of_property_match_string(dev->of_node,
@@ -105,14 +105,21 @@ static int stm32_omm_set_amcr(struct device *dev, bool set)
 		return dev_err_probe(dev, PTR_ERR(syscfg_regmap),
 				     "Failed to get st,syscfg-amcr property\n");
 
+	if (!syscon_args[1]) {
+		dev_err(dev, "Invalid AMCR mask\n");
+		return -EINVAL;
+	}
+
+	shift = ffs(syscon_args[1]) - 1;
 	amcr = mm_ospi2_size / SZ_64M;
 
 	if (set)
-		regmap_update_bits(syscfg_regmap, syscon_args[0], syscon_args[1], amcr);
+		regmap_update_bits(syscfg_regmap, syscon_args[0], syscon_args[1],
+				   amcr << shift);
 
 	/* read AMCR and check coherency with memory-map areas defined in DT */
 	regmap_read(syscfg_regmap, syscon_args[0], &read_amcr);
-	read_amcr = read_amcr >> (ffs(syscon_args[1]) - 1);
+	read_amcr = (read_amcr & syscon_args[1]) >> shift;
 
 	if (amcr != read_amcr) {
 		dev_err(dev, "AMCR value not coherent with DT memory-map areas\n");
-- 
2.56.1.911.g883d8bcb20-goog


