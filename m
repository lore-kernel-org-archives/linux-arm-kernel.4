Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A776606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ACAyx9AI;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bvkOBnVt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dRZJxp6ilxYiS3AANKFjqH8A8aNO80SSu1zU4SRTKH8=; b=ACAyx9AIDiFEg2I9c3ybo/2WIB
	eUZ6BbtUtFu0NcbTu1zIWbG7KuinZFzRE7raPGdU4bN6tBQAkTmk9eVamDjzECQyGdXZyUmUGR5Xx
	WlSmUoPzpA8rjCtZWi/GFDXER5Wcid/c6QRPbBKmJFwEdqqaQJpPTGgsxExmKhZiOEMzSWZvJedKd
	EsrE8pON6TPWMriPRGvtiU+TOvIsuq9RUSsTVV0ae/T1DFMuJ2ioYM52xd8WYWSsubSkJwePV6WIi
	NXF0s1BPL3qRHeT8MqIDmkyDG6KbBvxNABdd1jT2SUvGHDukvkvdiP6PKimSwaSbQf6n4zM/dky3t
	7MNH5TZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtfJ-0000000Ejh0-3fp2;
	Wed, 16 Dec 2026 18:23:49 +0000
Received: from mail-dy1-x1347.google.com ([2607:f8b0:4864:20::1347])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtfE-0000000Eje0-1FQx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:23:45 +0000
Received: by mail-dy1-x1347.google.com with SMTP id 5a478bee46e88-38a486ff73aso5464230eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 10:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797445423; x=1798050223; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dRZJxp6ilxYiS3AANKFjqH8A8aNO80SSu1zU4SRTKH8=;
        b=bvkOBnVtS5BDnn+W1Geb8g/7Ljn7Llkhq9SpIz/4r2Uibn4e2todazhnNA0DijdIdP
         grKQSXYymb2scr9eTKv0l7G95MtrPLYbf4H6LoPCfDCR79l2DAx32bmXtjA+4w8iALan
         5KNUbVW5mfuwfFImfHU5oEqknZGzcBZRkwv9+pkX7kss2MVEox/23YxIY8k1kN1ERln0
         WS6OebfOzKTQX45Z5CkWU6W9fpOh8t9a/XdtbOGLF4YkPRcm+vwbMZtxoJl9JPXFT+e7
         ETVM7L9oiR8V8wbiu6TBmKeKfeEf2dkd7O7tRQzhszYTfEGxK/f0hUN2edPjxyaScfKj
         QuJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445423; x=1798050223;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dRZJxp6ilxYiS3AANKFjqH8A8aNO80SSu1zU4SRTKH8=;
        b=eYpDLFefwwT5Av70IQTq1U77UGOERx7+/EDxM2iu8MCNcv3N8yL5JOKQ4GS8wQzmCP
         IYS4l5lHF3vSvRw1a4CQ+zOaXYEJC6xvNZQngtzLDkOU1AB5uUeI8DAcVzgGre5HVOK+
         uubxBvwT8u/1K/YCyVHoSq6E8BN/+Usu7xHiHx7gwoAdZEy4/CCwS4C2BdSYfEAei3nd
         CLXExGj6qfr/3+KW+SXaaOHEQpv29joS6xF/AwRtxz1jOZOG+bO0KeMq9w2os3Is+hJr
         upLd9RXSN4074WTnD2oQNsNcM9pOGGdAX7fpQPnI9ogSutb0/M/OtRYVmjUAharvaiBW
         jvJA==
X-Gm-Message-State: AB4q+uFoYEIH6vm5Sa+Lxl+WatDUZSu8CCTTYknGRVJUyUVtYd6THZgI
	4Vmv02Bw5AH58go0lyLdHJg8nGiE4BJ595F+Ze8sXuxH3TgBOGtT4gu/XBejcgdvAHWJ1cIg77I
	CyQGGLbnKBw==
X-Received: from dycnr14-n1.prod.google.com ([2002:a05:7300:e9ce:10b0:385:8165:80dc])
 (user=mrungta job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f691:b0:389:cbb7:257f
 with SMTP id 5a478bee46e88-38a577d55a8mr3793630eec.26.1797445422594; Wed, 16
 Dec 2026 10:23:42 -0800 (PST)
Date: Wed, 16 Dec 2026 18:23:36 +0000
In-Reply-To: <20261216182337.2106581-1-mrungta@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216182337.2106581-1-mrungta@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216182337.2106581-5-mrungta@google.com>
Subject: [PATCH v5 4/5] watchdog: qcom: Avoid bark interrupt during watchdog restart
From: Mayank Rungta <mrungta@google.com>
To: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>, 
	Mayank Rungta <mrungta@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_102344_338364_3773DF49 
X-CRM114-Status: GOOD (  12.16  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-28.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qcom_wdt_restart() currently programs WDT_BARK_TIME equal to
WDT_BITE_TIME (128ms). When using the watchdog to restart the system,
only the hardware reset bite is desired, not a bark pretimeout
interrupt. AI-assisted patch review (Sashiko) noted that a bark
interrupt (especially when registered as a pseudo-NMI) could race with
the bite if watchdog restart is invoked.

Set WDT_BARK_TIME to the maximum supported timeout (wdd->max_timeout *
wdt->rate) so the 128ms bite always expires first. This adds no
runtime overhead and preserves normal restart behavior as a simple
defensive safeguard.

Signed-off-by: Mayank Rungta <mrungta@google.com>
---
 drivers/watchdog/qcom-wdt.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/watchdog/qcom-wdt.c b/drivers/watchdog/qcom-wdt.c
index 289e79d8943..41a22046b02 100644
--- a/drivers/watchdog/qcom-wdt.c
+++ b/drivers/watchdog/qcom-wdt.c
@@ -131,7 +131,12 @@ static int qcom_wdt_restart(struct watchdog_device *wdd, unsigned long action,
 
 	writel(0, wdt_addr(wdt, WDT_EN));
 	writel(1, wdt_addr(wdt, WDT_RST));
-	writel(timeout, wdt_addr(wdt, WDT_BARK_TIME));
+	/*
+	 * We only want the watchdog bite to reset the system, not a bark
+	 * pretimeout interrupt. Set bark to the maximum supported timeout so
+	 * the 128ms bite always fires first (even if bark is an NMI).
+	 */
+	writel(wdd->max_timeout * wdt->rate, wdt_addr(wdt, WDT_BARK_TIME));
 	writel(timeout, wdt_addr(wdt, WDT_BITE_TIME));
 	writel(QCOM_WDT_ENABLE, wdt_addr(wdt, WDT_EN));
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


