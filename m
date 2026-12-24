Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C326606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 11:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IOhQkUoH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYTgMP5t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=; b=IOhQkUoHBm5+sv
	FC6Yto7KvHzv3KuT/3/HmF2xQtQNWrzMkxo3g4NTRVg/8Nuzr9i3w6XG5AjCjNjI3hRKMDUvFz5XB
	fI0anGPJeEgv9K9Je1+ezncHgVTWU9DB3jti+GjmwNPx7My3MuQD0CMFZKSyCsIz9EREvvC7GgilM
	EfbQEu6GHHmdBtDPU0nf2Tjbp7zf1ZAONwPAfBk6JmVFxGnZf/gU/2Q77AyYBnnggVpB20ATwz2xv
	tArTR9ZwH27B31mChD1Mt5ygiaNwA5l3K/eFXSn/430pbcOcZi6Qc+pV7tjpZjjRMFYDW9dZs3w8W
	rpbzF1uKZkuKnNl1fxbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggsU-0000000Exmz-1G2N;
	Thu, 24 Dec 2026 11:20:58 +0000
Received: from mail-oi1-x233.google.com ([2607:f8b0:4864:20::233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggsS-0000000ExmJ-0eE4
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 11:20:57 +0000
Received: by mail-oi1-x233.google.com with SMTP id 5614622812f47-4d198f1a591so1352950b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 03:20:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798111255; cv=none;
        d=google.com; s=arc-20260327;
        b=o/NioTC1A3p2063/HxpMpkbx+vhF31UyDs0daDdnUPeCKQ3X8NCdSEsA6PiXjOpXn2
         Sq6cwmK8G2lZwbR0uBYlbiMtz5AWcu12iywTnpFB5HWL+oLzdnRpqFVdHe/A261NpHbd
         vltnW4ECynBlAN1Gx2AxS/GgVPmvUJvePIKDpaA/tL19koG5F2b9iFPXkW3CnXlHs2wC
         ajI8Ul6P9+arbl2npc9R6PZk5e8TBEUPNkdN7nSUhZ9lFAmeca7JqXhMh4yNfmaXYVCx
         pF5eIm+slpXvmsYaEbIGMYQliSXexRGO4V5oGJgUO8mpY1d7w3vcoEs0TLo4yqvBBOja
         LTAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=;
        fh=sCVSAfnqBc3uE5Ik2v5n6tl5PsHv6FxGap5u7Tb4DeY=;
        b=Ch6tSw+QNNgl1bNjCytzVe2TrF9EG0XzZA025/uJvbrkDk1RbD6ynO4/dEbz3kRHcF
         OOJrIEGcu4PQ+/ZMFHFQIia3qs/bISUJrkjEj1GcKKHlnLHCuZuO8JZoLWRBJ0fKkB1a
         z4qYxVSsqkYz7D6XZ9/Rt7jIV+jPbqEknddEP8MyxYHfg+uGZlwAy/AOAO9ulom5YIAv
         tswNOBDlda4RnfP1pbrgT5x/+50w5njcWUDGhSpx4UF7Cfl+NgUF3nYEMW8sXFMj/8vA
         lkfz3pyyRr1X3N1saUges3325vR85v/cSmK6N7/PEA2JK8+IRi8VnBIMVxKvZzbAuQFJ
         CvAw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111255; x=1798716055; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=;
        b=SYTgMP5t5MvQPeW7Om7cHDkO7oxAoFD/Jv2wg5RxKDUsd1d0GVHJOEIeP932IbVR7w
         u22EDbCD2Jqt69Ln8+VWECq2BqA89venb7piua2YtNMQqALiqYW4qvyjTnCkuQQmbdWj
         B9PafA0lh4++kgIFVM/NPVb3tKVtH+zRhGOxAaZ9Wt1YF+Whmn0BMAOr8IuCGsPfEqFI
         vSBOYLHOLsM7BApkLbv8So3WUGWh+SKGxh2OmU87ik/xjTV54wvWCRr/t1uofJ7au2IK
         vfCQxfSJ5uyPhN6jzv4/VelLtgW2cAh+mpLY7D5DPK2kwvsmUBTlS6MWD8u86GX3whV+
         f98w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111255; x=1798716055;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=;
        b=Xh2JcER38D9ebSAispKwhGz2m06R6iaXxS6CNKuYRxm963qxEoWW/DUMk3tyb3BaKg
         zKxWPcb2cBu6N8qLGZp2ogm4HdfGs6ftIjNDlmFi8atsUqwWsW2r6RflVgpFYD42btW4
         wctCHOuOi5ET2v7BCbcl/OwjERcKigkNE+21TsTeKzqiut6xM5By9VKtMnwpOsddXIvL
         6aXld3gXIJ53qlY5VQIxw6H4KYF/IO5cVZ4d47A0QevWXeZFvuTGx1S5lfL198fwPu/1
         bwKpoJldtx667bBSWciUdv+UyZ92BHaJ2F2/kC18ErJ6+bFVHySu+csa9GrscLARYo3F
         dKjw==
X-Forwarded-Encrypted: i=1; AL+hErF9mg0LV25/YbMSTGnGECrP4o38ELUEaSfFu+TTvgL4oKLpoeXcd09T7pyXm1NtpsIJSIuvdmph4TGsMlr8KOd9@lists.infradead.org
X-Gm-Message-State: AB4q+uFNkwtQrpBBI6tWlNcIR78+Cbq9aIx3jygfby2n+7tx/Vvm8KEE
	1Oernq+CdrWfNHIcxL1iG9XOIcL+dqWmQZv59MrgApMO/s29kf/+3fql5VjLElENn62XH7WbqEv
	EkqO9Fa6b5yE2Ii4nM8DfKeGIi+8957c=
X-Gm-Gg: AZFdTZeRK9zI5EOZMikEEM6ayOHjzhEysVi6K7J9C8vNHmJO8ZyPDLvohq07v4t/42X
	7q4+5msqFbnvUeQ11bAnqwC3YbCMts+btv6DFJ8RufQmuyQ5B9OJuzsZf7F9TzzUJYaqVTbjpdJ
	9a4J9bFAV0Spr27Zki9HqxlB/7hWIq5s4T+LIMFImZSBFKMUJuaWGqcm0qFODyvw8QUlsVMHgvh
	O54gGgxJApJGAVZ6aiNwgnHVq9Y/qs/nFjHS8i+XhP+qQGmDM+JA3K6vIJ8jTAsO4PbQsaldzGy
	3kA6P5g8qBd1eCmmkLs/Zi5nj3ICQrozcIFCy1DW8dvIXd+ldhCQPv2lLqSfHgN51dPKDXJY3X3
	Dr8giP7Uo5Je7euNXJZvmPWET37HYEhDuNAxw7X8XqWDIIXNvHE3pN/q9jEV/YNK0sPXvZSeZTV
	22wqO/mIyk+p/i1Iv6ywsArXMr
X-Received: by 2002:a05:6808:164c:b0:50a:6fcf:d287 with SMTP id
 5614622812f47-589a3345400mr8465557b6e.37.1798111254896; Thu, 24 Dec 2026
 03:20:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223095529.953352-1-akkun11.open@gmail.com> <20261223095529.953352-2-akkun11.open@gmail.com>
In-Reply-To: <20261223095529.953352-2-akkun11.open@gmail.com>
From: Chuanhong Guo <gch981213@gmail.com>
Date: Thu, 24 Dec 2026 19:20:43 +0800
X-Gm-Features: Aa3M54pW6aKVwwCkbC88rTf9bUIib1fhc3GSKQad7_dTLBRljciQF4VpxZocFxw
Message-ID: <CAJsYDVJGSQSTKX+nzA98CZMzuD6CPSHzOC4Ngsege-+UJ6_3og@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: mediatek,mtk-wdt: Fix MT7629 compatible
To: Akari Tsuyukusa <akkun11.open@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Ryder Lee <ryder.lee@mediatek.com>, 
	"open list:WATCHDOG DEVICE DRIVERS" <linux-watchdog@vger.kernel.org>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_032056_236233_48C0CDAB 
X-CRM114-Status: GOOD (  10.90  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

On Wed, Dec 23, 2026 at 5:56=E2=80=AFPM Akari Tsuyukusa <akkun11.open@gmail=
.com> wrote:
>
> Since MT7629's TOPRGU reset layout is not compatible with that of
> MT6589, so commit f20038554558 ("watchdog: mediatek: add MT7629 reset
> controller support") added dedicated reset support for MT7629.
> As a result, `mediatek,mt7629-wdt` is no longer compatible with
> `mediatek,mt6589-wdt`.
>
> Move `mediatek,mt7629-wdt` to a standalone compatible and mark the
> fallback as deprecated.

I would consider mt7629 wdt hardware compatible with the mt6589-wdt
driver, as everything mt6589-wdt has is available on mt7629.
You just don't get to control the extra reset line without the new reset
number patch.

--=20
Regards,
Chuanhong Guo

