Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACDD606A331
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 18:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UWldqeHH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0xEbgLu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=; b=UWldqeHHnFen2i
	gP62pKvmmNprzhhpgec2kCSHCs2pxfjzGNZ+3J5/rEvgO1RoQ4I+T5mcl6tBwYp+1epiLtfjzemkB
	h+WhiBFltB5wokAfHNt3iHU73JkyoqV1D2k+5SGI4Rx0lHGPrjRGg65scRH0Csc2+sbJd9RADggMy
	Crn01eZot7Op/rgdbh8kny1JVL4AwnW8vD0Y3MnetHtrDkqoRVOfLSCb12S2OGSt4VH/3Z9tQPjAv
	G8SYuPpbEAXIPZhLQl5mL5dtnLPQYQPViCb+fy62xWKEu0HZkJ8NvukUZr7x/FTT7y8xeLuIkh9Bi
	Ebciv4cq4gizbMC+myPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWyh-0000000BM3z-2Uah;
	Tue, 15 Dec 2026 18:10:19 +0000
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWye-0000000BM3G-2Us1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 18:10:18 +0000
Received: by mail-qk1-x72b.google.com with SMTP id af79cd13be357-9495c633eb5so68797685a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 10:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358215; cv=none;
        d=google.com; s=arc-20260327;
        b=FSxpBGC3Zd8rjU/wDXVrRwXRex4owLoE1xkOmT+fEsrLtJYgyC92OvHAzYZ1YaFGt7
         tB82wMpPDxI4RLxqBA2RwggTQxpUUxPr4IPAA/JgReFo4W1VnxEHkb+P4hXIyeZ1QqWY
         dkJgY2C4lMp9baH1i4jKiavu3n+s+qnaBS82DoIIaw6P5MPd7w12TJySRg+JmWUh7TMM
         1K7+PdI0HXCQ9R5zIxI2FTd3VJY+QwzZ29Bgie75Q66WF+WjPLDurtow9A9FQZQgjA7g
         OKgKVjhDlQ79ecGJRhKE9W27i2vvFackVziyNCqdIrkeSt/B4pebo/gZQE+NJOSFAjyh
         3Bug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=;
        fh=St1WF8yAz1MZsRQobmcYzSklwcFXr9c2clOSu5fDWN8=;
        b=OQrBCU+uVf5TW7CuPXl7hgdCjy5YXNef00ZRYhD+dZ/QdIukGjhsS5QBgKoIFZnPnL
         MQ2rv+cmBuCWpxj3xaZICUKVY3avPPsDwPlhEs24MLZd2VrTHdSZxGGCRvTDx997k1Ov
         EEDHjcBUFO248AR/9cNWRjm6WV17jnjMXK8dg7lIvkBsyCKl3mv3kAccYW6GUkInTvLk
         Bz2oF2gFwj21Ok7EgR0a31zj1bA3WDPQk7J/5h1ROitFXpQFgYqbxkkvX3WMMkV5Csiw
         W8VRurWJsP0ZonrBzInTmkr/vRVbWUhgxPcFYoCfyq4QzrSLUaKhkIdpCCf/hdP4gmJM
         49hw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358215; x=1797963015; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=;
        b=t0xEbgLu5ogi4CDoSCW8ethmTwjJHTXqtL+gXnA/OUZYkwtBBAfp67dbj3q3mFpUV5
         GEidEt51ee6e+Lk0FRtdCYmxsYDGSyxMmmXT7kCkqi3Gk2gHDYO3SNKE421LYHmND/qG
         Hwpr2wTelRYrdDm2g6up7e48yftgHHAvU+l5fp2qpIB2TEUCHfs8+eK1I8R4+cAmDmyk
         2f2QbPZo5zlr4JB6ECLmn+ofDYo1ISHPlgVgPxXOgYDAGzXF7Jc3BH8vmWnpBWcFpMm1
         XpAbsCHF7RO3Vt38QPzaT5e4nwWOuWm3BDc9FIZ3aSgaWh7kDlesenKe15twOEhZtHEd
         Wenw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358215; x=1797963015;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=;
        b=KA5YzCiD2n8ydryKj4a4tL4xVvypfXG7OYCmaHfqOw13ds5CeIAq4PDWXIrdv9DUd8
         XEjyx20QW/hPNRq8kXOmISuigmWBd/bh5vx+lszheWAZB0Bij4oFEwFqdi0jvS2zPowD
         WrnJYRpRSn5IvmBVSrxgwn6SttajA68gT3LtFZtDfFMVIKOHeRr7DBBugFIcfMYiVY1m
         +WB+mBCdZWXBfCUDOJZo2q7xtbqEXLbZ32mIeAz7X2e08bFH8MFwbf7wn92ejHP1vktD
         w2JEF43WvgJgdfpswdu17ttnPwRQNHc3Su4NPVoicB5OqCPDA4PQYa8ONsB90NXvPb8O
         xi7Q==
X-Forwarded-Encrypted: i=1; AL+hErFoBI9+J2LiCC1a/JhzMi1JLll8Mv5tpOv5Wm/zVt+gcf40iY1VghXSWfSk/121kvJAhDd2sgwbVCB4J/BfBKuM@lists.infradead.org
X-Gm-Message-State: AB4q+uHGCS1Q4QaZqXWPPCeQi+8m6HGHfBIMJ/bERTSY1bw7/bN+pO20
	MkSHmvYRVjImvc4pJewq9xt9z2vcRQGeX/e8/XIUQIN5nV6Zc4qcr4AEnJK87QzqiSG3DeoUWon
	FR5BEomM78/J2buEDoBxwFcsItsi8C+Y=
X-Gm-Gg: AZFdTZdHWEMW7WtW5Anv7yRYbHVNlLFI3jVCBPripUfrRIoi1OQWb++NKx5UcnM4Qxk
	BH+yZ2JewCv5Ev9G19wsv3YVA58sFoNf0LHWaZa9m72eYjB7zps6kptp8FIpn4MhgzyjC5b5BjD
	yLxuEic512Imp7BNn9TI4dRdL3SefjztzbwChQnQF/QC6j+a+48Z/M392a+sTAdkXsVS3d+sLz+
	uwjOU9DY0T3Liq2gnrNhnMiGqnWwubwYtYZC4iUA9QFrGct/PM6vxOKS01BhQv6rZflpd/HC828
	ZUEL/Yizkefi8wJ5x0M0GmY18KFpJn9+IZdWeUMSgo5OxfB7ckHHZPfPowM7xjM9QtK/P0m+lLw
	vP8A726bspI3cNEwMvHa+pa9tzdfQ1fSEuEhMRbZp6Cq+wA37SwCCjTo=
X-Received: by 2002:a05:620a:4505:b0:943:e946:8c6d with SMTP id
 af79cd13be357-94b00314657mr2031829385a.72.1797358215157; Tue, 15 Dec 2026
 10:10:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129014745.3375923-15-akkun11.open@gmail.com> <f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com>
In-Reply-To: <f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Wed, 16 Dec 2026 03:10:05 +0900
X-Gm-Features: Aa3M54phskGHR5hJ_avnYX5sRs-bHJn9FGUUcVOW9WtTwIlpHwXb2bECodjWnyI
Message-ID: <CAKr_iV67e_dtOh3KG4XWSKCPqoqyE3bWqaq0PyvZgEOsBf3KGg@mail.gmail.com>
Subject: Re: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs
 after common probe migration
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: angelogioacchino.delregno@collabora.com, bmasney+clk@redhat.com, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, jbrunet+clk@baylibre.com, 
	krzk+dt@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, matthias.bgg@gmail.com, 
	miles.chen@mediatek.com, robh@kernel.org, sboyd@kernel.org, 
	wenst@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_101016_666062_B14FBBC8 
X-CRM114-Status: GOOD (  10.31  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 6:56=E2=80=AFAM Ryan Brue <ryanbrue.dev@gmail.com> w=
rote:
>
> On Sun, Nov 29, 2026 at 10:47:26AM +0900, Akari Tsuyukusa wrote:
>  > Migrating the MT8173 infracfg clock driver to the common probe/remove
>  > helpers stopped using CLK_*_NR for onecell data allocation, causing
>  > a out-of-bounds registration due to an missing dummy slot for ID 0.
>
> Tested on MT8173 (Amazon Fire HD 10 2017): v7.4-rc5 with board patches
> and the mtk-clk-for-v7.5 tag merged in, KASAN on, two boots each way.

> Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # MT8173, amazon-suez

Thank you very much!
I've added your Tested-by tag to my tree for v2.

Best regards,
Akari

