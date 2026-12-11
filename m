Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386A0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 20:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XDuPUbux;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ei3xaJ4B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lY7YkRjwk+IbhSHlpUqKpGTfgk190zmuS3YscOzdm2s=; b=XDuPUbuxw+QpEmrODvRaes358Y
	qgf5TyiV0vkt7IcF7XBI4pywbsPaohbYBoiYMDZbwyT940G5DgrmEcxa0rjJ8yKyDwRdNfK0X6R6e
	NzYiPD1RVT6Y7pjnz9rDj6gED7iSoNmRxHYnb93Z22v7jFaSY6KeeMCDfH6yHSmt5oZ7IkULRXEmI
	XrSNJS/yT54E3oJ9JuC8+EFNHn6NAPplZk/7kNxtNGoBHttVl11WUqdv076jT7R9QpBv+MUzp6jUl
	jFBJI9FZgZQVjVbTALG3RViFXbZ7JNeVZK7r8EEAfQFJgIOBOSKqMeSCizkJFh7ooIN8nEK91UQzG
	nDnSYTfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc74T-00000001tY8-2QKh;
	Fri, 11 Dec 2026 20:18:25 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc743-00000001tCa-3tgu
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 20:18:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5E23562057;
	Fri, 11 Dec 2026 20:17:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797020279;
	b=rsrxJhOQt04x1B8GQL/JPUtmw+SOcAwPSs+Tg8fO8zTRTluE+g+MeFaABO8sKGqsguGz
	 Yl95OEWU8fWQ8qC/xcjRY61d+axE6drNYoJAoxjOh9Sf6UHrFXkR+Y8uDMvsbJEqBmbbQ
	 mU4PFdMZEXkrrO414apLTAnGXom2OVcC3YaEgo8qNrQls0MZDScoTEkJXSfKtMLQMGIL3
	 cCqiUQJkxMDCeq6tsDOcQTmWQ05ooSwcFthp+TICCm2OZA8zL5pk6VjiuSbCEokK7Bu+K
	 44gp2Bg6mEloRg9GzAwvEospVAAYYGjX2mkB10Gpn6SiwPuifEjSl0J7slPc9Ah6XbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797020279;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lY7YkRjwk+IbhSHlpUqKpGTfgk190zmuS3YscOzdm2s=;
	b=xRmOrm6+NYcaoH4XWXm59hOTlh2q+NCqiN1UhopgrtvRloPJzhQT7ILTkqb1PdyutvdL
	 m2nkgl1+R0z+A13vwR5JL2Iq76Ce6Et3lYq2iPCRToxc+KCMppXMfbB7WCotyclsSE2ec
	 chGJmp/K8PmdEER7urNgD1W5kz0bG/afOWsiU010XVLcIdlN5p+UN5jmw4Zcyj6M0XNg7
	 JGgGH7fijcNReBClohiEYY3Oolum03BqQlJlQwJgy+OH6w20m+9ESBjc+QqIWwMDvpe06
	 TXFYl486+j5dvyO8/iMjDEWMSJfTeo3Tla6p/mwXsBbVtlfAx1BP67esHo2qykiPu2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C746B1F01D65;
	Fri, 11 Dec 2026 20:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020279;
	bh=lY7YkRjwk+IbhSHlpUqKpGTfgk190zmuS3YscOzdm2s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ei3xaJ4BufblIMV4GswVh0S0yrg1g7LAs3VL6lGR3Lb04/J291Y2W56Zpyv0oCLSo
	 xCiVUgbwBQJEHulU9KgjdlOE8BkavmDel5cQp5FX7wxGOkbazYELtxW7clOwXOG7cQ
	 bL/3P9QqiBRPLWsjDUs5/tlonIlMpq6CGKbSuje+O26I3Ey2f3iAyU/PHkBexH+blf
	 kWpN40femv4tiup43WEaG8Y5TxYlCme1pGUfY4gMSyC2JbE/qvJRexLe/fw4uY/j/i
	 OZmXZV+RIkXV23pFLKWIeiDDYrpUQQ+XhMBY48eXwYLINfBPc5W12JjMsVdaAtpE4L
	 q5yXuLBZakn2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9878A52A3A;
	Fri, 11 Dec 2026 20:17:50 +0000 (UTC)
From: Sai Sree Kartheek Adivi via B4 Relay <devnull+s-adivi.ti.com@kernel.org>
Date: Sat, 12 Dec 2026 01:47:53 +0530
Subject: [PATCH v14 20/20] dmaengine: ti: k3-udma: Validate resource ID and
 fix logging in reservation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-dma-upstream-v13-v14-20-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
In-Reply-To: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Nishanth Menon <nm@ti.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Sebin Francis <sebin.francis@ti.com>, 
 Sai Sree Kartheek Adivi <s-adivi@ti.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797020263; l=1811;
 i=s-adivi@ti.com; s=20261124; h=from:subject:message-id;
 bh=2ClZcg+oeww4L9k+0psk3p8Dhx0SCYx/V6BaTQ4DR1s=;
 b=yW3sSIk9TiAsrm9Ixn69UMhAnSQY6wJYs0XwxdNS7/IystcngLQ3nLY/3drM8RqzFbAcohLAy
 85Ow4xhz8qkAeHOa4DsDf0U1ryfDInFvdnLWdeuUUfiKk+N50q0F+7B
X-Developer-Key: i=s-adivi@ti.com; a=ed25519;
 pk=EtOwVxmXDuYMgw3DqFtPDBpf8ZvbO89w1fJm4w5yPI8=
X-Endpoint-Received: by B4 Relay for s-adivi@ti.com/20261124 with
 auth_id=1627
X-Original-From: Sai Sree Kartheek Adivi <s-adivi@ti.com>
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
Reply-To: s-adivi@ti.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sai Sree Kartheek Adivi <s-adivi@ti.com>

The `__udma_reserve_##res` macro currently lacks a bounds check for
the provided `id`. If a caller passes an ID exceeding the resource
count (`ud->res##_cnt`), `test_bit()` performs an out-of-bounds
memory access on the bitmap.

Additionally, the macro returns `-ENOENT` when a resource is already
in use, which is semantically incorrect. The logging logic is also
broken, printing the literal "res##<id>" instead of the resource
name.

Update the macro to:
1. Validate `id` against `ud->res##_cnt` and return `-EINVAL` if out
   of bounds.
2. Return `-EBUSY` instead of `-ENOENT` when a resource is already
   reserved, correctly reflecting the resource state.
3. Use the stringification operator `#res` to correctly print the
   resource name (e.g., "tchan") in error messages.

Reviewed-by: Vignesh Raghavendra <vigneshr@ti.com>
Signed-off-by: Sai Sree Kartheek Adivi <s-adivi@ti.com>
---
 drivers/dma/ti/k3-udma-common.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/ti/k3-udma-common.c b/drivers/dma/ti/k3-udma-common.c
index eaedb32072776..884f60517a099 100644
--- a/drivers/dma/ti/k3-udma-common.c
+++ b/drivers/dma/ti/k3-udma-common.c
@@ -2047,9 +2047,14 @@ struct udma_##res *__udma_reserve_##res(struct udma_dev *ud,	\
 					       int id)			\
 {									\
 	if (id >= 0) {							\
+		if (id >= ud->res##_cnt) {				\
+			dev_err(ud->dev,				\
+				#res " id %d is out of bounds.\n", id);	\
+			return ERR_PTR(-EINVAL);			\
+		}							\
 		if (test_bit(id, ud->res##_map)) {			\
-			dev_err(ud->dev, "res##%d is in use\n", id);	\
-			return ERR_PTR(-ENOENT);			\
+			dev_err(ud->dev, #res "%d is in use\n", id);	\
+			return ERR_PTR(-EBUSY);			\
 		}							\
 	} else {							\
 		int start;						\

-- 
2.56.1



