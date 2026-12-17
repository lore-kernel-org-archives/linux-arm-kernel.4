Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F03606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 08:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VBj982p3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJ3gpgPc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LCJAF93SS/Qbx3ZwDNtJlsVUmfLJnU1MWjSJDy5Lvww=; b=VBj982p3bN5E8q
	2KbmsxTxVezZ8FSPwK+0RYmiKDYWH6lPgiNpjUo2YuOv5WKpHdFqaGJNH0ieelf2gsGmcOg+uGws1
	U3ptJsBEU9JLJ2axnldNzfvcc/MxjiTellRQ6DaFMfszGUu3/rJZGFdukeA0xNfLrqyfe/d/UFtrN
	1AC4GbJKk/Y0o/ynpJK6r8d2POJpsg1CjEF8ovKR0NKIlCtaOMH8/iRGhcWZion/k9Du8uU9znxW7
	tQfjYMZ2XkQ99df406Lqh5xsUYNNFDn/TUeWobnY7XHGLy8a/FmBZ6SqTx9y3YaSLsXBT0GJwVBF9
	LmYvcNv084qjuL49D06Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6eg-0000000G2R6-2bBT;
	Thu, 17 Dec 2026 08:16:02 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6eD-0000000G2Jz-2JLO
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 08:15:37 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8e07f81c279so413154b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 00:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495332; x=1798100132; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCJAF93SS/Qbx3ZwDNtJlsVUmfLJnU1MWjSJDy5Lvww=;
        b=qJ3gpgPcPUUfHdu5/jzQcBfD+qzgqhpoChpSSOtnFz0OWojDce9W5pe1QrLSK3m9Kc
         9VDyPpBvNGhWKAMc/pQrY7uhg/hiU1HSmixQbO9F0ba/UgD0hg3jqOHiuKBDCGp882lU
         sfvbuLQ8fNo6wZ42+4CU37u/j5k52mwGDa2eCxRGaNJsjqfb8lNnmkJGdBH2i2vpeBv4
         XOThxgM7YEGKOBsZ2hYoGfenJLoUvPPN8M2s6qu89U4bi0vykYEEvNmQqYYdk+FWFLrS
         eCHF9ZeKIerBbQvoK2QkBZ0zmvV29hjrfKjUjJGfgBKkWRCm6XRBd9yYNaQs1VrZapLI
         eNHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495332; x=1798100132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LCJAF93SS/Qbx3ZwDNtJlsVUmfLJnU1MWjSJDy5Lvww=;
        b=ffXdoNQg2QcjTyYYSN88MgHE15nr1hgQYfoT9VtUtVNi0Y3eOpfcVBiU8NnYDBVHtT
         7DCOVZourbHFLLez46EVxUD11JR3hvLmk5fVE+q0l1FLpgyfk6KT+V03rTfb4AIX1Q1g
         vIqkU3HDbb5p9tkrSyt0IMGbfSmcF+/VVGw7Rp1oLNxmZxnREpmivzCsm0oXWpuPJTDM
         MX4zeSTP+Q/iPLl9h+XwN87yZQj09AqqJxLX9MdRtVhX37oYCazHQTinXRDtlaKtWKnR
         ouYekcVctIhaBPnlssZ5wn9V3BNlKzZ29dxgZFsoeqiHHXCklbRZxbBS2+jSWIjtpgxC
         CfFw==
X-Forwarded-Encrypted: i=1; AL+hErF42RTRfPq2Dg8mkLjVS4/1zZAkyNNUV6s322rstocq5PvrBi4IZXTTVX4ogu4Swp4r1YVpWg9nHUJJn1Q3hiKy@lists.infradead.org
X-Gm-Message-State: AB4q+uEuJ0pkrQYlC0v4+E332RUuMYBJboqckraOwE5JRyIHJr5c5r5j
	RA7JJpgUOLTAqoA1LKtQRMyEYD2o254UGSLfIjJ9JdfUzYspMFuw/dpE
X-Gm-Gg: AZFdTZfTWQa1gfJI7YYcSQtsdYyBm72hQ+0h6yDC4A9TeSzXrO7CNj3EbgJP/9cI1ve
	6ChZ5AUQtlzL2MdwgPVp+JxFP4Vnb2LOfjW4Mpk0lEZiGpSx3YPLZpWk2U04e9mHJRxSgpPXk0m
	gA4IQgeDxJdm4KDf39JvsGQ3FsKB+bLJ72lbCAChox1Q2WgTfbM/GQpAdixmw098lVYs8Js3Q3r
	fKXYlMUjSq/QvDZD0f9rFDiJr7GTkogDr6Hp8uTv818Ek8rtHWqRyNYxTNdd62PDQt1bg4meLnd
	4lfZtCK3u8A8Hvx92/trR3fRVxVHlgoY0AEmwiZt/FTNRMUJiUcwzfV6pvJt72zid33uKcG8sXS
	VafJSOeDiUxylrctZfoihHsaS5pK4IafhgAOcsBBlxpZx8MWV4KfUkwWVZUbbk7RvbK5RwykimR
	vx1YVy8FpEBWMahxVGnhy4ScHxi96vxEIbw6IwsAQM++Htco7DdZa/dGqMbjZVF/m086IiXZRbz
	I5tdnd0cx/VQhll2PWwqWXYD3aw413C4aaTIT+3E3veHDy3zf2JdTezgL531+QRxJMGH7M/6+7P
	7p/w6RYVvtWIG7UAADP+ZupF3HhmeP+ZYVQddOkW/CbUeupvLRH1KRUv4NvpDLz5MANq1zC3QAN
	vRAJ/VHDG+0Rs2jZ2OyE1yUV27ignbxnwIdtq15Fr0ay6NPxonZS2Bl+HlsYJzq+KtQ==
X-Received: by 2002:a17:90a:58f:b0:3b9:4632:5772 with SMTP id 98e67ed59e1d1-3b96fe3ad33mr651026a91.16.1797495332319;
        Thu, 17 Dec 2026 00:15:32 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm15257440a91.11.2026.12.17.00.15.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:15:31 -0800 (PST)
Message-ID: <d0a18e6a-f10a-442b-bf4f-fafd40d7e146@gmail.com>
Date: Thu, 17 Dec 2026 15:15:25 +0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] crypto: sun8i-ce - add hmac(sha1) and hmac(sha256)
 support on H6/H616
To: Eric Biggers <ebiggers@kernel.org>
Cc: Corentin Labbe <clabbe.montjoie@gmail.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, linux-crypto@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
 <20261216195526.GD2008@quark>
Content-Language: en-US
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
In-Reply-To: <20261216195526.GD2008@quark>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_001534_023296_4663F66D 
X-CRM114-Status: GOOD (  16.68  )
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2569 BE 02:55, Eric Biggers wrote:
> On Wed, Dec 16, 2026 at 06:34:24PM +0700, Woradorn Laodhanadhaworn wrote:
>> This series enables hardware-accelerated hmac(sha1) and hmac(sha256) on
>> Allwinner H6/H616 in the sun8i-ce Crypto Engine driver.
> 
> Has this been tested with any specific kernel feature, with benchmark
> results showing that it actually improves performance over the existing
> optimized CPU-based code?  In almost every case this style of offload
> driver has actually turned out to be slower, sometimes by a lot.
> 
> Also note that SHA-1 is very outdated and rarely used anymore.
> 
> - Eric

Thank you for the review and feedback.

I ran tcrypt (mode=400, klen=20/64/80) on H618 to compare 
hmac-sha1-sun8i-ce against hmac-sha1-lib and 
hmac-sha256-sun8i-ce against hmac-sha256-lib,
and as you expected, the hardware offload driver is slower across all
tested sizes.

I also ran tcrypt (mode=400) to compare hashes offload driver that already 
exist on sun8i-ce against CPU-based lib, sha*-sun8i-ce against sha*-lib, 
and as expected, the offload driver can't outperform CPU-based.

Given that, I'm curious about the longer term direction. Are we actively
trying to phase out this style of offload driver when it can't outperform
CPU-based code, and how should contributors think about existing hardware
crypto engine like sun8i-ce going forward?

Regarding this series.
- I agree that SHA-1 is outdated, so I'm dropping patch 3.
- Since hmac-sha256-sun8i-ce is slower than hmac-sha256-lib, I will drop 
patch 3 as well.
- However, I would like to keep patch 1 and 2, enable hardware padding,
as free up an extra sg entry is still useful improvement for hash that 
already supported by the driver.

If that sound reasonable, I will rework on patch 1-2 stand on their own
and send v2.

Best regards,
Woradorn

