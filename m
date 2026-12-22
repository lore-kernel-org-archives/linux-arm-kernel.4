Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1975C606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HWoswggd;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WwD6tH8h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lh6wPdSvuG7dkn+WW+pmaLP5ICQkBB1uI7vs+2dnZLo=; b=HWoswggdno4/tX
	KfRkgKe9Pz03ivq/3GE4VfKAvg+jVJSTJKMXOzgdKOe7tCoBNhLHhhQ+rnaSH1lUwxVK9CmKt9eun
	Nx9FvOG7ahLgtDPeUEBhKPSGdb7dNO/L/VQgAc4nKb6JAtMOHAIgNzgjsujcZD/GqfRuDa+c5onEr
	HvEuZPE8VvNjgiS58m/eWxELD44LDtLcs8omegc1epFmhU73+1sksMKYpXVBbyd2V6mSEacY6B63q
	lOGd8s3bI67xmp3jqgj3iF5sTQ/x1bnQiNSD7cYGygV1vrnOA85MwT4zbcrewHkRjvFhWT9SG4UL9
	3f3PFbuluzF9W4i55SxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg68T-0000000BQl0-00kr;
	Tue, 22 Dec 2026 20:07:01 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg68A-0000000BQVa-3sDK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 20:06:44 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so868273f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 12:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797970001; x=1798574801; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lh6wPdSvuG7dkn+WW+pmaLP5ICQkBB1uI7vs+2dnZLo=;
        b=WwD6tH8htADsWva122Zz4Fcr958PKH1eN0T+pTrF6jmwRhc9BdhNcM8YNTazKWOFtG
         Lv0JGehIBcbI0Ax11HLhsSds5kODjGFXLB9q1U/RHpi1ilWITGZCUfxIQfsMgGLJ8v4m
         89JLhuW+clNqcFYcUKiuZUqnG1WjpO6x+7aYL6kxQZYXKFpVnXoSKvc5+58G1pxVpJLW
         pyLtEE/nvb2EK3fcbhAIUSKinDrlc5fMjtng2CJzFMPBq/d3q9Xs3UJogFEPTm0poblf
         CMiobYpIEXtPe29plM/i98cquoCJcfO2NFVd5sjwCpzE3oKfqDQj93prfcKMTMoesXv0
         o+Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970001; x=1798574801;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lh6wPdSvuG7dkn+WW+pmaLP5ICQkBB1uI7vs+2dnZLo=;
        b=JasTW9DaiXBalrFOpPiHQIzu5xH3FHOKgQJWyat3NPoHcJ7D0n3bDKBlNrnWMQ/KvZ
         bFGmKb3EGpPP1MYz6b+uyhAjlC/2h3CRMkQ9mv4P+ljD3pJHfQ095sgwgAtiIJ2d3ML8
         5mBr2kL4ioWIVW7qyJoxaqw/3k39srVqStBZiyWkQyor/JD+hXFokFRNq1In0u1m/W64
         krNGB7Fev6bYpOqvVcG/yp2D/Sp4+lUb5B8DFIdWiCw2KHWNr2A2H1BzJZJ6OGzQ/BVT
         BZJKFIhRDiMH2VsQpZbl9tCPN+8BSpvQGgcbr/GyHiNcSv6V+28410YoVfYUC6ue1O2n
         w+VQ==
X-Forwarded-Encrypted: i=1; AL+hErFDjPUhBOc21sinXZ75Nls9BHQQ/sXMeDIzWg+ze+oEbk7NyYBMSaPntVaiRXe3r3lGU7ACPN89Kh7LNjXBFCJj@lists.infradead.org
X-Gm-Message-State: AB4q+uGI0RC+OHIKPnb1eqdl2I7ybYNnyXngquEimIOv2+/3yo56vnq6
	YvMBXXtW+PYW+Y+2C+k19T8uvnfjz7t0XDSPR1K9COK+aixdWvYu2vnnYPswh874EkA=
X-Gm-Gg: AZFdTZcLYbsodkCaDQLY00iEiA32Vu4afM8uJ3y0wDL3yeEZNiZeryt1ySS3U7IVlYl
	hnCJzmmDQAbbRWY7JTMGErbE3KSsm7Xcgn4FjudOoolSyFlGS07LsDTHgQRY9hGn2lZN1CX17pf
	LXOq1qWKsm07GcD8D8/bNlRnVwmfYfSDZhWdohuBjMFbUu/wZOyYM2irFMeWxQ8fTBTJcDnAwlb
	KlTmRB7mXxYMkl84T27KhZy+jQIxQnCussnOdAxuHn51Zu0P4EOFooW4+M9eeLbnQwrC1+gqwIK
	Sv9cFI+wBSK/kP5KVaVANWbJH4ON7yTwSONeDqksD4SwAl4T6rIrEM6RvsrdCek4rP1B55trfIB
	bVUcnoM0uDv0r0Cs38leZpdShNv/ustaxxMu3j/qU8bzW4m011SFgV1+lG1qLTQjaYzG4uDdD0/
	/ytv2PohFNZ6p3Y2lbE//pre3S2fYeB3iSLz5a4VL9n0aJDddhG/qnW03bWgcLdbCKdwM8aXiTF
	KT2waHzdC5nrw2dEzE3fWhlbFxFNyqz5repbJMFj9qsEqWRxhC7t/HPjqpMUQjgx2dcg3KcEPjf
	9U9O0Jkmm+NjKq/0wNPXrTf9K4/oaykwM9fTPMCQ3mGRPqT0EHiwfap2Cyv52FBj1aByYkbebg=
	=
X-Received: by 2002:a05:6000:2f86:b0:4ef:df65:edcd with SMTP id ffacd0b85a97d-4f00def0ed3mr5912325f8f.38.1797970000879;
        Tue, 22 Dec 2026 12:06:40 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:40 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:47 +0100
Subject: [PATCH 3/8] drm/meson: move the G12A RDMA reset to
 meson_rdma_setup()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-meson-flip-fixes-v1-3-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
In-Reply-To: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Nicolas Belin <nbelin@baylibre.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Artem Lapkin <art@khadas.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=1557;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=RA1k4RRaUdBDs44UvkHhXYpT4Xw/z+SZqOSvEXb7QU8=;
 b=GHO0KUBndKGjy+bf2AzXvfsX+/Vc4C4cdlaijxujzYrh9g04HbJ68ZGirLcbMeT65rvO8wKHE
 c96vewFmkGbAstFcdZNjL0lEaWGS5GCdsiVXKX491yeqAYtAyaodSoT
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120642_985177_8C72BEE1 
X-CRM114-Status: GOOD (  10.68  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An RDMA replay can outlive the vsync IRQ. To stop it on a modeset,
we need to reset and configure the controller without allocating
the table again.

Read back RDMA_CTRL before restoring the configuration.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_rdma.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_rdma.c b/drivers/gpu/drm/meson/meson_rdma.c
index 130382178c63..02ab3011c568 100644
--- a/drivers/gpu/drm/meson/meson_rdma.c
+++ b/drivers/gpu/drm/meson/meson_rdma.c
@@ -35,13 +35,6 @@ int meson_rdma_init(struct meson_drm *priv)
 
 	priv->rdma.offset = 0;
 
-	writel_relaxed(RDMA_CTRL_SW_RESET,
-		       priv->io_base + _REG(RDMA_CTRL));
-	writel_relaxed(RDMA_DEFAULT_CONFIG |
-		       FIELD_PREP(RDMA_CTRL_AHB_WR_BURST, 3) |
-		       FIELD_PREP(RDMA_CTRL_AHB_RD_BURST, 0),
-		       priv->io_base + _REG(RDMA_CTRL));
-
 	return 0;
 }
 
@@ -61,6 +54,13 @@ void meson_rdma_free(struct meson_drm *priv)
 
 void meson_rdma_setup(struct meson_drm *priv)
 {
+	writel(RDMA_CTRL_SW_RESET, priv->io_base + _REG(RDMA_CTRL));
+	readl(priv->io_base + _REG(RDMA_CTRL));
+	writel_relaxed(RDMA_DEFAULT_CONFIG |
+		       FIELD_PREP(RDMA_CTRL_AHB_WR_BURST, 3) |
+		       FIELD_PREP(RDMA_CTRL_AHB_RD_BURST, 0),
+		       priv->io_base + _REG(RDMA_CTRL));
+
 	/* Channel 1: Write Flag, No Address Increment */
 	writel_bits_relaxed(RDMA_ACCESS_RW_FLAG_CHAN1 |
 			    RDMA_ACCESS_ADDR_INC_CHAN1,

-- 
2.34.1


