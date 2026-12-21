Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10614606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 21:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w4Tyb1EK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pn6KDY/u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nN2VYALzjJt45tSJmCKa1CP1SRV93NN4vUCVSICPGhk=; b=w4Tyb1EKjoAQ2b
	1Jo59wey5FvrHS4M5t5NmLSL6kJeoma1VENnRsKwVe0h2QbQ4lMEbFSTdz37F//xUGkzj1TUIvdX7
	kPipblktjJVjDdB/x3zE0LHGsSMeQH78X79cuS0k4L3ncTykQJNcJZsejtxrlcAffH8MYzKGInCq+
	l7/9TjoNEBzfzvs/wmknLSJS8TY54wwmAGTN42xNiy2rJszdBY4/13BGWBEXuloGu5s5iQSl9/+JJ
	8p31L/Kk+C9VZcocxf8qgOy/3nfuG+LFK28rsralmxwV506GD8qSVTnTYTBKVBNRVNokfef8GQ0ka
	LTwHfy4o9IowZ23KvvJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflIE-00000009G80-2Wki;
	Mon, 21 Dec 2026 21:51:42 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflIB-00000009G6E-1fBB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 21:51:40 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1b7839816d1so277053c88.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 13:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889898; x=1798494698; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nN2VYALzjJt45tSJmCKa1CP1SRV93NN4vUCVSICPGhk=;
        b=pn6KDY/uib2L9ytXqVfQw+15hv0TAYtg6uCRI9gan/48kVzS8bfbi9lDZkMO+XjpLK
         RAjKGnjpHwfmYp/Qf7LPR0ZuBqIIjtsavi+4Mwn/g2cZNMMYn/a8RdB2BxrIXAe1w9dU
         U0ydqQtM9LYW9hY8Cbl/QLzdETpocsuARD/Z5f6l/UhO97q6njhEHgWEEokXLDNyh5QY
         D94mLkqFqwwDv/vhZRVbJslk1bE438ZZk15uGYHGElreJJoWArNFm9aYCT3hsX6NHJEH
         VOjGpZRQw8RGHhWoFe8xaHHas9kBGCLT5TrZBdDkGzkuRBhWvFzDH+/kSHzCkL937jkT
         LrBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889898; x=1798494698;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nN2VYALzjJt45tSJmCKa1CP1SRV93NN4vUCVSICPGhk=;
        b=WCkQCJcG4UDMiSo9csyyeUFOpmBoQlHHoe00CUH7zy/dwF5CsQDD8FQuJ201t1G4YE
         lRoEYgL5NdYf0MZicpg2nCAw9FmluTvzyPIUA5xeSkm+Gah9kW4sGocQ2lCQe6XKdU+C
         4+rT2y5+due+oKr5FarqHb+iCYG1ZS2t5zNlppMMrfHNdTWM6RMvHmhUr3EGN9hqz+P/
         kQ9ZSMG6eAAPsZ+/3nzyjsBq+daRIo51POfYwwM6sloAFXYO9QBITHjpo4heEoZCduj8
         pdcVNMRqzhmGW6AJhdV4G3sGrYV8SKw0XaB0ywZDxyqDt2OQetr6ErPjut8+jz3buh1M
         pIFw==
X-Gm-Message-State: AB4q+uHyF5iWM7bcwsLlbI1mNzOv4aQ2v5GtTN7CrGK53NYC2mX9Obkk
	nfnuqDWmkMGp050Dm0Pmm/odD90ObG9NcWgRERQNJZ5VxD3wecFwUYP5
X-Gm-Gg: AZFdTZceUWiz5cUYyEEtI0JHUyjXn3UHCa8YUqAwbDIULcYBCjM6nnU/6IwrGBLJh1q
	qxTxNRlIgMCGrO15XygVajqJZmoFiDcTs+7ohliaPKp1Ow2mD8MsQOS88f0rAH01eUwolV0fS/m
	FJlfx4OKhtqVctX8vxqXnnsE7tVaP9Wz+KWv4UOzLfm0A7XhbTI78zvgeHEgykSmiTZd1u9wZuU
	X6OfHaIiwtiwIoUzD/fSsDEkui1H3Po37tNyrKK1oxS7/8L0XML377XzF+VIa6A/18bk4OCoBaq
	NwMSbGbY/j/3HYVBVchCbhPNDH2iXFYjGaYbzmE6+dWn7ErjpOqIBo4s5AeOJC4Fd3MMdnP8VUM
	2Kr7vCMAgzCGLA5XrP1qh3Vzv6EqH7GA9Y3aXtAbhCHCOLV8g4mF5jIqvddg2T2JDzr46y6mTbq
	y+0i8c1GB92+C5VY9MAKXE7go2ZUb26gAXU6uXzoxX0ZybJ7Eav1eY+NgD9Oy3NFLEkpluNHYRl
	zIwZ3MNLnW45IeC0ehpn4aHR7j9NK9qZYcU4CxgOg31vBxcUmyHhpQO18MmyKMGhUD/kCA0St8O
	VptlG36CNHLCVBp+EeZcLhKjt2jHALpCyC50cNr545GeZX7LzaVGgjF4FCg=
X-Received: by 2002:a05:7023:e5c:20b0:1c7:592a:50a7 with SMTP id a92af1059eb24-1c7592a5501mr2712734c88.23.1797889898431;
        Mon, 21 Dec 2026 13:51:38 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.51.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:51:38 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Tue, 22 Dec 2026 00:50:02 +0300
Subject: [PATCH v2 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-zx29usb-v2-2-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
In-Reply-To: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2283;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=HgSZJqEBsRffV/BGAs7vERANn2+/pLnv1LelUvGSqn0=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8cI8aas/z+f35Rb01HSBYHy43UTBSf56Ian
 z3peTVAzUWJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiKDTBAAqlpB7PSxJOkaVV9J07GU4iih3JVuHvC
 8O9vnW06KLD95OnxRmnciuVmWZg52r/RDu0fz7i0GbZVr/1nf5HTCwFlzS0P3LNOcEcgpweF5wj
 /gtfy5tAwz4KrXfKa+FEvCBIx00uFzhobHkJQbS5004sVXflXfue/UdoC9eXiKZbT56AWWVeA6J
 0cvcfBmiiAktnKV/fuUw+llIIsQOKj+2KopAW0wpgtZaKLbB8MheeoQZYTM0V6Tyn7j4nQSbK3U
 +tXyZ9qrkC6va0DurG3Qvc6VlmMJSRB0lu++V0OG3euf1ZixWNbmhVZypMwBdAIG04p9nX83Bg9
 fbMUMkStSqmDRCuohKcjjGfgVmLXeq5F9zB1GsXmIB4iaOsRmgXOeMl3ALcDVe4PCQUFIIkISN4
 J6kggJVDR0reo/g6u0PLJGIvcnkIervegoQatREyKwN5nKG+xvdB/QH/P3t1rKjnYICqsXt8gSi
 FyvNjMnJQRC++GJ2T4Zek4B+/lv/Ey2IXwGt4J7yzTKCv/XY2q/cYpOcouL93uJMY+wQ07I2R01
 MECOWhJQUSDv5aGYudhsIdedpRaOWf1Oau4QLp61M5hrPArMmDAmRFf/FRpESlcuZO8wNOXzDj0
 iTa84fLEXbbcBxmZJ/fZzG+cidGTud/zQnl8ivVsD8i+1P+PsWek=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_135139_445213_EE47DF3B 
X-CRM114-Status: GOOD (  14.72  )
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

This patch adds the parts of the zx297520v3 socsys controller, that can
be exposed via established driver APIs to the MFD host driver, so that
drivers in the respective subsystems can consume them. For now this is
only a power domain controller, which controls power for USB, GSM and
possibly a cryptographic engine.

The socsys registers also contain reset controls for the ethernet PHY
and switch. This patch does not yet add it, it will come later.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>

---

v2: Removed the reset child for now, as no driver is submitted in this
patch series. I'll add it later when implementing ethernet support for
this SoC.
---
 drivers/mfd/zte-zx297520v3-crm.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/mfd/zte-zx297520v3-crm.c b/drivers/mfd/zte-zx297520v3-crm.c
index 7c29a860be3f..2db985bc0a4a 100644
--- a/drivers/mfd/zte-zx297520v3-crm.c
+++ b/drivers/mfd/zte-zx297520v3-crm.c
@@ -23,6 +23,7 @@ enum zx_device_type {
 	TYPE_TOPCRM,
 	TYPE_MATRIXCRM,
 	TYPE_LSPCRM,
+	TYPE_SOCSYS,
 };
 
 static const struct mfd_cell zx297520v3_topcrm_cells[] = {
@@ -42,6 +43,10 @@ static const struct mfd_cell zx297520v3_lspcrm_cells[] = {
 	MFD_CELL_NAME("zx297520v3-lspreset"),
 };
 
+static const struct mfd_cell zx297520v3_socsys_cells[] = {
+	MFD_CELL_NAME("zx297520v3-socsys-power"),
+};
+
 static int zx297520v3_crm_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -77,6 +82,11 @@ static int zx297520v3_crm_probe(struct platform_device *pdev)
 					     "Failed to deassert reset control\n");
 		break;
 
+	case TYPE_SOCSYS:
+		cells = zx297520v3_socsys_cells;
+		num_cells = ARRAY_SIZE(zx297520v3_socsys_cells);
+		break;
+
 	default:
 		return -ENODEV;
 	}
@@ -88,6 +98,7 @@ static const struct of_device_id of_match_zx297520v3_crm[] = {
 	{ .compatible = "zte,zx297520v3-topcrm", .data = (void *)TYPE_TOPCRM },
 	{ .compatible = "zte,zx297520v3-matrixcrm", .data = (void *)TYPE_MATRIXCRM },
 	{ .compatible = "zte,zx297520v3-lspcrm", .data = (void *)TYPE_LSPCRM },
+	{ .compatible = "zte,zx297520v3-socsys", .data = (void *)TYPE_SOCSYS },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, of_match_zx297520v3_crm);

-- 
2.56.1


