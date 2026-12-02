Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06AED606A6AD
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xisre3h1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=cUE+i0S7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s58KfQc8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GJfn2kqjMbSnbyHjizZbG6xy/5ffyF+/P5tuT1PxlIc=; b=Xisre3h1bLqiCf
	Tz2vismR9yLZt+GaM7OpV2SVuUfg7LrHnh1w2zXWCIYi/kj84io6U2dPaSjnGw1yR9Hp0K1C98KBL
	Ic6/KqsAwFUlhVmyzAkRzRudysHpTjuf7bbWimllvXkrP1HMI1oWa8hZxLmIoRKFVzetxEacYx6tO
	aI+yoad4Tt9ESEKzKxfYwQbyb0j5uTM2OFOfHjDIm9p9ts4S92NK/M5iPdnvnHpH/8VsbdRHpSjps
	w2T+PxJAJVfB7Yb0qEFyH5jD2aVJ4ew8dA0pgc58ied4MlHle1rFAwXioJb6UbFa2vwmMDa2uFL2K
	BZ4fIjmJsr1s1zZGwmJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFw-0000000B1m7-3HRn;
	Wed, 02 Dec 2026 10:08:08 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFr-0000000B1Wp-0PLW
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:08:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=GJfn2kqjMbSnbyHjizZbG6xy/5ffyF+/P5tuT1PxlIc=; b=cUE+i0S7UgRy2wXQvAoSYYXcqU
	4CnQnuiNGrX/DPzZLE3/HZA8l65LMtkjkRNrl7wI5K0f4fJgVl5yTtUWMhKQPVgQB9iPdlqnHu9fa
	HTmh3DqHblZkRSxtCwi8MYxOzpyKIx1bqgoZ0lQeSwELmwrlIGnjIhiamTTnj/e4vsrimSCF7i52o
	4V5TnpDvXEIThmejawOQvLubbV5hB0clyCqqjPHH0rn2huQHJ0MLveEV3x8CwIJBY1Lq7TWIOXmmQ
	iWuIi5XLT5WfsVOmYmNKwZkj7h6q8MXWPo7itQaixJ62QyzytL0kVuDZows5CXUNBOqAB0BtBADX+
	gEfBLEQQ==;
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFk-00000006Ss9-3rDG
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:08:01 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso11255749f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206075; x=1796810875; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GJfn2kqjMbSnbyHjizZbG6xy/5ffyF+/P5tuT1PxlIc=;
        b=s58KfQc8s0Oxljo0KWTb+YUIfkrNtaevE++RXKs7lnABAnnh4A3yn5te919e1JcU+y
         /osvBzwtvwMxROg+5P+qwQGCzXRW//kjyh2kr4hb6P/Q2QqSoZRXdbBxoduihP4mjzhr
         Btpx/QpDMqhXPlgAUiWaom2jZ49zJZPFiBScoytjFog2rrxIqucoH1H7GPejzMN+k+EL
         cz4uO1QSIQqnL+bcPjHOpWrvus2ij0CL2i/T1h0HsfOPDsSlik8SVUjpwfgoUZRhwQ/2
         o32DFZt8AMS5EILLTXJvBV6vCpD6zeAO0lseFRubkbd9+d4Spmq5yRiw+pE17IrnEvVu
         jQpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206075; x=1796810875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GJfn2kqjMbSnbyHjizZbG6xy/5ffyF+/P5tuT1PxlIc=;
        b=vl3tY6VJjXbC96ORW7zPpDHor++OwBBQk+e0vT2jSA4tjXdPBKL0u/Z29ayvxiyUEl
         6jbcKxzSd8PAqQMfxGCK8jffqEyX47orqovFC4n4Bpox7iPCOX6nGErD/HGDDiF/22Cz
         3KZ4LOlLzOl/298NyFR41ltx+z6I2+otxrzBEfvC3eisLiBJ1jbaXl7tBlXUrOVbkBiv
         nTNAp+zHurTO1l5tv7aLDpn/sj2FpWp1gZl9CZ4pnwnI2AVgbJtZ+rHzJDnLxfuR2PiY
         XDHgntOkB2MREm8PenKpXbqlGZR0xHBzk7/WbXfDMFKZzetzeNjua7L43kiJDZsEbziM
         VrMQ==
X-Forwarded-Encrypted: i=1; AL+hErER6fzdAOSri5UBMpc3jm6x9zDxaHtPnkYgWxxYdhgFe8+9srKajxW+iRV+G//cQwFw33cqjxiCY7xBUP1nlJbk@lists.infradead.org
X-Gm-Message-State: APuU4Z94kpvGPtDVvzw5zwrsOEGpPtujP4BkJW1alSFA2xe0lzr8U/u1
	cCSgN3I2FajDIk+6WTG0d5jhWKlA7+Pi5vR1yYYl1MpHWxF6jcH/YZC6
X-Gm-Gg: AZFdTZeMbsA9C8kJR5PaE7Shyf/tiMj1VJgwfohuyT2NRW7B0U2GRakanw/vR4H4ip8
	Vy0iGETILip1R7F1kp6R7tVmfZE/eegJSgzEUrumcBX6QLozL5E5DbJ2H+u/1OKD6Tt5PWPscYn
	AyAZlW5HA8n5HNl0iHsqrjdmNtrlUPB/ipL6Bh1CWdBjq53hfPVfXXQPmSaW5ScscPMrLZXZz5z
	GgBrkC6nxvl+dq5p/MXbNzGFEerWUIXGuGYoO/8LBdGgygL3hRH2kh4JGu/WZUm4QJvWBc0lDjH
	Tf6yx1ykPwSKh27aaSm1p2zIP7/hqfM74rHif5qVV0uma9Q5O4Qw7531/fdy6doqHjz3x52cdBl
	f4u9PrQvaq7E8LWwnENAG9GZwe32jyFhhMqbyPVBXTJbLJk6KtJ2VWf5JtbIluVG08XWpCnV5jl
	UkHJBUSUmltZyUuVBJDDMqsA3MlCjTFewnPXYeCn8Dq3aAKtmBLcgDOsA297aENTPHPq+GuQtZG
	e/VH6bO0wrTkQCM1wNEI8LxH829oSl7NB7QGsxmI/RegMz/buuMoJSX+akZMt40fHDbiu2rMs8Q
	9+5CAKiQSzYCR+sfaOOYgObT7lrvrcfEkh7OSLLbYmMwXA==
X-Received: by 2002:a05:6000:45c7:b0:49d:7da6:7d4a with SMTP id ffacd0b85a97d-4abb3956500mr50381566f8f.34.1796206075036;
        Wed, 02 Dec 2026 02:07:55 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:53 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 17/35] crypto: amlogic - Add support for A1-series
Date: Wed,  2 Dec 2026 11:06:56 +0100
Message-ID: <20261202100714.115460-18-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100757_001956_FA40CD08 
X-CRM114-Status: GOOD (  11.35  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexey Romanov <romanov.alexey2000@gmail.com>

This platform data also can be used for S4 as fallback.
Tested via tcrypt module and with custom tests.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 08d89db14788..3a6bac10bb04 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -298,6 +298,14 @@ static const struct meson_pdata meson_axg_pdata = {
 	.support_192bit_key = true,
 };
 
+static const struct meson_pdata meson_a1_pdata = {
+	.descs_reg = 0x0,
+	.status_reg = 0x8,
+	.setup_desc_cnt = 1,
+	.hasher_supported = true,
+	.support_192bit_key = false,
+};
+
 static const struct of_device_id meson_crypto_of_match_table[] = {
 	{
 		.compatible = "amlogic,gxl-crypto",
@@ -311,6 +319,14 @@ static const struct of_device_id meson_crypto_of_match_table[] = {
 		.compatible = "amlogic,axg-crypto",
 		.data = &meson_axg_pdata,
 	},
+	{
+		.compatible = "amlogic,a1-crypto",
+		.data = &meson_a1_pdata,
+	},
+	{
+		.compatible = "amlogic,s4-crypto",
+		.data = &meson_a1_pdata,
+	},
 	{},
 };
 MODULE_DEVICE_TABLE(of, meson_crypto_of_match_table);
-- 
2.47.3


