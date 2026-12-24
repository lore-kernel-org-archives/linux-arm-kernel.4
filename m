Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE755606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 15:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bNcJPzu2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FKFt6o4F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VskIClnsDv8HYJ9cURqLUYUdmcypBpWfZoxEJnpVIkc=; b=bNcJPzu2+BJiwo
	QH0st4Hyv9PDZkDsa22DWgHthF9aAEIfhRToOtDcBvoj2T+smXysmtGQzwZmqFYx5qgCas0aD07IL
	KCroND7PhDGDZXq4ppWNlbqeD1UWR/OSbFWqJtOkjxB0rMS/oXxrB5j+2zSBztyJpBVsQTymsnXt/
	/AdFN9wwSeGPxNDKV+LFVHinySYdN4rY0e2D9sNJIkBHmwwCc6T0UhJu4Oi++Dia0w0c91dnnBgVC
	sCyw6pmOWR8O5Wdd6XjQ3hA0NNR2Py0K0ZD+GoiUM4tjyUp8UKz2Ig9027S/N562j/C6mzXspZTNf
	sA6wt6w9DddS4dw0OBUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkq6-0000000FMOo-1U6J;
	Thu, 24 Dec 2026 15:34:46 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkq3-0000000FMNi-1YHE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 15:34:44 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4f13c94e364so1305019f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 07:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126481; x=1798731281; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VskIClnsDv8HYJ9cURqLUYUdmcypBpWfZoxEJnpVIkc=;
        b=FKFt6o4FdOlTX++VDDvNbyAIB7u7Jd6iPMhLPQbNhljPKfQvN/IBxPEJll+6+KqjXI
         W4HhO4T7A/WHGejUgMwE8s7w4qzKJLH7Vrd4OPZxKQWje5O/L3wecVu5awGw+a643kVc
         CQFxB6ZV45ME/jI7VXfRT+c08fG0kaa9rlRx313Ln7WcIGC+3N8tMXCXhxVHB/xUHGbn
         3ybIy14GMDrdr87yb81KhnnVC9z4bBHQPApCBnoYpTaApsP+PA6LBNaZtfI19i1U8gOx
         PQl2oIEx66s/k4mM/3Kf8oMGRguTDy6z5grOdg0Vwhs2c8hgkQU/Yvjv7iRZDEZ3ujXw
         b39w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126481; x=1798731281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VskIClnsDv8HYJ9cURqLUYUdmcypBpWfZoxEJnpVIkc=;
        b=o+OZ/SIHRXbPRQDL1Zp3HzclBdNolQmoMD/IgsW5a9BuUXeck+TnaGgGU5bZUjjnSS
         c4r+r9gE48AnLxAE6Vu73bkV2V43yXc0Yaq4TGKgN8uR2laMf65nkWl/8fsNVEJZXJ7f
         KMElRDGfUBXXvXl3yZl7YkDLlTf2CduJ2zxpzV0I9HQJ4ZutasWTgP3Wpfe2dSpf9IiU
         WjQOLaxxYgUd2AzNpB1uK9D2EdseFXCREhKiwy7qw6ly39f4iD8x7GTyQ1D1T+hqsiVy
         vmH3RpmKbNCETkW/mBknTozxgUG0i481JaQ/XLghY3ZlZ8XArZdolA+2FsVF2ZS+Pyiu
         Idvg==
X-Forwarded-Encrypted: i=1; AL+hErEdpAptKVGJmfkT1X5hRvDgutQqBZDuxk+M/mtwQNUgYU1Tokhr4b1wKel+cC7+t+djv9bMort/ELGmWZRtObxc@lists.infradead.org
X-Gm-Message-State: AB4q+uGNQlmfS4tginu/7DRQOnd1rS1XRX9W2GOSuiMUrReH/Q7oeBib
	8HWTqZQ+j2iLv7Ifx6AOyY9kVeudub3NSqHmLF6iI74FNXl0focYZE+S
X-Gm-Gg: AZFdTZefj39/OrFYDZKYlZH3U0wExVM7LgNC45ioQNxpk4PS9Xaco38LWD07YQv8P4i
	gJ6BA0ELiJk4vJaug1ZP9KHZWFjWzyaF84Ly6tUOZ34y6rG1K9masbngkYhvOT8qWpsAb9SXiyI
	X47LgBM92R9vjxiA+aj/6OzOsat8BMicHU1gw6bgGMyvwYdX1sHrQW2lFcZCzIkzd2N1h1OjIFB
	LLxltV2XOzXhsrTKX4XurARKvTya7TaK0HBTSwZtx1j0tGkTlCqCIEhjOWIwnNPMKTg0KjPo6+H
	JndiZJLIM24tN8FbcudPgCoAChHkX7zXFexB9QysDy3+Xnca1LQfQG1k8LjQQBwKtIrZtrrtgWZ
	yJRRv4dnm126ZnmQu4x6oB0/sUusZrEfJGhgC+0+02YtUyca3+7JWg451kdnIbXvLli8LY/AANQ
	CGi8jbbI6H9mrRUpGLf5LV0Cp9sRRxD5m7TxJwGT9rtq8ueIr9AsC1iGeJ9MEPzCBfhVwTN77yG
	z7unlmR9cOigZzQ5moJqW0wx6tNp/Ad18nXzRs3WJS34xKXY12lwPO2Vi7ALGOc0Faij7TFMRd0
	i+33i9sUc8m5zwFDke/BxlQJAvZsM7kUW0s3MVqsf/qRxVVIBAYPZfNJ
X-Received: by 2002:a5d:5f4d:0:b0:4ec:1f58:3286 with SMTP id ffacd0b85a97d-4effbcc109bmr17604128f8f.24.1798126481338;
        Thu, 24 Dec 2026 07:34:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm29877944f8f.37.2026.12.24.07.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:34:39 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v5 1/2] i2c: imx: wait for the interrupt handler when a transfer stops
Date: Thu, 24 Dec 2026 16:34:36 +0100
Message-ID: <20261224153438.320788-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-271251@kernel.org>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com> <20261215182952.2883404-2-mehmet.fide@gmail.com> <sashiko-outbox-271251@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_073443_413374_DF95D392 
X-CRM114-Status: UNSURE (   6.84  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Can calling synchronize_irq() unconditionally in i2c_imx_stop() stall
> sibling controllers that share the same IRQ line?

Yes. v6 drops synchronize_irq(): the handler runs under slave_lock and
i2c_imx_stop() ends the transfer under that lock.

> Does synchronize_irq() need an MMIO readback of IMX_I2C_I2CR first to
> flush the posted write?

Gone with the call.

Mehmet

