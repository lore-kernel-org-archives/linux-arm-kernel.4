Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCBC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 13:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GeJ8Q466;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZIUZBS+S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yQNUV0men8qbrLSDgoF2XW+T0sFvfcsiWKD+lTAAfsE=; b=GeJ8Q466RP39eJMmOqYBXa9ycY
	fQDF7Zc+TQrtdP6gzR8ku8NDZ8eTxi9M1l4iFfpyyUAt6OpwvU4kxfzFJXdUj0qWlT+uC/+W7Bxmh
	qTaDpDhSbOQRt76/j4y/U7423qoUyGErszVpAEIkDf4tGv6flaO5phIjKoB9iIBV3hdlvPDEtepdh
	++vyc1ijkcst3syMNw69RVUDyHUrcA/waETCLCMe4FluuP+DhIAvWWtQE5ohYwPE0tBkMHhL4vP5b
	qNgnRFb/9VcLIzZVHyWQfE07aHPeb6wWK5v/IxMqAs/7MvojuI/FHfWeVTaFNaDSGUPWxyQLa21ai
	Ei4i+XXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBu3-0000000GwNv-3DFF;
	Thu, 17 Dec 2026 13:52:15 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBu0-0000000GwND-3Wx1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 13:52:14 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so6671855e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 05:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797515529; x=1798120329; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yQNUV0men8qbrLSDgoF2XW+T0sFvfcsiWKD+lTAAfsE=;
        b=ZIUZBS+SQSj8ZKIRAIU2x3z+Ao2XzIIrgHv1bCya7vStCd1ZU3/Hy7dZj52yGMfyCL
         sMjFd3CXTVfrCY1sc5XcCoGEESD1++gltfKZgk84ZydtBBqxHY7RMoj7RYLsDOlnt9NK
         rpOAJYLPO+2NKwhASDdpidW1+4ZxtIpmXwDtwTUBgYr1fhSzroMWKqSDeM4iqd2fXRCc
         QxPNnlaivSY+ChJsR656aCrX/aFQ+rEAT8MsxPHzbTzqjiZQ6oJ8wdxU9BdDI+6agYub
         MkeqBWYD1SGeYDLcKX2K5Oq1+I7GqizdMCuFD5Ns0XmxtdNJPrjShaZPLa08v52EmCUZ
         PtPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515529; x=1798120329;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yQNUV0men8qbrLSDgoF2XW+T0sFvfcsiWKD+lTAAfsE=;
        b=CGE4eUoDCVvgx4wzCnGlvIbfD5WbZhJr84dfuZlTf8UoqroIsl1+z5mcIxNJZ/OqsZ
         RKKJroMWRBlB96AyZn6Jzgavym/QKsUf9rJEZpYmRVxbczkfTGSy98oeqnmfkBcSqJHJ
         Ele/8Baa9bcDoYslpnjOwRnEa1RibMd6oHbBYy/M05JKe/9MYMqGP1NthWMhd/daZcj7
         2Apkkh7Sl4fVMLITUTLh0vMrrT1kQw7oYhrCrIY6GUpEdKtGOxFBWGzzdCQxpHR7ktL5
         A7z0KRAVsMVRfGLEIm+GOXP44Jwn+WPsZIEVb/M8UqyT0bT7ISlBBJLdX7Ojp2k5SupC
         H1wA==
X-Forwarded-Encrypted: i=1; AL+hErFts2PF+BAiqw65SdMSPHcNBmcK8ThrNeWPD6Fgv/eUSHxI3kBWstaqVCMleeMdtSk0zWlKO7Q6lrGXeIXBC5l6@lists.infradead.org
X-Gm-Message-State: AB4q+uFgeC1UGNXHTW+ZJpl2h6PfIMFfHXRk90Y4Xak7YSvt4wWqjIUl
	v53Dhmnl+bsUo5zGkbEjDBTq/9BC8nwXAIm6oJlsUQhcWHmF4h6LRSRoQQQtooSSRw==
X-Gm-Gg: AZFdTZdFpR/+8APei5z2OdU+6Y7aNMAvKn9w9H7VQW4FKcbcek5/TRaaxoDoj60BDXe
	UBI5x2PRKKHTSKgyghciGTbKuklUdpp1XLXSzEu+0cpNXMNzKKbEbsf6x3Xu6mkztreOOnF6O0/
	a6AtcXZ3sttlJVP9pzH5brJlSxLWin0RPGrcGhxYzRQnplvTZKF6hJo8XHl3ni/cRaJdl9GISDK
	u9arBXBwDblzigXV6vOU2Vi3SktQhk2nCheNjDvsM1wipTAceewITysX/XTShaIix351Q3LfNIr
	SYmJk7kM+t6eYEgT1xSrb4DnnGwt9Dac/2A0QirpAjKfp3MFw5GGaTKslbQm7IziGRusDxpdL1P
	UxmCPwB6AObaEEcJFftd/qeXeAMGqzF30li1KKrEZBnghETcfUzuWaNAW6ssWwtSK6WhdTo8nLR
	/zGhAvfvPmxaOs35X0VDIX/K1T9en4Eu0Zi/G94Z6KErlab4VdviFWMXIA0mJwrTl0apqtLbC7H
	2JyNzt7+0fN1ivcPRlfJ68S+xGfsh9nUcO7i6Gixh3LVAtvz1Pk6kDjYnFYFLpYyKbkCAAjeenW
	X5/H5kkcYNM0SwVE+W6VrYjE0/vb076Ajv8Fa3gCidgy3Of+pg3acP6lh/UoD+H5IDt58xTJbBl
	YTowAcD5vNZKdIX/eYrVX+CERQsFju1E7xFvWUgnHAGvpgUqjvRx6yN3KnriHVvZn
X-Received: by 2002:a05:600c:1d02:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bd9e0b40b9mr30765195e9.8.1797515528846;
        Thu, 17 Dec 2026 05:52:08 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm218869765e9.14.2026.12.17.05.52.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:52:08 -0800 (PST)
Date: Thu, 17 Dec 2026 13:52:04 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Dan Carpenter <dan@pereq.eu>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev
Subject: Re: [PATCH] KVM: arm64: Accept a full size pKVM fixblock
Message-ID: <ayPpBO_f140W-WF3@google.com>
References: <20261217-arm64-pkvm-fixblock-exact-pmd-rejected-v1-1-1a8976c3322f@pereq.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-arm64-pkvm-fixblock-exact-pmd-rejected-v1-1-1a8976c3322f@pereq.eu>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_055212_983932_1441711B 
X-CRM114-Status: GOOD (  22.32  )
X-Spam-Score: -14.3 (--------------)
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
X-Spam-Status: No, score=-21.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 01:52:37PM +0300, Dan Carpenter wrote:
> We want to accept a given block if the offset and size are less than
> or equal to the max size.  This code only accepts for less than so
> change the < to <=.

This commit message doesn't really explain the actual issue. The existing check
skips a memblock whose end is PMD-aligned and whose size is less than 2 *
PMD_SIZE.

The found memory is only temporarily mapped and the loop would just pick another
memblock. There's no real world platform where this would entirely fail.

So for the correctness, sure... but probably without the "Fixes:" tag.

Reviewed-by: Vincent Donnefort <vdonnefort@google.com>

> 
> Fixes: c353fde17d8f ("KVM: arm64: np-guest CMOs with PMD_SIZE fixmap")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
> Note. I don't have a way to test pKVM so I haven't tested this on a
> live machine, only on a simulated environment.
> ---
>  arch/arm64/kvm/hyp/nvhe/mm.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/kvm/hyp/nvhe/mm.c b/arch/arm64/kvm/hyp/nvhe/mm.c
> index 83b74c5223c3..0833ff7e489b 100644
> --- a/arch/arm64/kvm/hyp/nvhe/mm.c
> +++ b/arch/arm64/kvm/hyp/nvhe/mm.c
> @@ -412,7 +412,7 @@ static int create_fixblock(void)
>  	/* Find a RAM phys address, PMD aligned */
>  	for (i = 0; i < hyp_memblock_nr; i++) {
>  		phys = ALIGN(hyp_memory[i].base, PMD_SIZE);
> -		if (phys + PMD_SIZE < (hyp_memory[i].base + hyp_memory[i].size))
> +		if (phys + PMD_SIZE <= (hyp_memory[i].base + hyp_memory[i].size))
>  			break;
>  	}
>  
> 
> ---
> base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
> change-id: 20261217-arm64-pkvm-fixblock-exact-pmd-rejected-038cc77c3f3b
> 
> Best regards,
> --  
> Dan Carpenter <dan@pereq.eu>
> 

