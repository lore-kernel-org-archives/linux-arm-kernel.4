Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE80606A684
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 11:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bxhWKshA;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dmvsNalT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OV9LVEnQoQWuYHX85D1Ml0kV+W+Pzu6UpBBcB4TglUQ=; b=bxhWKshAgYP8uODzjuqpxTduOU
	2jLPO08etNW/9RaW+U1khR2P9IXpmFTv4Zd1fVhq3rXHc/dBW8Kt2whCvK3o9yyxzEM5vQjxy+hbH
	G60tuY6pf+sbll+VFYBtV9VKFxjgjwHIyUfAtJMHrh0CKAxHH00JltxPZMomhXeYkuOeexjvOPVEW
	COy8WZtFm7vsfcy1pKobTnfL751MBnp4oRv4F9rU1CTFNdSLEsgUNKZu4Cg4HHzHqHaWjM97HdNTt
	ogdlXzPIX5S0YVaa4Pcc/Cs10jgaSTHqQEVjo9F59AQIj3bYl0jJr3xvY9uQ6ae9yY2zsJXEZTCa9
	gFrGzR8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQLU-0000000AI8s-2J0b;
	Tue, 15 Dec 2026 11:05:24 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQLR-0000000AI62-1eVV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 11:05:23 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f1a4443407so3286085ad.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 03:05:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797332720; cv=none;
        d=google.com; s=arc-20260327;
        b=rmq8ZEnxei6+dykIhyctOkX54Ttfsma+69LOME3V0idBsMP2h0RB5gdF429Ip7ayoU
         q8t3omCPXyqbucpolIWFAyoq0wcXgAHyIP9/qJE+JD3KtvP5ztzLxthnx4Es/UXnzzZy
         NXV+Qdx6NunF6RrqomcRs4TvTctiVslFO3lXcpewNRwej6z5ysaeM4i5TUsXcUdhmyX8
         M6RvzBye9jCdo57X0r2IBwFiuDGJmoHjXXyxL1MRS2Z0nS5jXR7YdEBn+JrxAK6Hcr5v
         YxQqvS2dGrWj7NNryy8fGo3IUxjMxqwn0G2iHVWHEsjsLi1R6gxWYga00ACr/SYd1IgN
         QweA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OV9LVEnQoQWuYHX85D1Ml0kV+W+Pzu6UpBBcB4TglUQ=;
        fh=kR8RV1D6Qx+Rgnb7XuSY6Ne8vaQZCetPAY6Cv+vJ9Hk=;
        b=idNdDlotaa7Q7oE3K1KAPz7ehetoP9fPb7UK8OKrhH2PJ2jpoRx98Q1a/3TTKAyw7a
         dLP3L38AAM6lcFIiGjM650QvIL4rS1+jw7zpArSy+yriiKvoHPSfkJic5gKa2tIqzxjl
         JpMofXz9nS9ItMqogFW1KOSivtzspvu14OFg31MUkdf7TcGlSfWY/DOBQZhEVENLctcb
         j1wjkEAlv9idIRzZduD8iFCg9Aaw7dGnlAQvZr5wL1UtVgnLRB2q6GpCG5rlgBb2LqJ/
         yoC5qpBGnfhmpPdBfb8hfTGUewloKhbOrO7WDK/hifMmQDkC/uwW4AFlba/mOumHv03B
         NNRQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797332720; x=1797937520; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OV9LVEnQoQWuYHX85D1Ml0kV+W+Pzu6UpBBcB4TglUQ=;
        b=dmvsNalT5p6dDN3/sgENpXZ7ZQNXkWJGYnEWnmMqmNuCqeNCUX3khbUe4fGu2JAEcd
         pvB/ZDkqIJuM5szPZzVKFO6QlxmndlIrrDOOnL8gky2B1BNheWlpLV9advL6FmfBq4Ww
         WIaoRmEt3CzF5VsUDQYurelTno80F+Vn/LHOBNvm9bMatxajoNtAJ7SPyuAhw+4xi/c8
         w9JyGLTeXu+49jOCSZpIP0jbZmWtpkmXQ3tpukJ8ZJ97lfnXPv5s9P8OrmnDwxJE7TfX
         ycuTt45/HvFztMGv6bUJI6tas95FE02RGHVlT0fsazTD7Xw4RHIwHKYpYfc2fWYW0slT
         urCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332720; x=1797937520;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OV9LVEnQoQWuYHX85D1Ml0kV+W+Pzu6UpBBcB4TglUQ=;
        b=V2RKD5hNiwMg7WaFFgihfQq6eyG8rQUK6fQUhjaExTkzSOn9T1z6a5unfdaOYUlZho
         t++U9K8eKMpz0RvlfeGkvVCy3FRb6N3okmreehKUmsU7b092eZNtwqmdXuUe4x6lIO4V
         FA73xUMYe2Igq/7ksXIigBOc47tmVf6VIekcB1tMRyKOdNRz0QQfmIgr1+NnkoYkLVM2
         ho4pnnNbBkw1NaFSqh8yu6kf5QIA2t8ZjVblpL//L4ejSes1/BQFnuPyb+1CSu7F63In
         QqpFf5bpZBK1ZIKHv+6hWPbPitkvu0yVhyfaKpP+l8fYd/hhek8en6Mk1SWW+it2PteS
         viZA==
X-Forwarded-Encrypted: i=1; AL+hErFpydNjRQcO4UbpFfdjXfrGijgKo7joIK7J95nheVd/rs3RHYcG+lImmwQuJGDlRK1UEZNfvH4nD6XvKIuUmhhw@lists.infradead.org
X-Gm-Message-State: AB4q+uG7vhEKSQzJxI6AM+69SqnJPvd2cvGZCgc45mrBsrpi/DZJFXqF
	BtYOkvXHV321KFYUmFG8KtgunRa4pmRSd0a3PVt1ct4F/3Jiz2th79FNWzvs5cZe9w8YhdEBIDo
	98b/4Rs1syY0TJLtVt0ZXyjgoMAazaCMM1i2gLulZWA==
X-Gm-Gg: AZFdTZfpSOi/lZjc1tRQ84LbVh2Jh2pX4w+YjExFH852G84VKU8tzevCvzLWAXmvQHS
	y3yAwICiGlH6BsxB1Kd/O2Qcqq4HWI/OrYN6FykRbxx3srVzzC8BdYvAUXBE98SyNio6sIew23q
	XwmpguEcfJpulrn1d04AuO/5o6xYogxX7HkRmYDSQTQVVVryBg/Jl+mDE8U5YKbxpf9YZLFbyDU
	PX/OHYFiZVowxsxElm9ENyJbrcghCFZu1Ys64ljLGLA93/lb0BRXl5GSMY2zJPDppjRId/FZsl8
	g3phce+8lETu01aFm9+YVhNeuqtuwQjMJ22xkEn0jtRhs1xOePbgEUwj4QUB/+1EijkPSnPdhMR
	Lj8xtvzcv1PzwOHA2Rr64TqKh5LgzjX22RI9QaOmxCvbg//xp/ByKuFRF
X-Received: by 2002:a17:902:da86:b0:2e2:d09f:d770 with SMTP id
 d9443c01a7336-2f4a92cf467mr82361575ad.26.1797332720264; Tue, 15 Dec 2026
 03:05:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117-mt8196-smmu-wrapper-v1-0-229f04d9f693@baylibre.com>
 <20261117-mt8196-smmu-wrapper-v1-2-229f04d9f693@baylibre.com> <87pkvlovl5.ffs@fw13>
In-Reply-To: <87pkvlovl5.ffs@fw13>
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Tue, 15 Dec 2026 12:05:09 +0100
X-Gm-Features: Aa3M54qx6g0D-TiSEE50J3VGtW9JhUz_0kk3h1FVu5-svJNqwBhSUZhmILWrkvU
Message-ID: <CAFGrd9rpU+HN4V9jQ1ZM4yCJt-X_ewMWsOuvvPMqJcz7CCgjJA@mail.gmail.com>
Subject: Re: [PATCH 2/2] irqchip: Add MediaTek SMMU wrapper driver
To: Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Radu Rendec <radu@rendec.net>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_030521_455194_6EF1CC2A 
X-CRM114-Status: GOOD (  13.50  )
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

On Tue, Dec 01 2026 at 16:43, Thomas Gleixner wrote:
> On Tue, Nov 17 2026 at 17:31, Alexandre Mergnat wrote:
>> +config MTK_SMMU_WP
[...]
> Please put this next to the existing MTK entry.

Done for v2.

>> +static const struct irq_chip mtk_smmu_wp_chip = {
>> +    .name           = "mtk-smmu-wp",
>> +    .irq_ack        = mtk_smmu_wp_irq_ack,
>> +};
>
> How are interrupts in this domain masked?

They are not. The wrapper has no known mask or enable register: the
interrupt handler of the MediaTek downstream driver only uses the
status, ack and ack counter registers.

The sources are latched edges, so the driver relies on handle_edge_irq():
a source firing while disabled is acked and marked pending, then resent
on enable. I do not see another way to handle it, but I am open to
any suggestion.

>> +    chained_irq_enter(chip, desc);
>
>       guard_chained_irq()

Done for v2.

Thanks,
Alexandre

