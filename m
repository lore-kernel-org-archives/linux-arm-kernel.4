Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD02E606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:36:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yDRvIKDx;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=bMHW2Xtb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fZjBizBVN7LedLDbpGNiYIw22RKFerPmaATLCEX4/Xg=; b=yDRvIKDxOvjFuK
	LinXgJXlJRuWqWc2pajv2uRlODTtcbH/dYRy3XHItmyiCtQW91RpfBk+i5+tfjIDc/BlvyWDow04M
	fSABDng2yFRbw811ikRIzUHmkfBRy2rAgpBo8Edg3ULG8GJkom/YKzkkMIVwWVupFRhf56QFkBiC/
	21qdE5wwITzLR7/BDnVRMxVCiYDC3vRMCcp6VujnyWCsU7D54xxXkgg+IYsfOcvzMZfLTpM+bvjTw
	xCip929kGpOTNhBYhj6/Z4Vcp5EDcyE3QdrE77e1qqpecn78UmJEvkj9BhEfUiCTj0QxKM9Ul499P
	PdD5t7lYuVyrYsHi6pZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWFq-00000000wy3-0Sh8;
	Fri, 04 Dec 2026 16:36:06 +0000
Received: from mail-vs1-xe33.google.com ([2607:f8b0:4864:20::e33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWFh-00000000wwv-2Anb
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 16:35:24 +0000
Received: by mail-vs1-xe33.google.com with SMTP id ada2fe7eead31-7cc81984fceso450863137.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 08:35:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796402116; cv=none;
        d=google.com; s=arc-20260327;
        b=ah/puU6yHx72PwsW05BUxd1Q9nEL3botwGBnFsidCbDHfSDx0jb27wCXNn9tUVPiXM
         Kj39b6lh0DuGxghQEB22ZoG5CgJXJcrpDE4A7BHqvRPAYObzphqdmKcNg1e21oQRDMEd
         8+Eui2B4jCXYq4TLr7UuI48h+dcIIF4p1Mb5J1WrpGPasEW2y8PAYSuTnqN0S1JOsQVF
         Wv3KTB+/ZH2uwC9BOl4AfYKMWFvbyoQV7ya4txKOMrxZiajGbb8QCgDwAH2A1Eb993Wb
         W+0LtlL1NZbq9K/XHfT9qSlGALXtX8zYOlSj923j5LWgBneZFmqrMyQ3tYoFNJufWYFU
         qcfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fZjBizBVN7LedLDbpGNiYIw22RKFerPmaATLCEX4/Xg=;
        fh=aUS7Z5uZ3h13gXfcdCzfUQiL0wNtj5QLd4eWO1ALLVs=;
        b=U0sX61vDC7+PlKsc8CePifmgCmeZJKMqYZ6MWKu61YBVoodOetg6EmLBBOIMatzAts
         yFJGtZrUjCXy+xYtIWRaHoppmryh7LA9+VBB3SV92z7bJNUjcI0RQ4MweE1K7qyXwHvn
         5KRt8UHErPWujfDe0MavOYJe28dFdHZ4OpRr06llLXcaam6hKCT8VMj62pxVUzQisqJL
         F+1bxHWe+aMQoweIJz5sGtTwDqWzav1KJOKUdyS06HGHnHj1BBvDqmAIIeeBMilPgEgV
         L0S3+RiW+nTDQfffSyeQPN7C6lgSTNE8mJ8nZXfyIPLYX7mxLKSe/gThv4hz++5D9B0d
         UhtA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796402116; x=1797006916; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fZjBizBVN7LedLDbpGNiYIw22RKFerPmaATLCEX4/Xg=;
        b=bMHW2XtbeT2ca7V64stoUDJoJolprbG4Hs5+U9GpVFLK0gu/70TEVhun0JtXA62A0q
         I7R3EjKnM4tX3WtzOx6jfJpgwQtB/NyLd/Irvvr86xS6RAlFhE9XXfwpJzQWk6E/G2Mq
         WPJU9HmmlXwxFdxzbL3GcK41ZDf49LP2iOQ5w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402116; x=1797006916;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fZjBizBVN7LedLDbpGNiYIw22RKFerPmaATLCEX4/Xg=;
        b=iwsNB5p0rZYVVTrM5rry86l0UV1rzOoZHdC6sH+kJVI5EN/CoZyPEt8to+qe00YDgE
         yuY0r9xZ1tvx4VPvQQHIXfMvL4L1z0H4mETIb8ZHGugnY9Ef2XJt7XSAXQ29j/VENii7
         syjBoy5KwfuT0HEnQsUiYhJteVqYy3CbtOGfmykKPIPzZMyWRxtUHzARN2xKfKcjEo6Z
         bHeZaSBwY5FnUfoQF4203x8pVZzy+5HY3ttbTLYsCs48Nv+7m/c8U2FWmuTF43QGiFdx
         65jsT3J/Nvw8/V4k9AwkklgHJVAu6JxcSWAJ/4fX2317Ix2aquN/z6xgo3/1y50QVqBd
         MKgQ==
X-Forwarded-Encrypted: i=1; AL+hErEomu5iJ+ajzgff0NLypBgHHURi2x+iMmNhX1zNAIHCHSndua+j0jRUl/hmirJSO69JZdbQ6sv5DDpdI5aSIRrF@lists.infradead.org
X-Gm-Message-State: APuU4Z/yOZV37XxXPGpUU9DUhtH6i8pIngx2Y4ytrZKd2WGfV+dswIR7
	egMnMqXwp2lzvdMzX+wkTgOHNynD/wUk7SkDcaUJ/1pOimWabXRxPv1qzSiyjcFBZMVUnNwbJOq
	VwaG4KxzzSGtB78itbacdY4sq5HLTXiDFDicMnVbKyw==
X-Gm-Gg: AZFdTZdi1QwlxKmOTIsgnSP40TbcjESkRGegsQ1tn3mWZVGaocckBivmfqhVguwT+s6
	ppozZbMMEa4A7lnybHb3e9orGbbmvHdrZAZNjairKWif8kss4F6kxCKpMuN/7o6zqTy38JeYdtM
	SV608dze+JPFxkX8jsG8PM5XX4LkrKQ4WELnYvHVJugoWwEmeLyMeVlDT57yBL0Tsll3QW1/2Ia
	VdIC++s9Azn4QuqArX4ZooXaj3UFZwt999lVYanUxkUNKmp9M4CS2MGMLACHffoYYTNsCUyTYnD
	yKh7SZfJi02j6kTgnBn8rCk5ZCln3xy+MCzsozwERvw4ebZ7bypxoT7TFTEidaE1J0fH6yWWCxR
	QgeZV6IY7bsPTzI+IIqQwGcDzu1M9nwSXlcOWieDSOfoGqRmF+3VYy0IlHxoZ3R3Y6w==
X-Received: by 2002:a05:6102:148c:b0:7d0:b125:79c3 with SMTP id
 ada2fe7eead31-7daec85c4b9mr2025903137.26.1796402115672; Fri, 04 Dec 2026
 08:35:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261028131823.2649142-1-dario.binacchi@amarulasolutions.com>
 <5dd92812-f44c-47aa-a8e5-94b0c1fd018a@foss.st.com> <943381b1-d8b7-4eed-befc-a4b93fcd3622@foss.st.com>
In-Reply-To: <943381b1-d8b7-4eed-befc-a4b93fcd3622@foss.st.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 4 Dec 2026 17:35:04 +0100
X-Gm-Features: Aa3M54ohNaIbVBKuUPMcblhS4wBV73RXTwHFS2lyt9IK_9O1wy_lvRPQtWp-tFw
Message-ID: <CABGWkvqebXYEitkmC62Lz+=u2fsbnaPitwHctv27eS0ZoxURow@mail.gmail.com>
Subject: Re: [PATCH] drm/stm: ltdc: create blend mode property
To: Yannick FERTRE <yannick.fertre@foss.st.com>, 
	Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>
Cc: Philippe Cornu <philippe.cornu@foss.st.com>, michael@amarulasolutions.com, 
	linux-amarula@amarulasolutions.com, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Daniel Stone <daniels@collabora.com>, 
	David Airlie <airlied@gmail.com>, Leandro Ribeiro <leandro.ribeiro@collabora.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Maxime Ripard <mripard@kernel.org>, 
	Pekka Paalanen <pekka.paalanen@collabora.com>, Simona Vetter <simona@ffwll.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_083517_791333_A0D84C12 
X-CRM114-Status: GOOD (  14.85  )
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rapha=C3=ABl,

On Tue, Dec 1, 2026 at 10:07=E2=80=AFAM Yannick FERTRE
<yannick.fertre@foss.st.com> wrote:
>
> Hi Dario,
>
> thanks for this patch.
>
> Acked-by: Yannick Fertre <yannick.fertre@foss.st.com>
> Tested-by: Yannick Fertre <yannick.fertre@foss.st.com>

Thanks Yannick.

Could this go through drm-misc-fixes? The warning is there since v7.3.

Thanks and regards,
Dario

>
> Best regards
>
> On 11/20/26 12:27, Raphael Gallais-Pou wrote:
> > On 10/28/26 14:18, Dario Binacchi wrote:
> >> After commit 860e748bddcc ("drm: ensure blend mode supported if pixel
> >> format with alpha exposed") we get warnings at boot:
> >>
> >> stm32-display 48010000.display-controller: [drm] [PLANE:37:plane-0] pi=
xel format with alpha exposed but blend mode not setup. Please fix.
> >>
> >> The LTDC blends the pixel formats with alpha by straight alpha, the
> >> only mode implemented in the driver. Create the blend mode property
> >> with DRM_MODE_BLEND_COVERAGE only.
> >>
> >> Fixes: 860e748bddcc ("drm: ensure blend mode supported if pixel format=
 with alpha exposed")
> >> Signed-off-by: Dario Binacchi<dario.binacchi@amarulasolutions.com>
> >>
> >> ---
> >>
> > Hi Dario,
> >
> > Reviewed-by: Rapha=C3=ABl Gallais-Pou<raphael.gallais-pou@foss.st.com>
> >
> > Best regards,
> > Rapha=C3=ABl



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com

