Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4CD606A684
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 21:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RBuNoy4p;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=npdB1wuZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=; b=RBuNoy4pDLa5yP
	Fj0D/ZmIJQoa9p+xEHSea3sA9jRzJv4NQk80+pnfr3BY7AsftXhKB6AqRH9t6tkiLGg9SJCuwolgX
	/1aZwlSdzaIkh6gL3WGrlZ+Go6qFakKUXZRzkTFxWd08Ou+NMDiQR4plmR/mdUaLwfXoIsPSRG3Z8
	NZz65MjVFV0zI/5tEnfENJ4bg8ZzRYu9ToN2L2wF4xYlSmvhg/eTREj7etVFnyMuRmZVW6RBAQj8Z
	etKoo6P8uS6N14kslZqWpwqti+BHIu8427PIVcIOY40PTF8pU68eYV0ineiso7pxXV1OTvKOJERQf
	vd10uhM75xkp0kz+nPKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHql-00000002s9P-2ghy;
	Mon, 28 Dec 2026 21:01:48 +0000
Received: from mail-oo1-xc29.google.com ([2607:f8b0:4864:20::c29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHqT-00000002s3r-1vkx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 21:01:30 +0000
Received: by mail-oo1-xc29.google.com with SMTP id 006d021491bc7-702fd86d674so6771539eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 13:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491688; x=1799096488; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=npdB1wuZJ3ceXOVzVwHcFEtvAWA/oUoSYeyzjjiYVrxeZdrgJuubNCDEmexBfiBChk
         Aj/sk3HhDZSRlFHK3vtBDrPrmV72py139qsDeIlCrpxRjt+ijKdk2YZn+c6igPAm9t18
         jKSUKdwB1AonQlLULM2A+SpDnqlJmCrQIxaxHD+bS6ohlpVo2VoxEdvgxf+QBBnbL3Vs
         TgHAxWEf/qP5u7MeDz852x1DKXZ3n2aXvKmQBBNhhftakJ5YBLUoR5MXQM/q/pmfWmST
         dcjQE7Uv0pXOHXrQOupdsqaZNlg1sbGFbcHQri/1/nbTLPo/LCRy7jCB79zHtGoxglbM
         oIpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491688; x=1799096488;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=AL8xlbI8aGL7v5uXRJAA/euh4XAPhbARHT4pvH8N5L84YfW3BPblf/4Ll8upd0K/HH
         NmNwCsrB+WkqVfntns8OFIA+iYYY2LvoR3f/OBJ4PzU0LT2+6Dk+9P/rD7L9yy9Xz8kY
         0d8GPCxOgkSVS1zIGE56v0mm/3VNodYMVM4abgDTh5Vxj4xqTyrxfXGL8e1/r1GI5KaC
         U6bG65ZMFuz3CIEA13u7tRG24jKc6blf6953/ItbH80h7jEv7p++vOMGGSfyPUqJo88b
         7qRgBN0yFuphGBjj5tM7mZF8uKfXhA4MQ9IGcdmc6nWEff2ASNjpXBP09roSYV138qz8
         9a0Q==
X-Forwarded-Encrypted: i=1; AL+hErGUYzg1CF9N9nE6s/Hn+sKwsuhTTbxWHYY2I91/Uxcha20lq01FMK8UUWH/uQbbfpMacaCoUHAm697JtJj/83MX@lists.infradead.org
X-Gm-Message-State: AB4q+uEGAuu/volymaNkWcNDPUbcSLlTr5hmBejz6o4RbilyXzjyf7CZ
	tYHVyp4HkHJfZPIjeLntfQUepFvBvYalfrhrLVN4nuccQxQ2PjocqM9e
X-Gm-Gg: AZFdTZeT9mlUM62c2yBDmCow0TskpgdRXUuU23yno+RZgdNR8nlL3nu+hEmk+dAIUj0
	x0esq4b+zrype7498qaXeNaaeLSaSTFOj6MNq+9RY8ogii8m0tOumt8yZ5uLVlrnmhiEL3dq3f8
	v+YgVCI4MQ2WlSXHce4LFEyhQdFNLCbKeHTFzOj4wJcZgMOZBjIwMF2ivvusMutIPHrQNAzakHL
	vgP8vFKXrz0rToFop4nBDwZjCwA6H7it3T5p7trAXhxvxJx5MtaLakEIdYT23/iw/FAgnubEHGT
	6ld3HBUc4ZyschIJKQ3WbqIG3YvaXnM4f60bQGp5uF64q8eEl7f5inYq5GZx3MrYqOoQsh/azWm
	ei79uXpn07gJng4vpMbAZ6yranJjCm7/H7gKkTuIbdssAPe4dBksLxOJ9C8pnnP68plJxwq/FpY
	wVOFdo1o6DawFS0//hYcL1sNipPvj6uN29T3RXJ3hDxx39/NjrrCOMbUm8pQTtlt0a5zY7hQTHB
	Qb1xMYyqiiA+aVxHhS3L04MFM7F3SPQjKJ7R+GKgA+FjZFdJfVY0d+ZoU3/U+v1kNLwvd3i50yK
	9cUzZm6j0f0+a+Jzq0JrHR71HRbNFHI3daukaNRH1+UtOVbUWGjq5l/pNJ9C6gHAUaH0fnNmgfF
	y6ZSLiUVZwwKQB0TNjKMIfMpLJLiCpuugBLsavTU2OZbyVZRwW25b+Rt9y6HxgHjuGiXeWWH94c
	q+iwJqIAiAYutt0JOuTCLeq7oUeH71gfXkvzcf/K/HMJ7gdNvoDN1o9ObJSZvb03xYZh8jovM9q
	bRf
X-Received: by 2002:a05:6820:1384:b0:71b:d111:221a with SMTP id 006d021491bc7-73ac6866f49mr16547232eaf.60.1798491688256;
        Mon, 28 Dec 2026 13:01:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:00:58 -0700
Subject: [PATCH v6 2/8] dmaengine: sun4i: mark lockless accesses to the
 physical channel owner
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-2-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_130129_500391_E08901EE 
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a physical channel is released or reassigned, the interrupt
handler can read its owner concurrently with the update. Writers hold
the device lock, but the handler reads the pointer without that lock.
The compiler could reload a different pointer after the NULL check.

Use READ_ONCE() to take a single snapshot in the handler and pair it
with WRITE_ONCE() in the allocation and release paths. The snapshot
identifies a candidate owner; it does not pin the channel assignment.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index c877defeddfe..776b3951ea1c 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -322,7 +322,7 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 	spin_lock_irqsave(&priv->lock, flags);
 	for_each_clear_bit_from(i, priv->pchans_used, max) {
 		pchan = &pchans[i];
-		pchan->vchan = vchan;
+		WRITE_ONCE(pchan->vchan, vchan);
 		set_bit(i, priv->pchans_used);
 		break;
 	}
@@ -339,7 +339,7 @@ static void release_pchan(struct sun4i_dma_dev *priv,
 
 	spin_lock_irqsave(&priv->lock, flags);
 
-	pchan->vchan = NULL;
+	WRITE_ONCE(pchan->vchan, NULL);
 	clear_bit(nr, priv->pchans_used);
 
 	spin_unlock_irqrestore(&priv->lock, flags);
@@ -1128,7 +1128,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
 	for_each_set_bit(bit, &pendirq, 32) {
 		pchan = &pchans[bit >> 1];
-		vchan = pchan->vchan;
+		vchan = READ_ONCE(pchan->vchan);
 		if (!vchan) /* a terminated channel may still interrupt */
 			continue;
 		contract = vchan->contract;

-- 
2.53.0


