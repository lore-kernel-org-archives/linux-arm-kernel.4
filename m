Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADDC606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IuaPFk1P;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjPHCTsY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=; b=IuaPFk1Pjqhz+u
	6BbLRIxm4xfM8ul25OjO0v/pxHBqvRnGIO7Hx1/Fno9X0YMw9jpQnOlvdInuXkLYEmPyRSqpZJEbx
	xRhmx5GBRk7EmSY8fsN2AGyr5BWDVkZaXxiyCNinWpsThZ8XQcLWNvNmrZ6M0xPY6syDqM0wKRpg6
	BQC3mIbGF2xmmLrLaKjd8+qISvYSn62Moi15C+uOV7EvI0dhb4YrdKr74xrw9mFTNMDbR6DKsoFJE
	mqSucWxez3fSV6XxGznWjUIZZoKNDefECAp/9IuG7TsmFA8BY5J8BBXJghJOgGmIhsMXGGj/zQ/pZ
	ckDTBKEthgJJPz5okIFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeomv-00000004Gli-3h5s;
	Sat, 19 Dec 2026 07:23:29 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeomm-00000004Ggk-0gc0
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 07:23:21 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-8664d69383eso132333a34.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 23:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664999; x=1798269799; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=TjPHCTsYX2UkTroRbYHbLC+uNo+iyBAYclOKYosX2kJN6CUrBe8E3aLhXgXjuHrpDW
         rEuBAcKeZ07sWfHEcpINdiErvl/owy5cIVsTBMf+X9PTLFpaSVtSUddx38r7DiHOmY/c
         JHyGhCfTo2RvsKJjrSCF3Bp2ZdNfTQ5MCVinNWj90WhqgrLQTJfj0g2qqWkzBYc77M37
         ui64z3LBRYh47XPgoUTRZzMhASEgMBtBJjKWGpEoXfiLWM60WKQeawkwhB/ilLODDPxw
         RkoqPXIDSAtlN5ppZY7xEhJ7Anl7zNcatAO+AaBoVuHdXyE7UG9QBBq6Vcz6NGvAGFm4
         FK0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664999; x=1798269799;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=mkCWOhKlO/UhtRToSMaS3ToaSOQJKkk5/epeuZMZXRq66BxD67UKlkxon8qWnu3evn
         IdhHUoC/vzWAciIfvb6WMdwRZHxVrlbeP9fZb1kWBbKCqPRxPBmSmj41NDXq8lHi5zCB
         UlpbSy7Mmq+QyYr1Vk5oEjUKvbdAWuLCxlS4AGHKfs/YHCw8Z3u7CHOeFsk16+ackqYZ
         VVRcOItoYAHd89OegnAwTr1Ap8gP9cfcbuX2QNDhThgXqlKGFqG7Ph3ry5od6KvA0h9R
         Hak0Qi+9stbQNe7Jo1WndtehW/khQ5613RCr80O3XiXmugX77ktzFgZTAZ6EZcntlE5s
         +zjQ==
X-Forwarded-Encrypted: i=1; AL+hErFbcSZkahV0SJ5/sMPc3uvOXLzZcPXKIEtS+OZOdECVK+6B9UXVFJC6LcMfNG7B7knOc14ifM7LozrwFak+U9Ph@lists.infradead.org
X-Gm-Message-State: AB4q+uEMViB1F402ebcIiSqOVHKOvgUzeQCdLFozOYmd1T1dF3yX4/Gf
	eNB921vv8SsrQ3av4x+q+MI/AU1w6hsjn8pLcthijA4nWu/J5Qaw+xXnRWMR5yUlvtbN9Q==
X-Gm-Gg: AZFdTZerJgtt81id6b9vbVtf8KY2BrBtXHu7Dxiyv5PTO6jyof8xxsgxlpK7yyGLtMw
	lY/SKg1FJVMxD6CtR82pKzGOCk+HfCqzkdP3wp5ohwELvLpk37Ry/7obNajwZL1lt3afE/T21J5
	eRJ9Rxz0SQh/YHShvyC3NiW4JMVQVSRvQ79x6nO+BXWRDmDBObXeFZhZUeCtUgAWkJRlLOU7bps
	jJUPcJSTh3dn8R3AwvU7t21w6SEzYQi5o4z5bkvjYsEWwdVUs6ntuR/pqROPMq1rBiBROfTIiiU
	tVW4kEVkcOE4o0V6utSCOgFAz10x+uRBooIhWy279F4dhEgS8bb3PZtEOjpXFrTWj2Quuu26qRS
	5GBMiky4gx94JcQOoBthr5c6zR/1HKkr31UUxZXqH08rxbrYO2FS4TRFFXWUCE0nsQZNI7v/IQa
	vOZfRa7O8P6xShYcXkOg+kPbuFEstQWzz62WKNtjxYjSpYop+HpHFC+3Qrkgfiwyy9mP/3VrLNm
	cM4SlQTvO8IVNeW/gmOhtZlC2E4A5ikG2w1bFPDxktSfCh/+b825RDl/E4GOiOLlXz0+DZuWggS
	Zp8LuItufJWNBXeD5U8x5l/wOgZTcD6aiHE83RfwgVy6OOlay8ZqpQBUSRh5+oGmgZbc///PM89
	6fFXE2hlgo2rSNJGrymci911utO+CjvPsX6Vz3z2TiQvmMveH9Dk6YcPYI8MQsKT+yvsDtH9/mA
	BgyCartYYqh+AfGxV+1DR7xCpmDSKFzHX3QtH4+GujTsCWxpj76ysz8FO9kjrZwVbTflisHLPpN
	4eM5y5399WvnSUZuxMYhnWc
X-Received: by 2002:a05:6830:411e:b0:862:a48e:24c5 with SMTP id 46e09a7af769-8664ba646a7mr899814a34.7.1797664999007;
        Fri, 18 Dec 2026 23:23:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:07 -0700
Subject: [PATCH v5 2/8] dmaengine: sun4i: mark lockless accesses to the
 physical channel owner
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-2-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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
X-CRM114-CacheID: sfid-20261218_232320_327897_75A5019D 
X-CRM114-Status: GOOD (  14.47  )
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


