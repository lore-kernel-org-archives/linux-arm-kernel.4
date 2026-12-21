Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A1D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 12:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XVVf6bnt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNzKj5B7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:Cc:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VZSQTUUq9PVR8Pk7A3Cv3/KRjRouPinkcxFnUjnREm4=; b=XVVf6bnt//9ThVouBMgISbJq9w
	Oa/JeSRtEozGHRJo5dNJGr6xsAzQE7mtU2L3u4/g2cK8bZnpuzyMQaBHRd39F5WEX6SNZAS3QLDAl
	MpN4lUOj5VBym3/nrk7SZPXQu/GPV+aCm3Q4nr+vKoMEUOmCbQy4WK1FmAJwuGt7/Ebi6sVExoGgW
	TvZN0XnFTLbw71AihWqViFxavbNy/MfUkUqbydmRqtlyNZQHz1moyA6/GJ7j/cLqqriTzl/W/VCLq
	m9HD0sRdF3BwmoHPIxyO3LW8yZOeP/lM65J5+bC0KsLY+xyUnLm700fBWFRNEbY5JBo4Hdn+vJMPD
	qgZYsDnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc47-00000007vV4-0Dcz;
	Mon, 21 Dec 2026 12:00:31 +0000
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc43-00000007vU8-2P27
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 12:00:29 +0000
Received: by mail-yx1-xb134.google.com with SMTP id 956f58d0204a3-681ead3b7d8so971352d50.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 04:00:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797854426; cv=none;
        d=google.com; s=arc-20260327;
        b=jmfPJChcyKDBl+YMK0XwLNOhgaNfoZNvqt+ujX0+bIDQazFdB1Lgbkn4jIcPvJbrbp
         uq2iy+GewImbod5ujExhRRHGBQNr/rw3Rg1W7kRqWuUCvmNQhM6Bj/4ktK4hgge2QPPR
         qpM9owSds2iL/jimn1MpyL+x89UFDLykEwQM8BmukO4QUqEGw7B/flycFfYS+ruSXC/3
         74KB+6xkaaoCERAkpbCd/O/p/iL9oCdxvfyK5H2KY5b4R9iCcwgCJJZ6m4owxC/9YASJ
         Mh4Ituu2TDFtWLvalJE89WPt+yMQozoy+9a7R/RQJtKG/sSLpVuQuMVjC1kPWEJ2d9qF
         WB7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=VZSQTUUq9PVR8Pk7A3Cv3/KRjRouPinkcxFnUjnREm4=;
        fh=QVGPQ0DZqtwUPkm/MF443DF0Q1ighPti6qcSk+NULvU=;
        b=jjyf6mOAzjWasaI8GueRtwiDSLH2LKdrAS0xmGJMIPo1wmHIOgf/h7NXxxJsUdEBDg
         fwhGUWdWqPjz6ZBTSTUHzPvFbcukJ4PxKYy9Qd3PFlGr+rXBzQULa3XAlLX7yYHZLOjS
         MsyyktV7Yjb3moQfT7/rM3SSbRtoUZo9jyOtO2+b/o8QTjN6FDxgRqERLMF6GGwZvBt0
         mBC8/vvqIcqM5dpo3m4cmtUypa21xx7xWTaOyDivSWqBMiHTag4CqZYLFOaRzNhmFi+9
         +y76EIKeXTJYOSgNSCctcdUKY+GMkXQB+HK6yZ9R/OZ7AWBo0D8mNzwtrUf0atsbw3Q2
         IrJg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854426; x=1798459226; darn=lists.infradead.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VZSQTUUq9PVR8Pk7A3Cv3/KRjRouPinkcxFnUjnREm4=;
        b=mNzKj5B7tq9Uz+EQzHBjQze0PYroGLLx3Avil4CJ8PQppBgh2HR0vmEJKlgWUZGu8T
         kky6sIDC1SaSOdvYsY8gttQgKQPKnXsmlAn7O4lwYhkQVhXnAZnhIlHDtvxHDu7W/jU6
         XAmRberI9GZYw8QdOk8Flou2/dwoMSAD9ZIFyBYFmA1P0fVtDhqECUAyEBwNDIUrIubv
         7BngILPzUPLtWFgrUIi+gJyRnxsZR0BIHIQRjUdtOO3OOepG9q0UIzEFdX+4lKPmFO25
         jd8zknbMzTQ9ep0hsboRtUxvLJcjnPMM+t1qs8S8wvU2lOHo+wmSmYwpe7jFq61lF8RF
         n87g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854426; x=1798459226;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VZSQTUUq9PVR8Pk7A3Cv3/KRjRouPinkcxFnUjnREm4=;
        b=G8TnmQpix7svJFrcNtxOC5Qk9evAXWBlMBnstSL0SZInKxCB7KHE5M5JpmPAPd+i9u
         4UYn0v5MTg8L51tqhf5Z7kRwym5YbOKgFHsL70T4VhKaFSZ1K/GjGQ6wUK0qoNRRMNMu
         zkbP+62PtzK5HJeFXRHgw+93DmzVMIWrzeR9+iXjH5QV+yHkGTh6+fOAqqxf2FVTPBZg
         bCHl831IBpRxQhnFK7bTPWKKfmdttC/TunDY/8Vk7RkfoTgGX0ZZnjVTjS039D8NYGoR
         wKA3WmXkVUedpmtxqP5K2x4OYhQwRtqn4YHwdmT8DgrwnxojEKDpkrUM/N9jmNYtIz4J
         aeQA==
X-Gm-Message-State: AB4q+uG1TYjrE4H42OL0dTRInI7QhdNHzP+RNTCiqx1sLiwdnPWpDhz5
	uEsMMSHfLDW46LDnH6s8DCh5EXebhBQNUmlyYVWRzk6Ilp8RpATnFXYiXcqsh+H01G4GkYOJH/4
	v/CrEjnwaKSQJpeLeETc7MRsfKIXAXPH9MSV6AwhNBg==
X-Gm-Gg: AZFdTZe886HfOU7J0tRqoz1/dQFCN/EPPGLPIT3kYyrJFYIwL/jAhOZKjkHF2EIHcia
	0oK878sXWdfhSHXyITd47Osekshn7498seXmskioumdKpmtYlwAltmXVDDD7FzGEWBvDU8UVMme
	dnCfw0yX8SIEnmSoILMlcK6WaWRvt6314MYSEgk3t5SIYP5/S7DU5fO5XDAO9Ohp0nfdQgYe7KO
	KdSwJR/bfAan7MTylxgETOz663dIqWAVCRaNnR+eJfILKrDozO53RLBuXYkdG+mw8yBCKlYwlH8
	CKjKFeKRi5DpKSEOYNuxtipACQqFofWhR/gfZt/j/Nc5fOJrIhRFh2BQsVd+UpdbI7wzwqTN21+
	lC7bZiAYgslESPxblwpOtYU9M1ltE2Iu31W1q67AFtl4Z7hPw7q/o/2kN
X-Received: by 2002:a05:690e:b83:b0:681:ebfd:28b5 with SMTP id
 956f58d0204a3-681ebfd2c23mr1088200d50.60.1797854426037; Mon, 21 Dec 2026
 04:00:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220153805.26011-1-davemadmaxxx@gmail.com> <bac3374e-e05f-4377-b957-ca425a739d82@collabora.com>
In-Reply-To: <bac3374e-e05f-4377-b957-ca425a739d82@collabora.com>
From: dave mad maxXx <davemadmaxxx@gmail.com>
Date: Mon, 21 Dec 2026 09:01:34 -0300
X-Gm-Features: Aa3M54pzfwYFzjmkvCHcDFHQ-WPxDFDTOqLqA7L5S8cHHPHdBq7cuw31pDbZPh8
Message-ID: <CADy8qZhmighhzdHnyKXJUO6DGKfqhViCAn0g80VwZ_dTiFJj-g@mail.gmail.com>
Subject: Re: [PATCH] ARM: mediatek: check ioremap() return value before writel()
To: linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_040028_522080_48C63CAD 
X-CRM114-Status: GOOD (  18.83  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

Fair point -- I actually received similar feedback on another early-boot
ioremap() patch. At init_time, if mapping a single fixed page fails the
system is already in bad shape anyway, and skipping GPT6 enablement could
leave the arch timer clocks gated without providing a safe recovery path.

Please drop this patch, and sorry for the noise.

Thanks,
David

On Mon, 21 Dec 2026 12:15:54 +0100, AngeloGioacchino Del Regno
<angelogioacchino.delregno@collabora.com> wrote:
> On 12/20/26 16:38, David Maximiliano Hermitte wrote:
> > In mediatek_timer_init(), if ioremap() fails and returns NULL,
> > writel(GPT_ENABLE, gpt_base) dereferences a NULL pointer.
> >
> > Warn and skip enabling GPT6 if ioremap() fails.
>
> How can that actually *really* happen?
>
> Cheers,
> Angelo
>
> >
> > Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> > ---
> >   arch/arm/mach-mediatek/mediatek.c | 3 +++
> >   1 file changed, 3 insertions(+)
> >
> > diff --git a/arch/arm/mach-mediatek/mediatek.c b/arch/arm/mach-mediatek/mediatek.c
> > index fd3a8834f..b3d22eb3b 100644
> > --- a/arch/arm/mach-mediatek/mediatek.c
> > +++ b/arch/arm/mach-mediatek/mediatek.c
> > @@ -26,12 +26,15 @@ static void __init mediatek_timer_init(void)
> >         of_machine_is_compatible("mediatek,mt8127")) {
> >             /* turn on GPT6 which ungates arch timer clocks */
> >             gpt_base = ioremap(GPT6_CON_MT65xx, 0x04);
> > +           if (WARN_ON(!gpt_base))
> > +                   goto out;
> >
> >             /* enable clock and set to free-run */
> >             writel(GPT_ENABLE, gpt_base);
> >             iounmap(gpt_base);
> >     }
> >
> > +out:
> >     of_clk_init(NULL);
> >     timer_probe();
> >   };

