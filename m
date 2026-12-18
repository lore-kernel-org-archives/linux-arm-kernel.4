Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2638D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 00:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QW0+9Xmz;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=n9NG52we
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x9ZdzkhkydtggFiNMIzDTHL7lZawBddvFEXdjmbneBE=; b=QW0+9XmzLb52EwWOfTO7Ldor8H
	ZyxnZdHING8YHiki72CqqZVnX8AbpLhFz8EiMzia6WK2yTmUrs2QzGh+8iUgop+5+FXaif+n/ES3q
	juK6WSoC5TtfEiUgNG30Huot78Aw6r+uacIN/M0hLEOg73Dnonek52k4EC15szo5VTxLS8ocorw5E
	tA53iN98ylPp1LbWGQdKxrf39PHmGtxj7vxyexfC9b+5xHE0tzPZkazEKBytFM6bee3lI6vOugUfv
	pDySXAlV5L7ONMGuwSDHJCTFsapH+cQSXibVxe9THfCl28xv+YIXSvclQcBLErbRggyV01B3QTDl/
	QZUySEMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeM1f-00000000s27-1gqX;
	Fri, 18 Dec 2026 00:40:47 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeM1Y-00000000s03-48hl
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 00:40:46 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b95681ea37so699701a91.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 16:40:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797554440; cv=none;
        d=google.com; s=arc-20260327;
        b=owG59UYg4lW75IWf7vMLzG4h0O5j9/6iOVZ4X38j3nWLWaMpppzKL/qE/GORttF/Xi
         Ay+R7U8isDSgxOk7ELPnnSkqlr6YR9jY9Ud9TS5BF9GjVCnYsrsWv3/D4kLX7tx98w4A
         4dVfFmmhIfuasamEhGuUzKloqvl9hBQ33VRl6cVC2i5Z7z/V3XymABKmrjUmiMKOwGl2
         c12II4jz2x2+33ut94QbrXK42h2CGoFyBC9/GygzDApKV8rsnh7eonsjZABPzyqtXAtR
         h7depgw2xtdcdH+26S1I6sbwBmdyBRtdJGalmIyUTcL9iMjS1Nzbc+C4Jew8F1NHeUw+
         O+Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=x9ZdzkhkydtggFiNMIzDTHL7lZawBddvFEXdjmbneBE=;
        fh=3D7shtGlcsdHBG3oUkitA/8OYZk8uSwnvlKxyW3PGi0=;
        b=O7GF77GfgQjBd7dnwxD6S7quMlujXkVgIqUPNanZCypknWGHL+O9/X+Muw65W43GUc
         +0rDytuNY/l2pcI79yFdqwFP7mATehTjdepL2emoSVi8ubkzhSXEge4bii614dK5ZU92
         Tm+e/2NX8gU8XnNNbaIANn1yKwsx3PoGKPOgXchj9gJ0ZfXUe52qwv07WFKCeFCgTAJ0
         U+18M6hIohlLCfzOsxu83BRTfbUs0nWYJ9mu8Wee58/XXFubDRHcQ/4qOeu7jVkr7IuY
         eSLL8HPg6SdYf/V4+35DvASkH9BOZk3c5x0t3abqjxVeFO1Be15JDRTJH4gXfMR8EyjH
         aF1Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797554440; x=1798159240; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9ZdzkhkydtggFiNMIzDTHL7lZawBddvFEXdjmbneBE=;
        b=n9NG52wekEFbx3Q66qGya0V6j85tYTCce+03BCZZNHozQpi53DBzTALkweKHGeGinY
         2gNU74W8/2IatuZTj43T6hXDSOJBDcFuGdDwg4qFyCv7vqcd8kdZ2OQUKOpiw8fqbZc6
         PzVFbpBfsr0j4inFWQtCN1cOFAOvycMHXwCbticLNAhyZkKp3tcnFX1PshIs4tMtHHOp
         gvrzVBAcTQJhTZBev1/bNA4157HZGH2pXKI7Go8DGCbPGvztcmoi6eAlCOXbHC/xHlsw
         XF1YakIKTkHcAbplZxTdtinF85yNX6YumjfsartTAz/RYtili99ij28MGAoN9wDNgeyZ
         kvUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554440; x=1798159240;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x9ZdzkhkydtggFiNMIzDTHL7lZawBddvFEXdjmbneBE=;
        b=CcfuES6Kr4/fLBykova54K6G/GUzaySozioRAUNt1/N2DSlkEEQP20WFKbydM5ES/h
         z49D1600v5qZWT4GKTjgh6QHj15b5BlmknBmrhTtqBWlwIW0fvEXszloVY4gU+Qei6gk
         lmTO3odsworLTVt3jRI+CxoYqaIfy+Vd/mwt2IHKdnTFGxzNQRMtlrTjEw9iZZTM7OSQ
         8/EosqKuTDHpwqq17KG+IoEFTm74INOwAD+c96vzsNlKKID5c650tEWU4aRwrpYU00KU
         R65Clk2xCu27BNByX43dfb6K7+/So6tJn0w8RBiOMhiLuYymclSczKZCxzosf+03JtMY
         Z+8A==
X-Forwarded-Encrypted: i=1; AL+hErHB60re7gR2CiRR6Cmys72WPX0nGiM+K545Zp5ShBICOZ3w6qXVbLregYzZyhZ2EKRsKKAXoNL7UD9K7XHTrZUT@lists.infradead.org
X-Gm-Message-State: AB4q+uGjpj146orpwgZ0pBEt40WqhfkVuk+9YIHSPffPI6XISMC7V5R9
	HDvhDHyGNeweJwjGNehTeRAOs/ZIaP2yXsVqIKSuCXuH+QucwP9/pkf4AqnwOGjXOiksqWf62sh
	9d7U+JXt9GpxrvcP6LNe73LCX0C+/5c9TkuMnXwTKkA==
X-Gm-Gg: AZFdTZdWkDsT5EnTnvRY6vvWziA9aYJsT81ZPzwDA0IczVJxY1kr9p8m3axHILlzhxK
	p4G74Rl3Ok2ZGpgXfyUQUkkg1eyPSG76aIlvT1IxdnyAflI5Jhy7+BEDGtMcYVJGBoL4Si4Qdta
	6/0Nsv1tqAIicMIGPKd6sZK/3hl/n744As5Z52/5dw11sjM7h/JlTMBEwnN+sa5mXG0JOq0c8qe
	yfWl8HNZ7sVLAeVhay1txRE+7xtwV8nPWiHmZYVc9vXDAehBbbXtQaFZvL/13lvVMGG+SHosXTg
	NKhQch75dpAOmW4s/AYNXZIXym3C64/sYk6TmkItIaFpLeoG7RQRp59qXWVTBbl2e4XC9lgUr4/
	PvGwCFlk1YocDqLqyAri3pRBZplSsLyt6TTIT02vE6BCi8JAwdTfwZLuxV5pZqoXUdsJBwkPlvh
	1iQQ==
X-Received: by 2002:a17:90b:4fc4:b0:3b9:47df:639 with SMTP id
 98e67ed59e1d1-3b97013dd36mr2915084a91.11.1797554439803; Thu, 17 Dec 2026
 16:40:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
 <20261217-mt8196-smmu-wrapper-v2-2-d96223b83c43@baylibre.com> <sashiko-outbox-276411@kernel.org>
In-Reply-To: <sashiko-outbox-276411@kernel.org>
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Fri, 18 Dec 2026 01:40:26 +0100
X-Gm-Features: Aa3M54oz9Yo8uJRnOc-nkGtDWV181SUz7P3eKDFwgq-rFRgd5zV_kQA_GK_DvO0
Message-ID: <CAFGrd9p8GNWs=-_5mZszRfm4QX_FrwQ9GAbQEDAPDOihAnOg=Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] irqchip: Add MediaTek SMMU wrapper driver
To: sashiko-bot@kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_164043_618740_0637DE00 
X-CRM114-Status: GOOD (  15.59  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, Dec 17 2026 at 23:49, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can the posted writel_relaxed() to MTK_SMMU_WP_IRQ_DIS in
> mtk_smmu_wp_irq_unmask() drop an early SMMU interrupt?
>
> wp->base is Device-nGnRE on arm64, so writes are posted relative to
> smmu->base.  arm_smmu_setup_irqs() unmasks the wrapper IRQ and immediately
> enables SMMU interrupts via arm_smmu_write_reg_sync(); if an interrupt
> arrives before the posted unmask lands, IRQ_DIS drops it before latching.

Right. The unmask done by request_irq() is followed by the IRQ_CTRL
write to the SMMU, which can reach the SMMU first, and a source that
fires while it is masked is lost. v3 reads IRQ_DIS back after the
write in irq_mask() and irq_unmask(), as the driver already does for
IRQ_ACK.

> [Severity: Medium]
> Should this fallback path also mask BIT(src) in MTK_SMMU_WP_IRQ_DIS before
> acknowledging the unmapped source?

No change here. The probe masks every source, and the core unmasks only
the sources that are requested, so a source without a mapping stays
masked and is never latched. It can only fire if IRQ_DIS is back at its
reset value after a power-off of the wrapper, which is the next point.

> [Severity: High]
> Will wrapper state be lost across system suspend when the required
> MT8196_POWER_DOMAIN_MM_INFRA1 power domain powers off?

This is known and stated in the cover letter. On the board I test with,
the boot firmware holds a vote that keeps MM_INFRA1 on, and the wrapper
and SMMU registers are unchanged after s2idle. If the domain did go
off, the SMMU would lose its configuration too: arm-smmu-v3 has no
suspend support yet, so restoring the wrapper alone would not bring the
interrupts back. For the same reason, runtime PM in the wrapper would
not let the domain go off while the SMMU in it has none.

A resume_noirq callback that restores the wrapper registers belongs
with the arm-smmu-v3 sleep support [1].

[1] https://lore.kernel.org/all/20260929034510.2023173-1-praan@google.com/

Thanks,
Alexandre

