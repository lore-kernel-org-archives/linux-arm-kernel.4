Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD68606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lHAOKaoh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7B25yAw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ig383HMVOJXHR87fP4QY3NOOL+EHXY9KYVEt+zuvnQo=; b=lHAOKaohHGqIE3
	xp1PtZS73ajbaeKv7kbctLc2ArqjIzb15vzVsGkxcVKlxwZbAVEh/Q5jcp9QAdWZX0u/qBGvXYg8q
	IkKP5jvR/5Ex1irnbFAaXauXGQ3m+xR1c6gHdnH6qw/B/3dlDDleLfShPqN8sBgfGd3qT/3cci7Yt
	KGSlQNxuu3Vaoqx7GybkKwpkZLAvAu4PlMkiv26JdGEKXeIjZItKLLAzvMXhrhymS+SpDlsyBOBtC
	oBBahrOtwoEhyQyvhb85YA7p4/6cO9DchSwLBwERaCYkSjc8rn1Y9D6/GTJTzFKCnAfu9Ac23/xVw
	V4izqJqCsWYHxUyYHJUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeVZ-0000000FIJs-3EcB;
	Thu, 10 Dec 2026 13:48:29 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeVY-0000000FIJa-43gu
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:48:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A50E84209E;
	Thu, 10 Dec 2026 13:48:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B87551F00A04;
	Thu, 10 Dec 2026 13:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910508;
	bh=ig383HMVOJXHR87fP4QY3NOOL+EHXY9KYVEt+zuvnQo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H7B25yAwYaDye8vVDCJ3yko7mtD+HD//H/Xcc0g4zWRYdIClPTMB/aJ0EHUVkWKy4
	 Op1MWRChaZ5vp3qnElrKnLR33Dn8M+8Fjhz0YXMHOFC6X+SHRhk6cOJvLn7JkrtfEj
	 4kEDXBU3pEVnvDYQAYX/NdTfve1nwuP2WzvJ7KTiO8hnpvJ4DpSf2r25sNZtSsXCDx
	 GUrimFNvIWimwpHCDQqo2O8zK64UydnyTiGbVE0SwVzQ+fpFu19NyW+B1Z4AyV+603
	 7e54YEmV7+Vgvw901e0Sclp/JRvBEAqNfiPPu03l1B864S7oHgoSe5eMxHE8Qbp+ma
	 tu3kb/ejkzxNA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Etienne Carriere <etienne.carriere@linaro.org>,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 9/9] nvmem: stm32: Avoid OP-TEE session leak on unaligned writes
Date: Thu, 10 Dec 2026 13:46:29 +0000
Message-ID: <20261210134717.2443039-10-lee@kernel.org>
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

stm32_bsec_optee_ta_write() opens a TEE session via
stm32_bsec_ta_open_session() before validating that offset and bytes
are 4-byte aligned.  Because the parent NVMEM device registers with
word_size and stride set to 1, an unaligned write reaches this function
and returns -EINVAL directly without closing the opened TEE session.

Validate offset and bytes alignment before opening the OP-TEE session.

Fixes: 6a0bc3522e74 ("nvmem: stm32: add OP-TEE support for STM32MP13x")
Closes: https://sashiko.dev/#/bug/linux-b95e4408-6d2d-4b55-a422-f96cba011647
Cc: stable@vger.kernel.org
Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Patrick Delaunay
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
2.56.1.987.g2ec0ab4260-goog


