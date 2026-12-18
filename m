Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBAC606A689
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 15:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZYUMZk+L;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JLzC7cwv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qIyVW4diuLKF7Ky/CDg1uZggjJy0XEfg6jbXg7hGj0s=; b=ZYUMZk+LOvDhlH
	k/1LQgMfjqn17tsHcHtpq0Ld4ZlZNlxBGPFyqF8MMwGycoagr+iCN6zLP8LTCOm520Mfy7h0GIRkd
	I0Fj4qpD268yS4Az+vA1XV2zqE97gicXtxiFY+WRsMaZhmUsZ8JUjgZ+DyVcPAWvHZ6ZyJad45Q6R
	PuZScdZwtrldvDdi+0y3fBfc7uXBq7JH1ojPq7kBjfn3GuC3ZwOyGeZXiQhsl+h0CcQeitqogfY6s
	Molc38gLVtrvk5VcUyKLUf+H52DBcV/P0+HxuCfA7PJy81dwbbCNoZnEIOdQBH/rxYLYDy33diw9j
	SFEGD1CN8bPRrl2q0eWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZtz-00000002vJt-3COp;
	Fri, 18 Dec 2026 15:29:47 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZtw-00000002vIi-0Y4H
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 15:29:46 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso15862165e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 07:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607782; x=1798212582; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qIyVW4diuLKF7Ky/CDg1uZggjJy0XEfg6jbXg7hGj0s=;
        b=JLzC7cwvPBzfbk0ceViGY8yUaiCmUKgJflyaXQAocQ403cmrBWg5t5wxcYn1eVeXB0
         V5xSu6IY6c4xWqxQBiSZvblPpH0ZwDGCAlcg8hWbUotbf5987Gk9zVBXy3ivV/R/758d
         Wq0vIxGiBaU550d+GJlTd+lPTZB4GTJ/EzQnmG7PbWgRogi2aUDUISB1Z76U1HtQzzRb
         WArtE9gaMMA2OcSgt+kWpIthsplGy7YDz4hHdOy8OU6jXjfMb0sF1RGph3fEUuJCj7FZ
         pKafmzcQmMB+UcGNn3KDgkknKWu9hEDlvqOpi2+QCcfx9y55BOShSsLyGVhNYD68RNIZ
         RtFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607782; x=1798212582;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qIyVW4diuLKF7Ky/CDg1uZggjJy0XEfg6jbXg7hGj0s=;
        b=a6fqPAGl60QscgVw3rCstXAmFCbovulSbqD8s6dVuGCuR9GU6lvpJfTFtVBwu8bpHa
         6giAJnlZ6EDpErHjzAGhiEvQwHHuEyPnC+LN9Sf+SAQb/rDyaBsX0RDNTY/QW9D3Lz9t
         E5SvXFToozYgmqrhtvx/KcATVyGhk3D86Mo093WEY6UVy4J3Yttkpw1aVsHVE6sqNSHB
         b0J/IY3tzSo7PPr5QDi8k1f5UGJr/MaADSamDh4AAJh/qpl4bFmcZvL1NMWBg5F36fVT
         IRswRQZ96HUTEFIYrbQrm1wSA93lYSa4M3YqPkmQ3i5JUm0LgoLz5ttyuCJqKwI9/Nxa
         FRmQ==
X-Forwarded-Encrypted: i=1; AL+hErExMeZpsuVcSBdBIDyTcB5nUQv1JfDTvL4WaUp2EuR6mTeD17UMvAE3gCn0fZXxaQEIrSwwW9mbU7xf4KqeEk4t@lists.infradead.org
X-Gm-Message-State: AB4q+uHhag3rkCjhCfI4ViImRf+o7jKGMer+iggpR/XXKw0iEB4Jz+ic
	7pamLaw3Flym5DZIwFCnzL0/4pDGaIY5STQc65kofcfROA2Z8Fc54J9BgJSMDFUn71I=
X-Gm-Gg: AZFdTZeY7x7XSArMRJHciW4ONBe3vqsqzUIAJeLGAYZ78C/TxvlbBMZYD164oUhd3p6
	zxhJHKUwnuX3UDeZv6qLCwFnvi8Fxdhmt2X0COGQw261NBqjdDGAHJUk0gMsihG41axdr6HDRIn
	aSBad8TBcWL8a3w6v0nAsZ7Im/NM6kgNWYdrU/J3zmtVVrEUWOKZFbMUu8LqPfBcZ6DFrfmjlAv
	evDZjCAYu3aKL4eoSb8MAsbjxgGdg3mhIntKQ5VkP1qcRxMHJ5p2i9nMnSHNaWCnkYbvcZWKV3s
	lWxSDynzasojGoP2iQ8sLoyGt4Ev0bVrrtN9Q71qndPQRcxUtOTPKP/dmnGEhKYgPBw1+KVx9Vc
	D9Lpm9VV2Yhk+m90c0r7nnFozwCkXVKlU3OEcLa3J5nN/OEPBF8mb2ezbyh1x7h9QTS/8RyRxk+
	mTboJyz+dupclkKUYS8cQSaEBjjyPVmj2ivmZxd6ISRnIsPt8owsnH3Z1jaiF/xJW6IO8ZukuEF
	P3VroQQIKD3xRzwZgahOnWqnwebGBMEph0DPctvMFtd32Zb6NuoWIS7nmll1m93boK6463uOqks
	MPn1R2tbLzDgiWsF/siTuDlQs1UwmK64D9wy3LWgal1n7NYYrmYvQhnnnR2Ykxa29DJBaDUxSLz
	moXzUv4iZCVcCJD18W8FJLUAIMdqJ3yxOmz+qdw==
X-Received: by 2002:a05:600d:1b:b0:4bd:ae52:3308 with SMTP id 5b1f17b1804b1-4bdaeb07a81mr119615e9.20.1797607782229;
        Fri, 18 Dec 2026 07:29:42 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm3554515e9.0.2026.12.18.07.29.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:41 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-hwmon@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 16/20] hwmon: (raspberrypi-pmic) Use designated initializer for platform_device_id array
Date: Fri, 18 Dec 2026 16:28:12 +0100
Message-ID: <764917b01705fbc4ae8814068c06a598bcd13fb9.1797606280.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=779; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=C/HMbM3dKlASUymQsc3nkW34XRW1zBdXVo1lpE9we1M=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVEzboy9leiQ0q/UNxa6Yw3Qzb0UUyvtvi4X9 Ym6Qh57uFGJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVRMwAKCRCPgPtYfRL+ TmkBCACohFjWj2/H/u29epR2h+vB1v3z2eqcH/ACDO6Q9dJu1RPwlxtBHAS7rbJcgvj3V5sZItq kJhrxlSdKazbiWJ8O85n9qJhSfZHnMo22A38VDUksIUEO4IJZzFU0OsYLNoraT2bfON/IoCfDlT YcP1ZB5Hg00YCkQxRK9Jwflt+IwUOSreN6OdPCAFyvRUiHiDU/nNYKwFYur6aj0yVyw+tuPmYmI Kk91VkMhBzE3dpxdhfVR9muzC5UEQBfer2lvyXksQe9wEhZwUB3ur+pn1KpO9wSGC2aZ38Q8MI5 G4mm+3ODwMoTUbjoTQyT8ggLdvLQtFrTL9k13l4h7U/IKf6e
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_072944_187093_A231B64D 
X-CRM114-Status: GOOD (  13.96  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Named initializers are easier to read and more robust to changes of the
struct definition.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/raspberrypi-pmic-hwmon.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hwmon/raspberrypi-pmic-hwmon.c b/drivers/hwmon/raspberrypi-pmic-hwmon.c
index dd9ab7a7e74e..d0304d6fbcb0 100644
--- a/drivers/hwmon/raspberrypi-pmic-hwmon.c
+++ b/drivers/hwmon/raspberrypi-pmic-hwmon.c
@@ -279,7 +279,7 @@ static int rpi_pmic_probe(struct platform_device *pdev)
 }
 
 static const struct platform_device_id rpi_pmic_id[] = {
-	{ "raspberrypi-pmic-hwmon", },
+	{ .name = "raspberrypi-pmic-hwmon" },
 	{ }
 };
 MODULE_DEVICE_TABLE(platform, rpi_pmic_id);
-- 
2.53.0


