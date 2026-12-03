Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC6D606A338
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MCBh2g4D;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rfpvHe63
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ANJvJeI54P6eayp9zekFHTYektDMiGDX1SdeqQys+lw=; b=MCBh2g4DcM3FMo
	1BrEwd0CccgE4iFhZ821OdeuwqCJanO/MsWOms+7bi7iInTe3CjQaZs8Bz0cQOb/56XJh77Q5DxGY
	roHk8uif4ZEwEGvlovBo5USDkMKsAY5MFWH0vhtiIA9ULSxEXBFwsZhYTZCXzwB5oLgCoNL7jaekh
	Z6izmS1/+KRvonfPwpDhRtVsvqPojqFADGBsnDeMC/dU4ICHmUO84pYdOJP97iOAeI9gd8C4L9INu
	Y1r14l10XTxi1nOmu9OkdckFlssAU5TaEyKSc4bDowi1FZIqXfwNCiFZvWicvdSm9sMrsKxiJmTzg
	OMxmLTCQOtsQy8fPqGxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAMi-0000000FOyM-3muu;
	Thu, 03 Dec 2026 17:13:04 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAMg-0000000FOwE-25N9
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:13:03 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E9B981477;
	Thu,  3 Dec 2026 09:12:55 -0800 (PST)
Received: from [10.57.33.131] (unknown [10.57.33.131])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 45ABA3F7D8;
	Thu,  3 Dec 2026 09:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796317978; bh=RkjaO2UTWu1YNSH1IsgbiDwLZ336lidtNRHyhsahsFQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=rfpvHe63PDVpWykRVly0F5EUQAvnv9GtHWMWMLOcolcT16naEmjgO8XapG8n7F/oj
	 jaG1xCjH7P/6rcd+fZhRspfFSNjQ9qS4IHpRHwZSiD7vqehgJYqnd0TfcWvkroN1d6
	 1OyyuTVmpnSl/PIkYvWu2TK6YT4Ce+JcoCv03sdo=
Message-ID: <d6e12a58-ddc4-40db-9037-6993bec6bd5a@arm.com>
Date: Thu, 3 Dec 2026 17:12:50 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom,coresight-tpdm: Allow
 arm,primecell-periphid
Content-Language: en-GB
To: Joonhoe Kim <26rote@gmail.com>, mike.leach@arm.com,
 james.clark@linaro.org, andersson@kernel.org, konradybcio@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 leo.yan@arm.com, jinlong.mao@oss.qualcomm.com, tao.zhang@oss.qualcomm.com,
 jie.gan@oss.qualcomm.com, jingyi.wang@oss.qualcomm.com, abelvesa@kernel.org,
 linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261203145953.1889-1-26rote@gmail.com>
 <20261203145953.1889-2-26rote@gmail.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261203145953.1889-2-26rote@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_091302_593623_9282CC81 
X-CRM114-Status: GOOD (  15.97  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rob, Krzystoff

On 03/12/2026 14:59, Joonhoe Kim wrote:
> On the Lenovo Y700 Gen 5 (TB323FU) with recent firmware, reading the
> CoreSight ID registers of the Kaanapali DCC TPDM hangs the bus. The AMBA
> bus reads them to match a driver unless arm,primecell-periphid gives
> the ID.
> 
> Allow the property. primecell.yaml is not referenced because this
> binding also covers qcom,coresight-static-tpdm, which is not an AMBA
> device; primecell.yaml still sets the property type for AMBA nodes.
> 
> Signed-off-by: Joonhoe Kim <26rote@gmail.com>
> ---
>   .../devicetree/bindings/arm/qcom,coresight-tpdm.yaml          | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml
> index c7301f1b28c13..7eb49815c26c6 100644
> --- a/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml
> +++ b/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml
> @@ -83,6 +83,10 @@ properties:
>       description:
>         Description of a coresight device.
>   
> +  arm,primecell-periphid:
> +    description:
> +      Fixed peripheral ID, for a TPDM whose ID registers cannot be read.
> +

Do we need such DT bindings changes ? This is indeed a documented 
property for AMBA (arm,primecell) and is used by the AMBA bus driver
alone. What is the recommendation ?

Suzuki

>     clocks:
>       maxItems: 1
>   


