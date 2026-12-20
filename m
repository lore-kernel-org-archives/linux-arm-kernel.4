Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE834606A335
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 12:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gB8wUxAG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7YcNQhA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qQzkr7saW6oIG8+MKl2B/qyVlACLrxYURPSEZFmrmfk=; b=gB8wUxAGe5OD8F
	DT0pHMiVqHozpyjupVl/c1h609J2dEuBC8SfzN/SFARXxY6UGX8ED+hY5csAJoMad3e6BnqWa7kzc
	FuaMsvfSKDI+e2qvGKngdlpBvDfDPkMpSr8pGqRSA2JLOnjEjf+XEJ8BDX2WkSmkqu2NP1RSHK1SL
	geTEfHWcsX4rKF0CNEI9tQ9Z5H8VJVwdQS16fj/reFcYElwPZwqEW4R3fGFckJn0E2C4Q/owwtETs
	exQ7/t2npoMirobKkX5vbC1M0GHO1tV2TFC6QxJXMztn+5h7sgAYB1fk53kKgLTJiLaFkOPO3euBB
	KbbSGj7uuabxdny+os1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFwE-000000069RZ-3MaY;
	Sun, 20 Dec 2026 12:22:54 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFwA-000000069O6-0Bcp
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 12:22:51 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so20123025e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 04:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769368; x=1798374168; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQzkr7saW6oIG8+MKl2B/qyVlACLrxYURPSEZFmrmfk=;
        b=Q7YcNQhAllShXeO2KNaKb4MoptzYkOLPaytlsa/SVreYzrk3/b78TLxsPn6ZInqy57
         2bltmsoE8UupqbeFvxaTbtSx6r8aAEI68E+8EMvUfs9aw2E/L6SJkickctyoL8NwjOtH
         am0awF+e1UweXG9OyNPIf8IRqzzGa+8q9yE1ZyJpFtxKD8PGLWQtSDLB3wK7X4KIfuqU
         1QcvKQHzbBs03Ri4fnmYsy/4aZ1/SSWp2evU79tlxeAQVu2z+GxrWVF+DTcBHFNrX0Ac
         7dWY3nwFbZfE2Rf1lJpG6JBm+o3ll2kBEsSpFqqcljfcPhbGEi4g40aXMOZf2vg4FH2W
         E3dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769368; x=1798374168;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qQzkr7saW6oIG8+MKl2B/qyVlACLrxYURPSEZFmrmfk=;
        b=eNpy5vCWjLwhJD9/5MyOPnGdiBDyoeUr/NgkI67woPYZ4SYe2dTYQJt8GVN6hSNCsM
         Z85lD9VI1JvaxFHmlSsGSBlFjXi0blSTMZVxO+Yb0Ehx9dBDgz43MtLCZOIhcnflQGEA
         zqibsuLWLc4wIoOKdVcuyUYyEodauee1HzUiRTylcfU7kGtDD192rZxm6ubutB5lyTk4
         oZ9qnM33Y0aLE655GzKo53vip6dfWjmPMxnm1GMq4ZCrUtM0Bshe4Z+YwMaCjcA057OM
         3hf3iPv6uqQe6jFBF4Uouam9wk3qlYVXlxTQW+C6T7ajaoAv92/UYh94PbOwip+0mPsC
         yExg==
X-Forwarded-Encrypted: i=1; AL+hErFkeOtufHBWtPaaBFMOIDRBy5y8G5ju2g5HarAbLJv9JjMXad4lQN4aCT+8d7qbvoCR76KpLXlU4rbNDbJHitbY@lists.infradead.org
X-Gm-Message-State: AB4q+uEl8YK5pUi+BBeXKkpRLfRaoAfePw0Jvp3NihCGr3EXkUbY/gnI
	dv8t17bJNm5QeC765W1dYL0NVf+MtzfjldZ6PYyi/Y68wd4lIXfIum9L
X-Gm-Gg: AZFdTZcuOkw57/ew9udF960mV8JHQubj3wIx42c4JbxNUI5B8DdXDh4DnUhTwbFICZT
	Kl9qS4xO9p2aIUzfnbeAdcAf6OZEznnu5ZHXAU+mt7jC9YNdBrVfVOW+uYWcMpn8geZgCiH/b56
	TSkpNO6pisv4XHkbIWtUMrxivOBYKXNbkVY2N7qLRmXknmTATkQCZBsPhn8JmKQPnn1sBYykgeO
	Jkt9Gdpju2/rPUWo92AwlyI06FGHPq42kwBiI7gd7+vT8OooHO77M8ZNVeMGL/qddBuzQove2hw
	FVzYUjtwHdSO3OQ/pBkWwsLLaaZVNG7+5oYDZmaeyD7DLSM7MdylaBxpPeWZhs1jiH17cVrLN8q
	Aam/PbHowuqmgATLaKn1Dtt31KDiOx1hKgkBBT2EEqN7Ne5YoBAWjh69CznyW9dj786hCJ6vhNf
	XJ0vpeWqV8FuNQ5lPuORAP3gaWo9PSmx4qekMWHLs8A5vsdAYJfDvNjrYb3sywqx1/bHSA0Bv9c
	SST8xArMRmQQEwIf6E3vUEEPMbRwdj1Al9HOP5MwbpLis5fWUvvVAyG4sj71RXJUXhezemPxAGo
	rzyJsVsstsBqoiQUmTpSeT4U+ruE1qzT79ueJtsacJ3zqBZdWreermawYM4unSe1rqf8y2YO
X-Received: by 2002:a05:600c:46ce:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bdb28b6f31mr73929655e9.14.1797769368191;
        Sun, 20 Dec 2026 04:22:48 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:22:47 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:16 +0200
Subject: [PATCH v7 02/10] iio: trigger: document that
 iio_trigger_unregister() is not NULL-aware
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-at91-adc-v7-v7-2-9ef936d4e3d9@gmail.com>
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
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=1049;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=XQeCpywarMCmkXm8BhRX11RHArNYEE9iGLxnDQLzCC0=;
 b=MdvLj4E//rSqgOwAAOHRDX0LqUrPRCPBk9bkWX2ofp55y1ZAaPDEUAUOBmIQQefWvB6RBlaRU
 bOhtOS/Xq80BWRAQ7SlUKIPrACVJYa4+IYkDcg4QLRTVHBCqNKx7A0Y
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_042250_121315_7E713130 
X-CRM114-Status: UNSURE (   9.98  )
X-CRM114-Notice: Please train this message.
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

iio_trigger_unregister() dereferences its argument without a NULL check,
so it must only be called for a trigger that was successfully registered.

Document this so that callers do not assume that unregistering an
unallocated trigger is silently ignored.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 include/linux/iio/trigger.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/iio/trigger.h b/include/linux/iio/trigger.h
index bce3b1788199..217d23f3ea22 100644
--- a/include/linux/iio/trigger.h
+++ b/include/linux/iio/trigger.h
@@ -139,6 +139,9 @@ int devm_iio_trigger_register(struct device *dev,
 /**
  * iio_trigger_unregister() - unregister a trigger from the core
  * @trig_info:	trigger to be unregistered
+ *
+ * This function does not check for NULL pointers.
+ * Callers must only pass successfully registered triggers.
  **/
 void iio_trigger_unregister(struct iio_trigger *trig_info);
 

-- 
2.56.1


