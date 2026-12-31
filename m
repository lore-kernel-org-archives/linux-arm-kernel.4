Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA94E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 16:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pdLp1C8s;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdg/yw8W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=; b=pdLp1C8s6TQgrx
	58aHzCDAj4nM9dV3Wwr4dqeiNLPs6h4oU31qR+rswZlAKrkj8fUnzabguh/rbH89aZFtRM0+AOJU7
	wPO7Cb6QhhGMKJREYy95wq65AKlbxO8XYmzuKTn15vgi/TxKVPMWjQYdv0tWCPlVb1o/vWSaz8Ek3
	BGeg/TofGSbmmB4XB9AS26VsJUzTiHX+FMiTzHwjKCujJ3jH4Y9yytknQ4NDVTuKw0mOc13j2Jcof
	ApdvKfQZ/xBb6lOzuQBFUJErppzShw/6zqmNBE3vV7gqFarosL2Zjm0J1/hnlIa4+K4X2IM7I3abS
	7NCFbZ1mjnBSjzzsmzLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIln-00000000Hzo-33Iv;
	Thu, 31 Dec 2026 16:12:51 +0000
Received: from mail-oo1-xc2e.google.com ([2607:f8b0:4864:20::c2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIle-00000000Hvq-1fAD
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 16:12:43 +0000
Received: by mail-oo1-xc2e.google.com with SMTP id 006d021491bc7-6df5e315bd1so9731705eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 08:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733561; x=1799338361; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=xdg/yw8WMQE3koM92n5IvFdRD2kgcrEBX3P7G7Y8h/HNGI+8lVIPU5+xMCHX3DTCrT
         E4BtzdyLWFtFPkP39L2kRR7r3QcYuUnKPnx5fwh/y8uqLk/6L0jZA0WnfVE+gueaouZd
         Bsprx/nE4sUOWzavGM1zfX0rlYlzjjw8/XjxgQva6+OMbxI9YpXoPfdyDq5avqIB2DxT
         qlwJMTcwgmD8H7y6m053Sm9pn8r4i7s7NgLHWxCjCCC+dkMns0wePreihgNe7zuq3SjD
         QfLBYaqJuNJ2Npt7a1RrqUSxHF8PjmBeusIxsV1vZOEDEyfnVLTYvRLuEUfSkk63kIDr
         LMfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733561; x=1799338361;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=y7OljTaoWGXOuLjZGztkeWUzfr2LObrHEDeNxbv35KdN0oKpuaCZz+uHwEpYzYSlgs
         NsFlDf2d8t2DN5tgs+UYGUP88J5DJl0StH1sGwU31JVeDSLDuV1Bdbn7pA/62ARhuwgy
         Qu8MhABo+tZMQNkYyqbwg/CnIsXcHhueTby6sTCtMU4yORNfPXTfKS8/8C/8q+dShSjd
         XpEP1VQPmZec0wNCS8Jj8wlvQMi+ngPMG3s1Fwpg/eLD2V9jcRDVn0UDTHX99RL1HahY
         PnX5DL7wfIeBTNdLp15U/hUycQLVkH5jlAcUnNDoMxJGX27nzRSezwuffYfzj7eL2Vyk
         uMug==
X-Forwarded-Encrypted: i=1; AL+hErEF4VBHdYbZi+GAsB0/4qBcWNMoDBPTUkqdX1HY+4CkgVR6pAvUMbAKgF2kRwgbSrHwBSFKX1oskfqJi9gr9bi4@lists.infradead.org
X-Gm-Message-State: AB4q+uE0zxed31jZBlbuROEb8XFOTmjbbDtRFnqj8WbdK6M0V2cq/+HO
	jpgjoJxWdNnQsAAaPLe6jclw9w3qnX/Jj2TXCFlEQKkBCSjUQmn7t8Wr
X-Gm-Gg: AZFdTZeAtbwe4XHF9WY8ZZcvHvUI8C48cZaapr4cMlkSbQDj9n8aciD+DdZa29TVNcO
	VPJdynB3Oc6F1UERXZrS8QY3ARZH1HOgbGxLQUen3GBUulQFT33K6nf/l3HLhuC9y0KXc4jRM/D
	zmPeAgL+EtZ809ofBDGgnAwjKQvykKvtOWdfB2xwllxkWUr/jIA5+KZs/PIk2yodJCSCmqtSdJw
	4z1C2+E5njpblNwavVcLl04al2A1ShWS2vBJlI128ubTY71CG3mS+Mo3hTFsAdviVZyuUuAG8II
	tEXgrEMVKzOpmo84RuNFn4moEVMmn+NZtFnHgck/ZN1A/q3cJpBpp11aQfQRL+xlDHko4Cyqh2W
	sXd7s9EgbojwKcVBAJ2BYcxAyBUY8bSCOFdqXdl7rhdWT3176nEQxMP46+pgfNDhsLj0pN/rx2A
	guOwKcYLc0G46xTBY3TetcWTlBLvbPWXDAIizNjc3S02tRY5pGwrZ9BPUxz2P4+lprHpZZreE43
	lIPz+St1Lr4i3Ipd4dnfrDCPLyloXadBMUf86Fl1bgjXCRA2oqYIZv6mXx2d0srJVVjTqWfgqRW
	0j/mqly72fWJVt5b7Ftep4qx8dFjqaym3ThoPOdwT9GFYYdJT+/I+Fm5WxKRNTkgQRaPPh0MPdN
	ifWAREoDQdmnvXCVjsSqVpimpqY3VpOmfznsfP3eQXN8dcoJ+OiHWCbdAre/bMJX2+1uSK2q4sL
	A5g4UpqMe/K9gnPv06LNzVBcjKOXsPy48Cp1OUzwfhYNza/0fhrABGEta2wB9Ozput9PmoFXUXB
	pQD
X-Received: by 2002:a05:6820:c83:b0:725:34f5:39bb with SMTP id 006d021491bc7-73ac695fcd0mr24853368eaf.55.1798733561331;
        Thu, 31 Dec 2026 08:12:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:31 -0700
Subject: [PATCH v7 2/8] dmaengine: sun4i: mark lockless accesses to the
 physical channel owner
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-2-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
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
X-CRM114-CacheID: sfid-20261231_081242_443155_EB291108 
X-CRM114-Status: GOOD (  13.83  )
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


