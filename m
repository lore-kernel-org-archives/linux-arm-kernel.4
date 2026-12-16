Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B7360A3828
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 00:03:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oncVbUm4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bn0Vhcff
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qyrsvqODyhWRlX2Z3/5QzA4KV9CLQ3QeMIzFPp4jcQs=; b=oncVbUm4k/jFPh
	mf/WNMLd8Wj5I9WnEbfmJOLd6EKjIbc5BQTTmpO23y5439T90rZ1y7ozDgy+8VkXrRPfVSyJHxryL
	YuLrfEELbSQnGxEL9Ixho3QYPRpaOTU2l1J2qiKivyFjbeMgSO+NUsL3DsSoGB8p1+B4KoBHhY28+
	3OiZNzfPJrJ9niCbxP/uhQFhffh0tNTcP1utb5mVKIjMkviSW6T2BKsO2ZuGTn8GBUCI16fOvfE+Q
	pyOxIbE8gxlwblhwBWuFdjaEmc7Co2+zQl5lUJkcHr0p56nwatZzIC06dAomaRT3DrzgBNCIx0wHU
	Fu2Jh5bRyEhAXxU6NkOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUe-0000000Bt0t-24Yc;
	Wed, 16 Dec 2026 00:03:40 +0000
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUX-0000000Bswa-16Ae
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 00:03:35 +0000
Received: by mail-ot1-x32e.google.com with SMTP id 46e09a7af769-8643d4fae53so569435a34.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 16:03:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379412; x=1797984212; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qyrsvqODyhWRlX2Z3/5QzA4KV9CLQ3QeMIzFPp4jcQs=;
        b=Bn0VhcffndfzqTw6ZcKJw8phrHMRjFDkWF06PUwR5P/VHukfa+VDW4RHyM0kP3MKnN
         JveMrhyhtXvMXUG2d6lub9loQEq/YI7KEt4oIxp9OqYqTaIEEoAqooZClMlc7BwQpFpq
         THBwbRCOVooHOpNhrJ1d2/H1DjlNUPj9TMuSgAr4iNIH6aKNn2ItF1ba3HsHlsH0Zw4M
         DmG8aHGgMoOzo7BkS4y144AvX6nvQUUMtadA+rzh22ltpOG2lt85eGbt+AIB0kCzUiFW
         mFqNszikywJrfrxQrkpJaysL8kQ48/GXNJUmHnmX9iLpBAWxTGjYDuw4LDB1qTBwTPdz
         trfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379412; x=1797984212;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qyrsvqODyhWRlX2Z3/5QzA4KV9CLQ3QeMIzFPp4jcQs=;
        b=X5imiTT0PabG6q8yU2eBXjHs8zab3ciyHTaKee89grlgX2jHtXzC7r5uFVeH7Kzx3U
         NjQaTpiFQKJ7e4gsyt619xuLLC1zFnVmmKB5bot5ceOEQtWXdTxkNE8oF/kcMGFasVQS
         6zwA9dqU8KFe8qckvlLk9a4kb0W8yY6arKsWF4i315J8ziDvA/hazR2IqJStvKdbUBm8
         ZAhnCH/xlZbrDzsoNA+cyv3FddIx0uIEzl0atOV2silmdshGL/LkBmL8G4z70o9htXSo
         K5kKDpBiY5UYd+VaiMLhnckF19LzFxZJOFy2wqh0spYnqkobz6V/uqES5OoR/xl0nL2x
         Kbvw==
X-Forwarded-Encrypted: i=1; AL+hErFxpV9vePvCJJ9Bm38epjvuQy+TW+SvDMcDI32Rrv1R+v01D1k3EUai/mJ1gWpX8Qv8Oz/g4g5fC6kB1mzOeK+Y@lists.infradead.org
X-Gm-Message-State: AB4q+uGKvXDvLFyZk7DTaOR1jW/igDRo7LAFvRBsCw71af5gGGfzBdtA
	UjalxvkxlustIl7ndIjOiiQAzlnIQFuUU0jhcKTnU7320Oai+z+W41kQ
X-Gm-Gg: AZFdTZdOewOR3xdq2oCG9KqtQoF0SDVQONloqPqvGEsokNplg8WjIzgEn8Gmc1cMk/d
	BGGkxPtSs6Yzc5MR0F4vLmmaKF+rHzEuKFZbpfK6YUu1r0pmkeS6tppuNUb7c74GSloC50yMbpc
	SVxDrXCTNwRGQvTtRfle6DD3/XKjw7DY6ys4Ubvu+C3Bto4QTt666VeUxLjKSYFqYeiLhcQNOsv
	BYu0sZunFLzoMftZtZ7VFuBj5PS6N2g9PPsMorWFS5paeGGiIZM9LYCL/AET2WOSm4oY987D3tp
	RMyCQXQjqzp6bHXoUWXwScZNXhr/ffzXuNcPMRMZnXuqRDfp0unvFMOZczLwUnfxRhI0iP+T2W4
	hh4Go99saNu6GxWNFwNlp2SfKq4b6ZAKMN6a3LsRLn38mR7lEVP6IRJednOWjgEwnsrmFuIDuii
	ZeDbzuWprg9ecIYHVW/4zE+NqI5iTXOqUmyZGFWOLfLHe3WRlpy7t2yGD/sqHkk1mo6SJ9Dnu71
	aUyXhgYB0uXi2egpAM/BqzK6NVq9+v4iB5Kn8hqSi3rYzkBBl+Zd8sJZAMeLkghYKHHz4dWQJlI
	xf5XsphMezyQ/FwHJxNPZ97ePgG+U8H7hwA1GzHCMRicttTn0RXlFDlZ6NvoH1d6dB3psTsgnBw
	/6aK+PaxieEcD6CLSJyan/iqHkXb422aV5cK6cMzZlNt5Ra1TftXC7tOexanmckrTXSMW0bGASb
	YWXHhIGjs5NJzi/S5UnwVCCuwPgpz3ICJN+b+3CjPnfSHXQHysnjqe+bP5dWzDBNHkSaymH4KIi
	AM=
X-Received: by 2002:a05:6830:4c02:b0:7fa:ab72:9e01 with SMTP id 46e09a7af769-8661cc8d4fcmr249457a34.25.1797379411947;
        Tue, 15 Dec 2026 16:03:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:01 -0700
Subject: [PATCH v5 02/16] dmaengine: sun6i: use the channel pause enable
 bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-2-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_160333_336971_4340744F 
X-CRM114-Status: GOOD (  14.31  )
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

The channel pause register uses bit 0 to suspend DMA requests. Bit 1 is
reserved, but sun6i_dma_pause() writes only that bit and returns success.
An active peripheral transfer can therefore continue while its client
expects it to be paused, for example while the 8250 driver reads RX
residue and copies a partially filled receive buffer.

Use bit 0, as specified by the H616 DMA channel pause register.
This fixes the pause request itself; it does not add paused-state
reporting or change the handling of transactions already on the bus.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 495bf2e239de..a57f530c6f70 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -71,7 +71,7 @@
 #define DMA_CHAN_ENABLE_STOP		0
 
 #define DMA_CHAN_PAUSE		0x04
-#define DMA_CHAN_PAUSE_PAUSE		BIT(1)
+#define DMA_CHAN_PAUSE_PAUSE		BIT(0)
 #define DMA_CHAN_PAUSE_RESUME		0
 
 #define DMA_CHAN_LLI_ADDR	0x08

-- 
2.53.0


