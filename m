Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFBA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nrnGn+fs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IRyEoJ7q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sv5kKevj5Jn0ASasX4mpCA1GDy0JpnX+mbDw97UY5aE=; b=nrnGn+fssnoNmBJnK1b/DBxiIP
	K1+r/nE0r+9NySG5VWoB+W36or6xjOZkA2kZYBC4M7r8st46jj+NKKr1eWXc7Q09ZWAdg6iNOWa/D
	8K9IpH6NKUHXfJoPnaeiZtssjL2FA9ZczyYQl2jw4qWhRPyvd/0OnAGW86cyZ+DITBS7Dt+6vexJA
	Fk//BzIYpjh/dwX5Z2yuBExFWyreP4HD/hjwhYmTcPcdPRZmkmAoGsnekn80rAbdjU5LeBVrWoI4e
	kBP7p7JdMq4VrlawYioA60W2Uz1HE2GKPe3w4/9SAVLkzFtDMb3erUYAgMq4joqnuSXqQ6od2L6mG
	3qxMb8FA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazKE-00000009tNE-3HcF;
	Tue, 08 Dec 2026 17:50:02 +0000
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazKA-00000009tM9-1o1O
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 17:50:01 +0000
Received: by mail-ot1-x32e.google.com with SMTP id 46e09a7af769-862d919fb1cso70311a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 09:49:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752197; cv=none;
        d=google.com; s=arc-20260327;
        b=MTrF1mKbU2EbAovJkrs1Q+LTGas2ldlm4mG92bGmqzK4ZhxiCIl88x7emjrH8Fqs+x
         yUdpTtuSVkby/r7KqdYxeREtyT9MJgcEDIVD5K9GNeutYK1mNoEHztCwUuXFlj+h4vbX
         LxRxzkF75XpnePzpsVj6Btz6VNGfncELksl1GDdmZxLho3wEdL7R1+UvngCOYYh571WQ
         01Rfp8dUhqB8f1k1WBMG2wSYGVUHhMIR5JIrXwlzL56tsxSPReluxVfPWpPod3kQcFpb
         FhH2U9Ui1iNvpT+38jqDqideLUrw8xMU6YwVB3SFo84t+fCBgKmKkXsNgr30TBEZho99
         IeiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sv5kKevj5Jn0ASasX4mpCA1GDy0JpnX+mbDw97UY5aE=;
        fh=Xm+kfpozNDXx8OG05DyRNuxPBmK5/+F0JkOzU3EuDpE=;
        b=S3fO2grg7lkJEGrq7YxHCshLMk9OZdf2+7Ktjh03S3qelgduJeVCwZs9qo656pvyGB
         vfz70wu4PtMbxOYm64TU4DhFoixDUIxnYXHlafjoNuQcy6OdtFKsf00/OjCWrgaad3we
         m368njZSNhG8qEDEtHJJTDAGGP9uXjfwwBwcjjGRr1BDq2/dbSgt5BahaL8yoVZ/vsX9
         Cz/WZmY56vbPxVabo6zoMh815VVxbNmtpHgx8Qj/17PHbiFVBjPf168Xfd2HN3UO7N2r
         MaPf/fzMFi+DWaL4PTduNKnCkHls4PSB8wIo4tExjRBxlPfWLWIsfHpwF/tMoC9RnwLO
         BPHw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752197; x=1797356997; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sv5kKevj5Jn0ASasX4mpCA1GDy0JpnX+mbDw97UY5aE=;
        b=IRyEoJ7qFGzRWkfEFgy8Q0UmG7fHlj9l7up1Ayf/D69m3c9R2Mj6JXIA9Vn9W4tpPq
         ipzH1lEq22GrcxRNd6VR8/FWblF7YoejJExMSUgSIpWekFEY0z+TBh5EQJtM9QzGcVjY
         l65+YkMC3urTIrFHtsrVVdgQastbwuGQCs0F7d/Mkr6V1LHj9QAeLNgioN3dMWX9yVDy
         gDyaM9nrPJquf9cHmOrZwVKYmrmTizqvshwq43k1sxzp8KaWNAAV00kknYdS5zj/z9xf
         8embShk53hMXZErC7Tw7l289Vw948d3T+mS3oI9zxYai62b9JpbVVCMJ24JPzK6Wjidy
         6VKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752197; x=1797356997;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sv5kKevj5Jn0ASasX4mpCA1GDy0JpnX+mbDw97UY5aE=;
        b=rro/reCipSxJQ9wJ2SzlSLjKJ6uhhvZsMWGl+RsEtKf4bre/ZnndK929AWKoAOROZN
         p0kp7XdSFjax99zyWgTox8hu+Jtr6r0pki1N8ZNQZwzH5ZyshA+0mHM99Bh4qx7Wk+zE
         eXefMPViGLC6Mlw5MlaSF+9oykh/fM+ysuUBMr7lN4OnkwUFWnwJXrHNtHPUYYJQQXYB
         5tFn5WAcBTO3RGHeBjMJ4kW+inV7+Uk29EM7i6YWu1I5hC9vOMebaD6+UVm8y6U6T8Ja
         J4/WGOFdHm8YAqM/qE8FtpK6eZWS+f5KUu4qG+WhVvCjAIbd9GKUQ4EGJjWyVpsTFJG9
         0SPw==
X-Forwarded-Encrypted: i=1; AL+hErEDgtIz2tbxaVZIYeh2o+VSaV+YEmEmDwrfBZW/vPJDvezenLa4Nu+NHX1b/fW5m8Dq/CCPpvmcyaupsVtGy3yu@lists.infradead.org
X-Gm-Message-State: APuU4Z/ORLbO1JXVSsps1YcsVW5r/4aYCukx8rWNKIr+OalSoNKKQ5bn
	RPe0uz60Plml+COMPeJoy6J/rPkinrxkR22CGRPNSdJ1uAgK9LtYQit2u62arL2U4KzbbTJMYRw
	T0nMbr8/KZvbkUIEPqPGL3JESFFvoraI=
X-Gm-Gg: AZFdTZdE0EWYwFognK20A/pCtk/vXvOcP6n2u6y5asAO8mKHA6rYK2puWir/aPR5R1d
	9Tglrugbay76vOcjND2T7X5nVCskC/KC9YfX36r2vgkxnircLQBvsFKIVj9GJeJEYnpPXzHdxUE
	oUWmGE/6HMpeBDkdILMJ12sA2kpHseDbNovMYoAGhrnzchzP6GszAD/pEP4LfgkDaU+NyOPqzf5
	bIsBgsiK/+FGjmm214GF0dqFaIsa4Zy1caGCFNdSfRbA3hC5RIC4v/1cjsyGjU5S8VQL/1d+wIM
	XXxY1u0dlwwjBaprjC4W9kSNoXhvuEvf9HaWK3g5qEXoMVyVrDQDz6TikMWduBTXCPvqkj/y3pY
	kul/fZWEHcgw1Cdtv6jSwwYCxIQ8nkSMhmHzvyaJm33HKIUg4XGiW/Utej9kldFPCOZ0Kps2C8g
	V1FqqV6kfFoX0pWimrROANhppcPy0uyWoSnciDeSrjJUDuX8Zq3BmK+R/PIlGG7PQ=
X-Received: by 2002:a05:6830:4491:b0:844:4959:e840 with SMTP id
 46e09a7af769-8643c43d5e3mr33381a34.21.1796752196738; Tue, 08 Dec 2026
 09:49:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com>
In-Reply-To: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 8 Dec 2026 09:49:20 -0800
X-Gm-Features: Aa3M54q8QQ19Cwa4OpScCCnnIO3ucniArC6-wUKb_gEQbSyNt9cV7Un1Q2_LyPQ
Message-ID: <CABOQOSUJSJHMUfSDo1nKGVfmY-x+d0bE1DdcOHMxFbgXAZOtKA@mail.gmail.com>
Subject: Re: [PATCH net 0/2] net: ethernet: mtk_eth_soc: fix PDMA transmit DMA bookkeeping
To: dormancygrace@gmail.com
Cc: netdev@vger.kernel.org, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Stefan Roese <sr@denx.de>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_094959_918900_7CB3255F 
X-CRM114-Status: GOOD (  16.00  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 at 09:46, Gleb Pesin via B4 Relay
<devnull+dormancygrace.gmail.com@kernel.org> wrote:
>
> PDMA packs two buffers in one TX descriptor. Keep the skb until its
> last descriptor completes, match each DMA mapping with its unmap call,
> and clear the saved lengths so ring teardown skips completed mappings.
> The first patch also corrects the shared mapping-error unwind, which is
> used by QDMA as well.
>
> These issues were identified by code inspection while developing the
> MT7620 port. With these two patches applied to net at 06fe740f7bec,
> mtk_eth_soc.o builds with W=1 and KCFLAGS=-Werror on little-endian MIPS
> and arm64. The standalone pair has not been run on hardware. Earlier
> WE826 tests covered a larger MT7620 integration tree, including active
> teardown with DMA API debugging. No MT7628 or QDMA hardware reproduction
> or DMA mapping failure injection is claimed here.
>
> Codex assisted with analysis, preparation and validation.
>
> ---
> Gleb Pesin (2):
>       net: ethernet: mtk_eth_soc: fix PDMA TX buffer ownership
>       net: ethernet: mtk_eth_soc: do not unmap completed PDMA TX buffers twice

You might want to send this in too:
https://github.com/dormancygrace/net-next/commit/c865cc487e7008aabd7a6616be5515b7541a657d

I can drop this from my patch series in v2.

>  drivers/net/ethernet/mediatek/mtk_eth_soc.c | 32 ++++++++++++++++++++++-------
>  1 file changed, 25 insertions(+), 7 deletions(-)
> ---
> base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
> change-id: 20261208-mt7620-pdma-net-20261208-71a1a9b539b7
>
> Best regards,
> --
> Gleb Pesin <dormancygrace@gmail.com>
>
>

