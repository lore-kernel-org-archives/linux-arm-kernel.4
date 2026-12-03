Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51983606A6B5
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eQHhhIy/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dv/eVmxM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wNqCrKfDeVMf2KvCc+Tm/YEBZdLYDpw6QNo54GsfyCI=; b=eQHhhIy/yxiqU5
	KR6jx/SVdZ2i9m9KB1VIAy3b7Aaj79HljzGfI/l5f/VyNgkEPO6E69MCiNGHICKUcbeC+DjaEnHan
	8H580yGPRPV0nRutvWqKoGR/xnfgBTZKLrQdgoxIRyNOVK7Wmittq5c8akHi5i+ynZCnFt7As87Pv
	VGDiEn6FUzpKVa0+cDaWu5e1NryVrf4UmyztKkJNj2D+2XUCj2dv2de+3YZmrG9rK54eOQA9dGV59
	tf6bhBpsKS2P0epap6hu7Y7qa2g2KsX1BkiLkoGzalMTYHRuiRTK8HVvAv8KFkvpEprh3A/T6TMXc
	sGGFe/zbwY4E58uUuMAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAgb-0000000FSlk-0aGu;
	Thu, 03 Dec 2026 17:33:37 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAgX-0000000FSjb-0Uo5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:33:34 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so116542695e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 09:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319211; x=1796924011; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wNqCrKfDeVMf2KvCc+Tm/YEBZdLYDpw6QNo54GsfyCI=;
        b=dv/eVmxM0+Vx+gYiCQPfiZdX+ODLoYCOmOIkrYMTJr6I1RQMRghRUrHeAlU6xG2Ugh
         eu1vFFwUXqqZEQuoshkZTjM5ef1anWF2yr/w8sfu+GaKOnhjLdCfSP2hv7NfvG6C1g8M
         C8E1c/MDwWGHE/SmuFCmdnrv0ynqP5NZR5ypEMzf8ndrqlraPmNQW+87TYJl2RtBgDL4
         l0YGfs3BktvtdUvfBlXqrMlPsmlZUKSDi+/S7qzcj4169NyfMlmp/RAlb7QE8EHB1DCe
         qGu8vsL6SfYBX0sshLv2/DA8GR6qoVDlcIJpxUOzpcLPZjpdhvMoqjSiBWBYVxj8GUyE
         VWtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319211; x=1796924011;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wNqCrKfDeVMf2KvCc+Tm/YEBZdLYDpw6QNo54GsfyCI=;
        b=BjGBL6aDcVhr4nHb+Bpd7UOmpLMBtxGrdNKMH7ZSayqcPuWPPhM+BgahBcKYeCNus+
         UR7vzMjMPYbac1jsFwr2gngKE2019MV3OdXhJGELIchq+bHHKHW/lOY+07/WLdrMvLhu
         CEqS8ZEgJ4UAVX9WgALsd5iFahqPiAAHUhnqzGVkOBDgvlF1AME43hxi5elOKxi+hk2g
         pIplKmXbTyUr1HTUymlnvuntl6KZ8lH+itgJ4Sy8FR40UlwpEfZHRpcGsa/zdhM/wobS
         hG2/qPUQmqKGZdEvpJjXyxJGcNQdWLPKdwUS08PWgnOzacH2fc2u9aCbCdTcuAQjT/vv
         ZbTQ==
X-Forwarded-Encrypted: i=1; AL+hErH73WO/yX/hormJy2xN4BR9YyLlTkiDo3M1SZm6tcNxFNdnSq9ey4exonXTm9Bd1wEsKA+BtmcplpyilJjyHmKr@lists.infradead.org
X-Gm-Message-State: APuU4Z88y1dXfsx/0o/zcmAO029HOL0RhU9JIl10Y6kp747M6zSMIQGT
	cM02kJwqPAuQYqWNcStVID6Pve0sI/+EVHLuenaLdAp3yqn1V6Yd1RhT
X-Gm-Gg: AZFdTZc9afjLjRKYNHSU5DK7aO8g5h0YSZFeIWMFbe3uG0YMMum+UJR/FMHKzzluSoJ
	c1axB9L6B/g1P6iBnirbI9HtfAqf/7eDLit1Ku3Znzza7i8gMDQgoag9yhQG368028/Atbv5yhJ
	SqV/MMmwRo3/DMf2CIf6eKKsk1B2gDZpVBpnwRjmNHrMAeVhDYePtSjPfnAgH1ua+a3X8Jvpe8/
	5iKFt0Kj2I7PBxFQDLEtYa/YiMFUpMz1SpFuVVpbKV0Pvks+RMKD010Nmi85iPmC8AC9R61uMuS
	wgloiGhjhByCqEbSnRRyKAeeIHmb2j0balQpzh28sW7p0/jR9mO5jcT8IjXJ7sJr1mKUO8WCqLB
	CYCqVNpxMOTJsip+iNMi5o9+ECWTFlklYc62ViFYwg/dffBvCO4ZNEGb0n0w5Vl78I66CYMuvb6
	Awa3SlkhCbTmPHvtGHYBeCvkqtuRHix4xabVFr8569RtCAQFaahR0mBGYiZOWHm5X45VB23edmf
	eI/R3vDFnO/DN0qogo5DYn3KDMoFKaEC3N3LUGAZbtBWdpLEooOa3tGLEhEGKEvnPobxRqJLMXt
	Q4466NNh2h+JcQ9g8GUJc23ah3Qpx6Qs4SY0Uuz+xKWw3Q4T5aen
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bb889234a7mr837953805e9.16.1796319211177;
        Thu, 03 Dec 2026 09:33:31 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:30 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:06 +0200
Subject: [PATCH v6 2/8] iio: adc: at91_adc: drop duplicate IRQ allocation
 error message
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-at91-adc-v6-v6-2-bfa754299f54@gmail.com>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
In-Reply-To: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Maxime Ripard <mripard@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>, 
 Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=885;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=qIxLqYRFTRYM/ARBWUaRKzBxu3BiTfpKDSf6JwjT9KQ=;
 b=1j4sVTq1r5VEHb2qBH4mhts6PpFQ+SNlxvD14zrFJXoJ/gNkIhG0FeXIIlOokBEgzEUZGrD+a
 u2eEFrG09L8CH9RhCiFJL0ed2ytovS9PUPh0Wa/zEQsXA20VRc8Cav5
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_093333_444256_28C4DB3F 
X-CRM114-Status: GOOD (  11.47  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Return the devm_request_irq() error directly from at91_adc_probe()
instead of reporting it again with dev_err_probe().

Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index a4b1d08e8081..9e7fa4adfc40 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -1082,8 +1082,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 				       at91_adc_rl_interrupt, 0,
 				       pdev->dev.driver->name, idev);
 	if (ret)
-		return dev_err_probe(&pdev->dev, ret,
-				     "Failed to allocate IRQ.\n");
+		return ret;
 
 	st->clk = devm_clk_get_enabled(&pdev->dev, "adc_clk");
 	if (IS_ERR(st->clk))

-- 
2.56.0


