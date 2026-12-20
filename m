Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDEF606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YFaJ5Lws;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQj9OPj3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QanKagcJaAIRnORo85Yy97ShR3RUBGv1mteZ4gsHqes=; b=YFaJ5LwsOTQCDY
	O5vJJV0cRP0bno2ey6AQMrs3aRP1M9YuTFuz7nlX2V8+cKhLb6Tx8U23XkrJy8+UMHSpadB/LeAwx
	qj9eoPwQ67oyZu99/KRp7fcDLe/eS+H+cZbdnfhCg2Si/ma7gmhssGN1TxBmpS5IIY7CqQdz4lIU4
	FdNkfGiNA7XUwnce/ILuk40bOhSlbIc4q/2ZEif2dCSCys5LqeVGm+yp3TnQY04NgImk7ZbK461Bq
	xUxrlPCLtZT37GOfCeyEX1tnM+b4AwoA2zV88KF1ZbGYJBya+nUU6ASNwWqiUBZNFZ4vb5D/Kc1/w
	saKD9PE1g0FZErbiy9zQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5if-00000005YGX-0MXV;
	Sun, 20 Dec 2026 01:28:13 +0000
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5ha-00000005XUN-37kS
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:27:08 +0000
Received: by mail-ot1-x32e.google.com with SMTP id 46e09a7af769-8650c6922d4so1180102a34.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 17:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730026; x=1798334826; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QanKagcJaAIRnORo85Yy97ShR3RUBGv1mteZ4gsHqes=;
        b=FQj9OPj3fbAa/I7z0XRbaRZA5Y1f99B63DRYZZxmLq0ipN5FurELN0AoKLsEfXLdAZ
         DVMrSZMtMIRBsHUIAmOLQgccHYWXuzvm2LlQ//1Qw1DPcTxIP8+bFFCvEiHNl8Ms/AnG
         XM/o9DCDEJP2sXAozhUGMTJB3NpBw6/o+krv5lfQbwf2zx8DPHG1Us82ObzDHFeUBajq
         TJ0m84J0M/6gN/ZtvrbA55g06p89ocMYaAQxkTpxHGg2Juo0NGieeNVyBcrmtX1g4Eck
         kxy9wUki5cytgtqPvxHiwW5M4IPSU5qf/Tu2JdLgZHOwCDVacQ4fOarjVKZnxYqNB4bw
         Nk7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730026; x=1798334826;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QanKagcJaAIRnORo85Yy97ShR3RUBGv1mteZ4gsHqes=;
        b=s40SRiqnnuuxvtws3JayzRa07cd7GKVaaSEWNurkawU4W++F0Xq4qOUy1lGy8LsuIt
         6HTnf04/mL2MP4TK0X/uTVRk4uAZqQwq0x8og/3ZAc4rWuzuDSIZIOu5FhEIAjGRAT1M
         78ujBcDRupeFd51b/UOQ2HLOCRGIccudAIEi/VKI2r9zFpX3shHwAZB3QBhCo/i+VLll
         6aV9zlPJ1S2T6eKTkgfbDIPNnwnlqbFWj5eIwAecdijhAHpSdqKObL3vkxnXoOsc8wol
         lhTNcqbolN6QXnymL9s1UY19sVPR2NoYOpCuL1yqB5SQ/BlaYhMTMKAYR7E+C30Z6vKP
         35zg==
X-Forwarded-Encrypted: i=1; AL+hErE3FEWfQh5d8ftrjOvqh3ct1HXNh2taf+EZWkaWTpw4IHO7QBlh1Wu70aHU70tXLex296pT21H2Br+/SpTIqgpU@lists.infradead.org
X-Gm-Message-State: AB4q+uHMLPIQ5moYZIgvrvcNR9VjSjraPFV8l5PmHYjwx+hsgZ7mBGYu
	5GWQBnAFodtM4PRA5bxmX5Dou890eyX/zejvxosVHXSjd8uScCi8GzfP
X-Gm-Gg: AZFdTZfq3Di70aUvcqK0f9PphThHleU4pTwG1Y8K5iQtE8oBADlWmgr8iyragWoo/vC
	USFFDEYnLptwF66AU3xTScnQA/asyTw2FifsqNI2zQEh29bEqsnxs1C3rbpCJMYtrIRbBViaTSx
	RFRZnTAakIbRAyh4jANnRrcwRpT6+vnqphnAsyiGTrEbx7XBsA9FL4P42rFnaOEjf2F50QTPG0s
	hkar8eY/nDBcN5wA/1kfQaecKLYCqX5+w7MN1/457ZwaKS3aFFpoNQVVFauCburQGUfStldHRSh
	hKIljlKGEO8rRpkjqC9woE8wBC9SFEc/syq8/lae2x3sqQZBIpgHDiPbt/3rjnXiSDGakWeh3a/
	kVzsXYGN8BI1YbbXuL/Iw3BmYf+4kYeuOdnzCYRvlyBs4fVh2w+RZGSM+NAe8nMyAEjsNh0z1+Y
	gjOvO48UcBvFFqb7BKUIRk/tvB9hOT8m4m/HZYIIZlTp9UGMgC9Jqi1iZKW+V00HI+azv5QRX/a
	USkzAoZAe4uMx1H+XF64FJUMZ+XB7u61r4BfyV4JeNb+Mtu7zf1PY+cqDauIYIIFvtlFMfEfhZm
	pthYjatCWM19VG4dJ2/ujcli2HZdsz1D00fHJs3K8qZYEzMdVaYPYR6AU+Fnoe6Iou9mOOyvSeR
	lC+5nCXn6Yp8+7efT3BZBb42PD4qbUS3eVDR86EPnFLZlELmcoP4dNbrUzFbU0iurwkuV/4xUXg
	FKMzwEX87borOt7EjGTvMsGmxoVAm2ynnqqfzl0t4N5yCsuEeuL3NwkQtidPdO4W1LahjhxG8cI
	6H4
X-Received: by 2002:a05:6820:1353:b0:71b:cfa4:c1c4 with SMTP id 006d021491bc7-72ee09f88famr1717651eaf.48.1797730025696;
        Sat, 19 Dec 2026 17:27:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:19 -0700
Subject: [PATCH v6 10/16] dmaengine: sun6i: use the channel pause enable
 bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-10-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_172707_053888_E80FCC8C 
X-CRM114-Status: GOOD (  13.80  )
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
index dea496bed807..039b583c5c8e 100644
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


