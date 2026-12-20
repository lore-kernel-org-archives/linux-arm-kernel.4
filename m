Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 065BF606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 12:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MlnpQTvy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AIPgEGWd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mjtGrQ64cw4srRx8DxS4ESwx+pkb+V1si7eLSKlqKHo=; b=MlnpQTvyCtPTPN
	QZQKd5YwMxvE0GE8Hw5YHsGAPoslTebaDXB6d5xsPaapLmR6HctcpgcWEkwGYsdo1lxSdZHFZ1FWM
	FO/hurmTzUdCVk1Zu2s3ITxZ2mNMc9Kync1KSIIWru4FN6FDVUVXL7YVLz+KdPPPf44PjRcXGdqvH
	fhaPPTyD34NcHffSUseANlnk8vsKFEbSaXZBp1YRfoRZAoNX6HGUSYnVI/mS4NKdNYpTtq+UaQ8rz
	pNvsmFmTMCTVsE5/YOklJPJNta+sBf/4ZS7l3bOX/vCatefEHwD/IBSHSoIJw3yoa07UfzD3BOWVb
	nQqkg2SZf2Lfmbzt3Kzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFwW-000000069g9-3Ez0;
	Sun, 20 Dec 2026 12:23:12 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFwF-000000069Qq-0qBf
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 12:22:56 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso498258f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 04:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769373; x=1798374173; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mjtGrQ64cw4srRx8DxS4ESwx+pkb+V1si7eLSKlqKHo=;
        b=AIPgEGWdWxi22sm2V15/oF+PQ8Zv+1ASV5O221Uikr7sh/m0nw14EwDT+FsFwpUGhq
         1UFT3e6Mquz4AYF9N9RHQ5NIKlJq/Kul+Dt5VRazbgTKOKxXaR54he9qhlqaf4TfrsV3
         M4pr1IaY0RdIR/0yFFKTvg0Y0ShxnYjz+qXfPkJsqlNwYm87RpStSZSUX1+ObuSj/e3I
         82YIwA4EeTHqv8Y0yiTtymTcw2OrUaQ3iqu4qNyasBqyt6lU867LFxcBwTZu6amLT+a6
         BmkYtoAjA6xXaFS8G5/UhDFcSyLamrs2ZxmRmzkddpIEQxfRT29EOVyrApJ33nt4pmIT
         i6yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769373; x=1798374173;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mjtGrQ64cw4srRx8DxS4ESwx+pkb+V1si7eLSKlqKHo=;
        b=A4zRBqr50PbSLU9MG2UuJG8fSnCUg/Gg4hQETSpp69ijqkGY0BTBqaI0jox/ZSZLTE
         Ep5W8uuObjarliJ8kMQVEio9wiaNTXjAnaF/dV9G5oheI7+bEgggSp5YVE4hNC2osUzl
         iHhDhabnH/zwbtAEVZgvxKheQ9w/tz+wkCE85DPB2XMufMUJXWn1gJ1dtZtlvPVrBZzU
         /mKws5XE8JY+lHZG3Ka03odd9go/FIlTkXiURKU2+/zqisYrdkg4kiYeLZzHYt8OZljF
         7RkevmKPXc8yVeNgJH7SFG8cOXWpeAbFZh4zq9t7yKciH6WYQ4Neh/GDFkEaIaEFn4Qn
         u7OQ==
X-Forwarded-Encrypted: i=1; AL+hErEoUb8lAXWq9D1prk561jJG1W+x1+dkX94B6/KsjH3xRCo0TNEAH7r+Hiwi3JNPeysDDJf9e81KxGAb6V+0tVwA@lists.infradead.org
X-Gm-Message-State: AB4q+uGJVqlkHF+ARhUOSnJLGObdEPEyjtHGhTFDy76rHSDARg3z6UXE
	YpZXIf7Ane+kqNulLtj4z/IzdKTRH65co39ozehJ2zLdn0rEMbnYZZFL
X-Gm-Gg: AZFdTZd0bL8xtikFIb5jFvKNHC2tq+MY4X8sB32WZp269wDKPwswTnyCJHoK3xe4JX9
	Ck8FgwSTR8UD2XJIEXv0cliBTlzhv4d36NGU3XQd9CwYf2opUzXfV9ml95iTi1wDmsOVx1/2cdo
	O1HpWFhK01vdefSXwqyNno7CWGR+E5ajjv+7tP4phWZQAOP2mBQYfrMIAmN1Wq8Cu/nUmlN7KT4
	Wqc6/g3p7wglWi1e6Y0FjJUw3T6bkrr6KZBWAMQ6KgJzPCjVHWhFIP/yTovyG/Ei5T+MP+zNnMC
	JEHJcILSRVBz4PwzcbOeOKa1DOL6kbvmkTgMoeR7k1tJQ8NLYs7VdRTJPX9kz1bPSTCWybWFSap
	YAAQvNcS27VZAvRrCfXuNUD425UpQwD0ac0gvhm4qnO5CORhORVo47xfeRGFzmMi4X0wZLIxVh3
	FMVGE5R991RePgLRR4sCkkNat9ysuTPx1unPwKvJSQOAUNsZQyMX+kYb7LusNI+msAN8RsrHsgf
	ZFY8bDXwjRMmS29ESRgFUxoGQdyRkHn4tpSEm57X0DdSWVI+ei/6NllcJ1VWjRWOkmXQCVY3+Pi
	bWk0UqnLax78A2OJ1jy/sN71arabBQWaDBnWEceEjd8hQtpym8KiYpzNI4BBmWmfUw53Rv2n
X-Received: by 2002:a05:6000:2484:b0:4cd:b144:5cfc with SMTP id ffacd0b85a97d-4eef68eece3mr6419942f8f.33.1797769373646;
        Sun, 20 Dec 2026 04:22:53 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:22:53 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:18 +0200
Subject: [PATCH v7 04/10] iio: adc: at91_adc: switch to
 device_get_match_data()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-at91-adc-v7-v7-4-9ef936d4e3d9@gmail.com>
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
In-Reply-To: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Maxime Ripard <mripard@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=1281;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=QAYRrK/+wwlXmPnmtjYnAX7c81YfxumicL7iWAOk62M=;
 b=mJJq+kVWYojIWPODGpW++dEU3roWWxfbUvaGWLOPyGir2zxGFkv2bKxRb0v5EA6PGKu4NxIhT
 DV9jmBpBh/+Bz7mM7fBOR/9JzYUL5hDsx+2U4O0EYmb15+KCtL0Md9m
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_042255_566922_8DD0B908 
X-CRM114-Status: GOOD (  13.82  )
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

Use the firmware-agnostic device_get_match_data() instead of the
OF-specific of_device_get_match_data() as a step towards migrating the
driver from the of_* helpers to the unified device property APIs.

device_get_match_data() returns NULL when no match data is found, so
reject that early with -ENODATA instead of dereferencing st->caps later
in probe().

Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 6da6e79b9181..b6a665a1a29d 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -18,6 +18,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/sched.h>
 #include <linux/slab.h>
 #include <linux/wait.h>
@@ -1003,7 +1004,9 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	st = iio_priv(idev);
 
-	st->caps = of_device_get_match_data(&pdev->dev);
+	st->caps = device_get_match_data(&pdev->dev);
+	if (!st->caps)
+		return -ENODATA;
 
 	st->use_external = of_property_read_bool(node, "atmel,adc-use-external-triggers");
 

-- 
2.56.1


