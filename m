Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99649606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qIWcPk1y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TA37k9Ey
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cQ8MlMMtFxsRURfGU4y6Qa9XG+6W9p6dDIKztrjyriU=; b=qIWcPk1yKgZHzh
	HfT2A8Gt1dmmv/MRZ44O3DUDGNAAom69wIa17tUfDVyAfOqnsGeNBB59XVqxEQVMGcKw0fe8XSpWj
	WpitoOro5tZK4CODKaaXqyvnacRMoYDRVweaHHub4SPOjtz8MpuB/8nFOzfBZ/k3uLVNY8waqxNDA
	wW0vYmugVbumjhbHPXLwIIzDlHPtigrnaLBGmnpiXULMQ032FJHiZd7BN31ZU7fVYyD3vFCBtiDys
	NJ/bToVN7f42sEPij3bt8mJCaxeNaa1aOXgcmkZ8u20rxHwsa2iHgQDtiuWlxIhme2V6Up1QyaDA8
	huXYDe02OOIM73V9JBvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFHJ-0000000Bfzx-2axF;
	Wed, 09 Dec 2026 10:52:05 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFHH-0000000BfyM-28M9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 10:52:04 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f0634667aaso10428365ad.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 02:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796813522; x=1797418322; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cQ8MlMMtFxsRURfGU4y6Qa9XG+6W9p6dDIKztrjyriU=;
        b=TA37k9EyjK3DPRx3rU5rZIMvUmmUjfYpavOLP+b3QEpEzmVRif2Xd3E3ZxFHuU5On1
         ORm4MkJxfMVnsqdc/dgoct4jOaq7y9cmPhH1tEL7Q9sC4AbcOIn4w/57HrhJgu5I8QZj
         c2ILxUxhANUHpzavzpJYQRZtUxP6c/D3DutvbT6PTElCYHUiT+7TU3TuEeGPgXj32FYg
         SRLAQGchmiP/DqApn94VBa6ISpjnJ9Xkouz0ld2OZCuNnDtl/xxZe7E40ZlDTxK19UvL
         XghL7kk5kSH43boUfO+B1oK9bSm1BI7GqBOJmAwhR4jbr9EvO9kFjVd4Ks3I0Cy4smqO
         +Xnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813522; x=1797418322;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQ8MlMMtFxsRURfGU4y6Qa9XG+6W9p6dDIKztrjyriU=;
        b=s4qJ4oqnMlLIwonfESHa/Cn1WWIf8w97/myYSYDIaWpa463Xjs5pQe4Y7Y9mI4cE9l
         IsocE25tN1sogeelossEi49fOrc09PF+o9Z84Oy40uPbourKa6hw9PPbP8TDaVyzv+M2
         5/U72+ZMukENCENLfha+C+jEiyWFa7qn1SDG7AWfdyVmpL24WtH5X7Irc/rjXB0q7i8K
         no/1XkZLWU1HhqfiGGPOgaxUQtEeenNK/dgRbtFN4Ug4M6Pzkbk1Y3oU5/L4M4/mtFpX
         Cv7zfpih6oORWXsS55+uP5aIL3Icr2V7E8Wd1F/MErqCzVzDE1VvB3O2Yfp3cUBkanfG
         K5gg==
X-Forwarded-Encrypted: i=1; AL+hErGLFLlRfe7sKBLA2k7XI3BksCNBWwsnnce+TG4YPJzA82SqmPY1J1TCSks+XIcbZFE37sIvxFSFkl6ZhExE0P0K@lists.infradead.org
X-Gm-Message-State: AB4q+uHJY6cwHjJIfxMWlGgpw21PVE/QApAOH6647yjvklDSt4iUGK7s
	v9Ynak6zDoJIIWJyAR2DEIA7tupwp5yP59Uu/cfDQMSq2NyKOGpKKEwU
X-Gm-Gg: AZFdTZfrenTH1JMMIzrH/ek17RURpzW0NB86TVtIV4JbwHYbeEWoQAt/0CiZguXq8q1
	v0vMRv6JMW/sp1ruOYQTlqGdUuiPzU4z2tDPrZvioC8v8W58RlPpPXQVYohkiq2G7wEK8stkPUj
	VKvWPEUBJtpUyco2za3Xmj4Kon5NuhUrmuDUtH2qrJCO5AA5KXbuIGRr9yrX2mKJNTDKYRPV/Uj
	HCRt8V6ri5Xq4C4HPrVZcbrIcMCtVBGGCrb6nQslHlCkcH7exAuu6htEKx9VkmaBiTI49IGBYQ3
	FSK7ZsXHxAXIDrW+TSj895OzzBiHyk3MXkmpayLwRdTY+Si1aSbUB9faGeSVn0NP1heFLLpa0Sh
	iSVWrmM5czTBVoTRFlKcHHdsFimGdZRAAmpl2/yv108QGtGKtNOuQctBBtbj02EhlQP3VEIWL4s
	AFbGW2XcuE9pJ1ebEBX8fOBB8l0NG9X6Y689ggIdYcwc5hvYeZ3002zcAtZv3+FRtRkym6JrUVH
	rGdUj5jyrK6/mG+SAZhLXK+GimZyHL0r9jl0GFYD34LK1NrU36/+aL0RNmw7pCWIFi75ogtxxN+
	uksG9nWCZm7FBa61qvAvjO730id4+bLSpgY5D3ry
X-Received: by 2002:a17:903:fae:b0:2f1:185d:b2b3 with SMTP id d9443c01a7336-2f3fe7d3456mr44559545ad.15.1796813522448;
        Wed, 09 Dec 2026 02:52:02 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.160.121])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de237sm13835435ad.50.2026.12.09.02.51.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:52:02 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] mmc: meson-mx-sdhc: use raw spinlock for the regmap
Date: Wed,  9 Dec 2026 18:51:52 +0800
Message-ID: <20261209105152.260987-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209081634.ZQ9pFasM@linutronix.de>
References: <20261209034654.237594-1-shanshanzhang711@gmail.com> <20261209081634.ZQ9pFasM@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_025203_600918_7D081198 
X-CRM114-Status: GOOD (  11.75  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

Thanks for the review.

On Wed, Dec 09, 2026 at 09:16:34AM +0100, Sebastian Andrzej Siewior wrote:
> However, this has been like this since day 1. I don't understand why
> this is split into two handlers. Couldn't this be just one?

The primary handler only reads ICTL/ISTA to identify the interrupt and
wake the thread. The threaded handler then does the slow completion
work: meson_mx_sdhc_wait_cmd_ready() polls with a sleep interval,
meson_mx_sdhc_reset() uses usleep_range(), and the driver also unmaps
DMA before calling mmc_request_done().

The IRQ is not requested with IRQF_SHARED, so I agree that the
ICTL/ISTA decoding could move into the threaded handler and the primary
handler could be NULL. I kept this patch as the minimal PREEMPT_RT fix
to avoid changing the interrupt completion model. I can post a separate
followup for that if you prefer.

Best regards,
ShanShanZhang

