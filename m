Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D84606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=okSBFfj5;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WscqZvhK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GKR5XFxBHeoR9y27J4BDP3NtE9EFM+SdpvPLzw0Bmt8=; b=okSBFfj5ARPUFaPfWsArPS0qGn
	id1zH/6AvC6eO85DwMcfGko1u6sFzBFBzzlVV4aydKTYNFtksEBoCk+8DHSF/2RJxInEOyuOH1+D6
	Olx0UETA4eOf/JbMQZBljzrnSWB4wQkp5stciBc+x7q0caDA76aBv7nK8SUYX4oWz3CdDy4UeTmvt
	XJ54SY0xenLS5nuqiXmKm3ebX3xomCri/GY7qTQpxx1MttJs5tyLV8st68im2i5xZUPr/cXLp9RmH
	aXmw1eyCIVDTWDL/Ugb80gJBrxf3yfPYaNUfHToN3tO3/QZuVVfaD8PciDPAe81ZnLXvdNXE+FPTP
	+4S/TUhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaseV-00000008muH-1mWr;
	Tue, 08 Dec 2026 10:42:35 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaseM-00000008mqa-1w0H
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 10:42:26 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-498f5fa5103so2845744f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 02:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796726539; x=1797331339; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GKR5XFxBHeoR9y27J4BDP3NtE9EFM+SdpvPLzw0Bmt8=;
        b=WscqZvhKwd17XD3ySajllJmlRlJgC2vx/DHG19vYbKFSA2AGmgUkO2SPhaXf41maE0
         BhamM+EUk42vGIS8wNACo6WXr6tIzK9joJjgEsKqmydVE0KsnM6DRLF1YOEzubGOP6rK
         E59Slk/ua6nSTVvCUExh306mm4OrJRJP/9tzjpAXeVpkgPWwHh4IPTVjPvhZHUKS+GZM
         vdTLxHTejdQdkS0TwWguuBguZHqKFel6ybhqtQ1QSz+qBgYEohL6tfoOimhqTsniEw+z
         WnU7GP9wBhBf/+TtiAlUvQRaVJRQ6dp2I8jneC5ZUi/hpiKy4VI2/58koAMZk2aO2TlY
         wVcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726539; x=1797331339;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GKR5XFxBHeoR9y27J4BDP3NtE9EFM+SdpvPLzw0Bmt8=;
        b=C8fx0SLyMUCS2CFEgf8fS8h2TgMYOHnSZJAOwbe4AMLYJIS06pjJ7vfMygUt/9SJls
         s8YPgRX8WK/S+PBWzIIBS2SyXWuzOtOjymh9CLPJo0D+v2S/i1H/vWkq2R4OkxZRAFhC
         qoRapo9zJWNWkKJ2phg9fGB9gT+R8h/Z0FAbQGY/FgpHnRHr5FXODu5/RHUv0ia5T4Kq
         /k5rDrUqeqVPkqUdji6toK9WNGL5LbircubelmaKHP425kgEYBaaZAHkpmd1pYncrC4E
         s0gw33WtAmTsXcSV64uJr3812z8lbnQIr7vfloWzFKNOaWkDaeiF3yV0MY1nNscLawws
         P62g==
X-Forwarded-Encrypted: i=1; AL+hErECHXO4YdIGOMn2qpup04npW9iBwGlQ4hBjo1H4gOXLmnZPWKJG/7vbtv2QZ5bBpopq/6rNwnYK0EcWabO+MDWZ@lists.infradead.org
X-Gm-Message-State: AB4q+uETCeCL1tePyMfdX+yf0HkbJWAofWWUazI8o8NhzKBCfQPgx88O
	qPSz8L4a2cHqJxgTgRA9lnM7HQaVb8ym4IBdwaakit5jVjqh4p8TJL8Lrv1zSaT/vsU=
X-Gm-Gg: AZFdTZeaLhbVMXRHrOMO8F+btkDm/HabFwkr2Sa9HFQyPA9SjWzsLCbkWH1B6Ck8oGg
	U+b7fOxD60fWxgQN6YrXBms6jUeqGPr8nHvib/B1QbvZkWBdHVVw9W55uNaamVeiHhEMrpoAuUg
	EXtSXhfGXzDaqPgWmJAzPauiBQ6F7Mq0FuDxDhhiX5d5R2As+p9zywLVwtcrcDXJCSejtYRsmz+
	txLjPc8thVtXE6YeQokP4yyFtk4ISyvMDzbBGfJxhCMt+0gYX9eVB4xKfFvZDlyNbodlg1f7Ta7
	AON/7RcksbbJzH1rVtdAzr9FDlg2xjbtcXvS4Ehqlm/NSKwhxFIX6ZuYIanbrXKCZSmXv2mhHAI
	/vU3zCTBdVK4nnTTvelSHEA+c+/ED/wNUmgg3BJPr47/IoyzQSnpO+HS3TCpCK40HOPsSlSekQy
	xmQpNsJpxbAIqlepqKhH5rThSf47rsDrC+6YxlI9ejG7BXsIkOagEoKy4NsLAw/jA5PzVrTPqhF
	jok168KE9Qckfcnb97lHSQ+MF+4ocZ+Vb3/1efYQSe2dH+pJmZltIzuA3wDTzK3SQaLav30WIYT
	msBVvqcVwjTE1rQYKn91snXe7LJ/UzJrcGSO5akaHnuqAz1Gzi/MQVI8IGfrVw==
X-Received: by 2002:a05:6000:4a0e:b0:490:2033:1477 with SMTP id ffacd0b85a97d-4d1eb403ae9mr28039160f8f.56.1796726539486;
        Tue, 08 Dec 2026 02:42:19 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:c12:13d0:cda8:4192:43e5:8e34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm29031670f8f.28.2026.12.08.02.42.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:42:18 -0800 (PST)
From: Nicolas Belin <nbelin@baylibre.com>
Date: Tue, 08 Dec 2026 11:42:06 +0100
Subject: [PATCH] firmware: arm: scmi: Mark the mailbox P2A channel free at
 setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-nbelin-scmi-p2a-free-v1-1-030e1cbdf4de@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAP3eF2sC/x3MQQqAIBBA0avIrBvQWVR0lWhhOtZAmShEIN09a
 fkW/1conIULTKpC5luKXLHBdArcbuPGKL4ZSFNvSI8YVz4kYnGnYCKLITOjGQdvnR6cDT20NGU
 O8vzbeXnfD+KAxlVmAAAA
X-Change-ID: 20261208-nbelin-scmi-p2a-free-187dac07caf6
To: Sudeep Holla <sudeep.holla@kernel.org>, 
 Cristian Marussi <cristian.marussi@arm.com>, 
 Jonathan Cameron <jic23@kernel.org>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 clegoffic@baylibre.com, Nicolas Belin <nbelin@baylibre.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_024222_556307_76B38D22 
X-CRM114-Status: GOOD (  11.67  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The platform only writes to a free P2A (platform to agent) channel, and
the agent frees it after reading each message. Nothing sets a channel's
initial state, so it can start busy, for instance when its memory is
left uninitialised. Such a channel is never freed, so every message
sent on it is dropped.

The agent owns the P2A channel while it is busy, so free it at setup,
before its mailbox is requested.

Fixes: 4d09852b6f01 ("firmware: arm_scmi: Add support for notifications message processing")
Signed-off-by: Nicolas Belin <nbelin@baylibre.com>
---
 drivers/firmware/arm/scmi/transports/mailbox.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/firmware/arm/scmi/transports/mailbox.c b/drivers/firmware/arm/scmi/transports/mailbox.c
index b12bd07c2867..2c2c904236e0 100644
--- a/drivers/firmware/arm/scmi/transports/mailbox.c
+++ b/drivers/firmware/arm/scmi/transports/mailbox.c
@@ -212,6 +212,9 @@ static int mailbox_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
 		return ret;
 	}
 
+	if (!tx)
+		core->shmem->clear_channel(smbox->shmem);
+
 	cl = &smbox->cl;
 	cl->dev = cdev;
 	cl->tx_prepare = tx ? tx_prepare : NULL;

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261208-nbelin-scmi-p2a-free-187dac07caf6

Best regards,
--  
Nicolas Belin <nbelin@baylibre.com>


