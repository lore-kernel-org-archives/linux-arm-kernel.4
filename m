Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D51606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 14:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0E3pVc8t;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLWgeAop
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=; b=0E3pVc8tjmZzbhAniSZU1g6Uwp
	UrHXKZbwZYw3aFPnP2K18oGQbBk6VxbZcgyB5CJOiQIbWD1/w+I4UPnkR0BETd3i4w4pu7w7aHJ8y
	YxTXlEJO8NVhjt8nQW1iHKdHVkKGolXvESfy2UEtOIOz4w0GsL4nFGlkEc9LsSPV6DjZjBUEVPi5j
	V5q8ZN/sBp6bx5f9+lI1rx1gdwt9UHcrus/wM8pIy2D3C2hrGAcIcoapMY3dqZBj/W2juv2yq5Owd
	kvUvNy2v4J76n5BOywqRoW27yYCIB62IDGtliHshQX1cZN8Yt5CeblquhCdcn0NbjbmwlT6mGRh9z
	bLCu4YSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhSMQ-0000000HV66-1kDC;
	Sat, 26 Dec 2026 14:03:02 +0000
Received: from mail-qt1-x82d.google.com ([2607:f8b0:4864:20::82d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhSMM-0000000HV5M-2IC4
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 14:03:00 +0000
Received: by mail-qt1-x82d.google.com with SMTP id d75a77b69052e-55eba406428so47839111cf.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 06:02:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798293777; cv=none;
        d=google.com; s=arc-20260327;
        b=OKNls/v03GhCkbaFFZKnDE8DEhxJsBIA33Yp2e3X92POR6fEXgGmZULEAEuWeaLaBa
         w6Nv5HZaNIXPdmLHHQO5FkPpYI/1FO2PMKP9x58R6RTdU5DXwZCgF3zF73Q9TFIkdYsF
         2UWynjD7JjC/qL4wF0CFUbKpH7ErlysWX7uxJS6hsXY8cz1vQt1xciSZSXg/rb/wQ+WJ
         HSNo2DjAfwWuDumtr7oVjbJI/TMTPeTDy6DwQ7SqdbNT94j6X10xoVtxssBPxPtUxSRM
         RgnFW4CIgX1m4i6ttO9hBhmK9sBDDwbT4xybxJfg9iVganbohRfTQQyOoWByneahe90g
         gX2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
        fh=ir0PeBLBiB/yCurNVAskTI2WlGVQAebITAuU/8LxX7A=;
        b=Y7xUqyOJAsL+PN3Biwat8bTEKPr/XhHDmjRNJZBwjw4RKpV3m8SH3PiNcc3u/26bEj
         YFzSWTNxO027gY/XOFgpKWrkK+TY2n+Vx9GgWoNpOyQZuKkD1g4ghQikihrJsZ79nKkq
         uUr91PKje0KCVtUySMqiIQYgI1bpk/bDwGFghseUcCDXCbEUjrEuHojh98zO2gezy1rI
         t7nB3FLBrSmmIOzwXYvnRkNcA7U855DdWFHOmrAUhgFwVnxJyzpJD4Y51dUXuvZ5US8j
         sp9a/kPefIcdH8/t1j/YyR91vaiHNfOg9V+BdBR7a9lNgme9Iinnn1YpZOyHXdNFTJgj
         wKsQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798293777; x=1798898577; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
        b=CLWgeAopl7CzNP+PQcxAcIPJuR+b3+8ejiqrfu68AzgwhCQqWdY3oO0Tb2Sd33BII0
         nxOIe0HQS+jpZ04Kj8vo6ow3ViV4aVTaS1cr8TbDvfXNAAnHBOHhZ4gi+zwtajUxz2cY
         whZMh2hFgpvaz9zWU2epRT2n3FJ/XGOGevIiph/JCPM1U5w0UtFuSiuyeBej8ZaSWAE5
         2RYD0Jsun3b6WAZxFIyO042gGujY1Bcmnm2GhN1yGEXaghrh5PKdSyIaG25PmFC5xiDg
         Vwc3ZoQxQgfAS4gePGKpwLYxwTsYbuB0ZzjKXRxfvuIjC1B9GqNs6IjLsrMyulWr1uWC
         tS0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798293777; x=1798898577;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
        b=RSchzOwHyU50Pzk99UgpyUHhPOQTxipL4qIAtD43aA1dCgvCWP8BTvZCNjW4DawrBo
         Tx0EPdAdJTb/6I4HWkxKpS1vWefVrq4nPbZ8qNYaRYvrFxaX1ex2Ydz9rbddjycLRttx
         rreQDYVgU0LMrOtadlpx0NLP1RWRvzsyY7kazER54TjLYgYnnAP6RnxuRcOJCF5rTFz7
         v7Bj8ln29wtK0/N8dIyPg81JJmnUeiRHECGiUx0BQd3xKoKbGFUDe5bBlwwBLuyZsb0l
         c1Dsr7d0zHTrg0GPg0r1f20yNfgnpAITP18059N1nz0IBIJmNvOakeU3+ICr2HVWhiN2
         JLlg==
X-Forwarded-Encrypted: i=1; AL+hErHQ3FYQgQzxzgWCEGYPv7VQmIV32QKIWwj4NeTHIalHia8yKTyL9av1IvyPytYG1GH0saodGDk1MpPyMSSMJAzP@lists.infradead.org
X-Gm-Message-State: AB4q+uEAuXBONYPAcpkW/Ftu8Tmmy8wCN83xtwXdHYsPxQXhxjWUwipM
	dCw5xzAGZyhTnQ/ISoIwPShmKduyJxp86RK75Udy0HTcyLsLPbIK6okIvKrQaqbs+sSOuwSLxNn
	GDaJqm9KmRe1TNBdMs8nhQy1QhhlEUO0=
X-Gm-Gg: AZFdTZd4YS1K8Oc2RxsU4rJ04vMKhx7Akr7iytdVqeLxrYQlsp8jIekok1EbujmtDFF
	Acz/YJ+B+C+FV9eD+YcwkFDkIPfpgiLd03xfTrluoREt1RkVz3C9LesrpaEOjvDq1+FqNvu/9ol
	kchIvf5IT7DXVWhEJFF+ohswbtwR41aExxrOARbb+G9lCTy1o1Dd8xtCoM/iTWZduu4SwS29CNM
	5YzQwVDAD1PtU6xuTqakemjMgOk3844U4YiIDvcupaJI/dkG7SsDTGC2P6xvd3DIttgHPDOvAPA
	Z7zItp5P2PfswLeDcGfqKjJTEgTtwEUJFbLqkh1AALIgwIQo+8EsrFkgoIqVQBcRmDmU9wJAwfY
	LcRmIAgS+vnRzJM0T2unrwaBJGYlEblQO+xuy2ueuIcwLn+Oinf0KwzT3bBVuFv0gR4aUZIoC/D
	k=
X-Received: by 2002:a05:622a:8c1b:b0:560:94ee:96e0 with SMTP id
 d75a77b69052e-56094eeab54mr245806101cf.75.1798293776958; Sat, 26 Dec 2026
 06:02:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260716171733.300885-1-akkun11.open@gmail.com>
 <20260716171733.300885-2-akkun11.open@gmail.com> <4fa4fb82-2118-4ddf-9b8c-510b58835b5f@collabora.com>
In-Reply-To: <4fa4fb82-2118-4ddf-9b8c-510b58835b5f@collabora.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Sat, 26 Dec 2026 23:02:46 +0900
X-Gm-Features: Aa3M54o86pKbdKNvxs6lfbalsLbbDWzT39tteLjyuQYrGudTYHxIPDrRP1Lwos8
Message-ID: <CAKr_iV4Gqb2zqh-Dr3RuAWwbWGvahONu5SfwycOc=5vwdLA6fQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] dt-bindings: soc: mediatek: pwrap: Add compatible for
 MT6589 SoC
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Sen Chu <sen.chu@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Macpaul Lin <macpaul.lin@mediatek.com>, Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Flora Fu <flora.fu@mediatek.com>, 
	Alexandre Mergnat <amergnat@baylibre.com>, 
	"open list:MEDIATEK BOARD LEVEL SHUTDOWN DRIVERS" <linux-pm@vger.kernel.org>, 
	"open list:MULTIFUNCTION DEVICES (MFD)" <mfd@lists.linux.dev>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_060258_991364_352E22A4 
X-CRM114-Status: GOOD (  16.47  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

Sorry for the late reply...
I'm currently working on v2 of this series.

> > @@ -19,8 +19,8 @@ description:
> >
> >     IP Pairing
> >
> > -  On MT8135 the pins of some SoC internal peripherals can be on the PMIC.
> > -  The signals of these pins are routed over the SPI bus using the pwrap
> > +  On MT6589 and MT8135, the pins of some SoC internal peripherals can be on the
>
> Soon, this will become
>
> "On MT6589, MT8135, MT1234, MT3456, MT...." :-)
>
> So, perhaps, it's a better idea if we say:
>
> "In some SoCs, some of the internal peripherals may be accessible only
> through the PMIC.
> The signals of these pins are routed (blahblah)"

As far as I've researched, only MT6589 and MT8135 support this feature,
and since they are quite old, it's unlikely to be added to future SoCs.

Since the list won't grow, do we still need to change it?
Or is your point to improve the overall description of this section
while adding support for the new SoC?

Best regards,
Akari

