Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD80606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zp2yJpoa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V7D1nk+D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VIo2Ty6x4CNnWYViEKt4jnkHPCzH8B4faWA/c/mc12w=; b=Zp2yJpoa1rX6df
	MWYa2DoIeDY7KlH+JvbdcB50XMZtHyAjUzRQ+uNvDZ/75CIlfsunMDDpW7c60E35H+YVGOc0RKYgT
	skEpt0LCp0XdwhH31K0a06fJxY7+6VoCKiZLvm7A9cFmMLgUR6tK9QjShUhSElhiotcCi0cCR5Sne
	QDxK0aEntFNaWhecAC0Z7ZsrzW59ka9Lz3Fjwx+3GQglpjNiwnpCoH/CWYB+x87/W3hSMYB07OWuI
	mcgZj9eBT5iyBH/SxOv1oQ5rymEoilUa5qurYrmq5BixgBNtlQ5Y9FCukp7SwX/fGu9E9p8vgbBMy
	5+I9U/z3hIH032uKKZRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnP9-0000000Dbgn-2NJo;
	Wed, 16 Dec 2026 11:42:43 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnOf-0000000DbVp-17K6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:42:14 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b931543721so1080939a91.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797421332; x=1798026132; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VIo2Ty6x4CNnWYViEKt4jnkHPCzH8B4faWA/c/mc12w=;
        b=V7D1nk+DitqQXX2mP/lBcineV5FRgj0irF1ZqQhZq9iuuQXMquUwK76hMovbKWkoFF
         qlWe7DM153UTNAWB2MgbX3JO56mFgnraCqnNaTdzilh27u6xEWlnExju4hOQnxn/oGe/
         K+yBAIL0jqH4S11DITAFdL2g/qnEody0EwEBPQyIhYaSIKyZM0YolFWgP8pKyEvBAjJ2
         B3MXJYAl94YEQKDTITA3MB4te8lSFYZMf05cWKgIcasmot8cb272wnp6Tb15lpdOORc4
         tIKvGHx2hxWZ7UYXo5sZvbuUQ9aCJKE1dtF95U6UMAbeTCBob0hUNYttHo/OOhJRAijO
         IIoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421332; x=1798026132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VIo2Ty6x4CNnWYViEKt4jnkHPCzH8B4faWA/c/mc12w=;
        b=Uy5Qp+HBcXpsDZINKg0mYu54PNUaliDR37vd7J80dgVYbLIuNtZKRKsZVx+LIG03f8
         5PYF9Fj50Fr/Jwn2ze/BCC1cx40TgQt+/SjKAyaLElI20JdJnVpJAo4d3SS+eybI6Qc8
         XJ9xMZg7FIF97usIm1XiWlThv3IUC5Oz86nkFAfcolQPAsk5heoUAkgTS4q7oBBIBS9E
         zEtyWIOPHCVmH78nF/B4T2DRafoVybf/eRsE4inrD/JHX+J623oLyOiDORP5DcxJ+C0F
         9wE/Z6sgxYAZ/DaCu7L2jLKMFeOcojGYSvGIkav3avka4oV7WkMUiKk3qaW5VK+mZGXu
         mWow==
X-Forwarded-Encrypted: i=1; AL+hErHmwRQhHiY3Mc3Nd4P3DFa+5RWcwsqXBKL20kL4vbP2ko5O0bNs4ZyR3VGpY+L/zPLeglQGRieLZmVJfNtbzsTy@lists.infradead.org
X-Gm-Message-State: AB4q+uHmGK3+SKyRqQOC+KkexVIJ9tLNuWzvjs4ozAOHFa2xuTnHBV0G
	QfjQdaGsRm71y97cjXwGxWcRdTfMsUIoWx5yiRQxrAibSoXIm9utBiXi
X-Gm-Gg: AZFdTZfaYBdw/ucZe1PjQI84ahxxkPo+ZRizvJDv7fy2PoxvlrdFC5q4fpVcKmm2LeD
	FmwDaF9gsrfWD+l5N7kmIYzHmgSE7u5KKFHI7QLx8+UKsVMZZ3wwNkY1TlSqFyc5ErYU3SgTVpD
	3S7U7mRHkr1oKg7IOud1MZh5QAgB9sY7ola/S5bT/TOlgGZKsSL6eWRMDyzsTPfcQ+rIt+UR6wV
	8YaoJt9diwSXDj9xP8bgSrxAg062hVRmrv/aLKJL1DwNv48GUPRE9TBARloZQXDq697sgDlO8VS
	njbVzoW7LmMFX/bS1DNCwjcmBKMvmKKYpWfJjWeKjq6EeSnEG1U2p13LrZFLcNOzOZ31qKxjkJ+
	HWzWnZ8aIfEPDgJf352q6D0zKw6wsEICQFeYwmx/zxHnQnFG3o+cyJCxplOan8gipdVroy6FW7P
	tkN+jUWvisBoAsu8Ruv4FwJdl1uF4RsTSwIDI7cocr9owD/nvzn/Bazf0W0KflfPxM2akI8FStG
	QubtZcqDNf1l4ipgcC9KoZIdi5SQxOQjdAzqpXsrA3beDLk0vcOBWYMyVeoSdzVI/bsGChHC90l
	+DkbOSl7pl2538eJa82gd/Ug0/WfBWBe00aztXJFJBW2swj7qbNqHsRtHlBwkb8G+qtgU08cCL3
	o00/svsakQTtLR6+prMHhZpB6Q7bbMXa8ouaoSsnYvow=
X-Received: by 2002:a17:90b:2544:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b94602e684mr2363446a91.18.1797421331924;
        Wed, 16 Dec 2026 03:42:11 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm9715067a91.3.2026.12.16.03.42.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:42:11 -0800 (PST)
Message-ID: <6e266823-66ea-4f9f-b6af-1c3cef0c36c2@gmail.com>
Date: Wed, 16 Dec 2026 18:42:06 +0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] crypto: sun8i-ce - fix comments for struct ce_variant
To: clabbe.montjoie@gmail.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, wens@kernel.org, jernej.skrabec@gmail.com,
 samuel@sholland.org
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-kernel-mentees@lists.linux.dev, shuah@kernel.org,
 skhan@linuxfoundation.org, me@brighamcampbell.com, jkoolstra@xs4all.nl
References: <20261209165942.245898-1-woradorn.laon@gmail.com>
Content-Language: en-US
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
In-Reply-To: <20261209165942.245898-1-woradorn.laon@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_034213_318779_9AC00F66 
X-CRM114-Status: GOOD (  16.78  )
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 9/12/2569 BE 23:59, Woradorn Laodhanadhaworn wrote:
> Update the document block for struct ce_variant to match the current
> struct definition.
> 
> Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
> ---
>  drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> index 468d99bf5bf6..2404f5c9b106 100644
> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> @@ -127,10 +127,11 @@ struct ce_clock {
>   * @op_mode:	list of supported block modes
>   * @cipher_t_dlen_in_bytes:	Does the request size for cipher is in
>   *				bytes or words
> - * @hash_t_dlen_in_bytes:	Does the request size for hash is in
> + * @hash_t_dlen_in_bits:	Does the request size for hash is in
>   *				bits or words
>   * @trng_t_dlen_in_bytes:	Does the request size for TRNG is in
>   *				bytes or words
> + * @needs_word_addresses:	Does the hardware use 34-bit addresses
>   * @ce_clks:	list of clocks needed by this variant
>   * @esr:	The type of error register
>   * @trng:	The CE_ALG_XXX value for the TRNG

Please drop this patch. It is superseded by 
https://lore.kernel.org/linux-sunxi/20261216-hmac-v1-0-c8228105579b@gmail.com/T/#t

