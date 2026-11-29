Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF43C606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 09:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z+z7j+gW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GDRdDLXR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=; b=z+z7j+gWDGX4mjEK16B3gp0fGr
	Qr5+iVb4lMieoqb4KZD2xVCYU3sqdtGNNtAP9zUpOfOlMA9eEvJFcaP8t2skMIMGk4tANgEXS7LnF
	53JAmeAhM3oJpoEnWZToawpA2tgCjQcWYcpIFfvCsb04gWHxbwTyQen7sklT894aaxJnA996CLpCx
	mji71ZuPHyIQUGCmHcBpHaqtptj/PVCAGomFmkwMeOmTErtSYqz9epKFuvPmzkVXZb3EoCzFy1sdf
	k/6WrBFLYj++90a+Yfcmo6TlUuBNIS4gVmoHyXS1QN8WnC1AElCn6sq9pJcGl3IFyIcpWG+yb3NCy
	ZOsIacsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXauI-00000001ikJ-1eDE;
	Sun, 29 Nov 2026 09:09:14 +0000
Received: from mail-qk1-x733.google.com ([2607:f8b0:4864:20::733])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXauG-00000001ijm-0qa4
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 09:09:13 +0000
Received: by mail-qk1-x733.google.com with SMTP id af79cd13be357-94961b68685so772798785a.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 01:09:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943349; cv=none;
        d=google.com; s=arc-20260327;
        b=Ea4M1lXg2XhmgL6+Jiv+HekkQViv2yFf2mJQNyL9D/6P7G8DSySXkGa9dDyltwzJpL
         kLr3wcmTJtVIJxk+ZgNnkMH440uf+D0/23CJRMk4SxKrWYfLoX0Xl60VUigr3cU2Mktc
         f7j5v4p9iHpcuOZ+QQpvItBMt9VelGgIfFvS/EScVMFz613CIKjGwzbH6lEX6X5uYPPZ
         VIJbnteiUZKXwuEJ/sOfeWsEi3QqKDVsAIDeGQFjBt9ENE+dh7VsJpsYkhjIhziBpWbR
         DeG/fek5CAm6EHkDbNBoZ+Qlm97C3YpT1+wJzfMjMvebBqJnb58hOWi5yQhaBRUwaymK
         ZR/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        fh=vHkeD8KbBnnsE/4DJgvvO85wn1OtDpSs5gmQo8R11OA=;
        b=rg3BtIgp70tNkpPYKoJ3B7KxY3fKaP29yEtK6OjMrZV7hxV7D4ShRp1YiWGRnrJgLQ
         vOBDfZz/+csuXZGPw1c0obRLBA0jkrbq6fLA4hRc4RPWcxj5U/FssX8f7z9JYsA4/Yw5
         icwGVP9hhWVRaOoCJVy2TcCQwl2eHHQWfCC7m3plbsSP6r56QwhlPxfhxKvXQD1sgFPz
         T1jI0dF9f1HBL1griW8z55AsjjkLc9R5OddHMaOc5xQCZyfaW+dnJcT2wh6NvkfeD60O
         xKJFzFicBqbB/oK+rhng4AxJVwmu5bOJgcdXaQgr1bQYQSYTU9MGu5nNLl1py86NCFCe
         uBjw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795943349; x=1796548149; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        b=GDRdDLXRGCsqcGFcw36+svvvozgN5Q+FlHlnzBG6GWxpz5iCmy2UMtdN6zZBx03j2o
         igkIGm95e8SoEifi2nSlH5eUkrIU8s+2E0wtvkSvRxc/FWQNT9U/xqxV7yJJMvGdhGDe
         ygRnTBbPIlOC3lvsu07fnOBi72D6es51j1Gz8DVAC0EUjm1U/nGhYTPcm+nkSmsAiTyA
         U6sKynxCzf711pnmrQcq8QzrHuDNS0d0GLgSzI0LvfF+3xT4ZLXsQ2hFQtE+80+/FYFR
         abFv5zKHdekjy/HT/V7mDrEIzI7pvTHy8E53LpfyJUfGNSs+teibcVRo4t4BeHVnkxJS
         aIWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943349; x=1796548149;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        b=l2DLJKg069I8W/lDsBMEYr9/RxeMCFYGLcANpdcSIzB+qNpiirhAFhnvu83eleqmSO
         2Jgdjx5iK0nlM9sqfSzZNOmVE+AL67OunX/Z65mUzT11E6IMXC+Ebqx0yi3/R7Ra4Tsx
         njInkDHJh0shm/RhxC4dzSZe2JpxDyipR1rfqMk84tTwCcxdVyMq08ANMnPwPaWBljDJ
         GyxHciV0YTlTRPqWTIUQV8CoZTjbM3atv/boEzB4GcmIVKoLgZ/4ZvVRrL0hhJxILWrk
         uaAVBmvjRifctbRAjfanRogoQjbCD/2gjtPknK2kYu7ttwK/HJzJ3JXFXFe9yzw05X70
         VSng==
X-Forwarded-Encrypted: i=1; AL+hErFL8diLV18/Ig+c/u7keNvkxP/Fe/wK0L52kq1T3P49rCt1C6+yC5ZhyLnEF2o5/fORrcXveCGUHluLAIKrXkWa@lists.infradead.org
X-Gm-Message-State: APuU4Z8woPz674L9vT9/DXf8+I8tvcumgdKrGabFGOuH5Oc46dz7Pz7P
	9pv4RuM8e51dd6Juwbw+Z9mb1zdSSCW7OmRbgxTFfggytCzw8vQUhQYC1Q+CIORQD+Z2W5IXmxj
	PXxokBv/EId32wiRmjQXl1REmXmRo5RpQD8oMtoGlMw==
X-Gm-Gg: AZFdTZd2DOjWyEBFd23xFzA/kXcKg/P/yexjx+t/Zl6s9TZ3W1jfcZRlWC+kXDgYbt0
	Yb1hE9g/3MXWZdRnmU417zo74AGM7S43iN2gFn+1Mn9c0o9VjfIEDN1GnyITHmruLQJq+2QoEH4
	cLMv8d04Vkbhl0vjA+YWNac378BkTvKYjXHdsvRCAFLP2lqvKEwmyfEVOa5aA2+FIwGBZbyAkQ2
	OW5ahtS6GwfC+WFLoXsSsnSLwCQm5rhZgkgVfRzgi99RZn6JBNBnJ67SWKB9QgIdio8kMf15G0p
	7OpsB1n+gbmyZh8eJYnHdZ5dh6Xtj5xCjdTQJ1snIcSaw9FvuXruVeq42EvAmpNW+pa2MStXIRA
	/Q5oO8QVcsX/7tBs/EKrUfpcJ4YLpRGRd5WsYYk0RO/MRQQVszzw71hGrivnjFYwFlUcnBu4NB3
	WbHQN89Z82amxa6ERamnc=
X-Received: by 2002:a05:620a:2856:b0:949:873d:3dbf with SMTP id
 af79cd13be357-949bab58cebmr5607247885a.59.1795943349594; Sun, 29 Nov 2026
 01:09:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net>
 <20261023-thames-v3-3-3ab40aa17157@tomeuvizoso.net> <20261026-encouraging-musical-piculet-debfeb@quoll>
In-Reply-To: <20261026-encouraging-musical-piculet-debfeb@quoll>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 10:08:57 +0100
X-Gm-Features: Aa3M54p088p2E6A7GgcpyVfXAcHpn3uSf2z8DN35tS-j3XUAwdabl24tI07yYyU
Message-ID: <CAPsqS2Rapsi407Eop8D+SqujFvc=8H1207r_B5=0G8skdMFs8A@mail.gmail.com>
Subject: Re: [PATCH v3 03/16] dt-bindings: remoteproc: k3-dsp: Allow
 referencing the timers' power domains
To: Krzysztof Kozlowski <krzk@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_010912_278646_448D688E 
X-CRM114-Status: GOOD (  23.69  )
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
Cc: Nishanth Menon <nm@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, linux-doc@vger.kernel.org, Kees Cook <kees@kernel.org>, Bjorn Andersson <andersson@kernel.org>, linux-remoteproc@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, Andrei Aldea <a-aldea@ti.com>, David Airlie <airlied@gmail.com>, Sumit Semwal <sumit.semwal@linaro.org>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Tomeu Vizoso <tomeu.vizoso@gmail.com>, Tvrtko Ursulin <tursulin@ursulin.net>, Markus Elfring <Markus.Elfring@web.de>, linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, linaro-mm-sig@lists.linaro.org, Chirag Shilwant <c-shilwant@ti.com>, Beleswar Padhi <b-padhi@ti.com>, Jani Nikula <jani.nikula@linux.intel.com>, Shuah Khan <skhan@linuxfoundation.org>, Robert Nelson <robertcnelson@gmail.com>, Randolph Sapp <rs@ti.com>, Mathieu Poirier <mathieu.poirier@linaro.org>, Tero Kristo <kristo@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "Andrew F. Davis" <afd@ti.com>, Thomas Zimmermann <tzimmermann@suse.de>, Krzysztof Kozlowski <krzk+dt@kernel.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Oct 26, 2026 at 8:51=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Oct 23, 2026 at 08:39:28AM +0200, Tomeu Vizoso wrote:
> > A firmware may drive the core's timers, which need their power domains
> > held; the remoteproc driver does not hold them, so let the DSP node
> > reference them for a driver that attaches to the running core to hold.
> >
> > Assisted-by: LLM
> > Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
> >
> > ---
> >
> > v3:
> > - Initial version
> > ---
> >  .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml | 17 +++++++++=
++++++++
> >  1 file changed, 17 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rpr=
oc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > index d6319c8e96f8..80eaef0a19b8 100644
> > --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > @@ -76,6 +76,23 @@ properties:
> >  # Optional properties:
> >  # --------------------
> >
> > +  power-domains:
> > +    description: |
> > +      Power domains of the SoC timers the running firmware ticks on an=
d
> > +      times its work out with. The firmware programs these timers itse=
lf
> > +      and makes no power request for them, and the timers' own nodes a=
re
> > +      reserved for it, so nothing else requests their power; a client
> > +      driver of the firmware holds them on while it drives the process=
or.
> > +      The processor's own power is managed through ti,sci-dev-id, not =
here.
> > +    items:
> > +      - description: power domain of the first timer
>
> first timer
>
> > +      - description: power domain of the second timer
>
> second timer
>
> No need to say that power domain is a power domain.
>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Thanks, but I decided to have the firmware request the timers via
TI-SCI, so this patch isn't needed and I will be dropping it from v4.

Regards,

Tomeu

