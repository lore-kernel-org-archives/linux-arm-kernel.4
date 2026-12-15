Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E3C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 15:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uKnJZyv2;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xszch0D6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sUmAUWVYMwe1u8jXVepX/4mriuBe48zPf11YCOdgb/s=; b=uKnJZyv2AUlWNISsRXcRc1ZXm1
	qG9eqxJY5h3QmapnxBXEu4Y7ogrWsUVFhbPCfWNm47hUBPxoGCc3xFRFTTY/ja2G3PVHUeHVIxDXD
	mTiWoCqAbQoRJfoirgo4cYimjLDqBixcpHTejyBY20euB4Hl0Szq7ajGHX9KSqV9KrmKuluYNltm/
	sQ7VPRtkghirZDGhb6pE9uUWj4nhQM1IyrTVrCtRVONtewBlXPW+W9N1ZUFb0WI1/w4Ad9vtyeT7N
	0wYOk+OHy+YOUiJX0MmqviXJ+jljtFqdQRPiGNkFTxEFKE8iamwqbeRD2c3lD2pLAbn6yPwHi704g
	3Ix0d7fQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUCZ-0000000Aypd-36HY;
	Tue, 15 Dec 2026 15:12:27 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUCW-0000000Ayol-2PN0
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 15:12:26 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f0464dd6b6so4420785ad.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 07:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797347544; x=1797952344; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sUmAUWVYMwe1u8jXVepX/4mriuBe48zPf11YCOdgb/s=;
        b=xszch0D6XEM4mhrnFhaBj7Klj2OPSDORsGOyUbaePNifXa/Sac1H0ei25+Xx7Xdtdr
         0n/P2gz4E+b9QUz4FMseB7qe1xgRehqJEApXgaYG7ZQmv+taEi24EFbJ3maga8BfdKiz
         aL8ifjJ6CQPL1WhuitCOou9S2tjUhxscTkYAUG587mejEfRlcwil1+Da66grUX7n0MDh
         U0Dhr60uHGUupwz5OdyIPH5iuvkDKal9ZKuNeK8AKfBRRj6e1Psx1MjUXC5/dbIq5etv
         +fKAFwmJd1wYo2WS990X/ZQZFVd+Xn7SRObpxM7oroM0Ude1c4jVubpfdEb1bNnm6Rax
         R/cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347544; x=1797952344;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sUmAUWVYMwe1u8jXVepX/4mriuBe48zPf11YCOdgb/s=;
        b=kDMRY7ov41wMEQyMLMjVsLC1GttMFb2TScHbxMTVx4dvlUwREFIA3B5+F2ViyhhSQe
         pJxcdA6C3krUv0RRQU2Fo1zWTTG+AZYl3X+w5++lryvqOhmr+YDATWp02o72aSstqGku
         ZfufaD+bYGdLF/Ra8hB5cijPNRwz06BFp1c1NncXa53UBA8uoBEPMJgCmiqPgYRqVi0u
         xScS9YtXoK1sD+OpkX9yB25cJ8ZjSjE9eGOWa72u8dvH6H4v7Cvbs9F9DKJd0dAAQSX3
         WE3E8oMjfCPDc1DmTf2C2na4ZeJiCYmIMBkTyDwFNTeMGDakPJ/o7RWIIjTIU+tU5Nqo
         q5nw==
X-Forwarded-Encrypted: i=1; AL+hErHLSRZXoBqt5MaJTvqMZzhAjCM5iRkBHH6yP0AbSr0MbZjDH3EcIrHSE3KSp+9LdUfO4HCGgY4HHaPM8Cv/+A+n@lists.infradead.org
X-Gm-Message-State: AB4q+uGYQwn9CV46BagWHUYEVf4sgvgj5zwcN/EHCvfnTS2PdeMFFtOT
	SqZBgTCgqgCDnAjpI/a4xey3UCLtwk0LisZ/BHhA5GUnXoxJ1F6ICdKlfF8Z8tjd76w=
X-Gm-Gg: AZFdTZe+9fsPHOmS9Dn7kShwDPWOFKNT7WCNV/81pr4l5nO4W9Wg8RkGY/eMFe3QeFa
	Q947Pb+2QJI7/qKvExYURIRJgty9ycucRYBOuXn+nAxPElqjQjUDyRCBs83+nUANvk2TF55U+57
	Yz1hR6p/g869dYHo+jgEhDtryysFdPunbEhgEBYUw10AdMs/kTjwImmpLLYHo2/EYzztkN+MGmq
	0JzA66LAIfS3ZR4Ok18blfEChqq9PdzAKGphcmunIa89qLwNYAq8CsM2ptKvIL7QvEoRimTK7lw
	8XhSdygomn7pfqWZXuSrNZk/57zCO8DTaYixyfawNjS827Ij8N/lPCp+C5cyolocaCzJ5cuLrb+
	zNtkdtRIlIthgeRCF4N6XU5uHhwB32e5W9aFTAOcJXohFoeyBtzLia2jcp5bQdaEckG0K803R03
	eA8N0iyKLT/mPZjUpCbEa0wO1rYovxfwvi13uGVxnxFD//qIXbXQg/lB9c08vkD9gEI7MhNVA0k
	//RTB68C0vXYYYuISCepm+O8+Hi9xYI5guUuIlGI7vIEdKV38jlp7uIGDwVRkcOBoVLbqFanK1+
	tfx7o4n+AnK3yX94bsq2lxDkWMFCsu7AVmr/5fIp42vzOWeVaEc/cQ==
X-Received: by 2002:a17:902:fd87:b0:2f0:e841:2e62 with SMTP id d9443c01a7336-2f4a93e1ff2mr87938975ad.56.1797347543493;
        Tue, 15 Dec 2026 07:12:23 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:a847:ecde:8aee:8e8c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56039sm21890785ad.27.2026.12.15.07.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:12:23 -0800 (PST)
Date: Tue, 15 Dec 2026 09:12:20 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v24 3/6] remoteproc: Introduce optional release_fw
 operation
Message-ID: <ayFY1I0Ot4Bik0sC@p14s>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
 <20261211-rproc_tee_v23-b4-v24-3-d447103b16aa@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-rproc_tee_v23-b4-v24-3-d447103b16aa@foss.st.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_071224_626362_20660DC2 
X-CRM114-Status: GOOD (  29.33  )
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I spent a fair amount of time looking at this set.  My comments will be
scattered over several patches, starting with this one.

On Fri, Dec 11, 2026 at 02:51:53PM +0100, Arnaud Pouliquen wrote:
> The release_fw operation allows releasing remote processor resources
> configured during rproc_parse_fw() and rproc_load_segments().
> For example, it can release carveouts mapped during these operations.
> 
> This operation is invoked in the following cases:
>  - When an error occurs during remote processor boot.
>  - When an error occurs during remote processor recovery start.
>  - After stopping the remote processor.
> 
> This operation is required for the remoteproc_tee implementation following
> a stop or upon encountering an error. Since the remoteproc image is loaded
> during resource table parsing, multiple failure scenarios may occur prior
> to remote processor startup, including issues with resource handling and
> carveout allocation.
> 
> Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
> 
> ---
> 
> Updates from version 18:
> - Rewrite rproc_ops::release_fw documentation
> - Improve commit message
> 
> Updates from version 16:
> - Removed the rproc:load_fw() ops introduced in previous version.
> - Removed duplicate calls to rproc_release_fw in rproc_fw_boot and rproc_boot.
> ---
>  drivers/remoteproc/remoteproc_core.c     | 6 ++++++
>  drivers/remoteproc/remoteproc_internal.h | 6 ++++++
>  include/linux/remoteproc.h               | 5 +++++
>  3 files changed, 17 insertions(+)
> 
> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
> index 49ea577cae81..390d68470c7c 100644
> --- a/drivers/remoteproc/remoteproc_core.c
> +++ b/drivers/remoteproc/remoteproc_core.c
> @@ -1869,6 +1869,8 @@ static int rproc_boot_recovery(struct rproc *rproc)
>  
>  	/* boot the remote processor up again */
>  	ret = rproc_start(rproc, firmware_p);
> +	if (ret)
> +		rproc_release_fw(rproc);
>  
>  	release_firmware(firmware_p);

Releasing the FW image on the secure side should be part of of
rproc_resource_cleanup() rather than peppered thoughout the code as it is
proposed here.

>  
> @@ -2020,6 +2022,8 @@ int rproc_boot(struct rproc *rproc)
>  		}
>  
>  		ret = rproc_fw_boot(rproc, firmware_p);
> +		if (ret)
> +			rproc_release_fw(rproc);
>  
>  		release_firmware(firmware_p);
>  	}
> @@ -2072,6 +2076,8 @@ static int __rproc_shutdown(struct rproc *rproc, bool force)
>  
>  	rproc_disable_iommu(rproc);
>  
> +	rproc_release_fw(rproc);
> +
>  	/* Free the copy of the resource table */
>  	kfree(rproc->cached_table);
>  	rproc->cached_table = NULL;
> diff --git a/drivers/remoteproc/remoteproc_internal.h b/drivers/remoteproc/remoteproc_internal.h
> index d587a3301811..fa6c43c72a4b 100644
> --- a/drivers/remoteproc/remoteproc_internal.h
> +++ b/drivers/remoteproc/remoteproc_internal.h
> @@ -275,4 +275,10 @@ bool rproc_u64_fit_in_size_t(u64 val)
>  	return val <= SIZE_MAX;
>  }
>  
> +static inline void rproc_release_fw(struct rproc *rproc)
> +{
> +	if (rproc->ops->release_fw)
> +		rproc->ops->release_fw(rproc);
> +}
> +
>  #endif /* REMOTEPROC_INTERNAL_H */
> diff --git a/include/linux/remoteproc.h b/include/linux/remoteproc.h
> index 80488b6077e1..7ecb5754a678 100644
> --- a/include/linux/remoteproc.h
> +++ b/include/linux/remoteproc.h
> @@ -93,6 +93,10 @@ enum rsc_handling_status {
>   * @panic:	optional callback to react to system panic, core will delay
>   *		panic at least the returned number of milliseconds
>   * @coredump:	  collect firmware dump after the subsystem is shutdown
> + * @release_fw:	Optional function to release resources allocated during
> + *		parse_fw() or load() operations. This function is called after
> + *		stopping the remote processor or in case of an error during the
> + *		boot or recovery sequence.
>   */
>  struct rproc_ops {
>  	int (*prepare)(struct rproc *rproc);
> @@ -118,6 +122,7 @@ struct rproc_ops {
>  	u64 (*get_boot_addr)(struct rproc *rproc, const struct firmware *fw);
>  	unsigned long (*panic)(struct rproc *rproc);
>  	void (*coredump)(struct rproc *rproc);
> +	void (*release_fw)(struct rproc *rproc);
>  };
>  
>  /**
> 
> -- 
> 2.43.0
> 

