Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7470D606A687
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 17:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Aprpb0yv;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=lGJqhrPl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Skw9PYgooJuKPP0t/y+4EjJyT00/V5+a3r8lWzuNrbI=; b=Aprpb0yvl+7AWB
	sc3uFaioBkesey5T2RXkDMClK6wznFB4lkkOT3YDBuRftQO4qHEexR6D4nn58EqzRv8HEHY3ZX80l
	vQ1nK50NXJIqWolBv71OiQgrCDHSBpgEescev0F4ViSVLvoi7PquwQBYX6cM79hd0wA2aMzLO8aDt
	5UeBmhaJeRkpwQZ49iPNx11axKIah2aNtpdr6S0lJazFA4yiuLcE6QYUn/V/3yrLQ3cElxglCFELE
	8wbaVnsxeQl3k94bftUXhVboe6J58KCZtT4sxKeoevV46EmSZUccqqgo9aLb1jU/MF0zy78EoRoju
	E5dl0FgipcQkXhCBIWkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKEI-00000000Mqd-2h5X;
	Thu, 31 Dec 2026 17:46:22 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKE9-00000000Mlr-38Po
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 17:46:15 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso50702885e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 09:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798739172; x=1799343972; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Skw9PYgooJuKPP0t/y+4EjJyT00/V5+a3r8lWzuNrbI=;
        b=lGJqhrPlxeZKOfAvEb/Epk9h2bUMENJOR6MP2a5HRstb28HZP89HqWdU0qeRucAUyI
         2FvXYPajIOh8y6HDmPzwlcfciU6v5tbVMa50AkZdEn94VTX2IOH9F8mEzTnC8VyRcc1x
         ZHTNZfd+43Sh3wB01/+HKItBjrz+eLU5IzL7sjMzZoHrCzQ7W0WxDKXWxazYh7lgNnuN
         V4MC/c/1dSp0U+oGdsN2HuC8XMlti+AbCY1wO4vkH0cEvW1MwXctK6T0H/RzRXVMAo3e
         cV4zioIIInqK5xUsl0M/61VBJEPB0sGSypNrizvRfLeXzxIJAN3rj66MCHk8NW+2Xv3X
         bFzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739172; x=1799343972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Skw9PYgooJuKPP0t/y+4EjJyT00/V5+a3r8lWzuNrbI=;
        b=dbAoqalVB1vc7hssV0ZBg1P21X+RTbGruy+GJRrM1vCj8NUHZLOf4WTMKwKZjS9pjU
         vteOXF3PhRVkp+KlYPhFB8RPtQdZLtLX4hvp1M+qw6bV7NRURuIyser9vIMADH3T22u5
         vdrtTTPm7NRnRNfz0x9bonwks65VWAiI5eutiDE+fPyUgFZDgSEbhsLUl05IGB107RUe
         7EeggUHQSHBWRQWN4ovGoH+8mLe8Ht9WTGHN/c4X66CEn5+Oj+yeFwDFabpls5qU+KTV
         WHvKUwLMXHettfL6bTo2AQI3+ch4RKt4O1vi8OPfW65SK3ZYZWG0+n7XOQcwaGuVZVC+
         ZaWg==
X-Forwarded-Encrypted: i=1; AL+hErFXhZgxiFOdYjjbylbC9/6Cz+KX+U/Yqb0RfqOvWRvES7mZhBGE0iZyL1sN8e5U7gha1MdqbJWKdaTV98x0i4IA@lists.infradead.org
X-Gm-Message-State: AB4q+uEw4FaiQjuspAVzkBhoXt6mbGOrekaCjD0/Hv27w8c6rAWzszXc
	nDO2d4SkFAGivQmgHMbhv838ff5oHjfUf8ZlfkuDo87pWHYDRKbgOFZvo3ecLYWrhXQ=
X-Gm-Gg: AZFdTZftqDe6NS+/NgxL9ifkf42Gexep6Mqu46FmYM5jJ410GLyq9ictigRZN1EBsCm
	+sO6KJn70/Yp8940xEXm0R72xXP71ynPKZk1LHwk4ZequFS41lw1PaVcWeXlgCev2Z2lJgQRJNi
	cwO/vLbhK7RDslhsN7TQ/WY70FhqwA0a36zQRU7T3rbi6BAdF2v4tpw8DaeXGqnFU0BmXybnj0y
	rPeNKBXVvAppaJRdPnYCVwTKJlHR8TSW0zP6LnLP16wHy4OFi/nqw6mgDGbkCCP2uCrtiBMTIBc
	9HFj7xo2cBHmUsZQAEyb8VpB789TFBaSOeiIVXi1kmnODw4nky3r4UzyxZ0PD/S4ynIVfei/C/Z
	+vE2P0caJpxEpR41aflI4RNBPztzhOUPL/+oZ6PGQsFVbdiShi0nil6kzmFA4Pwlj/c1QsHp4WT
	T3wN4tcU/IL8PPECKSYD3lfTW3Hv/EIxh+PT7pDirMfcL4YmqgKxsMyq02CCMbI2mw0I7ZOVLqu
	dS9LaMrU1JaLEixaAzhOcxjfcLPrVzQ57WCC9g3IXOX1685LLJi9xu961DYfw+3GSrL3d9PhDxH
	D+zDqzNWFdRUIR1F4+a64TzPZdEydceCb+aun+awt5XjGy1UqkhhfRvZOQHNV36eAjkFw+VVOrC
	0ag/KypKuziZoX13ZIQHy7VwMQjS/nL/hLnuuTUE8gquT9gBqFfBX9crN5gO4tb8ld7KNKmVP9n
	lpWR8oDfgVTMgaGf4Uxvc3cPpjgv2PWwCKl7/7qxXwoojC
X-Received: by 2002:a05:600c:a08b:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bdcf8d692bmr441573805e9.19.1798739172230;
        Thu, 31 Dec 2026 09:46:12 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm954853875e9.5.2026.12.31.09.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:46:11 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	adrian.hunter@intel.com,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 3/5] mmc: sdhci-of-at91: add LAN969x support
Date: Thu, 31 Dec 2026 18:45:08 +0100
Message-ID: <20261231174601.1011498-4-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231174601.1011498-1-robert.marko@sartura.hr>
References: <20261231174601.1011498-1-robert.marko@sartura.hr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_094613_804359_DA326628 
X-CRM114-Status: GOOD (  12.45  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LAN969x uses the same internally generated base clock layout as SAM9X60,
but its SDMMC controller stops responding when runtime PM gates its clocks.
Software resets then fail to complete and the internal SDHCI clock never
stabilises, causing subsequent I/O requests to time out.

This behaviour is similar to the "GCLK cannot be stopped" erratum
documented for SAMA7G5 in Microchip DS80001016.

Add LAN969x-specific SoC data using the SAM9X60 clock layout and keep
its clocks enabled across runtime suspend.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---
Changes in v3:
* Set pm_runtime_disable_clks to false instead of setting keep_clks_on
  to true.
* Explain why LAN969x must keep its clocks running during runtime suspend
  and reference the similar SAMA7G5 erratum (DS80001016).

Changes in v2:
* Add LAN969x match data to keep the SDMMC clocks enabled during runtime
  suspend.

 drivers/mmc/host/sdhci-of-at91.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/mmc/host/sdhci-of-at91.c b/drivers/mmc/host/sdhci-of-at91.c
index c0e73deed3d96..f7cb10edc616e 100644
--- a/drivers/mmc/host/sdhci-of-at91.c
+++ b/drivers/mmc/host/sdhci-of-at91.c
@@ -160,9 +160,22 @@ static const struct sdhci_at91_soc_data soc_data_sam9x60 = {
 	.pm_runtime_disable_clks = true,
 };
 
+static const struct sdhci_at91_soc_data soc_data_lan969x = {
+	.pdata = &sdhci_sama5d2_pdata,
+	.baseclk_is_generated_internally = true,
+	/*
+	 * Gating the clocks can prevent subsequent software resets,
+	 * similar to the SAMA7G5 "GCLK cannot be stopped" erratum
+	 * (DS80001016).
+	 */
+	.pm_runtime_disable_clks = false,
+	.divider_for_baseclk = 2,
+};
+
 static const struct of_device_id sdhci_at91_dt_match[] = {
 	{ .compatible = "atmel,sama5d2-sdhci", .data = &soc_data_sama5d2 },
 	{ .compatible = "microchip,sam9x60-sdhci", .data = &soc_data_sam9x60 },
+	{ .compatible = "microchip,lan9691-sdhci", .data = &soc_data_lan969x },
 	{}
 };
 MODULE_DEVICE_TABLE(of, sdhci_at91_dt_match);
-- 
2.98.0


