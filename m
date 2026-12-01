Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF401606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TfLHhnDi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GboVyo0Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Pgy/LqViivjz+vBeamFRAxJjrlPLa2NnrUA8TY0Ipuo=; b=TfLHhnDiEvlaW/
	SwBXC6vhNq56tFMAKp64xEoz4aicre72M4nxY8vnaLknzLG/dB0NmfyIjm7nAWAbFEnoqreh1Xrdj
	SOfiqu1+TQxKVduPP0TXDm4K/zvmM9bvtzOWea+DlCyIQVhOPBTTWzW1VYH6Ls+wLFks4eS0p+GAr
	3m5/t38KLhCee8BtgDODZU6UDu9/IYejnpgb8rIrH0ZG0Xe4PkfZCd+iQqfb3nOzZFG1g5liKK+68
	IoeaxCOUkW1oNosY1WVfUOuKzbmwmttxeeqvJLoqVB90/0Mc3MfeW51960YtKtQLr/tum99ia2ktU
	KpQf98j9YhSDKnAAmd1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOFQ-00000008JqS-3v7g;
	Tue, 01 Dec 2026 13:50:20 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOFL-00000008Jme-1ory
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 13:50:18 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so82535565e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 05:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133013; x=1796737813; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pgy/LqViivjz+vBeamFRAxJjrlPLa2NnrUA8TY0Ipuo=;
        b=GboVyo0QmKHuQT5D6YD8R8eyXjkKGOQdSPhwkAGN6XgOMo/xoXNsAKBzox+Ayn9eee
         NFTrqhKLE4U8vvg5HrROITzVqpI8uYCh1aSF+dT7YFRBMm2jwA547TMn3XFcRYLNlnEl
         Lcus58Bd+VRf2tVLGqbV7rNu5evWl+aK7qzG9nlM2w+ZCkNURcfAvETuPK4MVX0Jo4hQ
         jT7a/ksxPY9kOp2o+cOeMvgOKAXJjrQ+3DWH73HtNqLLzT+Lw9SE4T/wt4uqZubu98Kn
         NieNRtxNFd2WATeWtW1NmHSB3H8l/V/AQOTxh7QXQZIe0wzHrdfSMy0AisX6VkrCNu6G
         LBAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133013; x=1796737813;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pgy/LqViivjz+vBeamFRAxJjrlPLa2NnrUA8TY0Ipuo=;
        b=fxXrUJ5kUFe/gM2zHvUB5iyBU/fiPFCClPTXZjSWmdLZ0YQ8WQwEuMSuUh128/St17
         J87aN/aFZitAklK6cK98OGALH9jQdtog2/Rhxluy9TCVWzg86fggl6N0W9DOmT+j9XR2
         N7WmDh/2zFMmnuGR1+XRiUgEdKqAHuDOGuiL0zQfDTiqng6DOcgPjOs5x7uwQxcPBFjd
         KbYDaQEJ6v3PAtTr/cN5cWgMPEpFjUl3AM2O1S27ZHRmqfp+p7us3q1gTmHy8PKv0HdI
         HvVmJ+PfpJNPCTed04J9mpjdLOMoh5U9GqOoiP4fwHKWZD22LKhlp/YtqapDRq+YVr1N
         a7oA==
X-Forwarded-Encrypted: i=1; AL+hErHA4Oa+2bnNvWycg5OAYe7JB8KhCgEVNJZ3hQ0udQiL0huz5J5/rI24rdLlq5iFt16AYnxeAglHsy9sYEQLk3tv@lists.infradead.org
X-Gm-Message-State: APuU4Z97aUi9BA8PM8f+ZWc8lyqcb/EvLefaLgp61GLzKD0f0xeXm9dL
	2GGiZs3k6IXZrTtRmJXgLOOQqeCDEO3SJog5QXawZCc6afqlReYzFU9N
X-Gm-Gg: AZFdTZfcgYUsX+XdM3IGqlQj13dpdvTslICyWrOobJhw71OiJA+2sNOz0CfsF8MMeg+
	w1TfYGf5MAUtRHAIpRKBH5gKiYwi6jivUJSdqf0Uco14wNojOCFDKmrPL3LO75H8BoCnI1bIJYT
	UMtlSoKnRFfXzizJQDpACiNpq1mMyVZxUs9G//MhibPjg/iY0JoUMds8sCA1CQnGrSkk3GHCf/0
	vWM/gcnXcJjNP0lbsrOCIvICkdVoGWHaYpyFSjaSxYZgAzlc1RG8jwYizNWV0QNrM5hrh++67PH
	sEC0nHSFVaKF2oY9S3gGcaNw26yDRwPEvUSwzcI9rxO1ik5Kf6CST0IVcCIUtPjcQ2dU2F/jcPw
	lXHBgELqhGD+AJiwrZWprDiNpNWhIh+BojsvI8dRgclZRHngsel1ELvbW5bYrsDt3UjbyhRt6mg
	ClmD0KzVuX3+g/HorrSBH4TjnXl5sBIG1bYZ4bXkc5kt6DOUlmtkzOU6j03ypxJpcPdeaI8Drzp
	z0ROaQiRYcMr4bZBeeASe6wVKSgz2lYJD17uBCi/q0I59WHhkCEvXe8CONKkCzpySUPXmRRS3mt
	4E0l8UuJqDtVHIuuj4U/wyDupm2XRGKSmaBgal+Q2vv3j+ZvjFtSqwqnl84ThrCd9akIP3n1xhN
	D9Mk2LEy+Q1QqwCQ=
X-Received: by 2002:a05:600c:3b8c:b0:4b7:6c16:7b43 with SMTP id 5b1f17b1804b1-4bb8881d019mr725763685e9.10.1796133013112;
        Tue, 01 Dec 2026 05:50:13 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm861351085e9.2.2026.12.01.05.50.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:50:12 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Tue, 01 Dec 2026 14:49:42 +0100
Subject: [PATCH v6 1/3] soc: bcm2835: raspberrypi-firmware: Add PMIC ADC
 property tag
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-hwmon-da9091-v6-1-3e08054ea066@gmail.com>
References: <20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com>
In-Reply-To: <20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com>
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
 b=owEBbQKS/ZANAwAKAXjNeEUMBchnAcsmYgBrDtCTjuXQYkrdHQI/p22EFTBWgGKTDftpUYN2T
 OQxMafNrjSJAjMEAAEKAB0WIQRWUkqLABoRw+7JUQF4zXhFDAXIZwUCaw7QkwAKCRB4zXhFDAXI
 Z+m0D/4tbCj4pqAWfTiX2/MYZZaqJyG8C+LcHy5by8e8ny2DFVuRh+DlKfZ00dUhM7GBd5iGMeH
 vW0sv0w2VIhWcL00vryyULTkGvm5P+3Ck1KoFSkYugUZBFaLvG+w9YIGZzAgc14tQz0cPbXLufV
 xWGLtXE5Geo34Q35ryTNAfd2W7Y0RR+fMtL0xcxDbOhTfvdrYCI0OM4Kx6IjUpu4jlq7Imq3kuj
 2V/UXJEx3fTM7KGPK8z8uEHEmdYib69ZWr+uHmbyk+k4cOJ37aDf6AelxpGaQNe5jJyV9Rtq3CF
 4mbBIxcED3iZTUzP9uapH4gUGVvCrQdht9UzgmtK7+hEWbc72NfZ01OYwCEDVoIdT0Uf9QTmvSS
 txGANtkgN3BfASintJmkZg0W6He1UzUqOsHk4MQahk7UPrHeNm44LqpAD7MPDnx1ltIyMPF0PCf
 TYtYGPYKcuKEn7YrEWr6I4wnZt6oKn+YShZNi2MMOG+7qPOtotkThY1dov+M8pxcBee9iwiTC5m
 UXgBbrhZJdwUIASiNBNxMY2mFOLq2pPqGn1+ddRjDhPTDGTXYe3zwniPVUSwdN0R5JK/XQXalPS
 na5/sKmIg3tKQCZHxm7uoqYY/1FVe03go0y9ZEaJdlIUMZmHIPxHrPFKipKUGf3/ujPKqXyvPsF
 53UjEB+NXf4uxPQ==
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_055015_512970_DD7F57CA 
X-CRM114-Status: GOOD (  10.41  )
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


