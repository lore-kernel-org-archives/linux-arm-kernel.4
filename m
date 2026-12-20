Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953B9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 23:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BQp0URtj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/fXWyy5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=; b=BQp0URtje2y1kx
	/Jpzxn8unhoc2uyjyI6vrjjGlbSHo+mmYRlTZrQoLjjvEOqilMb1BWZ2U9mdkC0xr6WT9a4MOcr/8
	M4UeHwten7E09JsUZs3LPiyewcRTTWacIEu5dQGSZ3/+3uQvVQopNwG3WOELSuVnR+8OvviOsleVQ
	aQuOKNw4iibjRarkIYPyt/dvYwlVyDeqbF2MPG84gA6G4uJQvTZzxGQLvY+7CxNs6b/rkH2vtq7IM
	xEGu2TfJHu04CUl1fgfFG1Ng90nQH/GrQkAxqj30B4lTJaTz5Z5s2xp2PYexizj3A/mRaXxO9z6rz
	Es+oFNjqRWUDIydxX0BQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ6g-00000006t2A-3AYB;
	Sun, 20 Dec 2026 23:14:22 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5d-00000006sPp-1PQT
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:19 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bd999df950so26045055e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 15:13:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808396; x=1798413196; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=s/fXWyy5gOvO4nMnDCTVxmeYhFhxbwsG+TFiQFuc04XbPQ2PXtzt5Qsoag0PrhhYsh
         AKN3gloch+VLdKDUsTX8Zfac7Pp4ILwO6HSaFJXQiv4xv4vF24XDRuclePw0OWMXBxkH
         /5vH+CeMXE0YaVcvCNtNMmNVxM4aQj7rMtZaNgm/BRFmiEfX3Md9Smyeur4K6LIxKun7
         R3QcTfitmxaOpBcRBOfNaA4vl+lBLCvkgu0cz1Gf/0vRaosm/I7E561u8q5dbx7go+kD
         WyHTvhYo+8Ib9052lTMIWDLFT+e6ToBZNd4YXxKIq4br9FGHNuZp00oQc92OkHsO8Jvw
         A9sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808396; x=1798413196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=S8MtpAwVMwsL+iwaMRTt5Q+YWJl/KEmFqvIaSO7ZF4ZH/bvck1G5eMZZSXGjTmsmbO
         EQR0JAajZJGkF5DDi33EIuDyzZ2sUOZm7+SH8QNj/H7y/JNvIri4ouBMunIzdTa5h9De
         g3mHz6TAgKJlzJhxGbbfMWOPc9gqkW305JuMmT+t/BWmKc6S07Y2v/O7ocUPvn0uOP8B
         Z7pIRTX7oKjTrjAdf9cBCViTZ1jrTBL1aMpouKfk8B+jrwX7EOCT6a3t4WrNWltwtfGg
         glkfiQd+cn7rUWD7/GnJaDZQzzgMncly+3uoJXxuReDtLnZcCIUWGjAi8+1qEGgXftrH
         GZ0A==
X-Forwarded-Encrypted: i=1; AL+hErGxrD7pU9E991lAzA7y1xgGtMCZcmRFoOBXHlDmehCJPc2f14MHkhidy7tXPGL475qpzCwQ9MO/AqMyMGQ+d0VT@lists.infradead.org
X-Gm-Message-State: AB4q+uGam/pjwNTYKMm6M5qCHpJ2oRKenZoWtDffXlmRcmejTcDbePe9
	O309RDxX0OMOrQoVlEFtUcKdQSJFAMnCnP5j0cWUxEnG99XngU43dMq4
X-Gm-Gg: AZFdTZeSoOVbQ7Hk2oPwMIDBzI7yG/S/AU9pOowo3OtgRkWQoIZNDBIk+xlHQKMyZBG
	/rrizP4LSuH+08trlScKbugAGHCI2T9Zc2qIt2HPMUL9bGgryfevHABVVLBuV4S9jZj8ZxSAYk5
	exA//IyD8NgkXCE8wngnDHZkrbLbXzHbKPgMI+eDmKyWGuS7FrNV7BacotrZJHfvjgGPlt3n8Bb
	ug5OFsndFvOQxZe87BsIT0KWaApR/Pk2y8nj9K0nEzw7QlpuxyZcYX9Y8Liv5VvBzOtoXhYDKIw
	f+RBgEAT5DlzHAX01qi5FAZ7WWIUkdAtiP8hO8qz0tqtFk9CtoFaMt69hi49S+EqpDZIgNNNZEP
	8nj7Y9UmmffCLQOEy2eM6MnB4PWV5NwKyD5sCvka70yzTNxsvdVdRKIt9LzgkgclZxLgRB2T/WZ
	w9SvBFVmq1vlphmyxleRh5mqazkB5wqJJ41zBEahyy8yLiAoQKs8a3J43PiT993NJhNU2dDSDS4
	ZaV+9xWQVmeSNrhjCAcPD31MSr606vXdjtCt4mu1rozHFZ4CB+RPVKSR6GjEq4DkHP9WZauY43y
	pPokJ5Rfg5OCKcoTbZxKHCAOoxZCvKRO1XGybxnDGSQ5byPTWdpZjOoaIr1CIXSCRaPQ/j9bvnL
	zNpgLa1dqMY/n93tuYsNF7tV4
X-Received: by 2002:a05:600c:198f:b0:4bb:a602:6c8b with SMTP id 5b1f17b1804b1-4bdb253c88fmr97275555e9.14.1797808395658;
        Sun, 20 Dec 2026 15:13:15 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:15 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v9 07/13] accel: rocket: Add RK3568 SoC support
Date: Mon, 21 Dec 2026 00:13:02 +0100
Message-Id: <20261220231308.40951-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151317_547333_402781EC 
X-CRM114-Status: GOOD (  14.39  )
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; leave its rate to the device tree (assigned-clocks) and
later to devfreq with an OPP table, as on the other SoCs, instead of
changing it at probe time.  The NPU works correctly at the 200 MHz
assigned in the device tree, with the power domain doing the power-up
and NoC de-idle, so no driver-side clock kick is needed.

Powering on and de-idling the NPU NoC are left to the power domain
(genpd), which performs them when the IOMMU supplier is resumed, so the
driver does not poke the PMU directly.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index c2de13f6f..ac38dcde7 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,12 +253,18 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5


