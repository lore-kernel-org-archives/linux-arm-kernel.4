Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C8C606A680
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 04:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EFT3yM0M;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fRfaNsbu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KVIuH0j+U5MruzWUsyT4Ku3W/P377XKHbICOU1JvJls=; b=EFT3yM0MfaEWPm
	kFgcZP9XRz6O/kj9wwAfJSbJ429vbftgFVZpZf0wYw4UZejhC7kd3dJO3z6PmdBJZMVXT1XbmYuHh
	GNo4wh40Dkt7xS8JuFzyNq+PdIiD4k6wASTL0OrdiDTY6s+V0Qzz5LWsxE3j4Rks/DXzi44dmowuu
	vxk2D2oN9Cd9guB+VWINjGU1WmljzVh3zwP7/i4lhhWMfIozNtDk4X4mCDnPWqnzKhU05VZV0Z23B
	u0rYyw5koeuCSdtarezRVH7oHviEWSha3qMywDoefJSfGJl2RuDBzSMwP2WOasn5PFyPApuHwI625
	AzF4iCgpxlI1+e0n/DSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYblD-0000000AB3Y-0rxf;
	Wed, 02 Dec 2026 04:16:03 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYblA-0000000AB2o-1lmt
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 04:16:02 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso7131826a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 20:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796184959; x=1796789759; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KVIuH0j+U5MruzWUsyT4Ku3W/P377XKHbICOU1JvJls=;
        b=fRfaNsbu23hkqQbM7RTiD0qqe1DxLzhaL4Kqt4bAyEWm3ucyA1km9F9XeK1zJfw09n
         0fDgNw6oHM8Asv8KUb3B6szyvtVIKLSG81jScOfEip/Ba3Aak9OTNLHoH+gjP72EFphq
         D4JT8Qxe49hxfZrV4JXe2/wt2bpy20qkRzFB0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184959; x=1796789759;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KVIuH0j+U5MruzWUsyT4Ku3W/P377XKHbICOU1JvJls=;
        b=j6nEu1BmhI2NF37KYDHGHvdy8fSAOBvcpAcfvrHZLf96vq8s3lPICCIjloi/x8NdpI
         HI+brt+FcM4POVGnG8o8KdeJ872b7XqyA1rn1NVkk3AkjlVPkYkwC+PuDagt3o/W2X7V
         Y5rwNti9YKM5Wxla9h0PrwtmpRc+LA2P9DTj1WLOWpwBLZqeGtSx549LaoxKp407GQuI
         PDPnlJ7JncJJH/e9S2frXXOdnUVAgPB9vngJjWfZEgi8vaByekZzpMmu3ALPMdpw+mX8
         742EaCMheac9D8fsp39YOagaip4E/Isw0HHyaF007mwgzcbjU15ZiEKEXD63qW460XuM
         PAwQ==
X-Forwarded-Encrypted: i=1; AL+hErHfSSEyuORoStNcOM6QyYDG7MkCZUL42SlKhCK6GQdGtUb/pAynOSAN2ry52tFIMhU2FQb8HJY5WyPEbXr/Prgx@lists.infradead.org
X-Gm-Message-State: APuU4Z/vpTPgPqwqzicxxoLlRfhUNyvyFHrWGqi/VUNXGTSUCFVvT8Dj
	k+Et9Fgpi3cJ80Eir7AAPjMJd1Gj9L7DmOJfNh3avia5wSsU5VKsg5sHopNw43a9NaZF23Qlhk8
	Uh38=
X-Gm-Gg: AZFdTZdKD7FVnyOdiQCeEvXR9Msjupm2EZs1f1xKazYFUi3ix7T3xcj9QDeGCaJGAT7
	ppfLRIL9b3I6aAYuNXWILH8aRWzBueZnOnob0phGzmNC5AJY0wAGIfwu7x2LlGPtDIGrTcGBpNK
	jNjenprtCmki0MFPP/OwAsC2oZT9gWOa4XZRQHeSTpaRqGKIESYO3tk5xs8qExAtdb0UNrZToLw
	Gx4L/iD4d8OpfgEYkYzz4xbpvlxkRGaI+nvwXsP8XKMMzwetEDff0l47Qo8z2BvIDb38GEkcqXM
	zg2lI1GN4gCQ62uMbI6kMSMVq+9sDikiNlgjXOjnAGgd0IjQYl8LZhGMTFnShCeTVHbzo2w3mN1
	99zu+dEthBRLT+xu8rjRHmXc4DWZhwi7GHmRty4vb5a6UJ+VXJ5sfOyJHH19WdMyD0E5t1LcaFd
	D6fY1nevBwtuBiByyMDPxVStazTc0rfjZxbpMFWlbf776BXhhhvH4I39270Zhj46oa3xcE0+amC
	Z4+W+BSjw8uvWlNhkCpLWX3YgP0DGPL51PdqHiJXhW7hlWSXMzAg++YPsWlIglDEOx0wbwI0kM3
	pcZFzz1G25aWg7497Erj1JPLY2VkkusSp7DTbdPPEcfHCVxS+CkOx1br/ZSCv1R6/g==
X-Received: by 2002:a17:90b:3e81:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b41c92a1cdmr36428824a91.26.1796184958914;
        Tue, 01 Dec 2026 20:15:58 -0800 (PST)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com. [74.125.82.179])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ffa98esm63103953a91.17.2026.12.01.20.15.57
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:15:57 -0800 (PST)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so339626eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 20:15:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHLQf1OV0rEbzWMQ0492GuLY0KrBWkyfA/iF9X4VTrn27KgN00Av63PCY6u5/1M9K+mjQ8Q27+KMlws1s2Vq4ZY@lists.infradead.org
X-Received: by 2002:a05:7301:923:b0:36a:1709:458 with SMTP id
 5a478bee46e88-3856f859121mr41729196eec.27.1796184956334; Tue, 01 Dec 2026
 20:15:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201112523.643035-1-jason-jh.lin@mediatek.com>
In-Reply-To: <20261201112523.643035-1-jason-jh.lin@mediatek.com>
From: Fei Shao <fshao@chromium.org>
Date: Wed, 2 Dec 2026 12:15:18 +0800
X-Gmail-Original-Message-ID: <CAC=S1njmYg27DqJ3VkhSHUN8gGG+jz0USqqYLfM=X=JKTw0dGA@mail.gmail.com>
X-Gm-Features: Aa3M54oB3SNvRWXVxMB1wJWw_QSZJdD9KZvUHLWHP-KyCJv0ZbljXelYq5XMSQs
Message-ID: <CAC=S1njmYg27DqJ3VkhSHUN8gGG+jz0USqqYLfM=X=JKTw0dGA@mail.gmail.com>
Subject: Re: [PATCH 1/1] soc: mediatek: mtk-cmdq: Fold the PA low half in
 write_pa helpers
To: Jason-JH Lin <jason-jh.lin@mediatek.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Paul-PL Chen <paul-pl.chen@mediatek.com>, Zi-Hao Huang <zi-hao.huang@mediatek.com>, 
	Olivia Wen <olivia.wen@mediatek.com>, Chen-yu Tsai <wenst@chromium.org>, 
	Project_Global_Chrome_Upstream_Group@mediatek.com, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_201600_474593_80CA1AFD 
X-CRM114-Status: GOOD (  15.40  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 7:25=E2=80=AFPM Jason-JH Lin <jason-jh.lin@mediatek.=
com> wrote:
>
> From: Jason-jh Lin <jason-jh.lin@mediatek.com>
>
> cmdq_pkt_write_pa() and cmdq_pkt_write_mask_pa() build the WRITE_S
> target address as SPR << 16 | (arg & ~BIT(1)), but only load the SPR
> with CMDQ_ADDR_HIGH(pa_base) and pass only the register offset as the
> WRITE_S argument. When pa_base is not 64K aligned, its low 16 bits are
> lost and the write lands at (pa_base & ~0xffff) + offset, while the
> packet still runs to EOC without error.
>
> Fold pa_base + offset into both halves, so the SPR gets
> CMDQ_ADDR_HIGH(pa_base + offset) and the WRITE_S argument gets
> CMDQ_ADDR_LOW(pa_base + offset).
>
> Fixes: 40dc5bbad63b ("soc: mediatek: mtk-cmdq: Extend cmdq_pkt_write API =
for SoCs without subsys ID")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason-jh Lin <jason-jh.lin@mediatek.com>
> ---
>  drivers/soc/mediatek/mtk-cmdq-helper.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)

Reviewed-by: Fei Shao <fshao@chromium.org>

