Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DED5606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aQG9VBur;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xjnwt8gz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Pgy/LqViivjz+vBeamFRAxJjrlPLa2NnrUA8TY0Ipuo=; b=aQG9VBurPgB6tF
	k7eWPz2Qjsl7FPwXvQd+mGb33ucU3U5W5JQXjutgpjfFfWHMTSQF/TI+qChl4P4N+1dav1UxObC8L
	w2c8A//BENx7zvgZJKy8sEXbf0zUG3vsd4sQELNL+4y1vsthMg+7yGv3lixM4lEgUXATacxDHT1JL
	jTjuCK/UJFE56iGmecQgy7kASxSqnDCNkGmUNkWl8B733+nH/RjMeKl/p3BM9V5WiulvtfHL2FIJQ
	oILCY6l1CNMdlz4vaEVtbQr0pwECgtCc6Q+0E+mfOQhCNq/1TJZkj4TzaYUEvDC4oQEUPBtYZMKb9
	Y6PTcP6ZSPVA0Ml3x4Qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTkZ-00000009FMv-3YJA;
	Tue, 01 Dec 2026 19:42:51 +0000
Received: from mail-wm1-f43.google.com ([209.85.128.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTkW-00000009FKr-2vIZ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 19:42:50 +0000
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so125968225e9.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 11:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796154166; x=1796758966; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pgy/LqViivjz+vBeamFRAxJjrlPLa2NnrUA8TY0Ipuo=;
        b=Xjnwt8gz5gMbUbt9D3Y9IRjSDKIcS+TCJRnaZb7lpVKHdX/C4i858k5IELJ9KAS8EE
         ViNBtfkHzkS5p0JVlFF4pB02S8Y3jrrZgpmnKnQx7LcW7C1ilNsd4EfggDL3CcxXKelG
         HMOChzrWI/gtMh21MGK4wMFEezNUuzUln0gxPAWTjbYMiyeFm5RQWv9gOfMoPbwUPrFZ
         RW8KRPqNFMG5f0vAJu+JwkdZzSD+KxEkrLPhQeT9B+difJuWte1ZMtXLtvgISIudThYd
         l+6tCFoutLjaNOkNMxfumFRxPBbyqxCQShQwZ/uNo4I12pEnuqyinO1ac9ZRvvC5STVv
         jlkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154166; x=1796758966;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pgy/LqViivjz+vBeamFRAxJjrlPLa2NnrUA8TY0Ipuo=;
        b=nEvdBC0Tu6wCdtVBIa4FtAY04exNGObDJfVV9RwFzKEGsTW5a6/2MIl3l1W9yIpSAN
         BuMSytzdHD12EfUfzMBJoOA29V8GiqydzyIGXZ189CuMbndfrmoJRijdyd9qppQ2lWEq
         TglHR/L11DsfPr2fGAWenVQWmeNg8j0mfXyMuFEU8HQn30OnF1cqBNb9cbZyUHGm/5F1
         qFnUe9b/0JYPHfGm95IyBXHohezHAQ7HeglQddbV7A2iFPKDcHsjT2Fi8/DmO3m+KD/h
         wmtdBt2K2iWG/V/P3Dp6XXStkddT/Gh3B2YTxK58cKczaKrgXvVNYndKHImWlr0DUk9l
         j/cw==
X-Forwarded-Encrypted: i=1; AL+hErFeSK0RhAOCM9I5HetlV4WiIgtkyaLqY+KNSLslPSvGA3TYJ8ptUZIYQvm5cdB6PreWuvOe1ShovehEVujas5NL@lists.infradead.org
X-Gm-Message-State: APuU4Z/BHqHKzyoQE/OUtCK8FQ17NUXxA7Qur5nSRwRl8GeBapHI7lUz
	u9HZBa5wW/Bid5/816RnQ/sRh1LWVX6NbAbg0nth6xx+2CSVcrtLxDwN
X-Gm-Gg: AZFdTZe65t+y5zTsypYlDlez2j/7IOThNTptHLH3v6m7jr/xmWqlJjT37ctBF6oLiUw
	zgAkgdFHGOh8cxCoxX1jI1aNXPjJqmmxdMtc/qrbNuGS+kY0PBEkFmNvEFVEuZWMa+8j/enB8rH
	+1fbQg0WUW/SwZEOIfDvUebf7TitWbBT4D0NI14S8w+EywhP9E70ZvHKzJXGcSkS3fFPgTme/XZ
	rLOIjLPqqJnWGln+8WS7WvwEc6yvR42TUKzoLaxHv1cT43IqYvY3ALD+u/mQ7VYARBNhOHuU2rf
	JRG41y/898dYqRcO4qAeOrdkGJa/kH5gFwFFHuA/PdRtIw2P3faGA1i20V0ECELAo8xC5f52BSg
	0pX32FhWRJGmN4J39V4KxcD2uOhGPV61u4/7I9cRmwm647hqQjoIDKqhbvAmdCNkgnkSOsW50fe
	VfvWh5pAWWXiw5AgxeTMY0NTiPiQWTsUvC4e47Z3tcETX32dLM8hSNTVLV8nOZzFH+l+dM61k3z
	x+7MtcfR9MUsd8N6/ld+BwX9OEkfnRLY6QNYavFJG8kTY8lkqHnN6NTlTnspb1EgFxk1XzoEQyK
	M9R+9zfHz6qDUZJfP+5rhOK5S0z9vbdqGEl7SjPxKvElEbo97bZeDw4icFFdQY99cU43mVi5ldw
	ACbSOCZqOdwipjX8=
X-Received: by 2002:a05:600c:34d3:b0:4bb:c483:ecb2 with SMTP id 5b1f17b1804b1-4bbc483ee3emr177618165e9.2.1796154166217;
        Tue, 01 Dec 2026 11:42:46 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865b1sm1056160715e9.5.2026.12.01.11.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:42:45 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Tue, 01 Dec 2026 20:40:51 +0100
Subject: [PATCH v7 1/3] soc: bcm2835: raspberrypi-firmware: Add PMIC ADC
 property tag
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-hwmon-da9091-v7-1-cfe7a426f645@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1334;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=/iUxca9FTu0bgiQQeq8SBVCAGFP6lu621MvCErbuE0Y=;
 b=kA0DAAoBeM14RQwFyGcByyZiAGsPIzSjVL6Id61J8eU+GtmMGTlMYAnO4nScpKchTpkjucpSJ
 okCMwQAAQoAHRYhBFZSSosAGhHD7slRAXjNeEUMBchnBQJrDyM0AAoJEHjNeEUMBchngtIP/2A2
 wjGXNGaEMYw5XAxHitCmwEoM4GGCBO2pG6BjOBdjhtiR+Aw80mfF0FJpO1y2OjmIqIjhDU0fhf2
 UEzF4Z5RnRIi7oFdEhwiXFIOTMsoOrpWx+R27GGohabCf+XzQEWCO9Y/azVGjAI2XAoAbWqMZy9
 vZ7Ku9fZaee6ilYi4zm2NbdHHThs9jKlV4nbS4nQXTuIYr6S4sO4PoQRX9aKPDOF96Hodx4Pt2S
 veEmNV+W+YS7I/wwtY/QA/se30pOtIp1SB2jkUcH4c3S1k8DPg1MAROYGy/5JdrUdwS05J3obsJ
 WeSSt2GS38oGEiJndlJu0uNf5DvVS7X3p9VUBOYEisY335Xjp2xV3RhayQDuzynH6/noLCedqiF
 QUCwnDEzCC6xTzO094dF+Sh4157hF0peH3lSC0j4XZztE7l1kLADtMmDRNfhOAxJHlx27AKwWuZ
 +kIpdoFUzJ7+uAYUZYV6DCvvJs7Y6/zPUPUMyDMP4HTu/eX9Y4YKctTUZ3PtZNOC7XY4Y+mDIR4
 rWvlMwnuaxo63AtzyQjV5bHDJ8W5nzaY7cXHsP6oXgf5co6VZeeJbP1DwiekVmnLkG/nHSSYr1k
 U0FQ8p+bUvZvqvrYFvBNDSFA6gXlPZxRj1x7/Zp5CYGX/pFoPv0/GHsnqA6sqGsd3j5jegl6KLv
 oiYzD
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_114248_743871_B34DDF6A 
X-CRM114-Status: GOOD (  10.31  )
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

Add RPI_FIRMWARE_GET_PMIC_ADC (0x0003009f) to the firmware property
tag enum.

Recent Raspberry Pi firmware exposes a structured mailbox property
that returns PMIC ADC readings (voltages, currents and temperatures)
in binary form[1]. This is required by the upcoming hwmon driver for the
DA9091 PMIC on Raspberry Pi 5.

[1] https://forums.raspberrypi.com/viewtopic.php?p=2391319
Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
 include/soc/bcm2835/raspberrypi-firmware.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/soc/bcm2835/raspberrypi-firmware.h b/include/soc/bcm2835/raspberrypi-firmware.h
index 20141eb2cb67..90d7b66b96e3 100644
--- a/include/soc/bcm2835/raspberrypi-firmware.h
+++ b/include/soc/bcm2835/raspberrypi-firmware.h
@@ -84,6 +84,7 @@ enum rpi_firmware_property_tag {
 	RPI_FIRMWARE_GET_REBOOT_FLAGS =                       0x00030064,
 	RPI_FIRMWARE_NOTIFY_DISPLAY_DONE =                    0x00030066,
 	RPI_FIRMWARE_GET_RTC_REG =                            0x00030087,
+	RPI_FIRMWARE_GET_PMIC_ADC =                           0x0003009f,
 	RPI_FIRMWARE_SET_CLOCK_STATE =                        0x00038001,
 	RPI_FIRMWARE_SET_CLOCK_RATE =                         0x00038002,
 	RPI_FIRMWARE_SET_VOLTAGE =                            0x00038003,

-- 
2.56.1


