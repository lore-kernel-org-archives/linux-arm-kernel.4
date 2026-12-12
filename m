Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEA1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=teFRbqbZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w/xSEq2G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=edT7oB4x9rpBedjL2Ew2/zcqpwkweHJtgBxKCEMmEp0=; b=teFRbqbZ3igCKY
	F88pURxusshQ8GHdIG0mye3SHq0HFvQ1I3zGKzC7bflkJ2tY/VloXzBcFEoJUsKQ3qiLO0jcgIxCv
	q923vVjwyXLc53d3f3+zZCS1ElMcV60ARciHx7sKCeq9vgPpyUHk+l3NfBzwB6nd7aqpYqiP4WOTd
	kxY/o+YntPpuLkSuR/DqmJ87VY2cyuo0+u+iT2hilNOY4pTkifXtfUwO/v9xKmgR8QZWke6dACoDT
	RW7nQ6Sxv4JImqQeK2JK+Nhj7KzFKti1CnjZdQH7g6BhcMp61ucKuQafeQU4Ws6dq0fRKc3vdpQVR
	atgfeiBXoMqIrv5dSr5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKC0-00000002pJW-06EE;
	Sat, 12 Dec 2026 10:19:04 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKBx-00000002pJB-15WK
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:19:02 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c5235be7be9so231258466b.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 02:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070739; x=1797675539; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edT7oB4x9rpBedjL2Ew2/zcqpwkweHJtgBxKCEMmEp0=;
        b=w/xSEq2GVO1cOlhF/LdIBcY/86g/tUDYHhKBIfeR8HsmIuUenunKPTxrRexw2Xghqn
         pbVpJiSBVAwZfR/tqYRAzkVNHsN5pTZnc5Ecs3prfADRttdCzlYWrl36BazXX/ojmheM
         qcMqOMrr4fJvc5Np36yrW/3RxmWwTv2S2Ogl2BVmUcDqiXyoWTV7JIfPiTDa1UyoLKgR
         0Ri7UUituFv1ed6dtweaJgDPBLtLpbFimt41O/8ntFqMNO5FJ8thpXUbo5KDrbhXsdfY
         lj6vq0m1eh1Lxi6Yw8v3K2GgLMbXJZjwmEWvawK8YgqIg9WCY8sYtxt9XdW4q/Rv+w1h
         tTpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070739; x=1797675539;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=edT7oB4x9rpBedjL2Ew2/zcqpwkweHJtgBxKCEMmEp0=;
        b=yHYBSRV55HYnHFg3YERe5iEogxT4gyyLJtDdjP15K/3wpwpDhenGLimbW0KPpcn++u
         rvMk8X/Lxjj7bm8PR3gyvjcxiN5/GpQu8cZOH0HOfVJ6Rfbbd1WgSExXXhYj2LV+BfiF
         BgftNUlmOA2batFrqvv4Uf15BS5sgEl+kWmhiOcpIXyrzMF6j1yxhI9AhGXW5TdHhcMD
         ThSiM5Ry4Oxe8/Y+zvxE1RHwI53Qi+UU1XyeV+2WFeu4H9vjR9XKj/M4xjB2tSNabKKC
         TqFxCFiCLokL6K6iBx/Z06GxNJAl5bepnTWedA4ixEdMvjHAH/e9FtU0m5i3+Oz4OEwh
         kwnw==
X-Forwarded-Encrypted: i=1; AL+hErE6jE6Y0SVML7/DdeqjpLGhVKEVtPMWFHFL8cVg5knSW2cTvobPrxpoHRRUN4E4LmLB2nMw2lAs0BYnhsJn5ZlB@lists.infradead.org
X-Gm-Message-State: APuU4Z8jtxRPHSdUVUM6Qn+5FeRAQAsbzNqzSwB/fJY88qv0TXdbXxJZ
	nRoI62cj+K3XKMeYTv/Fm2WF40vDF/Aq5PoZRq9nKYylSMRIsV5Ske/M
X-Gm-Gg: AZFdTZeQpiaF8oo4rx3mnPsy5uGRdJKIqsGF9c2cOYzJPW/ZbvaqYn7fHqw+nYATnj/
	iVWjmDXEQUvWKT6OAiw7Fo9cjeF/0zS6sSSf3cJW5y2Lsezuch8ff40cRExgFgP1H8ZgYhLLf32
	UdAYy8Tb66/ohbN5WWpeOcm+qZzrKI30jYYkgdPfbK/7PelQK8Cwdklo5p9oeQWJai5Mc6utMTI
	0a2NF8QDBl7enYV05HKDqzJZTcXvjFUyOpyHu9Peg5mRJc+cy4vmPO5ojZiO98X5IDyi+erQSNI
	8EI9GAfcYNVW9LuTIk4RT6Qw+WQlonlZbD0tnpVpTqH/Zh/pfSSwZ1qZrRtm0nj2dr1Y5gOKEpo
	KbJ8chdLQ3fE4RhLbzMSEjAjJ+JLdLbHzys1zyronbzsLP/uLhoU2su1a313ZiIU6DhpbI10742
	ZfAXbLUzHBqw4ijxE3myEQFgxHhICIzp/9U5QzY6WCc0r1xOUj7/VSIBrr7Jvx7TXww0asDPa56
	bR8lHKQt4QXEluxT/ih0UJN9GWMgRUO5NKQLS1zlqFdmXiGO9dhePVWTk78eb8cItEpAf7TnrUb
	3s7TLlG1ZCHgWeHUQN3ycudzTqsTwOh5g0zP1zygF8MjbY78Y8gw
X-Received: by 2002:a17:906:9c86:b0:c51:24eb:e5ed with SMTP id a640c23a62f3a-c55eddca0c7mr85755366b.42.1797070738305;
        Sat, 12 Dec 2026 02:18:58 -0800 (PST)
Received: from [192.168.15.130] (94-240-0-2.lukman.pl. [94.240.0.2])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d095085fsm180404066b.23.2026.12.12.02.18.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:18:57 -0800 (PST)
Message-ID: <2dbd8850-2917-4c7c-a368-9782ead5f5be@gmail.com>
Date: Sat, 12 Dec 2026 11:18:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] media: s5p-jpeg: reject zero-sized compose rectangle
To: Shirong Zhao <shxzhaosr@163.com>,
 Jacek Anaszewski <jacek.anaszewski@gmail.com>,
 Sylwester Nawrocki <s.nawrocki@samsung.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
References: <20261208011652.353-1-shxzhaosr@163.com>
Content-Language: en-US
From: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>
In-Reply-To: <20261208011652.353-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_021901_402049_309A5E5D 
X-CRM114-Status: GOOD (  17.22  )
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

exynos3250_jpeg_try_downscale() is called from s5p_jpeg_s_fmt().
Please make sure the latter never uses a zero-sized rectangle.
Perhaps there should be a per-3250 variant check right after the -EBUSY 
check. Then at exynos3250_jpeg_try_downscale() call site it is already 
known that -ERANGE won't happen. IMO it is important to check early to 
prevent any changes to the queue(s) state in an unsuccessful call.

Regards,

Andrzej

W dniu 8.12.2026 o 02:16, Shirong Zhao pisze:
> s5p_jpeg_s_selection() passes the userspace-supplied V4L2_SEL_TGT_COMPOSE
> rectangle straight to exynos3250_jpeg_try_downscale(), which immediately
> does
> 
> 	w_ratio = ctx->out_q.w / r->width;
> 	h_ratio = ctx->out_q.h / r->height;
> 
> A VIDIOC_S_SELECTION with a zero width or height therefore divides by
> zero in the kernel.  Nothing validates the rectangle before the divide.
> 
> Reject a zero-sized rectangle up front.
> 
> Fixes: 3246fdaa0ac2 ("[media] s5p-jpeg: Add support for Exynos3250 SoC")
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
> ---
> v2:
>   - Return -ERANGE instead of -EINVAL for an out-of-range rectangle, as
>     suggested by Andrzej Pietrasiewicz.
> 
>   drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
> index 7670cc7..2e8e13a 100644
> --- a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
> +++ b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
> @@ -1703,6 +1703,9 @@ static int exynos3250_jpeg_try_downscale(struct s5p_jpeg_ctx *ctx,
>   {
>   	int w_ratio, h_ratio, scale_factor, cur_ratio, i;
>   
> +	if (!r->width || !r->height)
> +		return -ERANGE;
> +
>   	w_ratio = ctx->out_q.w / r->width;
>   	h_ratio = ctx->out_q.h / r->height;
>   


