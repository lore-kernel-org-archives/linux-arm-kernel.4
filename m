Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F224C606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GKzUpGMD;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xY4qi1pO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+9u3z18JBWHTaZdMFV44obS1Wa7EPdee15+E2BN0FXU=; b=GKzUpGMDjw7bcX
	eQAjqWlytZQ8eGv2RQeCc/Aw6j2xlJ6N+LoulBr39PMiNh6Lg6R82yscqKXUspbW9b7JvVORAw/ZD
	3AhQF8bGxRwgGt8csHNoJXaakn2xZ/0r2u3g+XJh0OhnBNEcndyBUJ6ABtmbLyslAD+fvbWdnMBD7
	LD+rCAtiWVvZo4rwKw9g98hUy9xw6SmGUpQKzJ/WJnZXMFkNziI4IABw44AKms1n7vGQWe0zTu7hH
	73ZtqQD8xds6H8GpCeMoISEs0rYuFRsAfKRju3FpUgBzLShuyywPPG5DNywkPoOmEWbjbUhiOHSP2
	OwFPtvYxicwC//rTfEmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK3F-00000000c0e-3ElP;
	Thu, 17 Dec 2026 22:34:17 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK39-00000000bvv-2L3H
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:34:12 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c50aaad19fbso152774466b.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546849; x=1798151649; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+9u3z18JBWHTaZdMFV44obS1Wa7EPdee15+E2BN0FXU=;
        b=xY4qi1pOwmAfhTDNE2jdvtspLUcIk7X6VxPehBfNPSE5YCvD6cEsXFAWvRPyghD3ve
         dM3DCGpUwQnjAdMXaSCoF3MBhX9R9moWVfSWXH1MuhQ+gMwDR6Chwn7XvrOOPcngWNHV
         tNliksPriK2fPqn+vVCpVQHccpgu69SYJ+NsV9ez7eFKp2d+mAt+7arQ87kC+1jPOKZ+
         7TAbADw89bsQzPnooadtdgak2Dvh0e6NHdyJffe5r1RlBRoP798g1OrJFjAjR1BEFu2N
         Ht3PcgKGfxf3OEsG56b5q1D/RSr82LVMRnaPBl4e8/aVRR0+WhoiYV22eOYQXXLCT/BN
         IyUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546850; x=1798151650;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+9u3z18JBWHTaZdMFV44obS1Wa7EPdee15+E2BN0FXU=;
        b=0Pcc3I1wvbMKJfMn2BoDNyBz9Zm0LKuI9Q5IL3HklfaJxbsf9AYexVyzwpItb16ISq
         OnxFssnA0mpWfCn6tfbKq0S89yJviqJ/SWRKgeuu5Zz33lyIpRDNI8q75EvnK3SXAeUC
         9dDLVxuFhKTAgYaK09UKwAfP9FQxrey3P9+XRXBHhbCwzSTomKIPkXlUZcBPlIk9AFqW
         kTiNnrbDcp7+pGsDcbLzvEEeNEfAaEgeju82HReHCVWukPsVSv3UrI1Vr8Fd+9UgPibV
         Wro8/gkk0F/LeOIvsYLk0t31HbkUdzcwWs9GADKqQZLvJxok/+WdWkfMboGUubeuN90s
         cW0A==
X-Forwarded-Encrypted: i=1; AL+hErFDaZSSOd8dcifU3APiYSYmf0hpiFT/NLw7I3xW9WVUE56k/Rwk4iTYm6MTlpx1ORx472Jkzouq3k98BynOlwBk@lists.infradead.org
X-Gm-Message-State: AB4q+uHMllwVPaHG2RTxdcQMvFtJd/WwZIEwXu9pM92XvjZihjYzbfkq
	mKlb/qisHORc7jKJCIhkebNfnzGRn4p0SEhQwsM7yuvhMgCsHmi9VOOSUIUu5dMASmE=
X-Gm-Gg: AZFdTZc3y5HXL1/HkR4FjfYbm/aKUgdV7NdZMcYhrsV9bkPHBlpjRSbFbOxfU8U7D5x
	FqQaRkZ5r4+cFZuKFN2Roxdp7jDistyM2oWAYFcMoJkS0psWHXA1yxI7+YkcWUsH6to1iMG79yl
	jh9WYM6T+KCnV4lutUPhgYEU1cWkJ0gOwaQVVhb6lscIwA+EDkj4+fGmK97aImPiwiynRLGrUQm
	+JFmzLnD7DLxIa1yXAtJUp4ylUtcTauVoUpAAs2uwHjVV2rRC18+UcZhp6NYStA6ih3tHx7GnKK
	g79GkdnfkSGuMKplHtP0Nbw0FG1aaliryBqzC2+JBK81kTbRVa0C2X5lfg/wQqyGBe/p+uqZxRp
	wrfBM1HtisCGRorucAUhxCh5bvsB0UNtpBdK9eUUc194BgBMO//ERU36cJCkXxBrECIYPMRwyru
	rcLMWEZz5/b4D2pdv2MXEDgY6esRVyXMR5/Oyug1CXXILYpgEon7LnaqbuDQ61PZemWTgwAB4tl
	9+1xc2DHXxqx1BduqLTSbSmYYw5+iw34fIFmQOHvbWxVJzkw46JH9wKDI9q7KKMv6bzdeRvyfUy
	PSTWfU2r/VskodWRyYaVX5F5dfV42+DOFC7UOUcdBddvsfxd+dqoQQ4ejWVOQ///rZX4OvYdqYv
	2odF0HZaRjOX0GpCkj+p2X6F/Y4wXwbmIxM6JL5w=
X-Received: by 2002:a17:906:4796:b0:c56:9055:25d7 with SMTP id a640c23a62f3a-c56bf84189dmr12718866b.15.1797546849684;
        Thu, 17 Dec 2026 14:34:09 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:05 +0000
Subject: [PATCH v2 04/18] mfd: sec: Add compatibles to s2mpg1x meter cells
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-4-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_143411_633844_2E7F2A1C 
X-CRM114-Status: GOOD (  12.31  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The meter cells of the S2MPG10 and S2MPG11 are created by name only.
The resulting platform devices have no firmware node, so a driver cannot
find the measurement channels described in DT.

Create the cells with their compatible, so that the MFD core assigns
the matching DT child node to them.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-common.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/sec-common.c b/drivers/mfd/sec-common.c
index f8525645c730..303ef1884bab 100644
--- a/drivers/mfd/sec-common.c
+++ b/drivers/mfd/sec-common.c
@@ -43,7 +43,7 @@ static const struct resource s2mpg10_rtc_resources[] = {
 };
 
 static const struct mfd_cell s2mpg10_devs[] = {
-	MFD_CELL_NAME("s2mpg10-meter"),
+	MFD_CELL_OF("s2mpg10-meter", NULL, NULL, 0, 0, "samsung,s2mpg10-meter"),
 	MFD_CELL_NAME("s2mpg10-regulator"),
 	MFD_CELL_RES("s2mpg10-rtc", s2mpg10_rtc_resources),
 	MFD_CELL_OF("s2mpg10-clk", NULL, NULL, 0, 0, "samsung,s2mpg10-clk"),
@@ -51,7 +51,7 @@ static const struct mfd_cell s2mpg10_devs[] = {
 };
 
 static const struct mfd_cell s2mpg11_devs[] = {
-	MFD_CELL_NAME("s2mpg11-meter"),
+	MFD_CELL_OF("s2mpg11-meter", NULL, NULL, 0, 0, "samsung,s2mpg11-meter"),
 	MFD_CELL_NAME("s2mpg11-regulator"),
 	MFD_CELL_OF("s2mpg11-gpio", NULL, NULL, 0, 0, "samsung,s2mpg11-gpio"),
 };

-- 
2.98.0.rc1.299.g237ac43ce3-goog


