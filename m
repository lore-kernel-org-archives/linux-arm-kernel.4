Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BCDF606A6B2
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 00:03:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uHYEOF9i;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDZw4upD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R2O9ixsjiKLUJuRb29OcTSyZsQI1rKD89T0Os+kzNHA=; b=uHYEOF9iMbE9A/
	vryfPpp+efbcazLKH6CCaYkhTmY0AnWfV13JfEckIgdH2xlmH8cDRFroLdMuyALqJy/ESR5grOVNE
	/jinC34APFbx5lKJlxUrmgeUJ0ygeLG0akzvSH/0W2locglIDDjwX+e3KHhLf1apZVICTadAycCKK
	sqXfnF1hUsKGEhXlvPYLQjM/TRFYlbjM6zySFQtO9XILUDnNujFScnIpV3uMT7+58oCRT9aczEX5w
	cH3DUxUG+4zhv49dqha08TK1/H9SKHwa5ZWamubqEbCBUGzQERP0TNe3CQF9eeb+7LSBkXJgqVoxB
	t6Feeh057CiSGi1WMcag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUe-0000000Bt19-2neZ;
	Wed, 16 Dec 2026 00:03:40 +0000
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUY-0000000Bsxo-34km
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 00:03:37 +0000
Received: by mail-ot1-x333.google.com with SMTP id 46e09a7af769-8652e4a214bso1125955a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 16:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379414; x=1797984214; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R2O9ixsjiKLUJuRb29OcTSyZsQI1rKD89T0Os+kzNHA=;
        b=BDZw4upD8jzeUaeLP7/ch6hcHRBXdzMAeBVPMrmr8FvZulhuULR5dAGOimGVndGEJw
         00So4lUjaex7yF7QXSLLg/OZ8q9qLrRyXLcz6JcpullZtEw9VOMIcjq7EUpWLmuP0EXZ
         OxNIXIrVgtHN7bXqnUQKkC6U80ijaGxw5W6Zgs8dLDxHlmGp4swKkFzmGRaHZYoeVVIi
         mTlLLhJLZyBjHJFxVNwqsvjI0Mcpv0OQSGLhd20hoF5l0YPStTbT7F9q9yGUBGjAjMzE
         Tb0foC8b2d87z44ftKr7bB7ZhXOcCXWrHXhCn3w5Gu3VEnyoTLtpt1U0f4RfJ1ZoBiX1
         chAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379414; x=1797984214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R2O9ixsjiKLUJuRb29OcTSyZsQI1rKD89T0Os+kzNHA=;
        b=xoDRCGScRZJElFKUGSw2iyACf/eyVx/IPM5EOc+Wo9Qm+C8T8h5xjFBSTYfuTkin5Y
         fQ5SQgKWVHU9Ph4P58yjSb/604v1bVkuoLSgfbUSR4qaLXHgk8HwH6obk08JIuezy4sF
         er03cbNoztEQcR9n7FxZEa2/GOb/veX7Jq8as0HeVG1OIsqbY6fNsqgdtUjoQ3O+J2Ib
         hnr6lQIfqurPlFfV/SAnOHK5a76D3au0dSx7dWbbO/sZgZ3PcnhWTjh3Fm/o3zBZaUco
         LB7VHk5bQEQRrJfo3LPoUJdJTvMtmGF8HEqogwqG/UBRwq6KPSBfsd7v8463O9BwEu05
         7xCA==
X-Forwarded-Encrypted: i=1; AL+hErH4XF830AhqNbbQovHLhLznhBy9/sb4vu5CL43XlfAZDR3TUjFGvpQ5cMKgfyLFrHYAGV/oBOy6ICGUsTLbG46c@lists.infradead.org
X-Gm-Message-State: AB4q+uFgPmlB3DAytnup3AhYx6vNRFPgWl0yZNJESDDhFeglPVmfdOtc
	Ol4U83+zGsAQSrEFkgZPaaWVnKdfErV6bwXp9M8tp2saH+0F6BLYPYwi
X-Gm-Gg: AZFdTZeY4I341FoUW80+mjG5Z9oqqaz1cDxx/xN+RoVErdfHGBSEBxxKPGSdDpSXx7r
	IR93kW46o37JU/E2HfYd7aZDi3tk645W66m3Nn20h8EXmkWMS+zhqSu1pzyq+2zvKMpt8avk1jO
	pUpMFfO4mGckKQhqycxjvaZ9OubGr0NvFuw2hyy6IpYN+Xdkn7soLE7+uNT7vVMeyiirbCd/PP+
	VeqwAttB9OxGI55F1eSykhtEcIIPtRgaH1Fjtjf8cKmeSLcS+nu5UHfDc+9K4Ulf45W+E3gexeF
	GwOu6LaHjpyYxM+pVkO/ex8h5efztIQAe2Hu91Od+Y4rlt0Tix3dNnbFTFzknkXNC5gx3iUMrww
	MaXRStOD3c+S9WneznQAftDLdupULbqkjYD5ys1siyoMJB/T7Ei/epJPuPZqsRi6aYB4MitxnS7
	boIJAv3ZhHPwBYw5Hnx1F+Lgh5E1uJCwSpUS3ukWo4i3cjHz6IYXcQLDWklUaq+xJ0n2eAD3R8f
	AcPD9bh1mBt3QlGcnzAD03DT4bcbKPIg3s/m/hkImDEezuRXG5BxKhrbdOfSGbMwAANak64Zq/s
	8LvXQrHI3e6bNECvw1ZpPCzRQhmY5BfQy1VG0Q84EnzS7rIGfTOupW/6RL9wWo8bgWtxdMKolzm
	82kiRbx1HXVkL4Ts1Nig3Lm5gSp0L/elMmcdAYDglz9GCo2HXakfY8WVajx4noeh8JrrW1Lotxr
	XSPvj0YP+SRlhJPfetsO9bQzGxKZW20OLX7jgEi7aHrn6IOXKurEmv2DgKJnIZyowyJcvmHpCUZ
	IzhvII6wrwggp/a4jJHaYvC
X-Received: by 2002:a05:6830:1e6e:b0:866:1c56:2e3b with SMTP id 46e09a7af769-8661cdf729bmr182377a34.17.1797379413559;
        Tue, 15 Dec 2026 16:03:33 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:02 -0700
Subject: [PATCH v5 03/16] dmaengine: sun6i: fix physical channel index in
 interrupt handler
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-3-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_160334_893283_24A0C9B5 
X-CRM114-Status: GOOD (  14.46  )
X-Spam-Score: -1.9 (-)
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

From: Hongling Zeng <zenghongling@kylinos.cn>

The interrupt handler iterates over register banks in the outer loop,
but the physical channel lookup uses only the inner loop index. It
therefore handles every bank as if it belonged to the first channels.

For controllers with eight channels per bank, interrupts from channels
8 and above are routed to channels 0-7. On A733, each bank covers one
channel, so every interrupt is routed to channel 0. This can falsely
complete descriptors for unrelated channels and corrupt their data.

Use the absolute channel index, calculated from the bank number and the
controller's configured number of channels per bank.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Cc: stable@vger.kernel.org
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
[james: use the configured bank size and describe the A733 case]
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index a57f530c6f70..885cb237b2b9 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -605,7 +605,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 		sun6i_write_irq_stat(sdev, i, status);
 
 		for (j = 0; (j < sdev->cfg->num_channels_per_reg) && status; j++) {
-			pchan = sdev->pchans + j;
+			pchan = sdev->pchans + i * sdev->cfg->num_channels_per_reg + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
 				if (vchan->cyclic) {

-- 
2.53.0


