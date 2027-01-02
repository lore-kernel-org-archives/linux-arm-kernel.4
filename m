Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E966160A2634
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 18:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uCqlGYVD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2niAOPZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=; b=uCqlGYVDj7RRXt
	7KrU5TFEsKBq2oHOcgUWDCRxmjrBVIMZZ0EUuh1H8fSMHSUh+MhM5/kdrqG0GAPcv2xeFxV2mZnYa
	4oj1YdBeMIRoNVk3kb0VW5w8tdn4iTx5AgWT3kgLVr37+oqzQ95MCFPxDi5amYux0gZFVCzgFZo3b
	ps9YOkRF9hW8cL43EjO95gE1Q3uXQgTiz7I8MqUIkHCQX+aQlfTpUb2MR3xtxMqXg3cKgNcU7pC7s
	e17fnqdBLecrspsLj1APw6dIHXjIrhGjqYygGnnE4lim09tpHQd8CsEUJcgmpJi1m5sdIwoFFm3Fh
	XqSNrW5uyS6dj6UXLMzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3f9-00000002mMM-3hKV;
	Sat, 02 Jan 2027 18:17:07 +0000
Received: from mail-oa1-x31.google.com ([2001:4860:4864:20::31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3f7-00000002mL3-2310
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 18:17:06 +0000
Received: by mail-oa1-x31.google.com with SMTP id 586e51a60fabf-451a49abd8aso5528064fac.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 10:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798913824; x=1799518624; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=S2niAOPZxSOaJSpbbA5A3iTVH5ILwlXxsAxDoFmMwLRQv5ry8irBn0E70ok6wyo3OZ
         9eIDOFepyDg2bLjfHa+QCAr18XyKLLZH0nlIQYWoQgOtrFHJX6dU4GcWu0w8MoHetkEI
         iJQDQx0rp51iGT7Q5jmjKUdLFNTUg/7q5g70kWUSUw3cuRxP33kNVA5bMC5aXwichY8b
         JUigraM+aPAIhMI1KYPiE5D49Y9pJtJiqkeNgyvVrm1NJqjGtO/bnY1gD9CYbW71UVe8
         J8LlTC2WZzIqkn9PTK3w+X7ujEGkdK4wiueU2JOXMG1Ln1D4ZRWlKB1WUP32bLWPSWsx
         tvHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798913824; x=1799518624;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=zC7CvsZp1RJa/6TNOBHrEEmCsMnjvUVA6tvkKxvnSRpjA2kAiNuBB4MfZ4lGcKHqsG
         0AsipzqLZuUCIfnhiJHJHwQQqOB2/zcJv7tEkZLW2/pLg9lMg2BXSvXdLtLMgpF4Nzdv
         vZ5ncb8J0g3mW7x2idQv0q8XvveiYSqc5DORgspQwy/hv3alqwqpPXMDmdYXvEJP5hQ0
         cVBlptqyvtzIRvFQh1cAxxSVa53/gRI2uFyWRZRu50/131Kbl/Neqf0PN8tCIxEeaY/j
         w1kuv48Dg2sZATskpa0Pit0LWoNC8G2yLvjS3GIRWv8pIza9jIwqpYAeTWSHWgdEfkpr
         ud4w==
X-Forwarded-Encrypted: i=1; AL+hErGsF7eK5dioWRczaDnWauq19s6UGFK7qa/lb/ybH8B4Jr9G366PGTr5zDttSr/31a01EMbzLLzm9BzmnD+esKLH@lists.infradead.org
X-Gm-Message-State: AB4q+uHOdvyTnUgdjubxt6tSSrIX0qvsaCFSqE7VGm9rDLN+Neojw8pL
	U3lXz0yBNAASgcm/Ahud0fh3zxPfimHH8HiQKP6tKJZLB6fucFGANXlc
X-Gm-Gg: AZFdTZeLJs2JAHnzPI+j4GA8Z5ky7QR3MhMR3tPyq55Lq5i6BqrbY2YpoXcU1ZUL/Rp
	L1B/feRcJ+N5gc3FyErba27788Jd1MGHCYlG4LAX84lRRYUhiuPANomVXnzNIr8dUOUFEB4+e8w
	Osk8tpo4DvialJssp34ljF2m3IoO0GIjHQBfoAc+Nl6IpedbayrhCl02yZydvPp5HWKAma6Zu/N
	4tyf80KWHy3/HgDP0UiN49h71wroIQwMNyu7ODuFMouPK0MhzLV+nQQAnOB63/2sjA5oJdYypVq
	XERZwE7Czknj1T6k4UwXj139bR6jshM/yILRBKideF6P3BMVP1QGkWRTiLZJGIoF806R6Ynu8CL
	39Wl6tnaaGU0rloYUV79UnpRfc0zACZA2nejFn7HF4F8pUMsg5Kxge9ukikbTKTrLurBPTHp2DA
	P4+ytg58I+xiHm/LXImnGAozjG7OecJjG8RURRXLGUDJb/+mkitBUiaH1MIguONJIkGbjqy5Xxn
	w4Cjv+I82z6psY7gLqb3J+T5PqiQYuJ0idhepKheUw1l8K0AjJvwT3lFd1xW+2T9KULlqYl9xH9
	k/0w1zDRYlsNSFuNuZUvhdKgwi9scCDJwhimf8IDdT/l5v3huiFH/4FUYOnKDh3I8GZiXNdPJdu
	aaYmgDN6by3oh9TbBLbF1hKiwzpiF8pm9oENz9g0SdfZoNvdAmjtrAUJbx4aG31Jhae6ndpFLkp
	7zEM3Wvkd6QQv4N39A+NRv5oqKX/FkF3sRs6tVH/C/tE1W1c3ciKm9OW2y/76T/loVdBz8B+noG
	Ms=
X-Received: by 2002:a05:6870:b3ea:b0:514:62c3:74b with SMTP id 586e51a60fabf-51a76637505mr30103786fac.21.1798913823996;
        Sat, 02 Jan 2027 10:17:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm31883681fac.11.2027.01.02.10.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:17:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 02 Jan 2027 11:16:46 -0700
Subject: [PATCH v8 2/8] dmaengine: sun4i: mark lockless accesses to the
 physical channel owner
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-2-cb3b152491ad@gmail.com>
References: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
In-Reply-To: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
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
X-CRM114-CacheID: sfid-20270102_101705_525419_EC623D28 
X-CRM114-Status: GOOD (  15.23  )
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


