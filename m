Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D81606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 12:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GUVHEgDh;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=aMmQ40uN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=238qFgEGI3kQtlPEVTdbDHGjQvxgBQaTlM+FhwHeVGU=; b=GUVHEgDhw90Vj8HkPevn6yZlRB
	35IStv98/+Suf3OagX1PGyX0bf6xtsu5b9jrTz4pc/sLAoTtIIu5YA9ukgBZT3C4kL51pnU3FFGDC
	bpiFJaPg4WEw3orz9Ve38PFaYItbJm8X5ESTWGcbDlAuBGJ7B/vq4IgaDXScIIzBZl+6EQjJEylPs
	7ueFnsGOrFO4C/Uu/iA2udh4SzIW4W9PNCmxUtRL4xMoca1qj23naeSFDVoY4T7KbpkKR7ydF0+MA
	eMnSXQc10WFrAOKP1iz8JggEfz/yRSE3X0zJqVOx8LRTIY28xOb0Hg6OwHZgZ38bfQHlgnIFre5Xn
	6kpJ1BxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xit8a-00000005e4x-032z;
	Wed, 30 Dec 2026 12:50:40 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xit8X-00000005e4G-37cK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 12:50:38 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so65022535e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 04:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798635036; x=1799239836; darn=lists.infradead.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=238qFgEGI3kQtlPEVTdbDHGjQvxgBQaTlM+FhwHeVGU=;
        b=aMmQ40uNnw3mf24yr64sRKLUmEzJF8LkSVGgIoF16m/wtw1v3sHCqoBpX+gY6ioBFT
         kVhWg+T5zb/zpyoNVlpvfcoeUICSTDUOWTKVhHvYEXMB6fmuX9eBusZM0C6nIER+Vs07
         vnBk7NR0Ig1RM7gjOY0kFhz7GmxDiU8hAo9/I6YjhUaBZDYCGU3wjah1IC32hAcE413B
         q3+lMcoW752vR9IjpeSzoJ2hxOiSIjIrkbRhRwuzQX1AgqELx2J+erQBmuiXGfQFsZRF
         Sts0+ILmqTdu7JLlJhGkBoyW6nd3BbUGvHqyoSzW1WMG02jGbrnHtcBVdmYtAkR+x8Lw
         Atow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635036; x=1799239836;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=238qFgEGI3kQtlPEVTdbDHGjQvxgBQaTlM+FhwHeVGU=;
        b=MoW6n/E1QxjLqGk0wtYkp3VsmC13n1j/uKGwaC4elTYu+F5GqiwJ4rZtynicM4LKjg
         WVUuuN2V5+Rg3FXqv8PEm+kkVepvHy5eyI+KnXrN2FLeIylDFV2yYI+GKKOCT6P25hcz
         S2MoY0UEszCc5n/57ZcUbYc4d2ZkObOOMFU20dTIy4Drq1/9hTL34TjTZp7Ox/TuH5X7
         vAvMb+QnhbqP4rEOMXxacbBoKIWdnDFfXD93JvkHGjKewQB4rqu55+v0zp1LNzyeFw9T
         arR1vRpFyvRHbr0u4+IubUwDe5YdkGUCty9uhLSAtsz9UDb/1OQ4sCTkZwP/vXuAplWm
         tKwg==
X-Forwarded-Encrypted: i=1; AL+hErHlfcczU+LYk1GSBUouU3QraIpsZq8rD58PcOVq3MdRVNxmh8wbkDxzekRatUTv5qb6XSYl47Zxp27rE2r0mvAU@lists.infradead.org
X-Gm-Message-State: AB4q+uHMqyhC7qZqFxgTfsqixNh2g1g/KGrcml/F77Ktzy0RVeb9UMUL
	Mz50XdlkB1/pKjrDzhG7gLH4E07bv3g56zFKcqMN+5tWwAxlj1XVrG9v8g+v0dh9aco=
X-Gm-Gg: AZFdTZcdTrq9Nle50gn8UL+kzDmEk1aDuvlcMXYUxL7EClCG8kIDiP/86XLAf70/smO
	iQnvkZ83I6bxT1EW6TBZjs3J3fotaAtRoHITUBap82AxwuVQcHVh29npSWoB9aXCw0BVJx/tfu9
	Y7TX26a6etcubcnoGJiSjMEpWFq/Av2H2R0Brh5fVPFUPjk+UBqJAU6xVNtOYJW1bJ15dHR5sjG
	cIfDnxde9AcPNJIFJ9hELL5so5PGWEbotskOY1blK6jb1MFWjZ51xCKSiq8xbB1WpErXGbY6x4u
	LAriNQNXg1nfJt4zc+/Wj0A0c3vxImafGs1sunbjimNvZ04AZMxf7R+q7aXTdQk4iHbKmQIBmCT
	8LIgA4yC3tbN0dP8DADJOCDS6laOhR7n821HRkaYKjTcQ5u9PYuEdHNdYUsMtysMJflQtrxQF9x
	qgHNz/Z4NmWdFEcade/j707ZQHBaJeUpD3i2ddStEfHt5+sQDMQfVEcBppl9CjCAdBmOmuhPMBY
	SYESdLLGndCxTmwrw44+BKhfyDQn4vlOOigst+OI6uKpgh44VQmQRN4GiCCUIhUhmA6/xL6HRGH
	2HqQOb6xa6uQCMyQxo9LWlYqLjP7FpSVmZ3HWo4m
X-Received: by 2002:a05:600c:37c8:b0:4bd:a1d9:f159 with SMTP id 5b1f17b1804b1-4bdcf895613mr423630095e9.6.1798635035724;
        Wed, 30 Dec 2026 04:50:35 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm512387115e9.4.2026.12.30.04.50.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:50:35 -0800 (PST)
Date: Wed, 30 Dec 2026 15:50:31 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Dave Stevenson <dave.stevenson@raspberrypi.com>
Cc: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Alexander Winkowski <dereference23@outlook.com>,
	Juerg Haefliger <juerg.haefliger@canonical.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Dom Cobley <popcornmix@gmail.com>
Subject: [PATCH] platform/raspberrypi: vc-sm-cma: fix error pointer
 dereferences in error path
Message-ID: <azT-F0J711lSrwJt@stanley.mountain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_045037_825618_01DA2F1F 
X-CRM114-Status: GOOD (  10.92  )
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If dma_buf_attach() or dma_buf_map_sgt_unlocked() fail, then the error
handling checks "attach" and "sgt" for NULL and passes the error
pointers to dma_buf_detach() and dma_buf_unmap_sgt_unlocked().  Set
them to NULL before the goto.

Fixes: b67867ec7ed5 ("platform/raspberrypi: Add VideoCore shared memory support")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
index 7ba6e1f2aa6aa..d9535b88f936e 100644
--- a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
+++ b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
@@ -431,12 +431,14 @@ vc_sm_cma_import_dmabuf_internal(struct dma_buf *dma_buf,
 	attach = dma_buf_attach(dma_buf, &sm_state->device->dev);
 	if (IS_ERR(attach)) {
 		ret = PTR_ERR(attach);
+		attach = NULL;
 		goto error;
 	}
 
 	sgt = dma_buf_map_sgt_unlocked(attach, DMA_BIDIRECTIONAL);
 	if (IS_ERR(sgt)) {
 		ret = PTR_ERR(sgt);
+		sgt = NULL;
 		goto error;
 	}
 
-- 
2.55.0


