Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B46D606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aM+8IrAS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Quk4UR4r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=; b=aM+8IrAS2Wm9+i
	059fq4+OfRY1WRa3Du3M6rUs3oZdP4mqvgIu3BTuORCeB9hltodshphN4inJ6OTi69eDBXGKi2WB0
	qkwB7tFYcbfHw8Arg1LL7MBy43ZyqAIDLxoyCqveqhhSNJ7uMiuThEtdw8ZzfgYFwE3PGlvk0hDxy
	T1q2Utgq5LxgR7nC4nL++2oFLfy/IxyxxRdVPTCfJQZqi4TFvKaBkND8unANfgWCIXRrgPCqXk/pR
	WetABOgkJF5F5OAmx62hO4vxUmuigiq+66t4H/0+p2W+4PsHAT1oK9qgq73ihHMjO9A+7OjMvLEvq
	EK6hByHBuypcNdRpvOEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbRA-0000000Blvo-44Uq;
	Tue, 15 Dec 2026 22:56:00 +0000
Received: from mail-oi1-x231.google.com ([2607:f8b0:4864:20::231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbR3-0000000Blrx-30We
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:55:54 +0000
Received: by mail-oi1-x231.google.com with SMTP id 5614622812f47-51f2e9e6987so1126663b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375352; x=1797980152; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=Quk4UR4rEJw+EhfXzEd+n8GWDbmbAzO1DSdp2Ph6nBXbL5kAv5WSIuJPw06LM2whsC
         EROgxfg8hMca9F9BqdfON2YsDXYSGqFvO40kQbWK9K2j56LjWffiD/IU/CBTlfsR246A
         V+6myK8VPXaJ9uOWSk5p6udB5Bx4/izKqe5wy7TEvymODHXKgGkEdqhASNQdTL3W781I
         tf22x47my2mT0FEb3SV1ZD8QKggEgyyAPWVNsULHWQyF1OTIpj4YgcUgh3IjFsTCOmDW
         TCMsaXZITnIeux+xspkM0ommgjkyfG+msfKo8F6JC2ags7bFhwAWLsIZd3pNWr9kkG/F
         J7CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375352; x=1797980152;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=W2Myy6LKq4IWA0Kf0N94TfBrbIF/GDoRdo1MUg7S9YeQpS7inNTPRktBU2O7nVLTgq
         1yt8kJoVKHK+E8nCsPKKM0KrXaeUfhYNd49g7GPeh3MgDvZfUtD3J6fsBb+IF8VfWAhS
         HVBIwOnJHtPLhx4VFYUJBK96M7Ix0aZqRu9vi1TKDCCK75kLs3tefw5aGxb0In98FGSz
         z/ifFHbxwhgaE6TS9AEORLx6z46qt06tBK3Oi+4viO018kKXdl5qoJsRal1o/voLIF7z
         MeBmUyU6mXMGnxYgFiqO5cWP5I+l+xFOT0G08rsybKQwbT7BTSyDZ02cxi3kxJ9VyGJl
         6JAA==
X-Forwarded-Encrypted: i=1; AL+hErH5iOBZu1+hrZBpoPoSeD3zUsZPuAAHbzSaaS8JW0k3DV7vce5H+j8M4ccPSp4FPt3rlRfQs64aINSOKTnWVXbd@lists.infradead.org
X-Gm-Message-State: AB4q+uEGWAchNODrZoZhQumXKZH5//JY+6tTuYFGjdpO0wZKDi+Tnhmu
	t2mUPWpiAk+ym5MWZrLyojfitqpAkeducLkfui+MKaPtVS08urGRNrKX
X-Gm-Gg: AZFdTZdTI7i0jiBKMhWVuu0Mw3K/zdO7TW1HJ6kBc5SKoi1EQQdui9dNcKyPkBpfJMw
	pS2hR93gtDtVW9iGPbW97EqDiSLQ5wPHgLLiXWn8x22wkNfs/1R66yu5eT5M1WJly3q6ofy3mGi
	UIIyii9lNmIqVs5wIpZ5g5p0oaUAIM/0qMPsZ11YZBg6FzBdKRtkO4tIQrtxxw9BQHYces0DFiq
	V+jf6TRtcWFWvgyc1qtUETAyaCb3J8Hyg48Bl31voXXIDprIV+8ONJ1FWGrbwwr3KhV5vXISkfU
	0m/bs9GN9gcrmpV+4OyCacwxYgD5B4GtJJAtvcjZIu3BOwKVseG619WiJ2Lxo1iOTiem1u6CN+z
	LtlzqQKgT7l+Wvm9Ri+aw0rwueZIRVTKG2LNJA/Px4FBGUtFL4k2kCWLY8lFJMacMs+6DDvQGET
	XKokPtQ6C26Cb2q4FQ8mgVY3xmLy4QjCzEGwcOYFbj12/HZiPfDXNCM01Yccbv1Sc3YLRqgfyL9
	QV3JgCwxi5VIonyJ6OcYabXHxuQXYn++3D0usUfrTkqS9i0yp/reJVNOCNV9YbEUWByGywiqDgm
	rDcDrPxZ0b0EDWeA04bCWWKPYbIKdcmAWTwee305cWT9cR+jPXoSdJOVPKsFLP+2nWXnxsdXgLC
	R1LXd+uSZqjTNi3qMLixhK6t5kJZrSNwvxxo+IhbkZyLO84wmxlbUuQj7jLZb8XMs6Xg87QOsGN
	ilLvlOzgEGWVT5ic3YODu3sY8RAnQiIkaHwYSgJt11JAwNM9sFtmoITmobk4gsej0Azjc+pOllF
	CMhhA==
X-Received: by 2002:a05:6808:67c2:b0:4f1:a3ac:a637 with SMTP id 5614622812f47-58242c346a3mr168053b6e.27.1797375352265;
        Tue, 15 Dec 2026 14:55:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:41 -0700
Subject: [PATCH v4 2/8] dmaengine: sun4i: mark lockless accesses to the
 physical channel owner
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-2-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_145553_764017_C9E9A4EA 
X-CRM114-Status: GOOD (  14.98  )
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


