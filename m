Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6D0606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wpd9gij8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4XS+MTS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3XiPv68pqToqa5Jqqp7wFiK+SNyMPwbroSERWz2xQdY=; b=Wpd9gij8KyPjJT
	fftvGvCYRMXENFMJDZufHG6dG/+Z9Ri+o4pbdhACtoZ7/XPSXewLnEncqyvBGqKFQIb5nCv7/5Uwc
	2gvHH6Gpw3DAhFeiuT+WAlw6Mxh93FVmiTlgb+ipF2TrLa4X9qdSPPFDuG0ky1nRk4JBUfn0qEx9l
	KRxhozKsnUCVu86Yh+mwzUoCYUUSYtLZepwudkUtz05DakSaAGTb1RFtjTiv/rK3Dl1XAOYTBXNxM
	KZW1xLWgBLsD7ywJns/IuRpGVsjjlanQIaXjD4poUHffXo1Q2ReYExmHDPpdlil1CJokq+zG+j9YY
	4Lr2svjGRP2JMN1FJ6Mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnOS-0000000DbSb-0zyE;
	Wed, 16 Dec 2026 11:42:00 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnOP-0000000DbRt-3aAs
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:41:59 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so860244a12.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797421317; x=1798026117; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3XiPv68pqToqa5Jqqp7wFiK+SNyMPwbroSERWz2xQdY=;
        b=u4XS+MTSzfZGy1KeEc3gIFhXp3cUEKNUDHl0m6PJNO6Lfa30RsPSV9yePLDixEupT6
         2kPlFLTOpqplOsoQHbd2gzj8L915azkwzCvDWLd1Uggiv8TDIIHOvuXuw6V459FCDj0N
         XT3xYlNorSRn1Q1g7JfVcmOsnarkEjItphksCRU8fckrOrHSY8j3e8BheFfzVigCI9or
         88K6KMC/3Sgk+Ad3kY0jf4xcJz3PYBku43uUfJ9qrzcpjFovz4QCDy4b1xfd4/oYtt/2
         y4bvq2D8gEd72reWxU2epzSU1j4/y5CQDcnT7SfdB3CKkWyctpu3duEdeC+z97BZzu/R
         tLRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421317; x=1798026117;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3XiPv68pqToqa5Jqqp7wFiK+SNyMPwbroSERWz2xQdY=;
        b=MwtjiWeUxguA1nkHjNoJlXGL9c/N/Egml53z2R2K8HII3s8tSo0vPjHprmzh0FKPEy
         l2K6uEhScFf1qMqGna5F7iM+8oOZWRT6Nxys3+PaUj/AQWVS09vHmpfSfXxM4ue0I0FJ
         lYj4L5n4u8rZbx7PkQQb4WXiB2i087Q2HQOcgxX2bClrPKC+CjwC57VK11q5q7IPRLG7
         dkVYKmoHL1QtWaK2TxvDMuk9jS0shCE9YCKxHQGdE3AJ1ddFonxwPt1tLhA0Jbn8tyZA
         KjSBuBI5F5luYxvp0q51w9I/icU4RzwDnPeiq20j5Yq4BiJu6D7F5xNjQGalhXv+uX4Z
         xYSQ==
X-Forwarded-Encrypted: i=1; AL+hErEM2toiQ+30PnVHnXrBM/OxmN86IX4W6UKz2B7coogKYGBYAOAVF0ZPvruN7JnQ03osiRR7EQrT2lMCtJWWwirC@lists.infradead.org
X-Gm-Message-State: AB4q+uGX9qgRZF4nEdhNSTVthsxBM9rPTNGBlKmg1iInJqU57fRwmOGm
	AXameNKmp89S/gBhOTd9WPu9fP07AFDJIeCaBpuFknxGG1CScTlbMsca
X-Gm-Gg: AZFdTZc3y+/M8dPEoyvLav2jYfsKzCuZQThWN2FN4ZYkh5+zTZF4En7gqK3uC3pP1MS
	2qPmuRTZk3v6oZb6BLctPepZbLZoABeSZXT0mMfZ1ohKeFebmZW+jqtrfZAlDcqtQQJbtWNLT5a
	K2JcIOnDvo0eSxLkByKPV2MXWh02HxRmaaKhmba7taCASqeq4vhJCnaHn/r1WM1ET/35BxroOVT
	mCzLbmLIPjSghFsGE7PswFDipMFiosL0DjgK+x1Jqhr8YrqkYpwcj9+16nYdl1OKi4ILUdCL3Dt
	rOARKBeb+QkgW8yz3KilaBITifuO5p7V20mT1ChxxpNcrzuh1VGj5iMws8ZlaJgz4itp2JGxsoM
	WAN71+EK7nGSZXYAbK041cO3Ln+/7J4AL1ivOy+Txj/yY2aUOhzEXkjocCfr1ySG1sgcaSVh78o
	aQhPbbVICOsdgsqqd+OXR6s77Un3Tn7dz12PrpeiHpJn0EDDR9avurNwIt75r4AonXiaitn6+hS
	fyMAowt2Ipha/qHUnEAscHraKadz/VpF172ha9QiawraV1eNKz4sFmuwlMsV+3kb0w5oCWqU7e3
	jfdaY/KGGU4EIMmHiN+XlgtrIXS05qfE2ITn+cgTJ1IYm1/+guTEmZvmYHl1mkIpxEwQRhFBRiV
	rV2CGDYfd1KTwqVXuXuUL18mSMSCkhUwc8FvOSmYP6XxF
X-Received: by 2002:a05:6a20:e290:b0:3f9:9114:8029 with SMTP id adf61e73a8af0-42831cd2ddbmr2200294637.90.1797421316207;
        Wed, 16 Dec 2026 03:41:56 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b60asm2530184a12.25.2026.12.16.03.41.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:41:55 -0800 (PST)
Message-ID: <8d07873c-d164-49f1-bac4-5c3a543e7bcd@gmail.com>
Date: Wed, 16 Dec 2026 18:41:49 +0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] crypto: sun8i-ce - enable hardware hash padding on H616
To: clabbe.montjoie@gmail.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, wens@kernel.org, jernej.skrabec@gmail.com,
 samuel@sholland.org
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-kernel-mentees@lists.linux.dev, shuah@kernel.org,
 skhan@linuxfoundation.org, me@brighamcampbell.com, jkoolstra@xs4all.nl
References: <20261209143912.241803-1-woradorn.laon@gmail.com>
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Content-Language: en-US
In-Reply-To: <20261209143912.241803-1-woradorn.laon@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_034157_957912_8FA4AEEC 
X-CRM114-Status: GOOD (  29.91  )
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

On 9/12/2569 BE 21:39, Woradorn Laodhanadhaworn wrote:
> Allwinner H616 crypto engine supports hardware hash padding, which avoids
> CPU software padding. This also allows the driver to utilize all MAX_SG (8)
> source scatterlist entries instead of MAX_SG - 1 (7).
> 
> Tested on Allwinner H616 with CONFIG_CRYPTO_SELFTESTS and DMA_API_DEBUG
> enabled.
> 
> Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
> ---
>  .../crypto/allwinner/sun8i-ce/sun8i-ce-core.c |  1 +
>  .../crypto/allwinner/sun8i-ce/sun8i-ce-hash.c | 92 +++++++++++++------
>  drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h  | 13 ++-
>  3 files changed, 75 insertions(+), 31 deletions(-)
> 
> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
> index 21762bd408e5..2e180479230e 100644
> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
> @@ -99,6 +99,7 @@ static const struct ce_variant ce_h616_variant = {
>  	.hash_t_dlen_in_bits = true,
>  	.trng_t_dlen_in_bytes = true,
>  	.needs_word_addresses = true,
> +	.hash_hardware_padding = true,
>  	.ce_clks = {
>  		{ "bus", 0, 200000000 },
>  		{ "mod", 300000000, 0 },
> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
> index d01594353d9a..08499d1a4acb 100644
> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
> @@ -201,8 +201,10 @@ static bool sun8i_ce_hash_need_fallback(struct ahash_request *areq)
>  	struct ahash_alg *alg = __crypto_ahash_alg(tfm->base.__crt_alg);
>  	struct sun8i_ce_alg_template *algt;
>  	struct scatterlist *sg;
> +	int max_sg;
>  
>  	algt = container_of(alg, struct sun8i_ce_alg_template, alg.hash.base);
> +	max_sg = algt->ce->variant->hash_hardware_padding ? MAX_SG : MAX_SG - 1;
>  
>  	if (areq->nbytes == 0) {
>  		if (IS_ENABLED(CONFIG_CRYPTO_DEV_SUN8I_CE_DEBUG))
> @@ -210,8 +212,8 @@ static bool sun8i_ce_hash_need_fallback(struct ahash_request *areq)
>  
>  		return true;
>  	}
> -	/* we need to reserve one SG for padding one */
> -	if (sg_nents_for_len(areq->src, areq->nbytes) > MAX_SG - 1) {
> +	/* Without hardware padding we need to reserve one SG for padding one */
> +	if (sg_nents_for_len(areq->src, areq->nbytes) > max_sg) {
>  		if (IS_ENABLED(CONFIG_CRYPTO_DEV_SUN8I_CE_DEBUG))
>  			algt->stat_fb_maxsg++;
>  
> @@ -326,9 +328,11 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
>  	u32 common;
>  	u64 byte_count;
>  	__le32 *bf;
> +	__le64 *total_length;
>  	int j, i, todo;
>  	u64 bs;
>  	int digestsize;
> +	bool hardware_padding;
>  
>  	algt = container_of(alg, struct sun8i_ce_alg_template, alg.hash.base);
>  	ce = algt->ce;
> @@ -341,6 +345,9 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
>  		digestsize = SHA512_DIGEST_SIZE;
>  
>  	bf = (__le32 *)rctx->pad;
> +	total_length = rctx->total_length;
> +
> +	hardware_padding = ce->variant->hash_hardware_padding;
>  
>  	if (IS_ENABLED(CONFIG_CRYPTO_DEV_SUN8I_CE_DEBUG))
>  		algt->stat_req++;
> @@ -352,6 +359,10 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
>  	cet->t_id = cpu_to_le32(rctx->flow);
>  	common = ce->variant->alg_hash[algt->ce_algo_id];
>  	common |= CE_COMM_INT;
> +
> +	if (hardware_padding)
> +		common |= CE_COMM_HASH_LAST;
> +
>  	cet->t_common_ctl = cpu_to_le32(common);
>  
>  	cet->t_sym_ctl = 0;
> @@ -392,34 +403,50 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
>  	byte_count = areq->nbytes;
>  	j = 0;
>  
> -	switch (algt->ce_algo_id) {
> -	case CE_ID_HASH_MD5:
> -		j = hash_pad(bf, 2 * bs, j, byte_count, true, bs);
> -		break;
> -	case CE_ID_HASH_SHA1:
> -	case CE_ID_HASH_SHA224:
> -	case CE_ID_HASH_SHA256:
> -		j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
> -		break;
> -	case CE_ID_HASH_SHA384:
> -	case CE_ID_HASH_SHA512:
> -		j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
> -		break;
> -	}
> -	if (!j) {
> -		err = -EINVAL;
> -		goto err_unmap_result;
> -	}
> +	if (hardware_padding) {
> +		total_length[0] = cpu_to_le64(byte_count << 3);
> +		total_length[1] = 0;
> +
> +		/* 64-bit length for 64-bytes blocks, 128-bit for 128-byte blocks */
> +		rctx->total_length_len = bs / 8;
> +		rctx->addr_total_length = dma_map_single(ce->dev, total_length,
> +			rctx->total_length_len, DMA_TO_DEVICE);
> +		if (dma_mapping_error(ce->dev, rctx->addr_total_length)) {
> +			dev_err(ce->dev, "DMA map total length\n");
> +			err = -EINVAL;
> +			goto err_unmap_result;
> +		}
> +		cet->t_key = desc_addr_val_le32(ce, rctx->addr_total_length);
> +	} else {
> +		switch (algt->ce_algo_id) {
> +		case CE_ID_HASH_MD5:
> +			j = hash_pad(bf, 2 * bs, j, byte_count, true, bs);
> +			break;
> +		case CE_ID_HASH_SHA1:
> +		case CE_ID_HASH_SHA224:
> +		case CE_ID_HASH_SHA256:
> +			j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
> +			break;
> +		case CE_ID_HASH_SHA384:
> +		case CE_ID_HASH_SHA512:
> +			j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
> +			break;
> +		}
> +		if (!j) {
> +			err = -EINVAL;
> +			goto err_unmap_result;
> +		}
>  
> -	rctx->pad_len = j * 4;
> -	rctx->addr_pad = dma_map_single(ce->dev, rctx->pad, rctx->pad_len,
> -					DMA_TO_DEVICE);
> -	cet->t_src[i].addr = desc_addr_val_le32(ce, rctx->addr_pad);
> -	cet->t_src[i].len = cpu_to_le32(j);
> -	if (dma_mapping_error(ce->dev, rctx->addr_pad)) {
> -		dev_err(ce->dev, "DMA error on padding SG\n");
> -		err = -EINVAL;
> -		goto err_unmap_result;
> +		rctx->pad_len = j * 4;
> +		rctx->addr_pad = dma_map_single(ce->dev, rctx->pad, rctx->pad_len,
> +						DMA_TO_DEVICE);
> +		cet->t_src[i].addr = desc_addr_val_le32(ce, rctx->addr_pad);
> +		cet->t_src[i].len = cpu_to_le32(j);
> +		if (dma_mapping_error(ce->dev, rctx->addr_pad)) {
> +			dev_err(ce->dev, "DMA error on padding SG\n");
> +			err = -EINVAL;
> +			goto err_unmap_result;
> +		}
>  	}
>  
>  	if (ce->variant->hash_t_dlen_in_bits)
> @@ -448,7 +475,12 @@ static void sun8i_ce_hash_unprepare(struct ahash_request *areq,
>  	struct sun8i_ce_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
>  	struct sun8i_ce_dev *ce = ctx->ce;
>  
> -	dma_unmap_single(ce->dev, rctx->addr_pad, rctx->pad_len, DMA_TO_DEVICE);
> +	if (ce->variant->hash_hardware_padding)
> +		dma_unmap_single(ce->dev, rctx->addr_total_length, rctx->total_length_len,
> +				DMA_TO_DEVICE);
> +	else
> +		dma_unmap_single(ce->dev, rctx->addr_pad, rctx->pad_len, DMA_TO_DEVICE);
> +
>  	dma_unmap_single(ce->dev, rctx->addr_res, rctx->result_len,
>  			 DMA_FROM_DEVICE);
>  	dma_unmap_sg(ce->dev, areq->src, rctx->nr_sgs, DMA_TO_DEVICE);
> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> index 468d99bf5bf6..60fdba963023 100644
> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> @@ -37,6 +37,7 @@
>  #define CE_ENCRYPTION		0
>  #define CE_DECRYPTION		BIT(8)
>  
> +#define CE_COMM_HASH_LAST	BIT(15)
>  #define CE_COMM_INT		BIT(31)
>  
>  /* ce_task symmetric */
> @@ -131,6 +132,7 @@ struct ce_clock {
>   *				bits or words
>   * @trng_t_dlen_in_bytes:	Does the request size for TRNG is in
>   *				bytes or words
> + * @hash_hardware_padding: Does the hardware support hash auto-padding
>   * @ce_clks:	list of clocks needed by this variant
>   * @esr:	The type of error register
>   * @trng:	The CE_ALG_XXX value for the TRNG
> @@ -143,6 +145,7 @@ struct ce_variant {
>  	bool hash_t_dlen_in_bits;
>  	bool trng_t_dlen_in_bytes;
>  	bool needs_word_addresses;
> +	bool hash_hardware_padding;
>  	struct ce_clock ce_clks[CE_MAX_CLOCKS];
>  	int esr;
>  	unsigned char trng;
> @@ -298,20 +301,28 @@ struct sun8i_ce_hash_tfm_ctx {
>   * @nr_sgs: number of entries in the source scatterlist
>   * @result_len: result length in bytes
>   * @pad_len: padding length in bytes
> + * @total_length_len: total length buffer size in bytes (8 or 16)
>   * @addr_res: DMA address of the result buffer, returned by dma_map_single()
>   * @addr_pad: DMA address of the padding buffer, returned by dma_map_single()
> + * @addr_total_length: DMA address of the total length buffer, returned by dma_map_single()
>   * @result: per-request result buffer
>   * @pad: per-request padding buffer (up to 2 blocks)
> + * @total_length: per-request message bit-length buffer for hardware padding
>   */
>  struct sun8i_ce_hash_reqctx {
>  	int flow;
>  	int nr_sgs;
>  	size_t result_len;
>  	size_t pad_len;
> +	size_t total_length_len;
>  	dma_addr_t addr_res;
>  	dma_addr_t addr_pad;
> +	dma_addr_t addr_total_length;
>  	u8 result[CE_MAX_HASH_DIGEST_SIZE] __aligned(CRYPTO_DMA_ALIGN);
> -	u8 pad[2 * CE_MAX_HASH_BLOCK_SIZE];
> +	union {
> +		u8 pad[2 * CE_MAX_HASH_BLOCK_SIZE];
> +		__le64 total_length[2];
> +	} __aligned(CRYPTO_DMA_ALIGN);
>  	struct ahash_request fallback_req; // keep at the end
>  };
>  

Please drop this patch. It is superseded by 
https://lore.kernel.org/linux-sunxi/20261216-hmac-v1-0-c8228105579b@gmail.com/T/#t

