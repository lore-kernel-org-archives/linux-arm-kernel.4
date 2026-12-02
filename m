Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D3F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 04:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D+Qg3Qiz;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DCzIY5/f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nnPOPmHTqoQTionQki2HbOH8swHDZkwJ0AKF1ZZBd38=; b=D+Qg3QizgGC56/
	c2UX+bjydX6JXzbsrAGuyg0AN7syNnGd4FEbTB/mrAbSBH7S0YAIIh+3t3JxOnSxbWYdArDuoL8V9
	4BUnacncudqYj3ddO0w9b/eZ6mLG2ztUhXnSQfoDMFXCyMMpk1v6ssAd3k1i6O1G4zYbxa34iAIT8
	oMHdpjfm/b3hpxEqq710FKZvxwhomHH42rK6FsW+jB4oFJFG6h6+wHRJMg/dmhJgaEnirsw+Xo+7E
	TU3quYSmAHrLPRAOTf+zB66ayrMjsTw7R5mWzD3ObTvE81nFTsr4wz54KPRInLoWboq0Ff95jdydJ
	1heZIV7nNgtzQIArrPLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbqO-0000000ABJy-3N8w;
	Wed, 02 Dec 2026 04:21:24 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbqK-0000000ABJC-2B8c
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 04:21:23 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso2391345a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 20:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796185279; x=1796790079; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nnPOPmHTqoQTionQki2HbOH8swHDZkwJ0AKF1ZZBd38=;
        b=DCzIY5/f6UU1HMx/Lqrh8vAMqOIeol3GiqCSO59WMkqgQEUgbJC2U16zsstt7ZmpNP
         qvCldejfFDSg66yvXmv7EBAivaAkti5aNJ8U5B1HxtQXV9Rx3/6IFrehdIrsG6WDqOwW
         eE+bv4CL4qVfDOLWfPbADtZCR2xs4eGwGlu6Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185279; x=1796790079;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nnPOPmHTqoQTionQki2HbOH8swHDZkwJ0AKF1ZZBd38=;
        b=uvUbJbvuZ0R/3Wh8MXuKt0cO4bzjQ8u0VmjD0sNFbIcRkcM4ky3CKCOGhhKD2f9Wjc
         at4O+dGxnowQ56GeHWl5lnHa5mqoER4044k7elcNTKBUm90uG3CcY0syHte/v6nipctn
         A03JWIPkA6BCs3ewYzp2LjAomeaOumTqKi098VuiLuBHbYK02TLT6hk94a/rZg/9Q7/h
         4UsKvF77AE0RQ72Zjgbi+00rtRamzc9el+K1mLQJfhPPCRZhspeswPAuaJqQIOONSJI8
         gF0JKM8dGqQfMNNdTSTQry+zWvXh3GsM+El9Nx4AOCDDslhzJaHdqsTOofwwjqTzV7Ew
         nEMw==
X-Forwarded-Encrypted: i=1; AL+hErEBCK4nbflTX+rqrW1fl14JY/8VsQyyBbnu+yYxtEO+3JEa6kNJmix7HhPUsmBPsajlAGKz6phmLLH9Ml2QpArZ@lists.infradead.org
X-Gm-Message-State: APuU4Z+qWlXS8fAw4U2O3EOr5+VBPyKTwG1/iG3veRulAeCMF8km6YZ6
	zb74vt5uTDnvg6f5JO7gOflnQKfbM7yEjZdbkY/Ynsx9oW/S6sgP60OrQ2ilQO0C0IuDDJ3msBi
	gBw4=
X-Gm-Gg: AZFdTZd76XAWl+Jjpeom/9Szx947hHnCi3EJ0ZnIwdHyrIOpAaDpYw7ayUWGklo3r+3
	MD7q5ZHz4W+IA74Wrek2mabYQOM807k3iDzpPAVX0vUYMN8wEv9moiLfmVWY4b8fCgZsHSiatGn
	i41IFxzctj0bCbkMm6jITrR/ZxAJU2XgpVpYvUNsVb4tqnxLsYeF+L2NYv6LZdEMoj8PmaFsh7B
	W2c13PFhti5X8L5odfq+JHwAiG3wiACb/6wPb9dwqBozvfbcT64sNnrNpcme0g37IMLlML0zvf9
	lHWn9dowHH84pJbkxaYJFSfdFM0O1K4m5GAsY6H7FqtRQ3OubdedSgKA0DJgxCHkd4QJ2OITnkD
	yQ9EO9rd0qApYkhoBmWSDceWpQ5RnFWfpioxeXxUbgQ1CHeLFzpaHzHSm1p96pqX8DKWi/46Pib
	3JFtTFtBHkZ2YIJzkyFMuBz878b03lheQeImF8gZwhfJ7WmHpnAtgcfE/mniHUaJqITStAECSyG
	L+cWztKz9qWNwSIUgUofbTOOwOpvfwUd9X8nGdCQSMVyxQyAVXlAiAoNsXQi+9KpsAqeGfLvnFC
	83WVGcEtacG4j6g4W4KUeuCJZV1sNKzWX+c2+MK6FZFl+8kTqqU8E4RW2ZZXBBqWPQ==
X-Received: by 2002:a17:90b:3890:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3b41c981a3cmr37801238a91.59.1796185279593;
        Tue, 01 Dec 2026 20:21:19 -0800 (PST)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com. [74.125.82.180])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm1158014a91.15.2026.12.01.20.21.18
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:21:19 -0800 (PST)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386bd881d39so7146275eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 20:21:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGnpDeuicbhGxiqNQV00+Y+k/x7LLhvQC7mBN15Mog+TrnczFg74ekvzG6/drnxchHP0zLZFWfQjcYZWwITUvTr@lists.infradead.org
X-Received: by 2002:a05:693c:8083:b0:376:6530:248f with SMTP id
 5a478bee46e88-38570a3717dmr45238671eec.24.1796185277155; Tue, 01 Dec 2026
 20:21:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201112707.644513-1-jason-jh.lin@mediatek.com> <20261201112707.644513-2-jason-jh.lin@mediatek.com>
In-Reply-To: <20261201112707.644513-2-jason-jh.lin@mediatek.com>
From: Fei Shao <fshao@chromium.org>
Date: Wed, 2 Dec 2026 12:20:38 +0800
X-Gmail-Original-Message-ID: <CAC=S1niOQAzh7FDe5PFK8fpUJqDWkTzqf-03c3XLKyiNX9jWhg@mail.gmail.com>
X-Gm-Features: Aa3M54pyJorkQXbHYK8AAg-inN56YZWVjNlmKJ-osEY-hKYAcMm6T0MVjLCABKo
Message-ID: <CAC=S1niOQAzh7FDe5PFK8fpUJqDWkTzqf-03c3XLKyiNX9jWhg@mail.gmail.com>
Subject: Re: [PATCH 1/2] mailbox: mtk-cmdq: Add mminfra_offset to the error
 resume address
To: Jason-JH Lin <jason-jh.lin@mediatek.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Paul-PL Chen <paul-pl.chen@mediatek.com>, 
	Zi-Hao Huang <zi-hao.huang@mediatek.com>, Olivia Wen <olivia.wen@mediatek.com>, 
	Chen-yu Tsai <wenst@chromium.org>, Project_Global_Chrome_Upstream_Group@mediatek.com, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_202120_586465_9E57CFEC 
X-CRM114-Status: GOOD (  13.51  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 7:27=E2=80=AFPM Jason-JH Lin <jason-jh.lin@mediatek.=
com> wrote:
>
> From: Jason-jh Lin <jason-jh.lin@mediatek.com>
>
> After an error, cmdq_task_handle_error() moves the thread PC to the
> next task with next_task->pa_base >> shift. All other writes of a task
> address to CMDQ_THR_CURR_ADDR go through cmdq_convert_gce_addr(), which
> also adds mminfra_offset. On SoCs with a non-zero mminfra_offset (e.g.
> MT8196, SZ_2G), the thread resumes from the wrong PC after an error.
>
> Use cmdq_convert_gce_addr() here as well.
>
> Fixes: ddb5d0c941c6 ("mailbox: mtk-cmdq: Add mminfra_offset configuration=
 for DRAM transaction")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason-jh Lin <jason-jh.lin@mediatek.com>
> ---
>  drivers/mailbox/mtk-cmdq-mailbox.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Fei Shao <fshao@chromium.org>

