Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1D9606A332
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b18dS3wI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MO8veTYf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gx6IAGUhIBTgYnVBk5xC30b8qvjEY8GpKnypWNAZ4L4=; b=b18dS3wIvSa/4a
	To+6vL8Gni4UTdEzIdSjfVqxLDEvgU6NoVI6F2FNeqT1X/P3+u0aophnTiVX6RDoRiTTfoUpCLIb6
	dVglPtQsvkb8A4hxEVdSwPHvPxC6S1WoHJ1hw2yUOpgVyl7CTBphKTDxMuETByTf14hiY7/PnNhDZ
	1I9jGobVkoDMHNofqetFO5iSqWPqQqB9AmuyugEY+qSobyYjP3xpuIcnb7yX6BKMogkkxbzmyZd3b
	Wk4rJK1FJzeu+PysJ2AJt0dev+P41rqUjNoTWK43ok1bGpqp2PTHkP2IglNdGGLirlnVs1Fre99G/
	GutvhKATz6AdyyHCCG6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFr-0000000B1Zo-14KP;
	Wed, 02 Dec 2026 10:08:03 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFh-0000000B1Du-4419
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:07:57 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so10692296f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206072; x=1796810872; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gx6IAGUhIBTgYnVBk5xC30b8qvjEY8GpKnypWNAZ4L4=;
        b=MO8veTYfhc8sYS76ktf8vI6/x22AL7NDzEci/ilWRspRy43ZyPzf+2PX3g/fLuAbVE
         aMEyhh1tdkdo/vjddgAJIerKXGgji6MHxF9X5az8F9Q5PJyAxhuoPrp91CYEza/qnx0a
         L4BsnWbJsyhxBO+tTqgkCm+i/bu+65YXjJlbDkYHappHBqfT3BJ5ZzDuxAwfJHICoMW2
         Vy5O2fswdiB+GOZ9yU3uxZuao9TZo+6RGAiYcVo9ifyb26HLv5jgSwzqT5mirjLhbZsx
         b7DttCiilSVW5HptVS9JOzD5H+oVljVQ1d17C4BWNDQAoAgqw+Um2cyUqLJcJ01MU5j9
         xmqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206072; x=1796810872;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gx6IAGUhIBTgYnVBk5xC30b8qvjEY8GpKnypWNAZ4L4=;
        b=OYY75xvN/2ZOqlk0Mfgs1L1shDj7uuiLjnxQxhpiQWYYOGL29HUpEPQWpW4aFEIZqR
         cfWZVFv36RtPKZi8ImlYaXl9Sf7T4Loq4zwVatO1HAv5vmh1GwYFMIA2hgks0nM5QPn/
         uFFJkDaLnMJMfJAHN3oqA4ZM5AcC9FG4JEUZpptcRkLNBSVUS4xf2hMx07TXamgiJumR
         UZNVi+AErD+jM9tKqtnoaPJjWUSpIVc+Xq+9kbx5vXRN8W1kAUQ728OiSLL9WWUM4vw7
         CsVyP4oXxZ9WLawIlb8o7rg0bf0usJAj+uWlSHhGJ3pdLAZkRDkw7p4yRDKJCt9n43Ap
         sv8A==
X-Forwarded-Encrypted: i=1; AL+hErEGXm7Tn/YjfA10SdlRKAIVBKkPhJgfFVAnlMqM0m1vsS6/i8m/J9mUPqW1dAS8k7seL4+gt7ZtfVIbYHNm/BDW@lists.infradead.org
X-Gm-Message-State: APuU4Z8ZyA/EsX+mg2I5HsTWNngNyVzWc7d207nJkDkdUb9YJJIyk2NB
	HNVEOB0LHlKZGyfE5JpAtJPxU2KfhWmvUL2n/+7nAfi7RFGBRzntljhd
X-Gm-Gg: AZFdTZd72n0o3dVlBMpx//N7x7cCsHr2T9qPHoCiVetrx2ZC6opMZrrQ+q+MHwKFT06
	Nlnh1RdHuureX3N5fWN8rnkcX1HLDwPK7S208gsNPpU0dBy63zYjIpSbXBA1Vnf58AWMYyKTXRU
	JcsLZqMf3NUOIthXrNaZUp0YjbTjWmZyxMj61ZQRyd55cl5VfvXPnGmdWmrYjzL2UiCMyaUskF5
	PzPzkaNPwf9GB1XhEPkyhdixRR7X/UxJ77ikyJt1nVxOI7DjZXH54QowCLRRBE4fSff5/AVig1u
	ma3FXQpXNESgtakErqIF3Lo2qK0Lc6ax5qQ+1KDkC3tv1GDIQchf2fbR0h5prQ7wedfzwRoL4QA
	4DpPDeXmeBTEEbrnVBq2RE/M8BtVM9V67TylrL3vAN6gvxrpkP2ixaxua0RcFH4ejnpvEZl+OSG
	y3Hctupts+qQFM3dk9D5cQdaAQCYyiexDSZAfbgRIHBdVsuSvPKhxPfePLb8cld5lmnF7vq5v6I
	p5zo74SmwZdFI6r0OzQBcx5CMzMaqsgJcDWXQd39bKeVrkkjdsTZuy4vT94Z1Em42V3okFTXvYd
	WBgY0U6CNqaR6QTKdacW9Qa5y8PqUiORusxio4DkaV8ZZg==
X-Received: by 2002:a05:6000:470c:b0:4a7:557:fc0 with SMTP id ffacd0b85a97d-4abb225fb4bmr75333173f8f.32.1796206071949;
        Wed, 02 Dec 2026 02:07:51 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:50 -0800 (PST)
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
Subject: [PATCH v15 15/35] crypto: amlogic - Add support for G12-series
Date: Wed,  2 Dec 2026 11:06:54 +0100
Message-ID: <20261202100714.115460-16-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020754_085369_5D9C9615 
X-CRM114-Status: GOOD (  11.63  )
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

Tested via tcrypt module and with custom tests.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index f530e238812e..0fb0da20e06b 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -282,11 +282,23 @@ static const struct meson_pdata meson_gxl_pdata = {
 	.support_192bit_key = true,
 };
 
+static const struct meson_pdata meson_g12a_pdata = {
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
 		.data = &meson_gxl_pdata,
 	},
+	{
+		.compatible = "amlogic,g12a-crypto",
+		.data = &meson_g12a_pdata,
+	},
 	{},
 };
 MODULE_DEVICE_TABLE(of, meson_crypto_of_match_table);
-- 
2.47.3


