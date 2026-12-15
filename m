Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BBA3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z35p5+L8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijqQ4OKG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ETunhEPOqgcVneUw3H/yR6AEc385yRnn5oliIiVffgs=; b=z35p5+L8KRuUwXp14E/wG8cao2
	RK520oz1ZcR3k6mwZ7klRfq+MsaiILtGb2LhSILdFiUXIz5uUmJZ5RARveqKWOhWYqCPihZJaRXDb
	bateIR1NlfDcz/JKAe3Kfpn2RnWMLdTp0n1r5H2Z0cDDo4qiUVY+ZKBvkO3aqRsmRfvyLr3Qo9nZA
	F3qwhcWRLeRlIalTPzk7+ceVp99opMrTR3LL5KilgUnuV8amt9bD0B4tgtOxSc7zrC1Ondpif/AGq
	w0z7/42hxxfuSQO90KnBU41YHrlrdQStPLfrNjrel9GXDFdLctiUCIzmM4uGX+xSqXnYb/4D50sOD
	NbireJSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPZh-0000000A7Hu-1AEY;
	Tue, 15 Dec 2026 10:16:01 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPZe-0000000A7H9-2h5V
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:16:00 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38a456f1491so956082eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:15:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329757; cv=none;
        d=google.com; s=arc-20260327;
        b=a/A/WKMw7+1y0skWi0aolduSAw5mryiRqoWbmIBXKzqNjHn9dK171P9ebUFvKVJmmp
         BqcJPG93rgh+dyruF/z5QyFiX4fGfNt7j+1ptbTAQQZhrhtFdK8KDMZ8Ruq4+gKxezI/
         F6K9ujbGrklkl3BXNH+vF0JlzWZY4MXCLQ/ybLigQP067IodvseW8hQFzXL08sR0rDQb
         tu3GBAu9RTXRlx7rtmetsaS1MBX4l1zIeD1HriwRj0j1lgy3qQjtnErQlTpaSkKqEfXA
         r70qNhl0mMIaI15umJFOAbPPZ/eJ5BD4Bx7Yk25Uaw7wcKuR4NMFGIJfoYl2shTgOVB0
         8LtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ETunhEPOqgcVneUw3H/yR6AEc385yRnn5oliIiVffgs=;
        fh=n0AiV6ptcl08+9rxVi3IqjKLrhG1kl9CXqEFj/k0TUA=;
        b=s0QYLHa86MuNs3ShL4euP1iAJLlucBVIbwm/kjmRNXnwA3+dEKH6K3H6lehf0PwIFu
         /a/zjPWZgWy2/Sl2GG6hpHp+VO5G6a6hwWGEGdQRiHkgWV3vJ2DZ1LAOa8Yt4twI1R5E
         QlHoLDe85lDHUMsWYHzPMDpMTDnXXStELW5c9IP+v2MiXxA8522w3lX30enVrP16G6IH
         htx879rTZOukmzko83rEjZh3nORjk90RqATkwRStl1auqzS3gE6fpelvZ2kENMtRcMbV
         dMuNUQktCOK6A4Gspej+LFDyci3ARV3VRON9sr7EWpVzOjfrwphNmaNWDI8uqU3kzPQd
         Cq6g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329757; x=1797934557; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ETunhEPOqgcVneUw3H/yR6AEc385yRnn5oliIiVffgs=;
        b=ijqQ4OKGm+uLhJCq18XDMEo+3ErIpBHD/sJSLxd/ih1MAD2nvUWb1osXfFE9qiZmuT
         zCS6pBJ+/YQ6rny7WddWQ2P8sXsg3iGJpGC+EkP4N+VvxEBWJY523UWH0z6ZgoRNkqnW
         pyxyItmDqmsTM7vUNgIhMhQftubu5oyh/zevJ4tUcmxZCOS8PUjvhRvaDNYft+wFKqNn
         SOFsXIQr1oHiIkoaVk2z3ET2ApY2n/Yu+2pVo+xI0v+sfn43gnWpq65Zv03HlyaqWQZN
         2Wp0Wu6aceBLKMfPjP17+jFbl0zDxrmjX0OGbD/x5AY9+N7vVCiVkEt9Qb4r3CFKhwii
         t4Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329757; x=1797934557;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ETunhEPOqgcVneUw3H/yR6AEc385yRnn5oliIiVffgs=;
        b=D2w1d43diLWXod/0AUk8qAuGxNc8hMu8p6nQXOUfmQUmWAhoUWpnUfD5bf1cbhKu7o
         D2u7s+fTa28AALs/UvHoxSjbeXUD7YHdr26NP0rgMnFVuVH9pluKHZsitg5kbR5drJR/
         SXHrLrafaPzmZblke14dCrq6UOqgP1y8S4J5FEQaEv94ihrryUlqolqoDVL1ivJOOs9g
         syexk4BG/1SbkGVQFcfHjWoOiwpCsyPFGKBvl9or+6ZtCDvLjZ6y35Pn5qw6NFugc6dg
         d+iGAiTdQQywBZAFVBnOeSCuBKwZHNFpebVSapqs6V8Tb6o0hkAfb0MvO5kr45h0c0MD
         K5Mw==
X-Forwarded-Encrypted: i=1; AL+hErG4nHBUQaK0o1CRYE5wpkeb6H+D/Ps80TsQxoJ5lJes24CeMjGquVYGetDZ3cZ4c2H3ynNfvgJ0UFlxfhi+hQN3@lists.infradead.org
X-Gm-Message-State: AB4q+uECJvchTjS0vtnBYgwr6UcJ26+MBiUXmkAgZizmwSp0xTEps/01
	DfJCdUMppi1WovQ7T3Pae5H65nNNf8KrbR5FHpbj7Rvcql4x62Td9EpXizs+SpO2j3CUNATwliy
	iaifahu42kIyBynQpraJzKFuFoT0gsH4=
X-Gm-Gg: AZFdTZejziNNQi+h8kFZWlHMo/odCDPBfMoZC2WPPc/HhYbH/xgEkoAQcMXp5j/spDb
	sfLIH9y75kVFUO2jLP6CMRwIskNM0k2aduiHOp5RKIPTaS/zHjlsrpbdPiRYS3rdVQaa5qXg4IP
	Z1nxIsQhnP2TfbM45ke4MwzEzw6+LWElah38C9pWHVW+zH2WlRr7wgt8KK3fLMnV5o2kW6fS+sO
	veEcYWipWhCNVG4PTRseKoBxggfdl1f7oUJvo3GMD9ir60JHOaDfF1r9vwMw8Y2vPyiz5JNJSl/
	6cEdN7pfezFsucwa/5uUP0rmgJZTp+5sWsfcxU+7QyVxbtVRv3wb0wXU4T1K0OkGgPybpir1mzv
	QgSsCLw6c9B9A+aIyK1i5em36XRWp/Vy6cbWQVwNv7SdWkDYTMXZJkBagjb53FOiU/uA=
X-Received: by 2002:a05:7300:8182:b0:387:49ca:50e5 with SMTP id
 5a478bee46e88-38a40ad6d11mr2438303eec.20.1797329757332; Tue, 15 Dec 2026
 02:15:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-mtk-drm-probe-order-v1-0-67d5723e5fba@gmail.com> <003Ve9X5HMqE_QwlbdSQu7CJg4BiNHisQpFIImsuC56JnYdPYm5_dbv3aKjXc6-GFAl1NQwmqyEiUCLSEdjR41R2NWI9CryyEaACcOEqcY8=@protonmail.com>
In-Reply-To: <003Ve9X5HMqE_QwlbdSQu7CJg4BiNHisQpFIImsuC56JnYdPYm5_dbv3aKjXc6-GFAl1NQwmqyEiUCLSEdjR41R2NWI9CryyEaACcOEqcY8=@protonmail.com>
From: karpacho o <karpacho8@gmail.com>
Date: Tue, 15 Dec 2026 13:15:46 +0300
X-Gm-Features: Aa3M54ojI3tOZQCbO8kcfLd26X8XtjlBogGdbHU_qI-xazH5t1St7GSUe0Y6OAI
Message-ID: <CADnuhziUd-xozvJ0tf0nRt4pSoi7SNvUAHxjsmBh7X6B8+Kntw@mail.gmail.com>
Subject: Re: [PATCH 0/2] drm/mediatek: Two fixes for the bind order
To: Roman Vivchar <rva333@protonmail.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Rex-BC Chen <rex-bc.chen@mediatek.com>, dri-devel@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_021558_683875_1FF02A1E 
X-CRM114-Status: GOOD (  13.32  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:45, Roman Vivchar wrote:
> There's an active mt6768 effort [1] for more than a year, with initial
> support already on the list [2], and display support in the fork.
> Before sending any mt6768 patches, please coordinate with us instead
> of duplicating work.
>
> [1] https://github.com/mt6768-mainline
> [2] https://lore.kernel.org/linux-mediatek/20261126-6768-init-v1-0-abc364a2447e@protonmail.com/

Hi Roman,

Thanks for pointing this out. I wasn't aware of your series, and I
should have searched the list before writing "will come as a separate
series". I won't send MT6768 SoC patches on my own.

What I have is a port for one phone, the Samsung Galaxy A13 (SM-A137F),
booted by its stock LK, with the SoC parts written for that phone. I'd
rather build on your work: I'll try your series on the A13, and send
what this phone needs on top of it, after talking to you.

These two patches are about the drm/mediatek core, which is why I sent
them now. I'll answer the review points in the patch threads.

Best regards, Karp Arabachyan

