Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D691606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 12:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SUHjJON2;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=TVrSutLu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3X+9kGq7K0+0j95iUcdNynNBQtar+jWu8Q6iax9iVRo=; b=SUHjJON2bCepVwrhfxXO+oesQ1
	mts+Pfo+EmjjHXlykrDV5thGY7krwQqZ7fqkyeh4PcRc2/K8ruPiY2rSWcK18/ZpnJoIL+ExtxK3T
	UMct0BD02teRIhTKAWOkjrWGIafjw4bJKv+3JQpG6TMCMpaXaOWVE/7ou05Drs/mN6TWqjVB0C/Jk
	atb4cpM10Y7sCI0HnGbAA7gtgfkHtk3QALGX9Kklx/SkRSjm/OnX+zViXDuhZQFuWkADMj25y0yS6
	6Gx5jVrOs4+pGCprzWtxyWZH7xZRHai6W9koC52wGqMo3ncyK+cf3L7RZ0SczvoZxmytQlm4b7yf+
	zlh2kupA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitA5-00000005eE4-1AzG;
	Wed, 30 Dec 2026 12:52:13 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitA2-00000005eD3-1Bqx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 12:52:11 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so44643625e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 04:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798635128; x=1799239928; darn=lists.infradead.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3X+9kGq7K0+0j95iUcdNynNBQtar+jWu8Q6iax9iVRo=;
        b=TVrSutLu7t/p7IMzEAEkuzn0KlqmCL4cLgyk2+0JzJiVUGSK2gwZ+5m52yqZ2ZTXRr
         wXwr7N4CfBHN6DhNncYdCx4UpHeSUjYSt62HHKpN3Vk2kDsJDDPxH3NOA+UjL5F9neAN
         q31AQVEiUkh47Y8TBi2vtlV+++j6nKcskUHl8UYyeL0I10WNbmz5tylAnaxwbZAfmZI8
         iTnjGcXRKgcRFFdDSPANK2U97ICZruLdtsj9sUWTUJYXJDcHAW5TN6GbStqnz4bd914m
         P/nBOdlhtCDeDCMgwiFEphm8tNyLBClDFy9FE1SYf2bnGlyTiPeCn8of+3yUm7ZsrJeo
         rMDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635128; x=1799239928;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3X+9kGq7K0+0j95iUcdNynNBQtar+jWu8Q6iax9iVRo=;
        b=Fm02I+qcY/j+5txSq40ygMbBh9UWQBmr6E3JgqBIx5EKpr5ayuHNzfNB/GffT1L7wa
         CRuG8ntYv6Uc8Atj03jVyXI/NgPZJ1efYMmYk4ke3HED8AAWr+9FNM/9yOfMxqgXz30F
         KFYQ7w+ZB55M197Egwjg1KcV/0gHd+Sn7tMY3qXoAhbOFFiaTvhAS8VsP1nU/i1jhbCT
         3+SFy9AS9w7f9hvIVjQyKvoIz9vA7coZTKn0OuA5Ntp+y5NYH8duNYnZLfbwurxvKphk
         jcl8zDP8XUCDQeoE/v0AxbJtSiqYe/d0+qSg9qsCFfY7b1RmWsnzbEoXf6D6qGX4vKOP
         xQNA==
X-Forwarded-Encrypted: i=1; AL+hErHobAGYdqSdJC2J20D0aKNRjZQm5TOevRY17ItfwJ0niGVMe0CYptxunTYvvbTc+0a+D6NVRPZxQwp0njSAPISV@lists.infradead.org
X-Gm-Message-State: AB4q+uFMKGQqm0LUCzTHaDeOjm5DVu+Zfhd3ZnuJQlx/2ZtZXBRBQiAw
	dy4rlbyk5/wA9EB8rl5TuLVS6OV9DYAJuKnAfTIQfNToIY7AI//db6ogjPdpYfA0z7g=
X-Gm-Gg: AZFdTZfFnlgOvZOecagCLf0lDLyL8YUdmvWcgZQw7+DAMi9l9j/fRgf291wL4wVoa7t
	Qz6PIJP5hBGEYOxEeWmi016Hg5II2h+Bsb1pdjfHNIRhVHIw6LClWZm2Rdq0Lp14XDDNTyapzvW
	fOMb8yWNcCcK3TqPfGF5XI1z9p0PLceMBN6o8MTqSqBJzoOs2ewmzaGvvlSbNup/S3RZEd+Ggho
	7TITIxYKtuqbp4H8Uk6/BZ3sqo+HkMlHk2wxd2FLOED9vcTFB0zCyf2agNI1Hu2DNVk5dVqT6Qf
	pBkArputNaG35rRBOLsw6TVjnaEP5RO49OLLLgFwTfufAJYWwzZZlAk2RMhMbk9exm8QzLa93Dm
	zJpBw5xSrkN85MlPJlMH86+DEZ9Jg8rK3+ImTIRUtXHiTcGV0OKve0rH28kDJHeeHboxb+kPwso
	OTmpDvv5dFNvl1vPgYT7TjnKDqNU6e4vsiMQNlVbWt3z1+OyzozsC0AoqCQvzFKIu+wuOb2qh1m
	bKBvB+IxT/Um3Eq4IqC2m1B0O8UV65KLHWBXOdWlpPTgewCVqrRT7V5d+Y8cLWkFg+Um0Bvn/Id
	DMrIGW3cQbafBiNCUEJM8mbvAkkVA2A7ujr0kxaS
X-Received: by 2002:a05:600c:1989:b0:4bd:ca2d:63fe with SMTP id 5b1f17b1804b1-4bdcf8b782cmr402258905e9.7.1798635128464;
        Wed, 30 Dec 2026 04:52:08 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm735243605e9.11.2026.12.30.04.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:52:08 -0800 (PST)
Date: Wed, 30 Dec 2026 15:52:04 +0300
From: Dan Carpenter <dan@pereq.eu>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] regulator: mt6373: fix error checking for irq_find_host()
Message-ID: <azT-dH3nThxVDEsX@stanley.mountain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_045210_333717_1862C9B1 
X-CRM114-Status: GOOD (  15.08  )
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The irq_find_host() function returns NULL on failure, not an error
pointer, so the IS_ERR() check never triggers and we dereference a NULL
domain on the next line.  Check for NULL instead.

Fixes: 688326acd545 ("regulator: Add support for MediaTek MT6373 SPMI PMIC Regulators")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/regulator/mt6373-regulator.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/mt6373-regulator.c b/drivers/regulator/mt6373-regulator.c
index 780c51f2f4f86..a4ca53ed78581 100644
--- a/drivers/regulator/mt6373-regulator.c
+++ b/drivers/regulator/mt6373-regulator.c
@@ -646,8 +646,8 @@ static int mt6373_regulator_probe(struct platform_device *pdev)
 
 	domain = irq_find_host(interrupt_parent);
 	of_node_put(interrupt_parent);
-	if (IS_ERR(domain))
-		return PTR_ERR(domain);
+	if (!domain)
+		return -ENODEV;
 
 	fwspec.fwnode = domain->fwnode;
 
-- 
2.55.0


