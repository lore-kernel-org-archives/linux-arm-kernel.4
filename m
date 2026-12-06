Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00047606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 17:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YOiQNeVn;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OgzrUsja
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fFU7EEgf1bXOZhRbK57kXo6bPU/jD/Dtkdyxb7AxbXE=; b=YOiQNeVn3aznnn+IN6/yUAF3gN
	2dGTtAZtj8Ubxj9HxUvmBlKQI0895no5u7ymbkv6MOOFui2lmqz6IkrXR2ZutUAQzqNQcB2NVK9DX
	1u7mWDpvSR0qq1innAuOkWfldyj5e/3N+nFWUcU3V3m+U3FaBYHDFNV1sNX0ShauhqqBK6s/VNxmK
	XMLyF2IKHu1cIOuDMWs+5w8fE0aqJZPVEin40M4HcT9v1lxA+3Kn5k/x8FUErRZVyRWZ6UcNrdMbV
	nuihNL7JZbyKBCXEaGlKxe4dVHOJzcIbHSfyKiRK3ay5gxtXwFaEhI23adMxpg/Wn681qX7QrahOV
	4J1n+Nsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFvD-00000003qmu-01Ws;
	Sun, 06 Dec 2026 17:21:11 +0000
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFv6-00000003qjk-1vef
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 17:21:05 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-38355b03cb8so1493756eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 09:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577660; x=1797182460; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fFU7EEgf1bXOZhRbK57kXo6bPU/jD/Dtkdyxb7AxbXE=;
        b=OgzrUsjaILak7aZ6zaAxzX9qRTcoxIy+8jj72pTdEk5d8BDNTHTC1FSF++8SNCfAe5
         4nkV6Ib/+8crW6XFudOXJS4/KkZqUf8CeM87kE5Pi11tV8CF4Ldif7fyFTgHLFTBCB51
         R4/4CzD+CHpY2Ng190GHtUQ/zng6n/fRzbv4yP1y06Bk43i92pSK5TfhernDYpPTInuO
         aCI2/SbUCgP5Dc+p55pfLvMwv4YYoF0gjAQvT1S1SlgX99LtO2aJ6fPo6+e9Sy25Neau
         lsiGTeOD/g63BszTOrYSqIJPIV0ehhPWICOYgM/mR3FFTODPRgwNsqpjfpkl8a5g425W
         2Erw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577660; x=1797182460;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFU7EEgf1bXOZhRbK57kXo6bPU/jD/Dtkdyxb7AxbXE=;
        b=U0iYkO01BB6AwzvRknwiqV+03IfPjzd3syz92+feR409lLKQTItI2Z/VO7Kax5KdNo
         zcgNph6VsB7PPdq9LeN9naS5TyU8T7dSVDRJZjjb2vjBpbW7BRm1bvNXxZi+2T+iiacV
         YGzUPaUPvPZhRB+8xkTOejM8EctGGW+woholiA0F2JanHD5z4uOMbhxZByN+bxlfkYsg
         /8m9B9Cv7N28nS4whwklyzeE5RZvwTCFaxA8mhAMqYmBMV5WbIrForRSgiIMqGoOY5Wp
         039URFxmwSjv8XnJuWe6KusKi09NP4z9PuMjYPEUnBkVn/sDBx2cI1aJlL4hrG84tqn9
         CpXg==
X-Forwarded-Encrypted: i=1; AL+hErGbRyEfaIHWsJgsBb01AcgxLH8UD/CEFjXf3pxd2Cm6p0AUWUXeKw/79kjXfQJO0IQtq2KVZsPzLAjUMmlAcVIO@lists.infradead.org
X-Gm-Message-State: AB4q+uG37nP+jc6PKZT2+HgL4EmS9fjC2TuWRgXG6hLgf5a6iUdlv7ho
	vaO4Ri+Pqy8N1dsTU1SUB/gMXG5bKgZXefYFPBWMAISNBdg3de+ZSxLpvSBlybuUw/U9fnEn7fV
	xwIdveNVYjA==
X-Received: from dybpj8.prod.google.com ([2002:a05:7301:4248:b0:36c:a092:ca28])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6f0b:b0:387:474a:c46c
 with SMTP id 5a478bee46e88-38752139e7dmr8586121eec.12.1796577660095; Sun, 06
 Dec 2026 09:21:00 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:51 -0800
In-Reply-To: <20261206172052.3906812-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261206172052.3906812-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172052.3906812-3-irogers@google.com>
Subject: [PATCH 2/3] pinctrl: max77620: Set .owner = THIS_MODULE in max77620_pinctrl_desc
From: Ian Rogers <irogers@google.com>
To: "=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?=" <rafal@milecki.pl>, Linus Walleij <linusw@kernel.org>, Sven Peter <sven@kernel.org>, 
	Janne Grunau <j@jannau.net>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Neal Gompa <neal@gompa.dev>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_092104_515752_ED1FCD24 
X-CRM114-Status: GOOD (  10.20  )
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pinctrl_init_controller() copies pctldesc->owner into pctldev->owner,
and pin_request() / pin_free() in drivers/pinctrl/pinmux.c call
try_module_get(pctldev->owner) / module_put(pctldev->owner) to keep the
pin controller module pinned while consumers hold pinmux reservations.

Because max77620_pinctrl_desc omits .owner, pctldev->owner remains NULL
and try_module_get(NULL) silently succeeds without taking a module
reference. When built as a module (CONFIG_PINCTRL_MAX77620=m), the
driver can be unloaded while consumers are actively using its pins.

Set .owner = THIS_MODULE in max77620_pinctrl_desc.

Fixes: 2df723d49cda ("pinctrl: max77620: add pincontrol driver for MAX77620/MAX20024")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) has been
  queued in driver-core-next for v7.5-rc1 (commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), alongside its initial user on
  struct kobj_type::release). This bug was found while auditing struct
  pinctrl_desc::owner initializers across the tree in preparation for
  follow-up __must_init annotations after v7.5-rc1 lands.

  [1] https://lpc.events/event/20/contributions/2392/

 drivers/pinctrl/pinctrl-max77620.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-max77620.c b/drivers/pinctrl/pinctrl-max77620.c
index b181cde6d7c5..1741b430e379 100644
--- a/drivers/pinctrl/pinctrl-max77620.c
+++ b/drivers/pinctrl/pinctrl-max77620.c
@@ -539,6 +539,7 @@ static const struct pinconf_ops max77620_pinconf_ops = {
 };
 
 static struct pinctrl_desc max77620_pinctrl_desc = {
+	.owner = THIS_MODULE,
 	.pctlops = &max77620_pinctrl_ops,
 	.pmxops = &max77620_pinmux_ops,
 	.confops = &max77620_pinconf_ops,
-- 
2.56.1.915.g69d5ec7298-goog


