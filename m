Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 184F9606B40F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 07:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I+6Sfa6y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Te5WWSO6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=AHxu9FxnZ2KdY1WrFQLeEBJkLKsHGjfV4wAgkBunnSE=; b=I+6Sfa6ymUi87IVGwB2T8Klp60
	y2SqBatPoP/WeTxcMFyECrxArRDnQMJYt/qdjqxjttKLI3VXLwMfJJCkLaCQbj83tn65pY/Y7VifU
	fJ23BKDYjFvSrGuRMT7kEiTYMJEp/HjjY5sDKy1H9GZALSmwIQB+Ahcc2jYwonbFi2IodQ+iTgcp9
	mvwuRmrW3TbpUIVxZYt4md+WNNSYBcS3oMhtkm1rFmmQuCZDrTwxTQPfTRTDJt/exU9U015592v/s
	CrWXLhroxlGYAK/1CihyqkCjTfYwcthUUxzHt1q4rvSVXLFnGiW8vZI7r3zQjqH1vtVxVBJtG7xS3
	+K8IqtOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbumr-0000000HVir-48DI;
	Fri, 11 Dec 2026 07:11:26 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbumo-0000000HViM-38SD
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 07:11:24 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f04ad2c46dso3209995ad.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 23:11:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973081; x=1797577881; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AHxu9FxnZ2KdY1WrFQLeEBJkLKsHGjfV4wAgkBunnSE=;
        b=Te5WWSO65tlX+n9YEF/j4g+A7ESnHoGvrzmI/VuoO29mDng96kOzJ1nFXeoVf+sewZ
         fvTx9AIG0pD+4W6s1vUSKucsgPYvh/o0LdqB22RnaQlGiSj6QnE+poWKo99piw9u2vM2
         asoZ0JlBj2MqA/sqJTwBEoiM0i6i9MtB+yRSNqgWkBcB4YefbVr7fwKNKRYa8mU0ORQ4
         dslB2O9bSL7IFnA0vCRC1s9mAbYoU0U/wsrorKmb8e1p62ksCDokT0288G7W5rPSpiSE
         hbnbG1IxTozfqzIhJ6rHi1AIKT2hOCQwoD/nkCahXgxyvniqBYv6s/ZAzDiMHh31KK6I
         sDOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973081; x=1797577881;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AHxu9FxnZ2KdY1WrFQLeEBJkLKsHGjfV4wAgkBunnSE=;
        b=mZO4AIpbqc3tus7Ic9WTSoeDsncyqmYWfZz4kHKrlAtSMtuFqVv0oKLlk0TCLyaS7s
         fpVKBf93hjPnF1mzxhUBd2SBRExyfq/mDr91PwSGcG690lDzRt2vNe2fWq+tWP8QDr7l
         tXBJRgPTIbZPvSb8JuXXObahtWLMaEPXFhHm62Tgu1IhlqjoxT54VXiw8E5PPA5KFb7V
         b/4D75fJ/dQhrncS9u0gXg5GQBbhq0H9d4aXEcychS6qLpRp+EidZelFMBXpf2Gdv5Em
         h0mlGi6/1rlIm+5DjGayo5xSVX4Ym84kAj7lYFlNZrb4iJqp5Odk3PP53nXNIRGkNIVx
         LEFA==
X-Forwarded-Encrypted: i=1; AL+hErGSNqCLh5dA6u52yos3fw4ItWiLTkCZ4otZRWJ9j4PObGGk2qbj6/oR4nDEt9a9R6gnH5ormG+r46miE/+HM79n@lists.infradead.org
X-Gm-Message-State: AB4q+uHN+3NS289o2UeA/uJmT+CT4TdYzg0JQGc/55JypvXSCg85RGUZ
	vAsPbuR0vkOf7xPHhh3j40/FR3bedFOvqFSNXqWBKDYSxJbnZPAsGaMZ
X-Gm-Gg: AZFdTZd2RVrq8f6scxguRDHWmtwnA3kzlFtj79klx3s29m2GUer9017KGvqX0SmTEej
	etChtZKC2g8dlsSc7P65b/UMiRsY5fx91LWjrR0XaSYU5KoOCdtEGUbP03g/sNV9RV+Cn6hUT96
	pe4VXTldmoZKOiqQ8i4uEV19JBsCywySDvcHV9mmw0M4AjhHxBlJcYSGQ4JokwTOI7i49ZdTI9A
	h1egHym6uZb+Ezj7rjxsuqt9EvRTf+TJAFSY+d+JgEzFkMUhyv6Bl5AT7B6sIKE4HO9W3bPcSMl
	h4ugZvSemFV2F+zDcb4DOdY05SGRDFaxhHhnmO3CxgsabLri2tWPrCftkwnxNQOA1lic9g6QzZ1
	QQdAYnOaf7YfmiuN6veI8S+PUIEHYq7W+02ukaHKGdsXxx/pDIzxIRfYRTX3vsHO4L+mOXsDIsL
	69PKH4D0aGRIpt7LkfAa2udPpw51/UChEnYqG+Dro0bOyHNv968zDDw8Fq+trUZtYlqOB3aUjEg
	80GAO4MY6snyFqAK7YlvoAtrQaQ/+L6gCr5GS1CLxAb01HX1ylGvuW/L9lg5dik2mPeS+M86bd8
	H6IRl8p3PbVj1chMHP2z14sohdZUw7Eo5Ywq5fW0XglB9Kuf0g16ftJbWRZPD6nB/KWEYg==
X-Received: by 2002:a17:902:cf0a:b0:2df:90d4:7847 with SMTP id d9443c01a7336-2f47bc637c2mr17625415ad.35.1796973081330;
        Thu, 10 Dec 2026 23:11:21 -0800 (PST)
Received: from [127.0.1.1] (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f5dsm9959485ad.36.2026.12.10.23.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:11:21 -0800 (PST)
From: Mike Hsieh <mike.quanta.115@gmail.com>
X-Google-Original-From: Mike Hsieh <mike_hsieh@quantatw.com>
Date: Fri, 11 Dec 2026 15:12:39 +0800
Subject: [PATCH v2] ARM: dts: aspeed: clemente: Remove nct3018y rtc node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-clemente-remove-rtc-v2-1-9c344714582b@quantatw.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23MQQ7CIBCF4as0s3YMUKHoynsYF3ScWhIBpVhNm
 t5d4sKVq5dv8f4FJs6eJzg0C2Se/eRTrFCbBmh08croL9WghDJSSYl048CxMGYOaa5TCLXujBD
 U7skQ1Oc98+Df3+rpXD3kFLCMmd2vJWz7vzVLlGh3A+nOds70/fHxdLG48tpSCrCuH9OULASzA
 AAA
X-Change-ID: 20261211-clemente-remove-rtc-557600c39c6c
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, Cosmo Chou <cosmo.chou@quantatw.com>, 
 Potin Lai <potin.lai@quantatw.com>, Mike Hsieh <Mike_Hsieh@quantatw.com>, 
 Mike Hsieh <mike.quanta.115@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796973163; l=1303;
 i=mike_hsieh@quantatw.com; s=20260522; h=from:subject:message-id;
 bh=gji1JtQGfzrDyk+1mVGBcoWAqlkuoZQMZPG3Bmhe958=;
 b=qTe5nNHDywOkdbLfN4JGazhoDfLkJ9SF/bNUKrbl+x93Yk+5vtVG1xkMSg6NCXfOxOAkvrrk3
 jxpidL9voN4B2rcVneIcyRKOqPlQBLftj8Qa1ZyZkf0mq9ESb8LS+gG
X-Developer-Key: i=mike_hsieh@quantatw.com; a=ed25519;
 pk=DRIErV0xX0KMBlR/irAsbuN4L3egitHbC8FHruUH4HE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_231122_930158_1E98F816 
X-CRM114-Status: GOOD (  11.32  )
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

From: Mike Hsieh <mike.quanta.115@gmail.com>

The Clemente platform has a second source RTC chip (PCF85053A) that
shares the same I2C address (0x6f) with the existing NCT3018Y.

Remove the statically defined nct3018y RTC node from the device tree.
The correct RTC driver will be dynamically detected and instantiated
from userspace/early-init script at runtime.

Signed-off-by: Mike Hsieh <mike.quanta.115@gmail.com>
---
Changes in v2:
- Fix Signed-off-by to match the sender address
- Link to v1: https://lore.kernel.org/r/20260831-clemente-remove-rtc-v1-1-84fc5787a6bb@quantatw.com
---
 arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-clemente.dts | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-clemente.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-clemente.dts
index 820d39a92974..51e90a4fba0e 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-clemente.dts
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-clemente.dts
@@ -958,11 +958,6 @@ io_expander3: gpio@21 {
 			"",
 			"";
 	};
-
-	rtc@6f {
-		compatible = "nuvoton,nct3018y";
-		reg = <0x6f>;
-	};
 };
 
 &i2c7 {

---
base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
change-id: 20261211-clemente-remove-rtc-557600c39c6c

Best regards,
-- 
Mike Hsieh <mike_hsieh@quantatw.com>


