Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA3F606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 05:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UO+jEv42;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZscId20/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JfeoLwq8iLUI/rXNnlXv/IWP/p8L67FMpxcITHJPRHo=; b=UO+jEv42SWWU9uh9fKEXTGBU77
	sxzwbGhQ2/V9ywdjNoqgbCCWgnAu8W3h0EQTouB1U0lseC9lYTGlfU+9BFkEa8wIv+APc5JFSl9FU
	xCvffowx4+vcHrJnNaz060pIhAwAvenAb4HMz0myazx6x6A9ABRJrYRghiSYgk43CyOgRAr11I/o0
	8YRYrqXXuc3LO8grRa16QgGR8gICIvr7507p54Ks/jc06sM7MU4flCJs+gvNExsMpwCBxbKM5ZIYo
	edGpH37j08QtCPabub7SPOT/iKXOw8Dh85zVtA6BU2kRJ8dCXwyJ9O2ksYYk8jNxtgq27LIxlS42Q
	mCWshXSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRiW-00000004g0Y-37ox;
	Mon, 07 Dec 2026 05:56:52 +0000
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRiU-00000004g0F-1mJu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 05:56:51 +0000
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-1b59dfe466bso3573692c88.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 21:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796623009; x=1797227809; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JfeoLwq8iLUI/rXNnlXv/IWP/p8L67FMpxcITHJPRHo=;
        b=ZscId20/qQmQbZ23+IUqGoUsOgAwREMrRnbkNkCZigXizjkbMle75pW82qXJKktt5L
         V8ygEhu+dj0MB09bQGz5klTzFPabMdNhv6KJBiG461l2PiHDwjMKSxdjtYnZcH54bYUn
         Lxaq0XFYYB3Xab+zTyvVpme1vCQRhZGNd2wiZZqEQ7LBDaCyBQmLh/nbXi98Fh9OFZgw
         Z7bqpSVlfbINg2DemPJJ5yl+XwIIDDwcgfAqbHUuSOgzwwtqrkXqbaa23ZpA6cWCXhMN
         yfe8jaUm07raH+WGoMF1msbXAq1NvcQVbTxbQOXExFJq9sE6GAcGgejJKOvzHwS07w/a
         p3ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623009; x=1797227809;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JfeoLwq8iLUI/rXNnlXv/IWP/p8L67FMpxcITHJPRHo=;
        b=iLOtAvvCrZwOZSKqzqBcXE67aJT6Zq0SJlW4hy6q3JfedrD8V1djOIP2orS33VfCB1
         WsJyzSOoRtBQDFrSPydoZmAygv4A2vFu+5Rl2MwAON1lsLsKB8vW2RtESv295+FXZR29
         x/mxIgRAkeP3LbrUF+nLbLKDmMqyFrQaPeGhOu6st52MAusXRHpTsuTZEHcfIIFnOP1W
         IGIpfDw/v1T0hOpMEdZSrntHht9UTp75XQq4CvjoB2obAyQ3oIs1nfPazajOCycA23gH
         WkJnz5H+gAWT4qsN2W6O/6pCL8FQ2DCMJJTgpIshrzxMd5nu2ojjBGSXE0yCWAZlHxUP
         hRJw==
X-Gm-Message-State: APuU4Z8glwv12HLuwaub3AaT86Lls3kR687peyWCFGzXfb7WGL1f19hT
	C3w4bvXOEjR2Iqhj9iiSEh5rc80NhQyZoPp2RwXNs5BvM+Wr9JsD/pt2fngXwuFuVxxPFcjRNEF
	3DCxt
X-Gm-Gg: AZFdTZfhVCfpvBei0CxzyCFifOMhFTW3vY4lhswSiBL4DaeAzVovSEsWwJa73OWwLLh
	E5aFes7poLtYZCc9WlDuHCFDLqUpjHDD0CLQOSJ9HFhn8AqEb9+70itnIcsHP6FKe2iYC9BB/uJ
	Vr/4RqyV5lFraFog5Sk1ov6K6XhFI4o3myomEV8VBClHY/NNwKsA/zxZZlQa7W+TXDjy821CoQ8
	k6nZGImXtq0FUXnnanvDha0sT9lVeTOBtv9D3NyoOouq2ZlgpUw26iBHB8Ky/4fMReHrcYaQkki
	Phath4b0QJ/ApKm7vM0dvXimd5OJnCuUlI6opus86GIc5+kmx2vA3fB/4fasxJ2QIMooeRbcHNr
	ylpke5iZGdNM6Ws7nNOOIhC+EweTMMLb+UsLGphYXB3Bq9vTcy6u4x+LqDWg7pzVYQRzBB3IHlB
	oZ73M+XXXOChirimWN82rA1o39urxtQGTq2G029o0GpsfX37BHDcN9rILAD44xzT8Ty9jKOTbqk
	RxCQqvMrcwXNMmHRZAZBy166bRxj5feodkX7wCQA3QknB+G5DmRe7XIqKBdDDdvthV7qRxAwv5k
	97B4SzoHEmaHXVMJYB81u/D6SW8e
X-Received: by 2002:a05:701b:2704:b0:185:b157:f271 with SMTP id a92af1059eb24-1b5d70f698dmr8850843c88.23.1796623008366;
        Sun, 06 Dec 2026 21:56:48 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm31701272c88.13.2026.12.06.21.56.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:56:47 -0800 (PST)
Date: Mon, 7 Dec 2026 11:26:45 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev,
	linux-gpio@vger.kernel.org, Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH] pinctrl: spear: replace GPLv2 license headers with
 SPDX-License-Identifier
Message-ID: <axZKnccvZVpDKFZ_@vireshk-B250M-D3H>
References: <20261206214649.216303-1-enelsonmoore@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206214649.216303-1-enelsonmoore@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_215650_471616_550FDC51 
X-CRM114-Status: UNSURE (   9.35  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 06-12-26, 13:46, Ethan Nelson-Moore wrote:
> Many files in drivers/pinctrl/spear contain GPLv2 boilerplate text in
> their header comments. Replace this text with SPDX-License-Identifier
> comments.
> 
> These changes were largely scripted.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>  drivers/pinctrl/spear/pinctrl-plgpio.c    | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear.c     | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear.h     | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear1310.c | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear1340.c | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear300.c  | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear310.c  | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear320.c  | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear3xx.c  | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear3xx.h  | 5 +----
>  10 files changed, 10 insertions(+), 40 deletions(-)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh

