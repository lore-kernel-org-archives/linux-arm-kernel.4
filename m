Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A00C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 17:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q9cGbkwG;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DGSGFgDB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fJh9jPBYlV/kgku2zZOJJGQX6mKQWPTQUk0/WZTWVF8=; b=q9cGbkwGHFOEePQTjL5Tbwc/2G
	udREUGDcZUNxCG3slCm6J13Sxdk8oSkZD9JuRVHnxcNBWyZtc4cA4MhH8obKbVdY1CIKY7wDjQCN/
	G0RtcRUr4cj7uRDduH/Y/hCuuHpTHtbRuAdCE6uAs2KPXmCjojcIgd/a42gV12OD3kx+v5ARWVI2G
	VP++jIx+6whJ1L378IeFpoclOJxv/ZejNxSHgOSCUQcAcEyZ9FZ5hzgQxaXr8AkseYhw60Vb61g79
	B89CmDgzmC+NMaEbZ1t9tqCjIm7dnhdSc+07JKkUeijdUJzc73OnvUfZVJU1YmAuZXcs/aZMT+loy
	FQgG7q0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebPJ-00000003Ezk-27Si;
	Fri, 18 Dec 2026 17:06:13 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebPG-00000003Eyr-1rRo
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 17:06:12 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso3022215c88.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797613569; x=1798218369; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fJh9jPBYlV/kgku2zZOJJGQX6mKQWPTQUk0/WZTWVF8=;
        b=DGSGFgDBw6nWRVxziQfs7YhbB2D1b6vb5ByWmnNh2kdADCiIIoqPpyEDLm/ZFAwBbv
         bRpRhE35nGgiRER+Njdv/zwu12fWGZYu4WK8wbpz74vtLK3iXF5Y8o2RxmHa1rhXBELm
         fx/XIJZaIaMaWdLuBz+zeoHLTY42/YuOoMTKY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613569; x=1798218369;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fJh9jPBYlV/kgku2zZOJJGQX6mKQWPTQUk0/WZTWVF8=;
        b=YamX721b78nsdyzo0usbLN3VusZUFOCYwGWQ4rv0kC7ZZ41+M8I7U7Uf2h13IiW0iR
         gXDWEAVGp9tpFzzqWHHt2tIIDKA54MzjZEykIpykWvGX69VDygyl1si98xL7l/70grtU
         r0CBjlhz3J5EPhCcfyPWg9/MEi7cX3tpHDZvXwiq6ARbHdfcGl8RdfGAahZmeM4wb7uS
         cvSLkC012d/T7w2igxy6heW+F5ZZD8L+eboVVWDS5n24wsH2Aq81u2ZEPGJnyb9pv0lO
         GEYH53S3HY4nVE2d/n66fx5ty6zJ5ZHX/fwOaGf04QUZF2b3u1ztkZ4V1i7p4TDS1UaQ
         p9Ng==
X-Forwarded-Encrypted: i=1; AL+hErH0mqgOilczHcZR/5hrTF1y0JozbwmwovHwlaIGXybjfM5Te3c+s8ZRtQv89a/wBN/D4roaL/koG3qXg9jHtJOI@lists.infradead.org
X-Gm-Message-State: AB4q+uE+Mrxk79L2RRzIJj8le8KJINQKLqXgGrF9qCotuL5aKmHku0Ws
	MdYEAVY6l0v336Dmt/KLTwf35rt9PtfTFj52qK1qlbfi7kNpho/nA3DTrLlUeid23A==
X-Gm-Gg: AZFdTZfMFKOOkcav6pgW0Hdo00vPiI9Jhdwmhj83HM0pDoz0Yy1WUOYmnCIaDjFPDGH
	sCQTPsp5yeSIgUoHH1R+G1tMqUxuFnfoOOy7cCHE22ROFW9U1XNjekKi+RGeVyqwRFbAmdDl6er
	FoatR4nyyAKCXNoV1pwM13VXcevcb98yl4n5MnErgMgTOSJNg+RqW38LjYJC6kdyZ+hRW26s0CZ
	1UDw7e/sZjAeJFyWdUm1tGJ6kVwfugsw+r7jQz1UxxPJv6+Rwh3Euf+WuhvcqhJZ+xS+L8a7NQ5
	Ip/0ec0YkvNnT3orbv2Iu/CTTCPXn6AIfqkApC238jjAJ4SciW95xjwuckOQd/7rFRG8cOexM/h
	JqH54eKeeSfo2PJZWSD+ZbdEA/Cca2RxyHPb1N+QvJHgAvIAPqBgcmleeMXj0HZ1/6NuLbLriHP
	kOx/aiLSOZ5u7wdlnUtH6hkJ5qlfT/6G23kO3dVIhe5dnKW4gZ1I9qNxnEeJnOgK7xQCo/+lyyo
	ddF+BLT58gFx1sjIZO8NhCKfp/zFtcTly6DpuRK+wVWPZNahErN/GOvejmWd4qvWKkZwPanq/HJ
	TgFPdJ1JaQnU3sys2Qa0ICIzufWLJYP8MGEq96Jq6RKXmR0gW41hxZX+AXNB65l69zN2ResbZvZ
	O9D6dquKPcxA0bA==
X-Received: by 2002:a05:7023:c9d0:10b0:1bb:8e57:ef0d with SMTP id a92af1059eb24-1bc0a40ceb9mr6027305c88.8.1797613568977;
        Fri, 18 Dec 2026 09:06:08 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:e8a:679b:13ee:ac57])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1b7841bdb5csm27383161c88.9.2026.12.18.09.06.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:06:08 -0800 (PST)
Date: Fri, 18 Dec 2026 09:06:06 -0800
From: Brian Norris <briannorris@chromium.org>
To: =?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Douglas Anderson <dianders@chromium.org>,
	Juan Yescas <jyescas@google.com>, kernel-team@android.com,
	google-soc@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: add google-soc mailing list
Message-ID: <ayVn_tMn2vUQ8Z0C@google.com>
References: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_090610_518707_B849EA73 
X-CRM114-Status: GOOD (  19.80  )
X-Spam-Score: -3.0 (---)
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 03:46:45PM +0000, André Draszik wrote:
> A dedicated mailing list for Google Tensor SoC development is now
> available at google-soc@lists.linux.dev, archived at
> https://lore.kernel.org/google-soc.
> 
> Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
> alongside the existing lists.
> 
> Signed-off-by: André Draszik <andre.draszik@linaro.org>
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 08f70fe7acaa..409e4e1b0fe7 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -11595,6 +11595,7 @@ GOOGLE TENSOR SoC SUPPORT
>  M:	Peter Griffin <peter.griffin@linaro.org>
>  R:	André Draszik <andre.draszik@linaro.org>
>  R:	Tudor Ambarus <tudor.ambarus@linaro.org>
> +L:	google-soc@lists.linux.dev
>  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
>  L:	linux-samsung-soc@vger.kernel.org

Since we'll have two soc lists (Samsung and Google), does that mean it
doesn't really matter if Google SoC stuff all goes to both, even though
there's a pretty distinct line between "Tensor built on Samsung designs"
and "Tensor built on Google designs" SoCs (and therefore drivers, DTs,
etc)?

As a developer of "Google SoC" stuff, I don't care -- I probably want to
see both. But I wonder if a developer/maintainer of "Samsung SoC" stuff
would think differently about the non-Samsung-Tensor work.

Or maybe I'm thinking too hard. Information overload is the default, and
everyone always has to apply their own filtering (manual or automated)
regardless.

If we did care though, I suppose we'd want to split the MAINTAINERS
entries.

Brian

>  S:	Maintained
> 
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261218-google-soc-list-dd95a929a40f
> 
> Best regards,
> --  
> André Draszik <andre.draszik@linaro.org>
> 

