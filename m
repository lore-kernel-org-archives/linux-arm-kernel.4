Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B538606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 08:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DRA3XP7L;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=l6xDgNbC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TEDABAXsb3MpQYsgw1N3Ett33CSXYR/ESrt7NvjWA1w=; b=DRA3XP7L3G/YEi
	WSPkjpqDGk3SO3JqYyOtwTh8b5EyJJfcJLNMS52H9A6GIkBGlF3fIhx3KT4P0bjcmGQpZTcKzIqDJ
	gPzObak/n9z+V8jQrK7gMo0caxEnvHWGZr19HAhtIjpqMjbVuw5JXjXxUTvfSOV2arqGauON6Mjb+
	2+CpNOTeMkWRtr5VnmeGqHrdWYvuINRlhfSAxHrzjKqixZ3dOgu4pokcyaF1E4wPPRRxTE/g3Z5CQ
	brRVciPtYqzYBDE4NIt6Pey3S9o2fiiSLlt/l7jHyyULjX+L257L1GF87hIWBX+By1IqC8WOyXzNP
	M/fLhHPa6pQccfbQ621A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqz5-00000008YxK-0KA1;
	Tue, 08 Dec 2026 08:55:39 +0000
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqz1-00000008Yv7-08FC
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 08:55:36 +0000
Received: by mail-yx1-xb135.google.com with SMTP id 956f58d0204a3-67db5e13b0cso4131724d50.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 00:55:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796720131; cv=none;
        d=google.com; s=arc-20260327;
        b=ntY8C50nR777+8jyFI1RKJ2gN2Reo8m/7OLQAZals40nyuxIZkV9rE/r0xkq3ZD1+n
         tRx9+17/q05p1ojpL1TJHJQnf/Qn9yE6jLOYfByG4A3UIOY9p07ZhyBk8bJRtvzjOHnw
         iuVFj3VVm5KVdY+q07Un8QbFPk+wFTGgGxpB+YoYzUdfnlVyTeR6AByTuHijhOPHp4a9
         HJ6ICYpzO3rCxl2R+T4SwLb//F3kB74s8GCBPfbasqYANKR43i/W6hw0dqW7NTxrlCc1
         Z6JSWCSSY0jt6LAnOO9ed47iV5Zm8sQSKDqdGtuybeZZ8PIiAfWB1jlfnv83R24dLklP
         Oqdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TEDABAXsb3MpQYsgw1N3Ett33CSXYR/ESrt7NvjWA1w=;
        fh=b5Xgc9qoKIxVMpMZiA/sW8P8ZD4QpTdkqSTFcnpr1wo=;
        b=sPqXXyL2kmtCdlMH1rRuXOimnNiTIE4cMg0tx+NGQEW5qteQQ1dDDOCEB0jy6ZiZdC
         s6x7y1PF1Umb/LZ5nAzWe1teO9EswkjApY491+IW2FqXzfzXlmv0tHU+/it22vVOjdTT
         6JCacZAckwRArAWUt3yF81hBEoOEQsErpAfS+4v+rZldgjVIWRBvZfJgEqW2bYyZSJsm
         U5AOgQ05fduZzzDbUhvy6M4nixize7drSpevkCEtUr1uYYG2Rsr0pivuRTv9rMI12Lbp
         x94Lhg4+Ewl08/G0FFk8XXpRNrSeJY7pIvzV6h7ZkHL21ffcP70BJXsu6fsJpb/CC+Qs
         jJDQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796720131; x=1797324931; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TEDABAXsb3MpQYsgw1N3Ett33CSXYR/ESrt7NvjWA1w=;
        b=l6xDgNbCkRJUA3Q0OzFNUntAfqKjZF0X1HWfn5gZTHzbJEy6hhf9Fb7wUgbPDZtEwb
         98NXqKnE3wew9Cy/1LLh0gXhm3CRCsqsM5c8Ck8ye7sK4ODNJguRZJqDjJJaADQpk2b2
         1V1s8ZxSUjg041+ACukgLI6yEpslEDGKzCLWU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720131; x=1797324931;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TEDABAXsb3MpQYsgw1N3Ett33CSXYR/ESrt7NvjWA1w=;
        b=SxNmlm/P9KZzjwWL9GhkZGrg4XkLqu7LE/TfqDl0GjcBijiSVEIqeHSUhIYUMO2+Tb
         5d8eNOpwMwx6B+gSE6BPWk/E3Zj3gmNytG1uSea/SDbRJd3ic2hYI+EDjwrMtemzs7iT
         V2Cvx4GJrLmkflFLQ3kCWcMUSZYf5dtdPGlHci2qtWtQzBPAjj8VRuC1l/MNOaEtbvl0
         5oXm6DtkGLfWaD0Dcgzt8GI7AjUae93xhfBVCzRJ/fh1nQZTaU/c7yfb6CJSXAhrNs6e
         e+yYq/00q/Tpym5cwE5KTMH6QTKabtssUPeMhTnQ6kdN3YoG/VNy+DLVBEqyYS4mLxW2
         RMwA==
X-Forwarded-Encrypted: i=1; AL+hErGbtNwFhtL7U/ZYJLvwXjgCXPEKdXF2OZr/TFSvvQo3x3x2rcn6a/DviSYFpbdtv47YPMtAOH/Oazvqe8VuSf5f@lists.infradead.org
X-Gm-Message-State: AB4q+uG0CB88B/UPJ7jiXNVV3jWDu593GmwoBV6WpE5KAJ/ztJuf6OH4
	FfOYbUHPwajKXdF2ZZqM4lR9lOtzR9YWkU4++kH2kGsENaXYHtqOPxxCod2WNGbZcvP37XjTOz/
	1bT9uBZmsLRTiZTZgeanX7xgd2zV+2Dxu/jUzN8Kb
X-Gm-Gg: AZFdTZcAA7znYc2KHDGm7tfLEKtSM9y9dw4r5KHVZAqYQFr7B91pgHa8qdMZDzq0SHE
	xqqrF5ccHMhOGvpqTiiTJ4rTzt1dbVE0wZvX+5D5kI5lOiwckuKoBdmJHTVT8UiQKD9kT8DVL8L
	6I1M3Sl99odiHbpLpPahaIER2kKaehovgb/rly+os6CqYuVV9w5KME97j8CcTIBuvAy9yx6t5uO
	hVkD26V/Bj9Zirtcibv/ZojBDPKpuLPby9xIQqehU1Q5XD70eONUvF6wfsDC1RR7jgGhGwNcwr8
	0hCIGJ+W/aJ3V0qlQ0m1LY3NsDuvEt+HLd/l7QphYKvX8Cd4IBIT8ksuEDYg1yGa8hi2kD8S0co
	78MSwC5JA6HZqNYFyXji5ZUlvO5BsjQaGr+IJvQ==
X-Received: by 2002:a05:690e:144b:b0:67d:bbf9:11d6 with SMTP id
 956f58d0204a3-67f7241ca97mr5192095d50.60.1796720130851; Tue, 08 Dec 2026
 00:55:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123072951.2239442-1-wenst@chromium.org>
In-Reply-To: <20261123072951.2239442-1-wenst@chromium.org>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Tue, 8 Dec 2026 17:55:20 +0900
X-Gm-Features: Aa3M54q_QuGNNzVMpoYRvTGb9DEhXBc5Wj1TVmmU2aZUdQrj-wdIJMQE3jVoJpk
Message-ID: <CAGXv+5H+RP6Q5p_e_eReLnqE54m_e0Zsw0sG5OrP7=YqRvp6=A@mail.gmail.com>
Subject: Re: [PATCH RESEND] drm/exynos/gem: Drop extra "0x" prefix in front of
 "%pad" format
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
	Kyungmin Park <kyungmin.park@samsung.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_005535_135025_5F65AA8E 
X-CRM114-Status: GOOD (  15.88  )
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Inki,

Ping?

On Mon, Nov 23, 2026 at 4:29=E2=80=AFPM Chen-Yu Tsai <wenst@chromium.org> w=
rote:
>
> The recent size_t format string fix for exynos DRM driver left the "0x"
> prefix in front of "%pad" format around. Since the pointer format output
> already provides "0x" prefix, this ends up adding an extra prefix.
>
> Drop the redundant "0x" prefix".
>
> Fixes: 3470274dca48 ("drm/exynos: fix size_t format string")
> Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> ---
>  drivers/gpu/drm/exynos/exynos_drm_gem.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/exynos/exynos_drm_gem.c b/drivers/gpu/drm/ex=
ynos/exynos_drm_gem.c
> index 0208c9259572..acb8def747de 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_gem.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_gem.c
> @@ -80,7 +80,7 @@ static void exynos_drm_free_buf(struct exynos_drm_gem *=
exynos_gem)
>                 return;
>         }
>
> -       DRM_DEV_DEBUG_KMS(dev->dev, "dma_addr(0x%pad), size(0x%zx)\n",
> +       DRM_DEV_DEBUG_KMS(dev->dev, "dma_addr(%pad), size(0x%zx)\n",
>                           &exynos_gem->dma_addr, exynos_gem->base.size);
>
>         dma_free_attrs(drm_dev_dma_dev(dev), exynos_gem->base.size, exyno=
s_gem->cookie,
> --
> 2.56.1.831.g720f3f5937-goog
>

