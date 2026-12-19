Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11070606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 17:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Aj/07chp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sw4J299t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oY/ieVe6rllMtB/GQ3VGIpTJmiYDGGyazYf3Hrxc7Mc=; b=Aj/07chplTguUr
	snPdzu29+5a7MVYx16aLErcH2YbcYm/1/Aihw3i4DHRkTpE+0sdiE4QWNNJfWJyZWPunz0V3DTZQl
	ubNNvMbxSJES8ak2PcvgRHwCsDN/NH/0dJauhw+R/jdFnqcZPoOIdcVmpLWVyFGSYsdfycBliR15h
	45ivBieygrKvYrpbkuc9aWBRAyUWnTYJWuZ1CZJ4j8AH8Nf8HehgCGn5i8FRVoSK6UPsT+jiqhuyo
	dssYkrZZghdN6k6TuTi3PSxBiu53iiavbUqncE1p4dXMP30ey1kBrkFDR17bI5IV/og5qgAz41nmX
	ck8g3dYdI5vbNpxeYFuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeyP5-00000005CBE-1n0g;
	Sat, 19 Dec 2026 17:39:31 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeyP2-00000005CAk-3Fsg
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 17:39:30 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so27364525e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 09:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797701967; x=1798306767; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oY/ieVe6rllMtB/GQ3VGIpTJmiYDGGyazYf3Hrxc7Mc=;
        b=Sw4J299tNhQ6b/ZyvrOFxAMYOzOKUt3g6/fT0X14LwMWgZt3dht0mcoXU9UK0+z4FW
         yk1L6UtYZdlyXigw69GUDbqF09GgEoNXmJ/Z6NhVq9gr87fMGG4O3W67Q+gZZesT6QQ+
         dqcOHRJG7ooNEtZ91bccZBcFezxXmRJBuSQx8zSSPMo5sj8RYa4wTc+AGvezfiG0bv5a
         mOi99VYu2IlXyFyhJGiKSnmZwxLz1rXvPHY8iIFZ8uWsLH4OHbPZBAfYinU2VQcIDTpX
         nztuImntYdGYWCIUZSsH9RMq3YnvrFfpDTFTtu5+r3nQJTbWck+NUbOaz4vIe1RNFrzv
         k4Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797701967; x=1798306767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oY/ieVe6rllMtB/GQ3VGIpTJmiYDGGyazYf3Hrxc7Mc=;
        b=mh9o/XLKeo7icgqd9i3KJjS+lwSSo53lAmOrzvfgRXxpNkUeN0k0+OdH0u71qawttW
         k7r/VXTUboTZ4T3jaTgcz0PeeWdvhWMVV5kZQjBOZ+8TKN04lvxfby9EQeSQE8ADVwEM
         bljY28Exoju0FuvTtdM9YPgQMSMypPA0Cq0EGcRk+/PaCPxFS903hxvJ8/mv0nWvpbtl
         iGSUORyHJ2vrqGIqwbUMYH4oEN1wxCK6xK5Xz7Oocg6+t3fUvRpyhPD7hzm3cK2FpmFI
         mxSk3KfP5atDXXHuW6gPMM7R3FqVlRjMAaHWln/KLCAkvvQbUb86MlhP2ToCoXD670a6
         Mczg==
X-Forwarded-Encrypted: i=1; AL+hErHZ3yN/moV5gMcXCdpm2YPZvSOsBVeHPMQtw4ac2Qs0YmPyhqU+/PGOUlZ6zdVDSLp/eKgRMimlDIV8sRIgrSlv@lists.infradead.org
X-Gm-Message-State: AB4q+uH6vIMT56LjGO1gP0HEzp66Qy/DOqQoaNTTWTRknA+W9zGblNX3
	8IwnnHrxPMy1X32cP3dHG3IPSWTwL8jQPQfhbKt61zPB1koSVU2r5VPI
X-Gm-Gg: AZFdTZelZaF77O1JynFcysvWq3x4cLA0QneGTwSmpHFynrTSC0oEjXVFAJb5MxNVgUA
	lDDIgEORmofF4DvtIajWBdlSyKPR7O8nBPyLrxFNTiNCsCFPATYvx67bixs6Z9hL4sCw7tyYEA6
	dC4434MzhlKLtelhv9Bcf9eY0+n8EJ+kaYNHV2hAR5oyFGvyTOjqdslRUl2LvRnH4pENwrfnacm
	OmfUTEyb6HwMPHLRxMXqcTaEJaaJTiNFfLnqu31EOtcfOgtAaeXbJeTQt3jsvZhb5slhKSU7T4l
	bAq2rw4FDm/AKhpot65zgOeBOLtgfcjAEUWwac8E2WlK75P9HyQTaAy1J+E8gpbxUDWeZgczwW8
	cW3h5/3oSXjdfH+wZwsN2JU5Z3bEqJCBZ2mqi4khZO6+p90qJ4HPxELRkV/7uxxxqFVXly+DBEV
	nxXh9pidOdjmWNL2z4V9/d9OKl9JBNchFwJQgV1gbC5O/b8eoXOhZgyslMjygJs6KCFmNOpI3qa
	Uj7Tr6GRllc0S1uLFBVztGK6CS8CQ5DvnHAyNgl9D+N1TXQEwqC/7+9twNKKU0wPi4RZI1EJqyW
	dR/OcrplX/bPDWKKtZMdIkr7kKa617Y/CXBp5wyRMnNdUvXXiPpuVfYB6E/hUhAI0HmTihRrK+2
	sohSiNjubzpxEDAVYAA==
X-Received: by 2002:a05:600c:4f12:b0:4bd:8110:259f with SMTP id 5b1f17b1804b1-4bdb25746d1mr42467485e9.31.1797701966824;
        Sat, 19 Dec 2026 09:39:26 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm98656735e9.1.2026.12.19.09.39.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:39:26 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Vincent Mailhol <mailhol@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-can@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH can-next] can: sun4i_can: add system suspend and resume
Date: Sat, 19 Dec 2026 18:39:24 +0100
Message-ID: <20261219173924.1383605-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219-satisfied-wolf-of-popularity-9b3b94-mkl@pengutronix.de>
References: <20261219171547.1341911-1-angelo.compagnucci@gmail.com> <20261219-satisfied-wolf-of-popularity-9b3b94-mkl@pengutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_093928_838252_C58109AF 
X-CRM114-Status: GOOD (  14.90  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 19.12.2026 18:23, Marc Kleine-Budde wrote:
> Can you tell us, how you've tested the patch?

On an Allwinner T113-S3 board, with a USBtin (MCP2515) on a PC as the
other node, at 500 kbit/s. The kernel is v7.4-rc7 with this patch. The
board only has s2idle, and the SoC RTC alarm wakes it after 8 s.

- Frames in both directions before and after resume. After resume the
  controller is ERROR-ACTIVE with both error counters at 0.
- I wrote 0 to the interrupt enable register before suspend. After
  resume it reads 0x7f, so resume ran sun4i_can_start().
- A frame sent by the PC while the board sleeps is received after
  resume: the PC retransmits it until the controller ACKs it again.
- With the interface down, suspend and resume leave it down, and it
  comes up and works afterwards.
- Suspend and resume also work with a flooded bus (about 1900 frames/s
  and 120 errors/s, from a missing termination).

I didn't test suspend with a frame waiting in the TX buffer.

>> +	/* A frame still in the TX buffer is lost */
>> +	can_free_echo_skb(dev, 0, NULL);
>
> Can you use can_flush_echo_skb()?

Yes, it fits better: it also counts the frame as dropped. It isn't
exported, though: only the CAN core uses it. Is it OK to export it in
a first patch, and use it here?

The Sashiko review also points at races with the IRQ handler,
restart_work and a running xmit. I'd cover them the way close does:
disable the IRQ, cancel restart_work and use netif_tx_disable(). Is
that the right approach?

