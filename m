Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6770606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 03:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0QlEFM2z;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sdzoq9aE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B0vggwLvuOcKsQIPa5/GdGoRkuJ87ulA909sV4fspNU=; b=0QlEFM2zVhHoDI
	4CKGqLJcCWpLVwVMBMW7b2FIUb+UAdSKETlnBY0lWMd3IHCbp/ldO0MCtlUIjM8dawnO2p6fScw4P
	RViTlaDiY7ht6Njz97DcFZtFbSctnsh8+VkfIKVEglZMYoljec8aL2mX/l/hjpxo+ctIKmvtQKVmk
	SWzR8+rDSq1bq5hL0sod73+wqxqz43n9C7IFJO0KQC5PbrIyySfIU+30i/xnAsYpQ/YHJdSJnaSMZ
	hOVNspeUJElUZ+hnpz5wBeiBLM1a+IPdmi9iuuHzJqOecGhRQcXIPOHvnMvyoXz8v41NSaFqJmkyG
	Gt0Y8+MHJbs6gwbSwsdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEBQ-00000002R1D-0tFI;
	Sat, 12 Dec 2026 03:54:04 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEBK-00000002Qx5-0aJv
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 03:53:59 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f03f3631b2so8333065ad.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 19:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047637; x=1797652437; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B0vggwLvuOcKsQIPa5/GdGoRkuJ87ulA909sV4fspNU=;
        b=Sdzoq9aEgEJRPlNtWgr1ysHSE6olr4ElyFPaePLhG3TmLBLjxQ3Pjml5YBMmD/rJPL
         tJTHBIEta1F5tggUm8NXc2UlVqFfWuozJxJka1lQ1IdT2Mp/DllBdlVNhUaXfAeVs0C1
         fN70pj+0/UoKotWVhCEWR8qCAB8VbOAgJTgSV0i18Dp8cJiAdfWH+O0tXiue4uXzT4GB
         tnfJBnPH3bI3i288x5faaUoBQhkzjpmdOJoR1Vo1AaJieBOTkdEtikNZFqmoMvyUTGI6
         SacOplMWI+wGJUUUIJHVvfXWaiZ1GamzF7wPHRFlkDDpGsZeT+iQ0I3RAcRMlvI+ocBI
         zxcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047637; x=1797652437;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B0vggwLvuOcKsQIPa5/GdGoRkuJ87ulA909sV4fspNU=;
        b=WG2bXooBPZGB2YxUEK0i5VvYpscRIC/w3MtOLNCddZ7pCxfBPO0gD9qI07Jjd8pblO
         vorsIgrItd5R2iXUKfhDQZe+8G5cef+etHxYzbGAaX2XZI/N1/ENCmPrmQ4dHdhaUYv4
         EDd41MdiJrKJq8KmurXOPbLs8Pnyqxcr64ljeXd7job1zBSBKH/kqO1JJ9dMqi+srGle
         zOIvOF2SWFOyAsT6iIM7rFg59UTcNJtwqoUpg7RYl5P6V82VabRn6jfwhlX01/HPGjTD
         75Yaoz1jmNmB6A3A4OXGdH1EBj6slB7P3DiGrwyXDbD5PAEWSugt7snBqmZGdjDIqY2N
         QFFQ==
X-Forwarded-Encrypted: i=1; AL+hErF/B/H6mz4iWak6iOainmbxS5rYni5zwffy0LeHgIS8MqiC0mPOSSNmWMoqisg551skwe1kqVu1KbV2hXhDFfMZ@lists.infradead.org
X-Gm-Message-State: AB4q+uFLjJ0VbSBpEPYn4+c78+HTdK3ymhvoolrS+rlHoLXGKkLvbVQc
	V20N7VcuhJSmFoMflBXdZwn8+byYx3J4ZsGbJlMTKDmzFRxn7F2OsnOC
X-Gm-Gg: AZFdTZeO+ya0qGHiWBfKa0rR9sdt3ieRcREMccn/4DyD3hXwKilSaXbKE2JOnhAcBoa
	HAiUQN39IraIPjtZtlycv+mEEIbpVr5WeBAsU9GE+cGY54trc9TACHQkXJltu+6vjoohaNuWVtG
	hdGGxQSAToMXUoo2IZQs8yuWMbDxEWJIzq3xLK80e+UrNRGaoz7vVQHul3IppC3tHERodeba1n+
	aSmhcV/noLt06MYDSlOYqziCB/QBkZwIkRLhHlTDsMuf7Qy04SRIzf9dHszJ4zW5giVa2rekQJH
	SdU0eV5U6gJrbb0Z0p5Gd6DgmpYpzXz9naXRN5ILvnzd3OaHJz77tGl8BOyrg5iMEC3b9Bo4P6j
	3DuneZTQraxX/NI0ut9ovP8Ce5/O6TWBlX83Jq5HYBQ5kNcF4eXTcNcM2XMl2sbhVPj0u8vuTMA
	RIXxinQZaVeGjG0UF9YSNnl2UCSUAdOOhAOqr7c7lIryasnJkB+crszCj3MsFTBaAYAtnHHb1pF
	T29qm6i7vRWT+oOXF3N+oyN48Pvo+6qCTuuKC3x922yAYQMi3IJy+zj4+ZkPzLTjxpTBEum7lHq
	ws2ZuL2KDTRaqEHnbQFxBMWNnOXgDG7pTiNCyPRCuCk=
X-Received: by 2002:a17:902:f609:b0:2f1:8fcd:80d5 with SMTP id d9443c01a7336-2f49f38930fmr5100895ad.2.1797047637139;
        Fri, 11 Dec 2026 19:53:57 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:53:56 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Hynwoong Kim <khw0178.kim@samsung.com>,
	Shaik Ameer Basha <shaik.ameer@samsung.com>,
	Sungchun Kang <sungchun.kang@samsung.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] media: exynos-gsc: reject the read-only selection targets
Date: Sat, 12 Dec 2026 12:53:22 +0900
Message-ID: <20261212035339.4046385-4-nirvanahyj@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212035339.4046385-1-nirvanahyj@gmail.com>
References: <20261212035339.4046385-1-nirvanahyj@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_195358_317724_38D2CC3C 
X-CRM114-Status: GOOD (  11.53  )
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

From: Young-Jun Hong <nirvanah@nirvanahyj.com>

gsc_m2m_s_selection() accepts the CROP_DEFAULT, CROP_BOUNDS,
COMPOSE_DEFAULT and COMPOSE_BOUNDS targets and stores the rectangle in
the frame crop like CROP and COMPOSE. These targets are read-only, and
with G_SELECTION working, v4l2-compliance reports it in testBasicCrop()
and testBasicCompose().

Accept only V4L2_SEL_TGT_CROP and V4L2_SEL_TGT_COMPOSE.

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: 5d71833804a1 ("[media] gscaler: Add m2m functionality for the G-Scaler driver")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
index d873ea53baf5..9ee5500c7f58 100644
--- a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
+++ b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
@@ -499,13 +499,10 @@ static int gsc_m2m_s_selection(struct file *file, void *fh,
 
 	s->r = sel.r;
 
+	/* the DEFAULT and BOUNDS targets are read-only */
 	switch (s->target) {
-	case V4L2_SEL_TGT_COMPOSE_BOUNDS:
-	case V4L2_SEL_TGT_COMPOSE_DEFAULT:
 	case V4L2_SEL_TGT_COMPOSE:
-	case V4L2_SEL_TGT_CROP_BOUNDS:
 	case V4L2_SEL_TGT_CROP:
-	case V4L2_SEL_TGT_CROP_DEFAULT:
 		break;
 
 	default:
-- 
2.47.3


