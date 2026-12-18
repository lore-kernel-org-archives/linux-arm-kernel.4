Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536A1606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HMw7c1xA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyQM3rpF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HMZr1m3GlbcLByE5J/hVhsWH82SJVJPtg3xugaka0aA=; b=HMw7c1xAkP3z4i
	Yc3T+SX9GEmKaoqQ1W1eUMEbYLz2ovB8jp3XY8YGYM1VKOfqD9u50f7J6KfPVoKcdHS9rmnyeWBZB
	Y1gosGZz0aExufmtv0zd6gvhGOA8kePxxyimkcgrf2LBad1Z/AHvFmZcni2Rd6dGTsiid9A5Qgm//
	zWDo3fbuVghK6zIusKYTlCKzXTBgL1O1C+lR7p8btqnVwi8YG1lUWh1SVw/2VMqWM4eZXQC9GdhuI
	mXjDFYmh9nfW+9MVGUyVKI9duavTWA8y961g8XIGT+RrKmPB3HWHFqEViMpOOgOGuC18Tu2Pxg7/g
	FpN4ce3bxB98PTCdPiaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWYN-00000002IWK-2auR;
	Fri, 18 Dec 2026 11:55:15 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWYK-00000002IVb-3cNL
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:55:14 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c55ae474103so253059266b.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 03:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594911; x=1798199711; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HMZr1m3GlbcLByE5J/hVhsWH82SJVJPtg3xugaka0aA=;
        b=kyQM3rpFUBBzIc7UB8pz1bfciHh3ThVvAnJBcIoFacsS6Vx4iK7OyMB3G3NBYK/3zc
         nT/BQlU2XhYgpAwBsG3ZUOPs9NtUjmgctKr/XSNDGIGnLc9aaprAN6rJ1fhPx6CIEGi5
         tKRsMlrzFl/dDFYm7GA3vGzpxjhCepOmZOWbuxI07df1KF3L/yHKan6Rlhhjupx5sdkn
         jTYS4Xp9yhGXFb3/nM5fijKoRFpOOsVL+/ht3sGn41hXvltFowrl7Ljs/SIVEZ1YXRS/
         O84Bmup84QmjQ/X+Utb5gHx6v+gGQsLuAfvBqhRJRWrMmJMJEUtiIsM2y9cUbloBF/PF
         xx3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594911; x=1798199711;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HMZr1m3GlbcLByE5J/hVhsWH82SJVJPtg3xugaka0aA=;
        b=NmrAVwU7vh1G4hLslfhJ9j3AWviWvuPL3EzIvW8cSC1Hoj+F1+b9milqbZdHb0FtET
         Si8vjLvrXF/S6xMWaDZPIO4RXUAEw+947JLDVuprFUrRbqNXW3Ly+SXEHZvvbRN183kf
         ai0e20QknyT91yC2cxvTimNP3Nuo7uzZxhijULpMNPKY2OmkZOG1Yl/mfmG7/HAblRqC
         cV8qhGQtKnjnPEr1KPBxsNWdLm8hzEte6J0OfRgSHahrNR4DlXAMXh2zerIqseMiCE9e
         55gfcSNQb7eu/8+nnHMe0muoNlhx8ZeZrDBs8KFJY1xi5LoWswPieT127b2guYnvQmMz
         yvDQ==
X-Forwarded-Encrypted: i=1; AL+hErFhSH/Kh14HlxlBeYPX6roeeN6tMFScsTo7xmqdBeOZVqDCWEqQPNZXQpDo66j2eQRKhIvCoOPQ+g+M1WVrhyqg@lists.infradead.org
X-Gm-Message-State: AB4q+uH+kvJSyQEFuGr7FN9PgWzFRbExEaMgmdsPceYEqSVuFVX0XNhk
	SKe8XufZzhC8+HfIdAzW5Fk1nV/Y3bJwYZd81Ih2p1+nVzlcw5G0EgQK
X-Gm-Gg: AZFdTZfqKwzcLfzH7sLZULFBUve3MQ73Dx1tBeAlt4+bhL0BEEx2bOACUqIcu3O1liD
	BLmcsyd+uoKq8tIsw3v0nUs7YQS3gakMlvQmCkXp1+I9pi2gV6qLgBAdwNDXlV2/Kt9v6jR37Ti
	w991k9NmfT/Qfn3jCc8mOcTIxpbfrx2lx4rUYtDVOCJtRptKsvyF60Kq8aiL893v1Mg8FEWBIPD
	k6SKFARube/jie9ObtmogT3KIRV8tzvEtVw+vccHudno+28ZePxrvdpQIl5K6pomyb9MkyE+TID
	y/U/tGhFKUDtFXQ4fNmj4TMptHgPmPH2BP9dc2T8rJAD4FgRaSZoSuCgSd3C/jI5piUnn+cZbC9
	XaymqVn21TGBGlW6FYQ65/qVSHEcXFF/5X18G75V8ikeoAmBCKQC3vaE001D+V0ARDp3mUEFal5
	97UTESRV1PbW+qvuvXO/MNYFAaPc1hfYuTHPKjdXQdNVQ52rKR2hN4QDEesFPEG1eXxm8yqiVfV
	oyZ3rr8gbf38I2rBkYD7AFZWZeTT16IFkOoWs00aZQYopQHSQT5LAdkNjJl48mgYLH6nZhVEPjJ
	wN8hOvjyfLQJ3QzFYgY2nhFFYPEcB7jiYTB0XcS94V46IFSytIMY3ml3EseI1A==
X-Received: by 2002:a17:906:4fcb:b0:c55:90dd:4aae with SMTP id a640c23a62f3a-c56a3278da3mr361778566b.5.1797594910559;
        Fri, 18 Dec 2026 03:55:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567078191fsm260962366b.0.2026.12.18.03.55.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:55:10 -0800 (PST)
Message-ID: <31ed6eab-d237-4233-9fb4-5d7a3f2be71c@gmail.com>
Date: Fri, 18 Dec 2026 12:55:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/arm-smmu: Work around Qualcomm SMMU-500 TLBIVAL
 granule issue
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
 will@kernel.org, robin.murphy@arm.com
Cc: joro@8bytes.org, kees+treewide@kernel.org, gregkh@linuxfoundation.org,
 dakr@kernel.org, panchuang@vivo.com, prakash.gupta@oss.qualcomm.com,
 akaieurus@gmail.com, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261109222214.3988154-1-sibi.sankar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konradybcio@gmail.com>
In-Reply-To: <20261109222214.3988154-1-sibi.sankar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035512_931052_8C5649AC 
X-CRM114-Status: UNSURE (   8.97  )
X-CRM114-Notice: Please train this message.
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

On 11/9/26 11:22 PM, Sibi Sankar wrote:
> From: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
> 
> Qualcomm SMMU-500 has an issue with TLBIVA/TLBIVAL where only the
> base-page-size entry at the base IOVA is invalidated, leaving stale
> TLB entries for the rest of the range.

[...]

> +static const char * const qcom_smmu_500_tlbival_errata[] = {
> +	"qcom,eliza-smmu-500",
> +	"qcom,glymur-smmu-500",
> +	"qcom,hawi-smmu-500",
> +	"qcom,ipq9650-smmu-500",
> +	"qcom,kaanapali-smmu-500",
> +	"qcom,maili-smmu-500",
> +	"qcom,milos-smmu-500",
> +	"qcom,nord-smmu-500",
> +	"qcom,sdx75-smmu-500",
> +	"qcom,shikra-smmu-500",
> +	"qcom,sm8550-smmu-500",
> +	"qcom,sm8650-smmu-500",
> +	"qcom,sm8750-smmu-500",
> +	"qcom,x1e80100-smmu-500",
> +	NULL,
> +};

It's not inconceivable that this list is mightily incomplete and
finding out whether a device is affected is difficult, or at least
very non-obvious..

Is there a chance we should simply apply this workaround to all
qcom platforms?

Konrad

