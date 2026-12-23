Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5DDB606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 09:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bSLDE1t+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvLY/n2Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=70R5j2VNBSxDOpr8uexIzrirSlISwB7LUaWdXrsOILo=; b=bSLDE1t+SHuKf0/z8kjZManBmh
	6ELQwHXwtlbR61UMeXxdTyATdt46Dq8jKss9dPalm6nymPOD/n3tPXTwvSvZfKFDQTAxXOLDIQH3A
	JoVKCjm+/ehg+tHSH5sJi5GYcja5A6wzMEDglepvEUp4j7e3FmAy60r7VbcX0HP68rHhn4m6W0g8l
	ygePaI+KanQZJOSP0/Aq3tlgHaV+LWcU7dixj3/Bmnoqpd5UjuNlSrbM4cvr1edGOBY23EROOZpwj
	BbQo1DZCcUgY3BPvZDkcINEeuNxwTqy9vnZdthIGzTfiB99gXQkcgQIcXY04Plekfa40sbtHV6ZFs
	OrPSCs9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIlf-0000000Ctws-2h3s;
	Wed, 23 Dec 2026 09:36:19 +0000
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIlc-0000000Ctv9-1X9s
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 09:36:18 +0000
Received: by mail-yx1-xb132.google.com with SMTP id 956f58d0204a3-6820ec09248so1460157d50.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 01:36:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798018575; cv=none;
        d=google.com; s=arc-20260327;
        b=R2YGymlyRFquUjerERQmzfrzwb1bWF9Z6LDU2bXYwHtQS1zZh/thvZt74vCrCYjN0c
         FV8z3Lm9sruH01poKKEcqhpcA+x1DkTIV3gbz744sW6TL9ZKQDodonffGab2GOLh3GFG
         yrUubrb9Wxw0On3pQrcQkmApUuslvxuzvtxySIfz8AMBTVIY+VC82cvYOTi8SfFpffAb
         nzVTGdPdt8In4XdohFw/CQh2G1pIAY9UOz7U3blT6XxG0NeNjK2cW9YPp4DUmmivAUl0
         G106hkj2rgMM14t6AGlGk2TZXkifdIEK2qQIMye3Zzi0UdZ2wyLMwCUQVc9KHp8uh9Aq
         xNPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=70R5j2VNBSxDOpr8uexIzrirSlISwB7LUaWdXrsOILo=;
        fh=2pvEgXNM3mt824kTeDHeYt55cjaYE1CPOHyX4xqqDc0=;
        b=H418d0P002D3QwSxirWnEP0oQCqbx4D0XwbJbir8DG2v9PMdFZkv193VjE3iFezBHZ
         GeMDb9bviY1CzYxnQVgkDWEsRCD9xwn+Xswn2rukdNNc1BmDtU3yuBQmPwquNE6aZKRo
         9KIqnZIz3W6d+bpix9hpketNWOO5WmGqp85x1kBLOBFzMWqZSh2Yl7s5OLz+jn2Xe5VF
         hIKg8JGTu9xI6nyvKjy/oU+UA7/H2ku95dBeUlIzKqfjgJ97HGEPlQNJ+OGeNNcKggw0
         ZaxRDINkFwqlOO9N0nmKRBfsJWKv57JSUbbRQKxksgRFJP2E61C5sUdJf1ts83QC3F+R
         NhJw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798018575; x=1798623375; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=70R5j2VNBSxDOpr8uexIzrirSlISwB7LUaWdXrsOILo=;
        b=vvLY/n2ZQwhq6AyKqChgom8ZUQZhMsOc2r1OkxYcsEj9mfCg+/i9DJKD08TxF4Jc7u
         LH7L5VEhhyFsC71SWYmBu13Wd6oXdGXhi4PBoACZcMMoOThbx7dCBoy6EEIPUa7l3QEs
         8+mVwn3QgJh3shniOMYE6nTzpMNlgLYPetePOyMieYwWW93kdHOszqc0sAIloI5IyxuI
         g4UJA/x6X8AtJV3hJOxkyNc8pzdPJuoy4n/+32n02KRbnZJVdOUMWRTDQurgkUccXAD0
         xZ/wCF/u+0abirWa8RVX6gYnxBbrT+13JSSOcN7ncfgYt5Y2gy2eCsxptuf/s4CTT0d5
         v1ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018575; x=1798623375;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=70R5j2VNBSxDOpr8uexIzrirSlISwB7LUaWdXrsOILo=;
        b=ruWXZYwesEojyVjWWAaNUN3OTGZrQYOnVCSWE37KZ17vBUERM+9IbNcXe/t2E0do73
         8+6bdQoQimvuOcrPHWarolaxiVJAqW05U5mrRKXhkTbIF9tfgNdg1fSP9Ds17gDbKauC
         BZSM1s68OqyK+Q1SWRdaUA5yv/c51J/SCxaEc9tCYxTEzl+7xezQ/q70U8DvaOOel5SM
         QElYz2rxt1CSDK9kif5LyonMaeFtbaSS2X2Y/yWPIo9nzjagv9UKmR38nJO/gkAtpkvm
         UJyqZ3tz4/vu3nHithlGYVKEUuunun4cFNuqWlWGuy/lKH7+Ry846N3vKfMqOYXWjJIv
         jYyA==
X-Forwarded-Encrypted: i=1; AL+hErEdiVyW06x0KQOyJTsju5UlxkVA0BwbvNuvHy0UGTKl6TtJll7Jue3OO1uKEOFvt7vKyDAABW0l8NY92J0levlC@lists.infradead.org
X-Gm-Message-State: AB4q+uGNZ5w0GCOA182URs2fsJnCY9JKyHJixcLmb16znYWhgO2jqtnD
	kBZCQxR2DamxO9YDu5lqAZfN5gab1suJsKKrvEUCd5GrJ3Ct0+oKqqBSIXQdIIdDk+DTexqDTGs
	sOAlbmVhTM8MQQ8ta9z+LWYv48JRFYYU=
X-Gm-Gg: AZFdTZdEa6zcuUIm2vO8d+BuoS6Mut2jFUv1oH37S1+GEheK5S47gTNnhwE7TOvKqkz
	muB+pPnGKUWDL/TaZyuoFfECxNlsyrCRlQKTK0nhQuWYvroxqY9P5C7TtKd/rjjjMsSiLo0p3Qq
	vxMGOCCPe2DSRPiCx60H/en5FQsn6da4KOh+RVQghu4/3jXylK0k3ISOdfhB3fk9AYvKT9UZbDP
	ZPqRN4MGDZk3AZvIFZufWLd6NFpyBBT8MJGYVCo1P0X3Mjyq1j9Jr8oCw/6Ta34B0QfzXxBPN/A
	vHg5syRM2K+XtsyqRdv/dSdh7Waoct3BO9H199iVbbJeqlCkjHamHF88er/lKbcDOEPkeoBxX75
	FrvPhONwxAeY51QWIlzcmXe0UZ2Yv66fO3dKmB6okfOw2dLYH/fug9wadCQLdqGPCO3dgEHBny4
	UGpLMCp3TbP/JzxDkEjaCXD5CSAPcZHJHDt/zFzhMZ2+yUtOR1hGzc/vN4DQ1+4Ao6P1DA2tHvO
	0NhHC9JmTQqiC/0T9LSMEsMdgVhEC9s1IpTuO1LkA==
X-Received: by 2002:a05:690e:1408:b0:681:ef45:b312 with SMTP id
 956f58d0204a3-6820eb5ee8emr1589971d50.38.1798018574594; Wed, 23 Dec 2026
 01:36:14 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 23 Dec 2026 04:36:14 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <179801612757.3287.5526043399293969789@kernel.org>
References: <20261223-mtk-ppe-fixes-v1-0-a77496249fd8@gmail.com> <179801612757.3287.5526043399293969789@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Wed, 23 Dec 2026 04:36:14 -0500
X-Gm-Features: Aa3M54pIDPJP4o0qTNH2vaWbX0o7qSp9z7a61t3CdYqXg6h3wsB40frI50RwKN4
Message-ID: <CAKb52USZtcRc-BPcrcpgWA2FFJCMGnjmv56fcq_QLu8dQt0AMg@mail.gmail.com>
Subject: Re: [PATCH net 0/3] net: ethernet: mtk_eth_soc: balance PPE resource lifetimes
To: netdev-bot+sinfo@kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Elad Yifee <eladwf@gmail.com>, netdev@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_013616_455558_45586FB7 
X-CRM114-Status: GOOD (  17.60  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

These findings came from LLM-assisted source-code review while preparing
the MT7620 PPE work. I have now compared two WE826-T2 RAM kernels with
the same test-only trace points for hash bucket allocation and release,
first with the three resource fixes reverted, then with them restored.

Without the fixes, both driver removal/rebind cycles left ppe0 in
debugfs and logged a duplicate directory on rebind. In each cycle
neither the old L2 bucket nor the cookie bucket was freed. With the
fixes, each was freed once during removal, ppe0 disappeared, and both
rebinds succeeded without the debugfs error. Network traffic resumed
in both kernels. This tests single-PPE cleanup, not multiple PPEs or
the total amount of leaked memory.

I also found that the allocation-failure rationale for patch 1/3 is
incorrect on the current kernel. Since 2d22ecf6db1c
("lib/rhashtable: guarantee initial hashtable allocation"),
rhashtable_init() retries initial allocation with __GFP_NOFAIL.
Its parameter checks cannot fail for mtk_flow_l2_ht_params as defined.
I will drop patch 1 from the next revision.

I will include the discovery method and the test scope in that revision.

Best regards,
Gleb


On Wed, 23 Dec 2026 08:55:27 +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

