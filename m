Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A20B606A325
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c7c1FYaW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEPvEkiD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2AonrlBEeskPIRmMjlRJibKWGBoKnC3A4r/IWE7ZZas=; b=c7c1FYaWhAtjEE
	qaHuyHRnf/lWEkziOGw5XIbcwWxf1PVENHGAgkCNj3EP0yZDe5mYq4MX+WJ87v41iPMxXtiwmtsWl
	Z+kTsJmZtBNmB2PMsulRQSLt7BvtN7SvwpNKM9h/YRTRKI2OP51NOOT6LkcG0C6Dyikdo1qldBmAb
	tz1eyT2m3RJh8V6hOP87PrW/LpfFOpu/6RbthtXXKRg1AdX5Ny4TdeLvGJ9Noo4iShdTDBMfhBfZW
	bE4YkvOctoesyMS/iE0XrM6FdGfaj3hCCN8hqO76ySyT8EXQc+hwrNV022yZ5OW3NrJLKep+w+iGe
	xoSrmFaFDsXa0iXhDJJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgk6-0000000ArPo-0RU9;
	Wed, 02 Dec 2026 09:35:14 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgk3-0000000ArOI-3t5K
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:35:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DD1AB620EB;
	Wed,  2 Dec 2026 09:35:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CEC61F008A0;
	Wed,  2 Dec 2026 09:35:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204109;
	bh=2AonrlBEeskPIRmMjlRJibKWGBoKnC3A4r/IWE7ZZas=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UEPvEkiDRGQRj4jD7FkESONEDil/jjoUwzhCrvWcFekD+cp8hCuaP6isUmxBnGoqi
	 s35z3PCxX0dr6H4XbvQ/Fl8kWE0MB+2q/GGMb49yUZBdPcnO5GhDvly9eYzTHmHorP
	 4Sq3KE9CR0rChTGIikTk9VGAC2hZbGHre0ovQ8qNfnKF12dud+OY8+B8sB2tBI8+9c
	 WYESiUulTW0opBix3kvDXCRJWWnd1tvS9vjFnxxAL5Z78O4ipI8vC+xlXAQ7YUba2i
	 7LgmRcDSeYtT+1EM74a7dOHLqSloKHup2sePKAn3xnKVYGOpf6JSLzLulw+1wgtixI
	 cLFXKonTcna4g==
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
Subject: [PATCH 4/8] memory: stm32_omm: Fix double FIELD_PREP() and clamp for REQ2ACK
Date: Wed,  2 Dec 2026 09:33:51 +0000
Message-ID: <7fe1628eee5eebf1cd584af822dfd423aadd2083.1796203994.git.lee@kernel.org>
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

stm32_omm_configure() applies FIELD_PREP(CR_REQ2ACK_MASK, req2ack)
twice in succession.  The first call shifts the value into bits 23:16
leaving bits 7:0 zero, so the second FIELD_PREP() always masks and
writes zero into OMM_CR.  In addition, CR_REQ2ACK_MASK is an 8-bit
field (maximum value 255), so clamping req2ack to 256 overflows the
field mask.

Drop the redundant FIELD_PREP() call and clamp req2ack against
FIELD_MAX(CR_REQ2ACK_MASK).

Fixes: 8181d061dcff ("memory: Add STM32 Octo Memory Manager driver")
Closes: https://sashiko.dev/#/bug/linux-92be9e12-b6dd-44b3-8d8a-00635a3c1527
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/memory/stm32_omm.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/memory/stm32_omm.c b/drivers/memory/stm32_omm.c
index 5ff63870421f..588e67bb1cc9 100644
--- a/drivers/memory/stm32_omm.c
+++ b/drivers/memory/stm32_omm.c
@@ -240,12 +240,10 @@ static int stm32_omm_configure(struct device *dev)
 			if (!ret && req2ack) {
 				req2ack = DIV_ROUND_UP(req2ack, NSEC_PER_SEC / clk_rate_max) - 1;
 
-				if (req2ack > 256)
-					req2ack = 256;
+				if (req2ack > FIELD_MAX(CR_REQ2ACK_MASK))
+					req2ack = FIELD_MAX(CR_REQ2ACK_MASK);
 			}
 
-			req2ack = FIELD_PREP(CR_REQ2ACK_MASK, req2ack);
-
 			omm->cr &= ~CR_REQ2ACK_MASK;
 			omm->cr |= FIELD_PREP(CR_REQ2ACK_MASK, req2ack);
 
-- 
2.56.1.911.g883d8bcb20-goog


