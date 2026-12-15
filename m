Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB151606A682
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 18:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fb5TWi9+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V6Pvdomk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KW+SMFEJd4+19L3LPIuSmosGf9A6D0+F+0aoC2/oWPs=; b=fb5TWi9+sq/8UziL8DFhhHav3J
	BDTLIV2Xny/tpL+noJCvPI4oIvbrfx0Z87LerXIIvpyOehuVRErKiYeCo3ml/0gz4AfzGgWOSve3S
	KGfzYphb+G9qwCJMRzs3G/oAlQKymEWq1OWzgO5132J75H6BSjEtw44pL36KEunzc9Jqp6jyo41vg
	ZH8O1jubm8ZZHcxalfRyQMczATolpUEI0OZo9sMaCrqdTWlExjLdix396LqDH+lbwSk9BxVGBCH8l
	8C4pyGFRF92BSJ03Of8jB9Ib8BxNNi1/OIb6gma5jDQhOXdSEt2HZqiUFzsWYx8KV69I6I6tZ6kdc
	JHZNBKTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXHl-0000000BNBa-2ITj;
	Tue, 15 Dec 2026 18:30:01 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXHg-0000000BNAB-1v0j
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 18:29:58 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so9793275e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 10:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359394; x=1797964194; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KW+SMFEJd4+19L3LPIuSmosGf9A6D0+F+0aoC2/oWPs=;
        b=V6Pvdomk7qFfvlvF7pCWd9715xvlfyK2Rfu0ksHPqHI8jL7YXEBS7FW809+dGgMXFA
         lzD5zWgplnqo5YQskyHceUAF5lN5/KrWmlMVAE9Dp6Nqs+xPRj0v1DtAZOZ7q+qGN6mE
         egBW9Zbc2LC+rMSsAr5XUh3DNKMWdRAlTTiBgWWMSvWKQ+nkJuRW6/7LzZCfTWkajhrR
         ttcdSPRYp6fzMp36tUN15EOxVvcTI3Oinb4cihRCRn2zH9RH4e7bbJzYpDRXJWGwpBSI
         BfUAJYD5QQZgrpNJlrjFeknaPDcmfofoi2ETi49d4xeNCnwfRYwFK6lgw6DlagGGSGp2
         GMWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359394; x=1797964194;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KW+SMFEJd4+19L3LPIuSmosGf9A6D0+F+0aoC2/oWPs=;
        b=Umb4d+rpGLRzX/FECZl5pOZw73+WCFdF0NboXQt71Pk69JqRPuO1B0MVvsbGOveSA+
         3mn9JS3I0CdC07aXVmM5F2hcVkeTeXci2DIbKWQDdl+qe0M8Cp5QuCQuKls5LyGoPv70
         iWkDFHsKOsy91aBXXQMdtMqsQYJkbsqvBjisSCKLtrXb1uAEaytsXE7kxloY5PycrxIk
         v45jJWOXA+Lu5NX62cwlWMxxcQu+DjaphyPqP0S8pkdqNVjqNaTQbKdEMYyrvwr54VTq
         jxH1Z4hQ2/TKaGjdp9Ry3bUVQpB+8aOEo2QWHPCKWOwSKje9RNXDDey1rUweZpb4wVip
         IkQA==
X-Forwarded-Encrypted: i=1; AL+hErGpl4EKu7rjP/eodonRQiUeeYSAH4gJ0FoF80peUUjAP+4WbKEI62wRckk0/KfT0ev2HjmpZY035666VOL9XLNC@lists.infradead.org
X-Gm-Message-State: AB4q+uEzUQRzzjTNEfqRQDHDGvDXMw/0Wcgi6X+1I7lN+ue9N3xin9ye
	4UyALS+AmdASm8NrWnoPZBow/F20KNjcWJW+f2DA2JTalVqyeuEZ8q5XovYgclX8IiY=
X-Gm-Gg: AZFdTZeHS80yBsh4IOmt7NjcwD/aEFsEa9A4L8b9rbvlFR2koLSxMUCenczSK2LcSYL
	90Z8jQ1/dMKfscyoUJcbVTUJxT98b/e3ntj0sAiJYQ6lDhwEciwjl+Z4VNN5i7JkUo0984gzN+V
	n2h/1d43vOkARnS91Tk72A4b3wBhz2Fy5JNS0Afgg2+Aq7SNIB2o98DXr+94BGqagdqCnTNW4K3
	5T7CwzJyssOBT9fZKwC/FHaPYsvSsZVG1StLUd4qBYmNZJLauH/VpUFJV36haJ93I6/StuXauOb
	aM0TzcuwZxKV7rZ8mwKGURjB8yDp8DzAKzpXUNcpx+0eRD4IqiyO0C1qjpNN/Wy/HZYDjQC5O0n
	QpwUhEMauec3t2xnMArPh5Xrkpl1RFNfSSnKV+VCA++5Q+WOw2X+Uay0nfrgipRkUWM+T8teT4e
	YbfQTyEvR9+Y+xTDIc0m4UFKM8wB5C2Ud+cG6x/F2YWXvLc+f7EcyZNQkFXMN7a0BcZF0rTedgu
	Rl1U5T8EambB64es9osdJTd3QgVsG/dU1UfKr0pLAhyveDdR0p1W42+/wh2d6DZF/nnWHEel2x4
	4ik0F0Bl2IvX+OL9/A0Z/DdgFK16zeZPOms=
X-Received: by 2002:a05:600c:8b28:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bd92d0b145mr1878135e9.18.1797359394500;
        Tue, 15 Dec 2026 10:29:54 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm119337f8f.32.2026.12.15.10.29.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:29:53 -0800 (PST)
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
Subject: [PATCH v5 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Tue, 15 Dec 2026 19:29:50 +0100
Message-ID: <20261215182952.2883404-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_102956_558661_8B741225 
X-CRM114-Status: GOOD (  10.26  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Patch 2 makes a NACKed DMA write fail with -ENXIO at once instead of
-ETIMEDOUT after DMA_TIMEOUT. Patch 1 makes i2c_imx_stop() wait for a
late interrupt handler, which could otherwise end the DMA wait of the
next transfer.

Tested on a Colibri VF50 with PREEMPT_RT: 500 NACKed DMA writes failed
with -ENXIO within 31 ms. A handler delayed by fault injection after a
NACK failed the next write 300 of 300 times with v4 and never with v5.

Changes in v5:
- 1/2: new, synchronize_irq() in i2c_imx_stop() (Sashiko)
- 2/2: was 4/4; 1/4 to 3/4 are in i2c/i2c-fixes

Changes in v4:
- 4/4: end the wait only while I2CR_DMAEN is set (Sashiko)
- 2/4: no Cc stable (Frank)

Changes in v3:
- 2/3 split into 2/4 and 3/4 (Frank)

Changes in v2:
- 2/3: new, unmap the buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last DMA byte (Sashiko)

v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: wait for the interrupt handler when a transfer stops
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)


base-commit: b707db9a2cb2c808f7012ad068941184eb4383e0
-- 
2.56.0


