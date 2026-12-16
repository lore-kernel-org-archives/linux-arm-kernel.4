Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045DC606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 15:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HlBT2mdv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CTr0T23R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VBjhSwoOaoqCPSPKv8pZLXrwft4eQFoX6tEFxib/bgA=; b=HlBT2mdv9DoaYa
	qeBLxy1jyYkd3tsy7uDEhFToC3fnRMV76fuS8vWBWwyQ9EW91uLXK3Zn8/aLbiGRCR19LfdyjxdK0
	5KBJEAtWQrn/WmnXpCgSEmGiX2uLs/FQKmq0YS9ONdCtOrNblQ8l5ymbj+QAM2Zg6xqoEw17dzfEs
	C63kgu5ICSpee4ErB9tUIr1hZAhKRBO2gBXUrZaQ3r4vEEODDqaA12ESGXH8tM5FU/f4Y3vz4N6/R
	cfrYtguVnqcJP9J/ecdFPDghFs2SWd0aaSKC5a4ORSeOeJHwWrVUKUO+h7m1EASolQGleWvj8vHqb
	oVOaBsr8ykhH0Sgt+9RA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdr6g-0000000ED8h-2uF7;
	Wed, 16 Dec 2026 15:39:54 +0000
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdr6b-0000000ED6S-3ygB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 15:39:52 +0000
Received: by mail-qt1-x835.google.com with SMTP id d75a77b69052e-55fd7f75ff2so22425301cf.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 07:39:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435589; cv=none;
        d=google.com; s=arc-20260327;
        b=gpA7Yt2MYr/95Q2PbclTJ7YcFZBM+NYEse2gh10Pgr98KdrAIvtdESeHmAEoo4j3uA
         MRbkLSzXH4p/kzwTSombCPpnvQzs+p9lyxTKVtPZp7v807tAj/q/RlEwIS5inC9LKGSi
         QhbbA01O7J+aTls83U6tCLU/0wmxuiBuDdPMnrnkuoW8cRTdhojFbVKbI3m+z9bj24aK
         Vk+0jHNbc9kI6bQSehZR57bWdbc9rPzbN/QkC3MP/ugS78OWjoPzXzQg5WGtFohp/sGq
         jbCfqv4WILppp9qx2U2+7JZHjASbpuQYaEroiryPuf4adFXt0EjOqCZIi1XJu/+dHisK
         9onA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VBjhSwoOaoqCPSPKv8pZLXrwft4eQFoX6tEFxib/bgA=;
        fh=rI/XeE51JEIIHe5jkW6D1pLl5XvmRdkhD1WDGF7aYoU=;
        b=Rx9j9NqGT5NLQ9RZMV4LnXG0CUMOT062YEFlboO59Ivg3us/vU4LVakj2llJZpQwM0
         aeYRQen1ofJXknbI6BBIi4XQnRzWuRvRIaXKQ14SkxoffRetSQGHoijCb/yeth6982m7
         kNiN2gaiVkKmaZCJwAvZk2OXXODxfJrauGowM0TGqLy4rbCKiHwKYG7/wc4Yw02ehKOD
         qJ2iDI3l8WxyA3/i++aXBwbaEWSRUYqXBt+5SVwCWTvufdsYZLRLZERKLGS7m7TIY3/v
         oAhOt72+8fA0A8LqN6Qi2fIGi4p16L7qZ5BwkgPWL9lZMdWX/KDgLhdBoFTSC4n5u+AR
         7ugg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435589; x=1798040389; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VBjhSwoOaoqCPSPKv8pZLXrwft4eQFoX6tEFxib/bgA=;
        b=CTr0T23RPaeTF8JUJ3ejcvL36PWZ0OZDINoWpcceKgI0Ny+QHekNILqWxk2Q/mxKbI
         HJfm6BiI8apkLHcLj2SzXuHmKdDnM10jHwlnilhjVxplP81M/jSOnf4OP7Sm0Gj6Du4L
         xL5nnSc4vH3tBFHadlUEiboBvnnrI9ts+0ChWTj+B96DQ4HTotppKQpnc42YbzUTaT4k
         Rks6HIgGm1hncM5p61fLzgE6Icxq8Wuo92Y0okfD+5jo9+ahyZMSaCRaOhVFl3oQXU9a
         NWJ1hkbUtKZtxQcVbWfdK10Frkc+sHybywKY6ZGuqeLUBsyYKqFWmX7e96HosSf0/k6/
         iiwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435589; x=1798040389;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VBjhSwoOaoqCPSPKv8pZLXrwft4eQFoX6tEFxib/bgA=;
        b=QBhQPDIKTEFqen09tMp0x52z0qHkJ+h7cW/2L0CDjfoBSKJovbtSwAAo3plHYXrzTx
         jZnw6NvyDfakps2YUoHnH/HwMEorCM/GCupE0hMlieYW9Yd8w69+yZm279MOwnD9iQkh
         i1fEsA44cj7RyG+yiDweGDxAfetVVrhSK9TZ/PmF4nMhFfEjCTQv0MLXLpcT1On43Wtq
         2wNjr8McT+U5p66EI7RR3BTpUWWr1SW37aBKtI4nBQZABIhKAHY+Ub7Z+TEoJ+9x3bSX
         tTLm0AhGS1xTemIOnu1kZKG5jbDsQC/LasC/0NzlglSjVAy/gmI9dvcGsQUqo2n7cm43
         NxoQ==
X-Forwarded-Encrypted: i=1; AL+hErGEBubRHvnbsU2pN0R9SACthTsjMnh8wP4ZWIKtfL3Y2HKw8sHe2jP7SO3CQpMGd//DQCy5ylCVPmTZf8MsoXjh@lists.infradead.org
X-Gm-Message-State: AB4q+uG3Rm9NxvF6eO6NlE8U01YQXmh/B1yzAW56rbXbmgD8uxhDuSxV
	XiGeZhqGkY3hKq9U3GSZcTKNNmL+MO2/UlYUtQpwKzUnBscJZhmKGoeD5ZIkjyr85M5BbrbQv8W
	YJx7GHo3qWH7Q7nraeqe58OMTBcsY6OpsPRPNl/w=
X-Gm-Gg: AZFdTZfMzGMIjzZSvlOFxq/x2fWOYfzEvSv2HVD0TAIfFcE5KAZH78n750aozBL5WF/
	r/MXuHatRY3QVEvW8auvvHVSYuKxmHAPddCIKalqn1C/PHHgmk3J50DbRFV762IJshxiYJZTbjz
	LgjCx244DiVwUVYJlzM4eqO4y71w2qTpuAuuLefzprK6b4dpTJPGeAd5i1t7Xj7LNOwWMGv3wXq
	2WQtv627aI49NU1hRK+xbcbsEmIEjDHg41hMHxEZcgDkOoth10xuTr4UvAcOfvOHP+WDQCcyVMu
	CyyuMzM/YzvzLFfS50QfM6glLL49Sqil7lAGSMACUhZLnStFHT6ewrf4dojVYwzTw3bOrUvUFrP
	r912d+L9ZwPVB0p3G0t9OW9FmFP+8ja2blZa+d/t5OZkM3oSXw1lJQAWcdADcUe8lTwfNIpk4Px
	U=
X-Received: by 2002:a05:622a:8c9:b0:560:4203:6aab with SMTP id
 d75a77b69052e-560420373abmr30296731cf.15.1797435588586; Wed, 16 Dec 2026
 07:39:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
In-Reply-To: <20261211100320.55882-1-trevor.wu@mediatek.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Thu, 17 Dec 2026 00:39:38 +0900
X-Gm-Features: Aa3M54q7HcmIQoXwfecjmM-p8WFUCLY2t2wnuDm9eUEzGF6aTmZwgruBp1pHysc
Message-ID: <CAKr_iV7VU=uwkZMZ5f9c=431DvgAd5yRMwSfpec3tqj44tEc4g@mail.gmail.com>
Subject: Re: [PATCH 00/15] ASoC: mediatek: add MT8901 audio support
To: Trevor Wu <trevor.wu@mediatek.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Weiyi Hsieh <weiyi.hsieh@mediatek.com>, 
	David Cemin <dcemin@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_073949_992533_002186A7 
X-CRM114-Status: GOOD (  12.70  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Trevor,

On Fri, Dec 11, 2026 at 7:03=E2=80=AFPM Trevor Wu <trevor.wu@mediatek.com> =
wrote:
>
> This series adds audio support for the MediaTek MT8901 SoC. The audio
> front end (AFE) is described by ACPI and its memory interfaces are
> connected to SoundWire links, so the series adds the AFE platform
> driver, a SoundWire DAI, and a machine driver for boards whose codecs
> are attached through SoundWire without a DSP.

This patch has been applied by Mark Brown [1],
but I have some questions for you.

1. Why were Sashiko's comments not addressed?

Sashiko's comments were useful. Some of them point out potential bugs,
while others suggested code quality improvements.
Have you reviewed them?

2. What about S32_LE?

NVIDIA reports that S32_LE causes severe distortion [2].
Have you tested it on your hardware?

3. What about jack playback routing?

NVIDIA reports that the current DP allocation breaks jack playback on
single-link systems [3].

Do you plan to send follow-up patches for these issues?

[1] https://lore.kernel.org/all/179735671902.5619.17136034217708297842.b4-t=
y@b4/
[2] https://github.com/NVIDIA/NV-Kernels/pull/567/changes/d6c46e9a934ea2356=
80dafa13ac0f132afe60ae0
[3] https://github.com/NVIDIA/NV-Kernels/pull/567/changes/94e6c7676f41c6e76=
025b9e0fb345ba807fb6853

Best regards,
Akari

