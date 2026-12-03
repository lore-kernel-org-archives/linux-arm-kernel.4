Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C1F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 08:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ou11x9Hg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YelwwY2b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oxCjKHPknQxJ0lBdEseis/WgFRsnDlZEueXp+r2PMrU=; b=Ou11x9HgiJW5k7
	tmpLHzEzAnFbbkQEM67DbFn3h8bELYzOefT7EbHwebI3y/proRftLofwA2buy8EGFs6neXmlAsy4K
	BEECZyiDgjQ+TGZQlPfPqvBXEKYBB0hOuqELs33PCBA371JCNXBYiN47OMxF0aBnW3EXUA0blx71W
	T6uvJU8BfRDn2hYDABi1zSKgydeKJo3ouZcR2O6J68sCW/fQJQGfFQimO6S2z+4Yi+JJTxYtSF7Ma
	9/pS23oNk5tO6QAUJ2FH3jzgAZq2ceJPq4bHoNYN/lqoaViiF7rb+jecK1h3hXbhttWfucq2ic8wM
	ymBwTOSLgLabVO4E1aAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ29H-0000000DqHc-0392;
	Thu, 03 Dec 2026 08:26:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ29F-0000000DqEl-05uV
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 08:26:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BDC6A45764;
	Thu,  3 Dec 2026 08:26:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E77A71F00926;
	Thu,  3 Dec 2026 08:26:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286396;
	bh=oxCjKHPknQxJ0lBdEseis/WgFRsnDlZEueXp+r2PMrU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YelwwY2b11NKLiecX1Z7dvzME6YSzyGuI88s8kP7v5qVw5w6BU9974LoOQSv+PFJa
	 rs105xrp6Mb7tPUS5av5z3z9YFtfTJIwi0vc/gslvb9J2YSZCtfdT8FSDAuOZG/FDs
	 SSiyTBCkLOq2d+vWbeHQd89pzRkDF4T+yXyeiwPRG1/J+XbcKtSvPIqhbhwsuoos1g
	 VVBv9jbcB5bLgCWQKV7d6L4I86M+dXJAvaBqJ2gClkUlNLQ9Jr0LghD2Mn6jw6X7Su
	 rcdK2xnXV9RRuvCYpP05HRnsPjzNP2m4fKO1n0WKD3MXuam6p8bIV6mmuuE1z5P6Bm
	 FtGVskeVtcjbg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Etienne Carriere <etienne.carriere@linaro.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 10/10] nvmem: stm32: Avoid OP-TEE session leak on unaligned writes
Date: Thu,  3 Dec 2026 08:26:11 +0000
Message-ID: <f53e9d28b35c2d6d6564d651a87074e602aa7223.1796286324.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796286324.git.lee@kernel.org>
References: <cover.1796286324.git.lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

stm32_bsec_optee_ta_write() opens a TEE session via
stm32_bsec_ta_open_session() before validating that offset and bytes
are 4-byte aligned.  Because the parent NVMEM device registers with
word_size and stride set to 1, an unaligned write reaches this function
and returns -EINVAL directly without closing the opened TEE session.

Validate offset and bytes alignment before opening the OP-TEE session.

Fixes: 6a0bc3522e74 ("nvmem: stm32: add OP-TEE support for STM32MP13x")
Closes: https://sashiko.dev/#/bug/linux-b95e4408-6d2d-4b55-a422-f96cba011647
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Etienne Carriere <etienne.carriere@linaro.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>
Cc: Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: Srinivas Kandagatla <srini@kernel.org>

 drivers/nvmem/stm32-bsec-optee-ta.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/nvmem/stm32-bsec-optee-ta.c b/drivers/nvmem/stm32-bsec-optee-ta.c
index f89ce791dd12..7ffeaa4258a1 100644
--- a/drivers/nvmem/stm32-bsec-optee-ta.c
+++ b/drivers/nvmem/stm32-bsec-optee-ta.c
@@ -211,14 +211,14 @@ int stm32_bsec_optee_ta_write(struct tee_context *ctx, unsigned int lower,
 	int ret;
 	u32 session_id;
 
-	ret = stm32_bsec_ta_open_session(ctx, &session_id);
-	if (ret)
-		return ret;
-
 	/* Allow only writing complete 32-bits aligned words */
 	if ((bytes % 4) || (offset % 4))
 		return -EINVAL;
 
+	ret = stm32_bsec_ta_open_session(ctx, &session_id);
+	if (ret)
+		return ret;
+
 	memset(&arg, 0, sizeof(arg));
 	memset(&param, 0, sizeof(param));
 
-- 
2.56.1.911.g883d8bcb20-goog


