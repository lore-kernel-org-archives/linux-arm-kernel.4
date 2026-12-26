Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19522606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xNPfehCa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=treYdCEp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:Content-Type
	:References:In-Reply-To:Subject:Cc:To:From:Reply-To:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IyD7xApZhQ5EeAV43CqeckHdNZ2ZssyMEgmUroPI304=; b=xNPfehCaHLM98F3yO2acppxjYw
	mvD3rxm25tVFVjbhmGAIHkaI8TXZ3tb6FjqshoBiysKy5k4QaMUswypDI51ZIYPFOqMwtVwYW6gBd
	2a59LuBY6mBcuEJMT3QVKUGV7uyzNFIhMq3cy4ZOmwlLDJUF900UAA/BFHdMj8ekoV5OyGlOtEmEU
	AZEGidrjVxS9/c9msUF+SHVjDrDXeEYbsBBMgPkCTPy6QCdOEJ8SfBRR+Xh+e/dj959r3kINWCpxS
	xuvNT42K+OOrWfBMGZiX0GPc0c85h/fSLIodAP0RId5bzXQBZmNc2uvvzZ/dhZKIk02XOWeks6sM/
	yZSBcQvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN6V-0000000HBIT-3fjB;
	Sat, 26 Dec 2026 08:26:16 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN62-0000000HB3K-2UrN
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:25:48 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f715e64388so24504035ad.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:25:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798273545; x=1798878345; darn=lists.infradead.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IyD7xApZhQ5EeAV43CqeckHdNZ2ZssyMEgmUroPI304=;
        b=treYdCEpeGi5yain5Hv2vpE8uP3dDBhJaMyAJJVy8wlbVjkysERwu9ZWlr9L0aUPd2
         8qRuP9mRb0nkIG53lO+bsIkfqBNt2BEaPUmfsNGgVb78y5KMZG7C9ciUpMrdEWo5BlYx
         XbeYKlQ7oMJQDNltPkdVxTf9rshL1/+ap+B9Uc6nf9mynFdGB8uTv6pC7CIaV/Ac8ixb
         he77aVhBCXU5aVCeu7n2UvX4fJLGD9x84VqzHxEvdz89M1ycZF2NezYbuitMeGnT5OQt
         MDMyWP68e2fmbVwJbmwviy7oXK3wIygjH/oprbk8FHmC42rB9bbJTilvRB/W1eXHhXXh
         vndQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273545; x=1798878345;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IyD7xApZhQ5EeAV43CqeckHdNZ2ZssyMEgmUroPI304=;
        b=uQLx+cZUjQzdi+SWyPa/TIE+Iz7RBxq6wi9Z5Nsh/i+Elpt7yAZ66RPWucaWargNpx
         vFErCK80+perMWjbupdtmycQL0puZY6QDWWpiEXQTW6vCYvuY6KNIqoeBE/TegdlQfw/
         LKqZsitH2gYNUIskk79uVcg+XKMyJNqSeAWJGMcyVb0ojGUjypB0nispABiVoDNLT9rp
         aSTWYyis5rq/rRYTumfCroJ/PWqMoIAiyzQVS3zJRtOaWoCyO0kveqFZUGsUec4kbGc5
         oRCnyRnz2wbHi/vG+fbY4dxrSa+FrEAzo+S4yi3JYBsl+cgMd2Kl9TmO4ZeK4AGeFAUA
         YmRg==
X-Forwarded-Encrypted: i=1; AL+hErEd++Eybc9731HXy6Ms9Dpxg85AX406oWvS3ZDCu8zB0kSO88QWHWWVYmEMcqHSPP+6FgZ/NxxS94MsH1/xD2YJ@lists.infradead.org
X-Gm-Message-State: AB4q+uH5m3hLP78KxWp0fA0WJ7+lNrCk/7BNpOq07NunUPau53CUywVF
	4dpjLEuJSUbcI2miaUKdBVB1upgaMOgWeJ936BNjo/DOqmeouegWnAhSYDZrrsA7l204mA==
X-Gm-Gg: AZFdTZdZGkTLwoGUmnlktAmnviTkThaEOBgdUCopVCk6yqPf3ELVtV7rGPEuoTi4xFI
	wrtHJDdFKiT4gZjAhrNbJV6PAueraq+lVFw3KnNGuFju6L+BuQEzEynFiL+6gQliipkrwgaS/5l
	icV2UJ1IaHYha+treXF1CKqztUeh6/zo08qSvgH1FNrzqGsGwbv3oWjxVlam6P7bco9zdgvou2n
	V9yUwLfakVy2xa6S2vGAHUYRUm6baFCTQkxd8Yr+8SQ+xfEWORHoGAnseq/3hv3rzoBmzwt0rHn
	Oo+kG/VfS2kCLBXRONdaWm+cqOi20+ffYpGHluHJ31rCMKXMHazzj0/QSQsXalWrDb42f1b8/rc
	de8v4TbEMN06fZOEDjj7KzMC+a6rLQi7pJG7NGyGhX2o15aOTba4ObThmKxLT2FYiN3nJtquW7b
	hFy8Oa/fYP2GfGAuw3Hv3BvJ0sm5WDO2G28Ro1kj4oT7SnbYAKB6Efa4j8z1wPaMR5c81SAoCY4
	VLKEoIkaBsN1o0E7r3mLqAEzCELXSQB43f8G33Tagw7+utMdOFKiypbvAcGYmX/HDSEdHMiHimk
	6Cp70yaex7NVWMAx4HofJuPEmpw3fzC6RupzOsDMmxbzv6oDl1mqUZc+GKI9ncBU7RskMGSHW1Y
	z+bue/84v4fhGLyMSn6A1WX/sGTuZTk8bhFuCCMMmyW1UihHBhdkgJonTYuZBrljvmTxhTUuouM
	NSZQI1OlgT5s+EghqPnAtoc2Sv61NGCsnIRUB33Eay
X-Received: by 2002:a17:902:ce81:b0:2f0:2250:7abd with SMTP id d9443c01a7336-2f77228eb5cmr126087005ad.10.1798273545324;
        Sat, 26 Dec 2026 00:25:45 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (cm-110-169-31-154.revip16.asianet.co.th. [110.169.31.154])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm69622685ad.5.2026.12.26.00.25.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:44 -0800 (PST)
From: Ilia Snezhkov <iasnezhkov@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 linux-sound@vger.kernel.org, linux-mediatek@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] ASoC: mediatek: mtk-btcvsd: synchronize IRQ before
 clearing substream on close
In-Reply-To: <179805380349.962067.12850616260889876947.b4-review@b4>
References: <20261217000841.23794-1-iasnezhkov@gmail.com>
 <20261217000841.23794-3-iasnezhkov@gmail.com>
 <179805380349.962067.12850616260889876947.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 15:25:38 +0700
Message-ID: <179827353827.71063.3096957111192100203@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_002546_693821_2656919A 
X-CRM114-Status: UNSURE (   9.71  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

On Wed, Dec 23, 2026 at 07:23:23PM +0000, Mark Brown wrote:
> 	mtk_btcvsd_snd_set_state(bt, bt_stream, BT_SCO_STATE_IDLE);
> +	synchronize_irq(bt->irq_id);
> 	bt_stream->substream = NULL;
> 	return 0;
> }
>
> What stops control writes scheduling more work between the sync and the
> stream reset?

Nothing at the moment. btcvsd_loopback_set() calls
mtk_btcvsd_snd_set_state() without locking against open/close, and
clearing loopback puts both tx and rx into BT_SCO_STATE_RUNNING even if
a stream is closing or already closed.

I already sent v2 [1] dropping patch 1/2, though this close() change
stayed the same as v2 3/3 and still has that race. In v3 I'll serialize
open/close/prepare and btcvsd_loopback_set() with a mutex, keep closed
streams idle when loopback is cleared, and update state directly in
trigger() instead of calling mtk_btcvsd_snd_set_state().

[1] https://lore.kernel.org/r/20261217140017.38344-1-iasnezhkov@gmail.com

Thanks,
Ilia

