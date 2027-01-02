Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E526606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 09:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yEnG7lnV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lhi/BHos
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3awgF6/vq7ehS2bReB5tTETFaeQY4+L+C2MkvY+IuVA=; b=yEnG7lnVpNxX3LTrrMWhXfpUyi
	PBuw6YmKUSpnkBSAv9kkPU0lfxP4mBstT41BUFb901hMmshuhhF4vGIKpnlbJ7CNsdK8W+53et4Ff
	jKzt3CDUdwlL8GTjiwdlpJGc8SkwD3zGfcAkuUjy5CI4FwncW8yLCHie0MvnsE3p+rmPgNtvgA7wv
	Eqfu5Bz4HG8mTJHI4S0KfHDJrvBmEvVHaU4H/9CxcZErbIU+fj8ETR6jVnElFGBrAOghbgWbnXA1u
	4MHph1AYMmVDH5IH8+NyQ/1/A96lYL6uFEqNwZfpPdCCCQgPsKJi0Xgm25vs1GDjSJcqAYrUjqjWp
	wuWmNWdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvHR-00000002HU8-2jOe;
	Sat, 02 Jan 2027 09:20:05 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvHO-00000002HTK-24q5
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 09:20:04 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso84708375e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 01:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798881600; x=1799486400; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3awgF6/vq7ehS2bReB5tTETFaeQY4+L+C2MkvY+IuVA=;
        b=Lhi/BHossl8YAYdXGBgvl7rPWkkpJMMByrOV6fzlSsLVq/l2D9eOn+96qOtB8dyta4
         wm1vOiAkUV3O4jAwWSz8sXMvkFgsDxQqTSeCh5UTqLDk+6ZlvHy+wtbKs92hC+mvtye2
         AZ5h5KXKTCgj/7kvUcDk8MmgdwE/wDUjVDDTW6UNQdSBCmSS1cQC/g0qS9Gzn9rmhF34
         U7wE3xUD//Vwk05sg0OFwvy/WiC97ePRy2QVx9WJ1Jln/522IIZ1JWHtr4yOt98sgAE4
         xoykbuNFYb/BrX6MHXqmheRlnUArgMgep9tMQbSAy3r/K3wQ3rkVTh2BDfHWE/C59Dit
         mKcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798881600; x=1799486400;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3awgF6/vq7ehS2bReB5tTETFaeQY4+L+C2MkvY+IuVA=;
        b=WDtIDJtWrjCfn1W4Hp+agQuVnjnjwe2cJTqlioGXUVUggw1AAi3ETD53QPlfeLS4Do
         0Ky840lFRM2GsJTYXrtqX91/LfPqrQbb6fKHW1UeXipH/2X3813/qVv7Y6LiWwQFPCW6
         rl4NhS0fNDnDuIeB0nkxeYjzqetZIyVZWkiG2Ow+yKFZ+OOTznkzvmmCNihwV5xluADy
         UclyRDpTq3qPpIE20mwkG+oUSCo79B15WYr3p61T7bLJmC+sNK2/sqxnReYpcWMC9M5a
         hqA0OMpyRjiSi8fSCkn3pAT27/Y+7WtjxkDdhmljF6AfO3YcfVpQZVqBJXUUzVFdFUnI
         CrCA==
X-Forwarded-Encrypted: i=1; AL+hErH4Oq87IcVRtFpi5/UyxvuakLLweEjVliTm2xnAs8NAb0o5wfCcTRPMKnVpcDMPGp6lGai/RS+ljiv/hi9Wnlcd@lists.infradead.org
X-Gm-Message-State: AB4q+uE81Ca59Gs5BghNgwC8Ltk5Ba17kJr7PESeqREYknl49Nk2vwxp
	tiVziTzHbseOpqCFeazTVO/jdjOqb8R5Mgh0zn6Ru3Yu9WuanwqjS+nL
X-Gm-Gg: AZFdTZeIQ7qdU1VwSbeyLCPrWvbkOFCJ4zNR1oS2TvZzHkc/DFprm0NMaNWmcdJvjHg
	a/WAAeAHneHpyehbKzwXeKQagIs6TLNdJw/iBUqzhMpaAfGAbgsljGmTlqjWEzAwf64lVtYKaXn
	APKMXYAiCipETv6nVah3ru0pJT4ohO+7j/inUiCt3/OXgBU60zushhl9kaILjpfi9gP6PYdrLDS
	zK4boj9khR7FNHeNBhswAlKI6cjSDfELMcSq8GEtc7yaLfscfm16F278yevFhrjFn1k9KzFG1Y3
	v59zSG/+3bp27bAfYByTZK8BBI7Te2T6VXw9EbVh0tA/eQvTNBsvivK4QyDZRBvgvXpxJc90tS9
	QRoGaL6ohSOjhAPdXkTaT9GcTndyeGoeI2l6E949CjkERRQN6iMZBk5hU+UxbnYtlOs+kZyz3Mn
	eZdP6heeiPL63m6LEKXAq4DLLPgZgyKq3OAmYwoCPUiJ5IYPpSH/XB5uwMtMtbD1/L6tVDhmn3O
	cFpn9K5ozvW0Pejlge/PPeE4rLZcCLFkJsvCc/Ztrgch1tuaTDkqkCUkdNsnoM96OXGu7Ojki6U
	XEWl+5zqQfu7v65Bs1UlH3btCKb4A6EA+00aA0k6pqFPe5ikjOXw6xFYCzt7+xsrvwm3I339/oi
	wklgeJQhSvu0ZyxnN3Ex2ofued2sSG67EkgowB2Khj208y08uss1V9FKaO04g8Kpqwnve
X-Received: by 2002:a05:600c:3485:b0:4bd:c354:3886 with SMTP id 5b1f17b1804b1-4bdcf8e79fcmr505492415e9.34.1798881600251;
        Sat, 02 Jan 2027 01:20:00 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (94.105.123.252.dyn.edpnet.net. [94.105.123.252])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm729441635e9.4.2027.01.02.01.19.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:19:59 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Sat, 02 Jan 2027 10:19:55 +0100
Subject: [PATCH v2] rtc: raspberrypi: Use designated initializer for
 platform_device_id array
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-rtc_raspberrypi-v2-1-ec37398c6103@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XNywqDMBBA0V8JszbFTKivlf9RpMQ40YH6YCJSE
 f+96Lbbuzj3gEjCFKFSBwhtHHmeoFKYKPCDm3rS3EGlAFPMDGKhZfVvcXFpSWRfWBcmtJbKUAY
 bIFGwCAX+3uKrSRQMHNdZ9nuwmateVp6aFP+szWijyXYuFDbz+MzrfnT8efh5hOY8zx9GjMASr
 gAAAA==
X-Change-ID: 20261228-rtc_raspberrypi-81fb3e9f9f3f
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-rtc@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Sander Speetjens <sander.speetjens@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1038;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=CmCxRQEHtiRbLsGO2yGqdgdkAhuXDEGW8aL/JZFoRks=;
 b=owEBbQKS/ZANAwAKAXjNeEUMBchnAcsmYgBrOME/AoRRzKKqENk54B30yByqlBSZPQsrMNvEj
 07PX6cJ0CGJAjMEAAEKAB0WIQRWUkqLABoRw+7JUQF4zXhFDAXIZwUCazjBPwAKCRB4zXhFDAXI
 Z9umD/91JG5WsgIlB3glhVxfXAu4gCapubQI6rPEbJicyYaqCKY2rwO8SCy0StqK20A9tO2xwCz
 XvK+wDVzKRxojhGBltRPk6sWIsohysncW8tTWHHH9anE/VE8VOnxVCtsQ/hTOyARGvwrLz3N8uO
 fYdRarpPJR8uuzufnKwFNn8SHL6yI6LbF0wUxuWtT1rZo3U9S5J2UNOmx9bNfBBy/vbGdt4KZXc
 p55vk5kG5hoafYPZO4rgIBu9nw9OR26kPGfc6/AZPvcXc07Lv8U6W1DU9h7Ej1nDUFRZQbHTXhs
 2hEvhOeklCjj9k/EQY1qiMrIEOGaBESm+0ZQTSqrjbXw14MKim0Ku0aVbEx+dt6lpHJ3V9K+hHr
 lpSWRnhdNpK5hE40QEP+wAxu8kN1GxGk7oL/gbAZ57bKNQFvbXv4dzw4m+NaVrZg90+Nmkxb37c
 mhP+RfQr0fZkzSw8mDhAM+ZToOPAquF85EwCmUpn3a7YuksKlUk+zArCg2f6J80FwzcIk2WNAYw
 DB0WWmUe/FBYrUsFgkQWt6vsRIfWeRdVrNkkt99WAzIuccVKl+wjshDUmLtoZAW/cfmAhmMDGqI
 EHrhFqy95TAUkIBfQZTrPeSfDlfGJukoqSNcgCVYzNRtyQRroSRG0GKkuvF1IzKOroXOkaxPENO
 DICQIruBM12gNIg==
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_012002_637318_0CE435A5 
X-CRM114-Status: GOOD (  13.94  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Named initializers are easier to read and more robust to changes of the
struct definition.

Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
Changes in v2:
- Change commit message 
- Link to v1: https://lore.kernel.org/r/20270102-rtc_raspberrypi-v1-1-e3daf836c257@gmail.com
---
 drivers/rtc/rtc-raspberrypi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-raspberrypi.c b/drivers/rtc/rtc-raspberrypi.c
index cfeec1956feb..1f303af9fd55 100644
--- a/drivers/rtc/rtc-raspberrypi.c
+++ b/drivers/rtc/rtc-raspberrypi.c
@@ -257,7 +257,7 @@ static int rpi_rtc_probe(struct platform_device *pdev)
 }
 
 static const struct platform_device_id raspberrypi_rtc_id[] = {
-	{ "raspberrypi-rtc" },
+	{ .name = "raspberrypi-rtc" },
 	{ }
 };
 MODULE_DEVICE_TABLE(platform, raspberrypi_rtc_id);

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-rtc_raspberrypi-81fb3e9f9f3f

Best regards,
-- 
Sander Speetjens <sander.speetjens@gmail.com>


