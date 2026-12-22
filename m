Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E756606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 16:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JuwAgQfM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c4T+rdld
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:References:In-Reply-To:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=; b=JuwAgQfMdTjNMgOroKb9EWOL7l
	eMa7CkoJuhUmzxmCnHBGSrFaspHR6DB8tzBASm3conkR7V5VGn+5gA05l/oL7tNAz/VmejDWgV24z
	h5UY7X5qr1ppCpXySbureXErxWb3OFWHPjUX2VJJLHYRDve4QhWQ9qiWfuqafNrKqY+VpCmw+kLcZ
	i0ZNvTNFrAmj7BX8cYEWe4Y0SZAVboUO1txo5NGyggSR9yCkoExiNs+aIz1o1VOGDFQmhg/ut1umY
	MIJAfyGzS6/Nwwn/pj9aiqe05znTML4Xh/2x8X/Ai8wgxXdpF1nU8uq3xDtmPBhgPyy9kdenRpOFt
	hYUuOLvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2RW-0000000B0WX-04n6;
	Tue, 22 Dec 2026 16:10:26 +0000
Received: from mail-oa2-x08.google.com ([2607:f8b0:4864:30::8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2RF-0000000B0OV-24MP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 16:10:10 +0000
Received: by mail-oa2-x08.google.com with SMTP id 586e51a60fabf-515f81158b5so373232fac.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 08:10:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955808; cv=none;
        d=google.com; s=arc-20260327;
        b=dP6HhDxz2uDV/zNXgj1QpULow6tiBv7dxQ9L9gZWw3VX/hxhWpWENCGlYP2z9KzWfL
         FmU86JQhCkaWlLbU59dRGmRCRNrWeZoV4H3dAIN0HBpl2BNQTIhHorqz6FCcjwT/Cfjr
         poUfO3uWEKgaayfnDZNASZIA+Bswt+KohG5C/VklBbnXIQOpzyS4FmmsnbRRd61aL2Bi
         bclgdcTcaK8CSQIQoeKOYYoVrnijmBHnnm46DO9TJcE+IkNIfZFfTWC0jnJHTzICoGS+
         zzv2mH0rn87yVp/r5h5O5Fm119GUqiSpSV9pmWDoDNeRg2P471DY5CruuHx0KSuIf51t
         kBHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=;
        fh=QIMqPnrtEcZSeVIQZS19TNorGQzWdMyCXDdbJymxlIg=;
        b=PCmafzezUm4ch2fxWFhdg2kLmLmUVQGL0CXgAQSKT+M9DpqmPHhT5lNlOoKMnqy4rv
         r3nNdgy5Qvd+huOSbWbuX3NIrETCxaGBLBKcctBGaQBLsSMCqahihgF9lS3wHZ5kQfVf
         auqDqObL/wY38LczdcBW5cw65f0jqA/TVnxMxgk5PBXHgtnOWlST3pMkdxPkwL3Bi9eR
         QsTRVPe9eNR48IuIwwNHOgViSrWNFXcfWez+YQR8oviNWByl99aow8MfuExW1RAk/DZH
         /H0Oh34O+ZHHGxdw4j4BpbthZhDrUjVOpjwtHRsj85TeG7avP8kDVGcuIOR+9+bkCMAT
         uklw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955808; x=1798560608; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=;
        b=c4T+rdld+DmJgPTkJKIMGAXKIBDHgke+W0HcOXt3A/UImPov//OfwxAZMC0/UjyWAV
         h92ldc7z5QP27bwrwJv/j3tGmEDcK9yLzi0h3vMegQMrzsNs+N3mebyRC/U0y8mHaHnG
         W0Ma+SiA8WX1VCo9rvcQkklYr+OWyd+03x5rvwoUFp2EogGxlkV2KWFXQdeQ/ZvU/SSL
         s6+seqsnQNGK8GaD+WvtJAGhTZ3Ys95SDtjF4J06XUr8ytS8xHjDLsM01HE2dpWE1nWf
         SnZ7ZH9dYpJQGYEQxcHS/4PIQZ7O26oxnlhlF1b4syjQR9rdgH3rSi8QzojxkKkm+reV
         DjeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955808; x=1798560608;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=;
        b=yeezi6PPtdVZ53i1MjQHn0O9GsrrXfNkWvTT9+lzzrJ0FsXzE7mDvID/6HCdzxTl60
         LZCTWrtPwMAZCcrd2c6TAG9PfO4eOHHgFMKSAD6iO1U4v74cAJh3IO42bYO21za1/Jkk
         JBh6EOut3+Mdd3zmIO1DyF0DYU1dZ87yndide+CHJMjCCUFdyiEWVPg064/q2KlbF0bZ
         KvXHfRZY4qA4bx6GmPmd9GdRGyUd5yAMB5uLDSMqQB46Lk20gwPaUfdyd5gCJ+jd5Ota
         XAKP9NgViCMfsvUJqztzU3KiO0kXZlKcJGoFDOtbO2mnI3C75lUTMS6tPEbgcOSmIpGc
         acFQ==
X-Forwarded-Encrypted: i=1; AL+hErHycsrFDGM+Eu96J/4ibGa3mSG3wg6JBAs3TKEjl5aLxGGgC+68GrMB/3LO4MAwNGofIr4NONKspax+lk/anbXy@lists.infradead.org
X-Gm-Message-State: AB4q+uE/mQ6DKF7RgVVqUHtahCEqS+CGY1JpvJQM7C6DNDgV+2FFlm0B
	EEEDaQkPplDzzbLdO+pPGlsVmX4yj/Xma+x+1vqeLe4PD6r3JRIdIcKv5fSJT9hVFjHFT10yvFr
	5V5gwKu9TD2tXG8NhNdhAeiXZvEq4KJY=
X-Gm-Gg: AZFdTZd3VvZ5tko/GQR9Xwk1VSJfjY1GBMfVvbHrJgiJxOQXPQj5B0txYWrn1bX4qJA
	uEFiMlsHk63lXEQFOBGgi81WFgDEjC616+yfhhVyox6pCPavmiV7bU5xTlhhonrMoawQxWlqFxX
	6UdZ/u6ffJcu4dnaUEUpBcEh4iSPCxKYlUxCO84f5/bICYF9rsVFmTl7YWJMQ5t9hpltWovBX9S
	t2k3yiNxVFFw3wQEdUzF8bdy5JQKE7wlIWt7KD7K8nHWjFoVuuRhA9iExCfLgpabaJz559Fb7RP
	Er2ZTfGBEqwJMO7ANF4O/X4wm83y+AQ8NNxCNe8b/W85zD5odjXkFwwAu9u+IQ7ooSbQb32Po6R
	Iou0QpuUKyxZzVBQpL1TDKBmBnS2KmV7anz+R5kBQaTqs/vJnH9Ge6Ib9
X-Received: by 2002:a05:6870:678d:b0:465:8554:94b7 with SMTP id
 586e51a60fabf-51a77afe564mr2766141fac.12.1797955808325; Tue, 22 Dec 2026
 08:10:08 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:10:07 -0800
In-Reply-To: <20261222-cherubic-artificial-cockatrice-0fe68d@quoll>
References: <20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com>
 <20261220-mfd-exynos-lpass-exynos7420-v1-1-76a3c0d303cf@gmail.com> <20261222-cherubic-artificial-cockatrice-0fe68d@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:10:07 -0800
X-Gm-Features: Aa3M54pqT2MYQu71AUrZSOzUYgEr6UxOFuHjea5L7AhQdeKuuIEp4B_5kMdZrvA
Message-ID: <CANiBRxfdok190dkt0ZrmMsUr8zNdOyij2x=znUvT6w8+pJrxFQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: mfd: samsung,exynos5433-lpass: Describe Exynos7420
To: krzk@kernel.org
Cc: robh@kernel.org, peter.griffin@linaro.org, lee@kernel.org, 
	krzk+dt@kernel.org, s.nawrocki@samsung.com, conor+dt@kernel.org, 
	mfd@lists.linux.dev, linux-samsung-soc@vger.kernel.org, 
	alim.akhtar@samsung.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_081009_547868_6FBCE6F3 
X-CRM114-Status: UNSURE (   6.96  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

> You miss PCLK (sfr0_ctrl)

The downstream Exynos7420 clock enum lists pclk_sfr0 (411) and
pclk_sfr1 (412) [1], while the downstream gate table only registers
ENABLE_PCLK_AUD bits 25 through 28 (uart, pcm, i2s and timer) and
omits both pclk_sfr0 and pclk_sfr1 [2]. I need to verify the
hardware gate bit for pclk_sfr0 before exposing it in clk-exynos7.c
and referencing sfr0_ctrl here.

> And DMAC looks like you merged DMA controller here.

Downstream exynos7420.dtsi [4] and lpass.c [3] list aclk_dmac and
aclk_sramc on the LPASS node and toggle them around the MEM, I2S and
DMA resets before disabling clk_dmac. In contrast, mainline
samsung,exynos5433-lpass.yaml puts CLK_ACLK_DMAC on the
dma-controller@11420000 child node as apb_pclk. I agree that putting
dmac on the LPASS parent node looks like merging the DMA controller
into it. I'll check whether dmac belongs solely on the
dma-controller child node and how the Exynos7420 reset path behaves
without it on the parent.

> Quite incomplete.

Agreed. I'll expand the Exynos7420 example with power-domains and
its child nodes (dma-controller, i2s and serial, matching
Exynos5433) before sending a v2.

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/drivers/clk/samsung/clk-exynos7420.c#L80
[2] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/drivers/clk/samsung/clk-exynos7420.c#L3320-L3332
[3] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/sound/soc/samsung/lpass.c#L634-L641
[4] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/arch/arm64/boot/dts/exynos7420.dtsi#L525-L550

Best regards,
Jiang Tianyou

