Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6FB606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 22:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IHEyOXf9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mcw2uBq2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3iBeglOYU3U64QEverXwt47pgjI6j6PKnlwCmKbPPGg=; b=IHEyOXf9PgflFf
	Nh2nbxb2xXUsYlSVh5URQia6/PQeg4s89A9joPR/oPQGnoJ+XCHbbek8SzWwzfgtV7VuBT63aBTpA
	VQI30tULT1F7FjEPv1QAVgavyAxaT8j5ooOu4fhG3hZyjeDCQkYXke2alw4leUpQpeIvhGLjjADS2
	1FDTiTgZoOqzuGR7mb9KD+g0mPX9cIFyjRK0jJ9yvpMjXZOqE8bOO3Fssso8BSq1BXTf4LotGuohd
	MI6fOQ5lr/1PHkesZO1xMw2NnkgeEn0ngUG1RDRGosNQmNMzyEXSjviuIiQhSdf9gdZ4P9zvAxP+t
	eb6yN3lriRv4nzOF4JwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9Hq-0000000273c-177A;
	Fri, 11 Dec 2026 22:40:22 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9H1-000000026s8-2nhJ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 22:40:08 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-ce18a820a28so891109a12.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 14:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028771; x=1797633571; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iBeglOYU3U64QEverXwt47pgjI6j6PKnlwCmKbPPGg=;
        b=mcw2uBq2et57XvtvfrYUYg0Fazsnq7WOeFoE5sNDMCTI7ObgGbrwMwdbUYMfqBQGLo
         59tzbyumXqfdbJ1L+bCK6D7hOZaKCXj4b/83X5VCrpFoMHiT781nBOlgrLGNJ5cAEw0x
         FjxE7PEb1B3N2Mufve2sXKn42GuVdRRKzQCix+iNc3CShyps97NPCumeI88e/66Ngiwp
         p/qG0yeCw+SfOsfANiyGoT6O9Ijker8eCrG17sNc6VXF96cpRPO8++Mbac1EsMH8rIYB
         7OfPzIo9AbwWt5EwexY1/H9jyKbq4dSKAAFPxhl7Tfyi4jQKoc7rEs5hw68lR4q9p5us
         sReQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028771; x=1797633571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3iBeglOYU3U64QEverXwt47pgjI6j6PKnlwCmKbPPGg=;
        b=2I3b//JdAFaFh0J3sjcM5mtg5AZNDkKXwavg1/ESpOWLr7t8TK9WciGTVrCpQWRyh5
         nFVzgEUUWlALCWoziEOY2S73FsmU+MtCFBPwctnhGNUg5IOQqZsTwBQYLZQJr7NbjUlF
         KvW5ZO2t2Z9y1IwT4XxQ39iIlOkL3JKLaHJCOOl6wZWHNqAWiUWVi2uDSjqdSJ2Fs3nY
         W3K4HAfBa2aLRZwCAtnc5Ep3dS+sdKHhdlXFw7NyAm8S3orqD1DDLXAxWfCKrZelsYZ/
         azN2qB/cBWyzfJToVhTTaqfhmlUEzu4KI511MFWtgn52Qf7o8G9toP8WBf96gTwdtMVD
         lm1A==
X-Forwarded-Encrypted: i=1; AL+hErEUIixnXuCdnUtbPt7wE21nq1LK4g/v2TxYyPF9qPg0lUyv5lQSrY6vE5VMrZTVtdKgezY4xoo4bHV2EtQupRHn@lists.infradead.org
X-Gm-Message-State: AB4q+uGC3bXiZHI92YaBMHDFB/oOmUM8eZxzYH4LPVy/dvgrWS0mIxyi
	dwZPavzKclaLEermUICFlrgZvCHtyZqq8fyQBF4dTFgsAdNpLpjLkAdTbtsXww==
X-Gm-Gg: AZFdTZek6KgZe/qUzVnW82DqdId6bA3mxEOgM/Nj5ecEsbot9HAgUyNWjuhQma6UeI0
	mGO8U1TiYg5jmSwyGSosl8PhXJffJctxFAgCAmIl7+drxwYOJUs6lUQVfCxl917rMIP9OwSg+SQ
	hiFFHjxJJReBAFg70pNupyCgVBMVwcg+TwZIhLmjJedgnRzieRAY0de9Qs+pjhs4f7GkuIVC2Cj
	IUSaHlhEPWaScHd8qUdKDMdRKxdut2gWx70rNy+yH+wZAWjKw6cPRTRaiCUdwax29smTAHVWlC2
	9X2dpw/+/SoGh3PuF1pCHjmIx7oJF+P1O1w3UcpV90DK3vN3HDCA1SWTDZdCvwghG65/UBKIg/N
	q+wkC14ewCl6rAgohMc7hVlXIt+itM0B62ojFON4dmLji3ACuouZKvCYn2cSpQwUJ+Hq8/NGSmA
	XEICVwBCQSztIFJjR9V9iZNebjsVvnbf35o+qElA7x0v01YoULKHAWOiyhfrsQ9ps43vnLNgCQ2
	GjdPSnbCMVmHx0jITNZQzP2rRUfnd4HLxzbmtLrfbTQGDnvNm5mpHggyFczAHLUXtNyt2bTaE8g
	dAQJFUbrus6CpZ+f78fcUc8BgHfLR0AUbgnkjt42W8U24UNq/ERPaM2N4dMpRccZH8+MotCzDGw
	WHg==
X-Received: by 2002:a17:90b:2fc3:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3b8e0759aaemr31866a91.67.1797028770622;
        Fri, 11 Dec 2026 14:39:30 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm5537475a91.2.2026.12.11.14.39.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:39:30 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 4/4] MAINTAINERS: Add HiSilicon STB drivers entry
Date: Sat, 12 Dec 2026 06:38:47 +0800
Message-ID: <20261211223853.1543818-5-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211223853.1543818-1-mmyangfl@gmail.com>
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_143931_707421_B3F88FFF 
X-CRM114-Status: GOOD (  11.05  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a MAINTAINERS entry for the HiSilicon STB platform drivers, covering
the histb-wdt watchdog driver and the existing histb-rng hardware RNG
driver.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..65967c098ad2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12188,6 +12188,14 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/mfd/hisilicon,hi6421-spmi-pmic.yaml
 F:	drivers/mfd/hi6421-spmi-pmic.c
 
+HISILICON STB DRIVERS
+M:	David Yang <mmyangfl@gmail.com>
+S:	Maintained
+W:	https://github.com/histb-mainline
+F:	Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
+F:	drivers/char/hw_random/histb-rng.c
+F:	drivers/watchdog/histb_wdt.c
+
 HISILICON TRUE RANDOM NUMBER GENERATOR V2 SUPPORT
 M:	Weili Qian <qianweili@huawei.com>
 S:	Maintained
-- 
2.53.0


