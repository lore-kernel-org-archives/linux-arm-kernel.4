Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F2C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uXl2CCZI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kx7PkwqJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Sz4WKOFkkE4bJF2lK7/hVoXFVC1hLUdVjgzpoJphSJM=; b=uXl2CCZInlyA+I
	fXTtHM/VbkFL+Q2XMBdNDmBx1aHynl+HTW5HZ4o87//7kOJoQpi6PMb1k9HaK6vYhPIwfEVTTQep/
	dSd18Bzm8LkrSHDJbzP+DA/eQyZyB8Hc+8kjx0G7xNNHPZCCmo5P6tl3BAqNW1Yl6JV7hGbqoS6Cm
	gE9JZh/spOWKizk2iB39+QwgaSjRgBiSri3uHNoEtpp1TXxzIYN37+HsI1PledhqIBeDntKihJW94
	baIr9DkCLeMlRDJFVKA/Zs1N9czU1PfS2k9wDf3brrXFek3UxFSSHvZuvtLZEj+pgou8NapL8NxIy
	yrX2LggGclcqkW2gfrTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchr1-00000004jOM-3mct;
	Sun, 13 Dec 2026 11:34:59 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchqb-00000004izd-3ORv
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:34:34 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso2746110a12.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161672; x=1797766472; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sz4WKOFkkE4bJF2lK7/hVoXFVC1hLUdVjgzpoJphSJM=;
        b=kx7PkwqJkiuxyrIUKObNI2nxxbCeXXRC3BtZvreiirlqO3Fq88ga1w7gkupOwX+p22
         mTAAzlpi/ieQS9pLA1eRp7zEqB8JTaMfMJotrVx8eR6tRcbp30g3TjzAN3AGEFBmWjXh
         zV8+wSEcL9OYMKADgsqQ1rUsxtIyotXoPO9Kj2h0OvuTOyxtmMe0NXiyqiubhev2eRHK
         Qgh7bntfwyKNflNlgmNX8D6Z3083G7vjswvkv+wHrwzLIxgthzATIuRafSVlxQC8jF8F
         GjyqMp9QJY6ZFpychfwNhE8lHrZy+kKNQuQ7QtLLiuzLSmM4UTU9fwYzSLooVR0n0g97
         Y6PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161672; x=1797766472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sz4WKOFkkE4bJF2lK7/hVoXFVC1hLUdVjgzpoJphSJM=;
        b=BUPJtF9BVuxOstI8deJfrWNDAk6pNXcv27CCNZS+41Xz+P5Exb7kcESU1MBfJGc4lq
         1k+MXK7jsy+W0fpCd5a+NpagBbSt1QCEih788jP9kfhrnosOwZQQHCW1neB+UaorZEuH
         lxhtQfTQdvpyqACPjDbjYryBXIfGB0B8SeY63oKikE2QjMoU6bcrTkcy2FVecYw8M6an
         O+lkG7mA5Ub1MttSD8cnnZ1nVt9dAkqJuEZv3dtR22Chw5jFpge5JlMzTbj1NIoMqNJD
         Ind8s7tpUQ2OIAbEFE/H8tdfpDrWGRpso/tuImBpP2a3a3bGwHtQEPK6goKyRnev6cJF
         uIVA==
X-Forwarded-Encrypted: i=1; AL+hErFBJLPDfMi02f8ncsiB8NCfA/MWjEdItsNDrM5HNFWgVUhNECrsISZvMKxa6thHaM4T95sQa0l95L6Ah6wafcA5@lists.infradead.org
X-Gm-Message-State: AB4q+uG8BXCyXAl5O18e81mUyK6rITmtEwcj5l/fAeFCDFtBCGUyd597
	+azBJ0V7kTflsgqyMkU1aFZ7NUSC7hmFblzmgL2evdtDyxaNaG2XlpZB
X-Gm-Gg: AZFdTZcR0XE5YoP2EBNxawA/1bJSF0E9+KMcUwyeIA5Tt14wlMmSCpYHkJatBD75Bq1
	QfC4YlRoRBgH3xAcxFtluOhBTeRDAjwwRQWRyfLzkbKaj3GmCngoftfJHJAQekDigW63ty9oYQv
	ZOKns5zyF7XXnwazcYrEj9YWTiGJYhMcbQaxGtw70pbiS+98LzYz3YoH4TVMhPNc8p/AkghBW/Y
	ftuALsSKGBCu0m1ZmbYQaBEosGfvdcxqjy1ckmBIL/R9mbRne178NHPq+ySCq7zAMMyGKCzmzfa
	l7a4dnb/uyoFo4CdPg2Ahi/FBIGBh2W/omNSwi062wbFPZGeae7mvpbYay+6BGoX2w8oOj0hBvf
	RG33f2K1EwKOVpDfW6v4WMiMvcUrQ9kPlay567wsznq2jv1+YYeB+E2af5fOFHQ8PRR7Scj5QSu
	n8jJkhA1L7sc43YqYkldDIYwg79/3JhLw3RoT0E3NQuhy02AR9oo3fMf8Vyob9h+DmBMZMRh/36
	Tn5g+V+uo0sGYhTf0qlervtz71wp13WVUgD8yaZM+rQe3ynouC+7KWM1+idwaxYg0GauQaCkxHz
	WQafKgLqHGzZvjrzZoTPE1Lrk8w=
X-Received: by 2002:a05:6402:3711:b0:6bb:d63d:e312 with SMTP id 4fb4d7f45d1cf-6c3c58f11aemr1532113a12.10.1797161671509;
        Sun, 13 Dec 2026 03:34:31 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331cesm1036398a12.19.2026.12.13.03.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:30 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 08/25] bcma: scan: Fix core revisions of 128 and above
Date: Sun, 13 Dec 2026 12:33:43 +0100
Message-ID: <20261213113411.2139181-9-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_033433_887564_20E0ABA8 
X-CRM114-Status: GOOD (  15.23  )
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

The EROM parser used the signed return value of bcma_erom_get_ci()
to detect errors. A CIB with a core revision of 0x80 or more has bit 31
set and looks like an error. The BCM47622 WLAN cores have revision 0x80
or higher, so the scan failed with -EILSEQ on the first core. Compare
with -ENOENT instead, which is the only error value.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/scan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index a351c808f4d0..f764e7d1c573 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -318,14 +318,14 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 
 	/* get CIs */
 	cia = bcma_erom_get_ci(bus, eromptr);
-	if (cia < 0) {
+	if (cia == -ENOENT) {
 		bcma_erom_push_ent(eromptr);
 		if (bcma_erom_is_end(bus, eromptr))
 			return -ESPIPE;
 		return -EILSEQ;
 	}
 	cib = bcma_erom_get_ci(bus, eromptr);
-	if (cib < 0)
+	if (cib == -ENOENT)
 		return -EILSEQ;
 
 	/* parse CIs */
-- 
2.56.1


