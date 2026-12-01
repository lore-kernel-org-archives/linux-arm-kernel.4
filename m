Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40331606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G8xCLfFT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Z+jANjjR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0hXuADKa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=olKUPkmP9hW+2OU0LGHbC1b+2ehB4A8sfMtAfU1mQEY=; b=G8xCLfFT+559AR
	Etn454rx27hUxM93RRsTWvFYcafRkmg7OaHc0ieiy/a+ayD9QxDORWaaspldkyvx1GcWxf7VTIgC/
	vk7l0tizeT4K5IKJKrjEsDAhO9DrD4k1gjmEM9J75g0aOjFKLhSsTcIrAJW4QoTDceMMdbalRDF/n
	BQQHweIwbkWjYNnlb6bGtSZ6qDN4I4Qbi4dWQL3e+JUdJOp3sYDwow4dBC3xRtBzGBRQEKBl3ElMA
	dBpkxiEkX1wVVD0K/BxoGILQ42P/0PuhzhC/NTMPwnGwkSa+b24kzlCzNEvK0ZZFPTvsG/RvUDk+N
	EYAbvhVDLMV1KHY4xxDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTkh-00000009FPl-16tR;
	Tue, 01 Dec 2026 19:42:59 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTke-00000009FOR-1Cbl
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 01 Dec 2026 19:42:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=olKUPkmP9hW+2OU0LGHbC1b+2ehB4A8sfMtAfU1mQEY=; b=Z+jANjjR2T8OafC+aBD7wj0Y+0
	Tm3D+Zi93DDdPsQuNclZeRpzxE3OkQImLOKgGZ9B81VlU5z2j/4gTQITOm7HE91W0rT9m/+niwXew
	oOsge7gWHPApRS3CcAvyLpzcMxty+qcfVhJ7hsLRvlQZQxTVpSr8n3CgiOdFZSVH3hC39VXfZpTcQ
	h9RHeKs1GD1tSOTMvlJOGMV74A7zu7XpoStVlqT0fb7d9ADILNKqJsIeFBkBFZMhW8qzIrSjRA+C9
	DFZIvUmT9hJKLGAjMl0AfXHha2s5jd8IzrKCBGxFk0kvxTWQgHYGA/vAMYAsOEBdyPrB5mty+n02e
	rifvqfEg==;
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTkW-0000000BROg-3XbP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 19:42:51 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso112912135e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 11:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796154167; x=1796758967; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=olKUPkmP9hW+2OU0LGHbC1b+2ehB4A8sfMtAfU1mQEY=;
        b=0hXuADKap0Psjj871eA2vCO1UyyLkBlSs3XGMhATI5+OwvV/Zde8WgizYG0OStXEQV
         zMWNvx8K+IMJ7su0+57xWMXcz4E1eNpvK5Wrmjxz6oC8f0l/HYSyyUTXxEy9/DEDlPuY
         9zwCKISwKRqW08+dO1doTDGsJ/xz/1u1mB2xC0Xc9VvGBXJ4z6zlSEN0U+d9z9d+2mWT
         tIS4+J37eMD/QtwnWXV7cErXsU71T2InB/gOPt+ClNhTHWvEVmiFrR/NPr9RKCwzW+YV
         009MsF/SQ6cqws6FjJ9j8OPsyxhu91RTX3IDazd5c34gOWjUTPcW4v3fnngPpbBBrXuT
         RiIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154167; x=1796758967;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=olKUPkmP9hW+2OU0LGHbC1b+2ehB4A8sfMtAfU1mQEY=;
        b=iFfQORlx72rKzNH6wn3SS2xst8tuZ0QgQtOpP4ZOrQxZEZNs+lbtxhtYvWk07zE3Tl
         L/XfuJrquDrOriGOAE3lBmsYK+es1N9TJhUK/epqlmuwVvcuKvrXg2xjp/CXFjxpzXjX
         +53gTKLjQfrW9praQ6kxT2HVbe+hXLxIa7JbCVv15VLswYyfvvMC1Y/jDxsVpaBVEnFY
         wB6JoHyvy8qYi5Y4cr/6Nxqe9q0X4yPzTaEHzIr4B0C5HXMuSrlLRA8eq7CG2Ob0ouf+
         JbVXrhojNu0zpS6kgOLtLATy3rLUHkYVt/ESEOim7NjVKmHcOBVE4HI/ZG8mHC9MrFVg
         VdSg==
X-Forwarded-Encrypted: i=1; AL+hErHsb4SCs60LCIzTG3PPFnUjMG+pHmzlheeM4OAxejtHIaK9Bp+Rh4xq8zQc5lSMIjfsc/a6Y3e2CY4/QyR8i5BE@lists.infradead.org
X-Gm-Message-State: APuU4Z8t9x3b1ATByxS5mEdmO4ziu3Z1o0iT+r97PbLD35ypnPiEBx3m
	ujBmbU7/YOLnh/V7iFVJIziDnli7HHFTqrsu3Hi9MGq3BtLTF+ispta1
X-Gm-Gg: AZFdTZfWcjGzVsOj+08oQslSC8pSsFct9VqsRcANnJ0a/hxBdYgnJDpQoZFuG0cExc3
	Q+TvmQ7ADEzf/0Q30f/ZoKG91vO+PjNtrOUKr4s3qeZo2ru+nuGEItJl5YTDPhsOm2O3xYVvswK
	KQIfCzdWmkvqu6t6GjfT6OCXbY+/gNqrksbiZW9c8uF/QCYDEWO7cSmJWUJYmWdYlf+6VMCpDzw
	ZxJV9U0VDlgGD3OdIFOnzlfJzmqBHj6jra6HEO7FVRdcVLAfN3g54hd800mIHQVlPv4eVDIS5iI
	/JkJT/rhJ+lnsTqDOjyFY3ml+qycDe6pVRWfJT7mRC77wQMPEMQQrlimxCu/1bZ9ejt70Gd3xpp
	4NBC3VvMcxAb/sKR5TSJTSoezbLU0pUQssj1nP/fpLLwZfxX49hvoHBDvnuGQDxlcvJSmt8G0vz
	nIS/LU2Y7oi/85/W97inETjiakPmO9WRAw9PS7JedhhYihQ5zs4vR9N1rMzvH9GHwW1I3ujKbND
	FNijm1bdrg4qmr0xS3fb69I/lu1BBmkgu57FLa0NwNSUGI8NOz302+s+r0R0NtCOlZj8HnTixTx
	DkdiNf5W/y3H4CJduugVTrT6t0zZkHQL7JbdVyOwQILDb77mauiB3eiv0E/rFnDwKmVf4cgX3o+
	bRCxXUYd/Fnz3RM4=
X-Received: by 2002:a05:600c:5303:b0:4ba:4928:8aec with SMTP id 5b1f17b1804b1-4bb88807d7cmr702272515e9.9.1796154166766;
        Tue, 01 Dec 2026 11:42:46 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865b1sm1056160715e9.5.2026.12.01.11.42.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:42:46 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Tue, 01 Dec 2026 20:40:52 +0100
Subject: [PATCH v7 2/3] firmware: raspberrypi: Register PMIC hwmon driver
 on Pi 5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-hwmon-da9091-v7-2-cfe7a426f645@gmail.com>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
In-Reply-To: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stefan Wahren <wahrenst@gmx.net>, Guenter Roeck <linux@roeck-us.net>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>, 
 Sander Speetjens <sander.speetjens@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2395;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=uHB47Fau/QRuGU+5Domc0vMVEMqFCFcEi36XjbvJ+W8=;
 b=owEBbQKS/ZANAwAKAXjNeEUMBchnAcsmYgBrDyM01X0CLAv2nbldE+w3sXpkR5yQnnPuX4LeY
 +UqF2QDjg+JAjMEAAEKAB0WIQRWUkqLABoRw+7JUQF4zXhFDAXIZwUCaw8jNAAKCRB4zXhFDAXI
 Z1jQEAChZlcayVLXs4lPtOCn0srCp5Gl+2yNFzA9lzHQOrtJaaLUqktygsHEl/10TmhUbn9zAbr
 F6enzbY7SKkLRWwytckEl/HQKGQmpqSLypV5u6fYtur3vM2u8+OjNPCbtynTdOAXmq1PU2X0jKo
 U3r1B/YgbZbZ/hT7uCNxrva2lkapXnnioGl/dDD7rMgDusNV7qILnfcrxQB7HIehH9I2ozcfo8E
 LSLWjOIPXay59QyVN2n4ktWzgWCoGox1DBuxuOalEYYWUcw2GbJzh6J4aJxl4gE205IQAVE91j8
 sK62C3rYpMZS922DBCSUJFulQFAlHlYcw+hWrY50NLUHuW2cmO3dFDpHTAj3KGILFRdDjLhvaPo
 QxB4WfNtxhYcQLvgcZBrmbNrgh4VbpXXYBuzh3RESMEBMEyWYom7HToPLXB6kNxPi9lNcba6XOM
 dFJ8zxHi9jgdQU0rrVMxHzn5ojstWhE9hYTUrDgzLYyZ4H5B5mQF6Wbw4ACWLdwkaDJqDoZx+wz
 p2M3q9IBYqL5eay0uML85Cx55Ui2ZvvlyjSDQcHF1Tjz4wmTqnNItL+l4gzlKFklUwonsz4NBjx
 3gXH85R16u+DPxwcP7xT3c3oDNJfQ1f21oAaYVzbo13trtR4ha5kRV4XG4GFzSfDqJqAevMO3TH
 lKXrnQeE0T7MhCw==
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_194248_798313_C2C3FB7F 
X-CRM114-Status: GOOD (  15.68  )
X-Spam-Score: -0.2 (/)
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

Register the raspberrypi-pmic-hwmon platform device
on BCM2712-based Raspberry Pi 5 systems,
including the BCM2712 D0 revision.

Store the registered device in the firmware state
and unregister it during driver removal
to ensure proper resource cleanup.

Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
 drivers/firmware/raspberrypi.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/firmware/raspberrypi.c b/drivers/firmware/raspberrypi.c
index 68512224e3ce..96bca4aaaa10 100644
--- a/drivers/firmware/raspberrypi.c
+++ b/drivers/firmware/raspberrypi.c
@@ -34,6 +34,7 @@ struct rpi_firmware {
 
 	struct platform_device *hwmon_dev;
 	struct platform_device *clk_dev;
+	struct platform_device *pmic_dev;
 	struct platform_device *rtc_dev;
 };
 
@@ -249,6 +250,30 @@ static void rpi_register_clk_driver(struct device *dev, struct rpi_firmware *fw)
 	fw->clk_dev = pdev;
 }
 
+static void rpi_register_pmic_driver(struct device *dev, struct rpi_firmware *fw)
+{
+	struct platform_device *pdev;
+	u32 packet[3] = { 0, 1, 0 };
+	int ret;
+
+	/* Only present on Pi 5 (bcm2712) */
+	if (!(of_machine_is_compatible("brcm,bcm2712") ||
+	      of_machine_is_compatible("brcm,bcm2712-d0")))
+		return;
+
+	ret = rpi_firmware_property(fw, RPI_FIRMWARE_GET_PMIC_ADC,
+				    &packet, sizeof(packet));
+	if (ret)
+		return;
+
+	pdev = platform_device_register_data(dev, "raspberrypi-pmic-hwmon",
+					     -1, NULL, 0);
+	if (IS_ERR(pdev))
+		return;
+
+	fw->pmic_dev = pdev;
+}
+
 static void rpi_register_rtc_driver(struct device *dev, struct rpi_firmware *fw)
 {
 	struct platform_device *pdev;
@@ -371,6 +396,7 @@ static int rpi_firmware_probe(struct platform_device *pdev)
 	rpi_firmware_print_firmware_revision(fw);
 	rpi_register_hwmon_driver(dev, fw);
 	rpi_register_clk_driver(dev, fw);
+	rpi_register_pmic_driver(dev, fw);
 	rpi_register_rtc_driver(dev, fw);
 	rpi_register_reboot_mode(dev, fw);
 
@@ -395,6 +421,8 @@ static void rpi_firmware_remove(struct platform_device *pdev)
 	fw->hwmon_dev = NULL;
 	platform_device_unregister(fw->clk_dev);
 	fw->clk_dev = NULL;
+	platform_device_unregister(fw->pmic_dev);
+	fw->pmic_dev = NULL;
 	platform_device_unregister(fw->rtc_dev);
 	fw->rtc_dev = NULL;
 

-- 
2.56.1


