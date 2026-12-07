Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C30606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W/llHOu2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCrOQBc/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3DXGUQ9jJmhHuo/ivbTJPveIy3J/sfMtOwoTCDrBkwc=; b=W/llHOu2myolYL
	tw+WImgYzqtCQYw14/tqC/FGtdZwx2nOV2gBzBJVgdcsb1AE5AHbqvsL2HgW92o132R6Fej+1QlGY
	LTdIFXG45cDaseWfrLzH5d+Uw/KM4eM21EYfA/b/Au3/Gn/C1qHDI/Z4YenmbSMQQabdjqlYA25ua
	xRRltOPTZyrxxpAgy/mMbXL+AfigtRFENa71y0YYEWoCeZok/RWKoZNiaD1KnThFqq40lrGj1TJ7E
	Zn1xGcY3SZQYcVm/Z+O//hVvij4S4yZ6WyC/ZWFufUnuNgPjZStBoYUcTRE9PFkUlC3+ltJWWp0mc
	pRHUJ6f0xMvgfodtr8jA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacRS-00000006fjR-0VeW;
	Mon, 07 Dec 2026 17:23:58 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacRN-00000006fda-1iKV
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:23:55 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so18146125e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664229; x=1797269029; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3DXGUQ9jJmhHuo/ivbTJPveIy3J/sfMtOwoTCDrBkwc=;
        b=kCrOQBc/t0t8RMhYWN/KmAOOBYP70imLVygqOsvudNGCTMfZfNhOeCyHYlylDN8/m0
         yp2bESN3E9zX2vzoiw3R6glCEntpXtccqPL3GZkFFEgNIGOeeFNhKbt4nR1AELMHXCrR
         8CpOJPhRA0QGv7OUD8O+GryNYwfeZtkL13XbJD/d5MifKw6+xizjc/i0t52JJndajTB/
         V4G5z9rBSFT1tSBpOPTaaXPYqMpyycqcPiBPdoWqu5Auj+7eRhvdXI29ydqOlX1rUdm0
         EEboDpiAQi8eL5uKibAXfyIvV+yvTkM+p8mm2dEy2YrukFAxtGFPTcYwOesjsjqPlnev
         l26A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664229; x=1797269029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3DXGUQ9jJmhHuo/ivbTJPveIy3J/sfMtOwoTCDrBkwc=;
        b=YlFqfKLmukqyRoEiJHLrVwkHwT09iw8IkjJ+fO/oZggpntqg7PrdlEx4aeeKBJHTrW
         LcwDKM/Gv5gjWlXvsP7eAPgtA6YgWxY58Tvy2n9QuXGvk++0pwN7y/VK694sS7iNj8Vl
         QFoeXjVExzSwcqhDtc6eLe97YwSKxCbNcjmSpSLzqPrzi9Qtt2KoJOVsd+zVGCUMaaDo
         niTejij1I4k869q9tE/tLedVq0XgH+38kiTQRNcPu7VYS9dw2IUjeAWgv504X6hAoi1X
         w+t8venB5SgvcszblCUW5VRg7/wugk337KWFK08rOAXMXVHxHrJkGJHraiaA3Hfc4D4G
         xoPQ==
X-Forwarded-Encrypted: i=1; AL+hErE42+fdriPM7N+rlaDUEEPZRElFf6xFIsYdpLJZFQOLoc5DduabSwn3LB66s9t0nFCQ1F0aQBmkMSeoAIogb8Db@lists.infradead.org
X-Gm-Message-State: APuU4Z85Zo9sYqpLB/jT5Gdu4HVepTHcHloU2A0W995ij6ifuevpqWyd
	ZZhU59nyznqS67P/lVeoaqKmeb087B0b1dJYTNZBJBGW5s8FMcfK6hie
X-Gm-Gg: AZFdTZfwUMgLsRNyepCQR/VOeoP2GC9pcuRkXf7iclQ76MtrTTbHC59JZy9DI7I648T
	EuVbIrHolGE9im4sebeRBNm3QBJg+nksa1u2wVDeaUSZ6QVMuUnqsA/TVNghILdx3bukE8ccyFg
	MA6I96QRta3zN7EYxAy4U0UN/xbQCq9ImMRZm1eKrxBNlkJ8E+hXItfP2Rxje66T+hTgVOxrKEb
	ddM8fG3uJbyqrILB7jzbVRdJVOnyBK2zXHdGF1spOHRjTyPJzwBL7bF8PL3DU7u8f57fCJF2KMP
	unD193gt4dfQaxrFt5scbJisuVZKAK4K9A2/ucmiqCEVFxEyTXzhXbwiDqyyRmr0VN38yW92vUU
	S+bJbXYnfboZMnnHM4x9eTlZ0GGWDrc4YaC7J8cw5AExNTgU+tHc03llf7jj9oxPRU4ttAggG2Y
	acM9w72+NGuy+E/nZSBL14wNxJrLtsEoEBSB/Hi6McgLv+BWhOoYZNjDXp0NVuLqJjNj1SQwjYs
	oGRF637WvXEbugpvHj4bcANIssC1wp9vk1PAmyrJaAj1E4lSHRecAe6C1YDH3BT6CWKWVPG3A34
	XOsncrz6KrlcT4EAo3NkTS+qJsUM5F0QCmg=
X-Received: by 2002:a05:600c:6994:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bbeb8d0a44mr212846745e9.26.1796664229126;
        Mon, 07 Dec 2026 09:23:49 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:48 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v3 3/4] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Mon,  7 Dec 2026 18:23:43 +0100
Message-ID: <20261207172344.3616028-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207172344.3616028-1-mehmet.fide@gmail.com>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_092353_507232_B47EC0F7 
X-CRM114-Status: GOOD (  13.66  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The buffer of a DMA transfer is unmapped in the DMA completion callback
only. When the wait for the completion times out the transfer is
terminated, the callback does not run and the mapping is never released.

Unmap the buffer in i2c_imx_dma_wait(), after the transfer has completed
or has been terminated.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index d8b4b1df2fa8..fbfabceb29ac 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -469,8 +469,6 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -485,6 +483,8 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
 
 	return result;
 }
-- 
2.56.0


