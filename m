Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05908606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ewMurwQB;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UWPCzqF2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qfkuBKZiH8I1ZieAyFjBxY3+nkkMIxao++bAs/JtIfg=; b=ewMurwQB8SrTHFo2OeJjEGGBq9
	xQrZPESafHtmnIa2DJrJm69Nj9FgjzfH1CseViQLs+5eCc9MkX/A4E/bsJrywoXWBoqL6eA1xrc9c
	C4qKCT3MOgBNMDG1SQRjgFlfP1Y3+fBnEnkN1m2ZwSrLAP+AOEYsRSwHRdlH/hEmgjmuJJLhOOnsh
	RtkX6P73p4GcVAc4JK0P/6EqQ9mc6NeonBPOdsHQOs8LIlAn+FiOb33cAvc/Hz2JcHvFEyLylk9ND
	C9KL+QEktdEbNfKX7HNRTOKRDpCiwH+6hgG3hZv1A5hAdH5JhYLzZJKxsG4KI3yIjasAReFLM+Zhd
	HRAR2G2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2xx-000000073aq-1Go1;
	Mon, 14 Dec 2026 10:07:33 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2xu-000000073a5-2FvU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:07:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797242848;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qfkuBKZiH8I1ZieAyFjBxY3+nkkMIxao++bAs/JtIfg=;
	b=UWPCzqF2UShJiAC199RA+EdU9hAiNgiH8ZfPAU34dIjUKaMBPRmuPrDKG8YL/vlZBm6urR
	ex/Aw8GQHD9Pw/xyIB2s0A4E9qgCHnMvwL1x/W7upm2U57k1jM3ktDCRxsqp3DSax4tIMj
	tj9bigLqJSMhyfnQ/bUZIu7de+dc/7U=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-457-kWHMoMrbOsmsnFD__Qs1Qg-1; Mon, 14 Dec 2026 10:07:26 +0000
X-MC-Unique: kWHMoMrbOsmsnFD__Qs1Qg-1
X-Mimecast-MFC-AGG-ID: kWHMoMrbOsmsnFD__Qs1Qg_1797242845
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a1f03f2e8aso21937045e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 02:07:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242845; x=1797847645;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qfkuBKZiH8I1ZieAyFjBxY3+nkkMIxao++bAs/JtIfg=;
        b=CFo+MV5Nn2Zc560nKC/iUA3Saf0JKAcYDs8Inm5ic7Chlt1HBeB3WHN0x3v5zagipB
         9lvzQ9LYGM9HSPip4oX/w42pdwSYboLAqDPraPZm0eI3GZKKls4k8MzIoCyJlIuHwxDh
         0m1v6YWAZGqIV6FsT0aep5yBC+gbC3gAGctvCyLsZMjMwqGKI8Q8tQz+kbWihofClI6p
         HrObC1RSMBjNnCn2Bq3UrRIxM8awEFeb1wKUXlj1eIPQYydVDNhoRWQNemwUYRtpAucw
         0OSEEGCX3Y/LBI/s/DSERT4xn3CJ+Xs++ORUWB0i62FJMECJc9K12Lix1szmvJPEnboI
         ucfA==
X-Forwarded-Encrypted: i=1; AL+hErF5bSK/njYJyjUdSQy+BIvoKqSY0IbNE9Ui8rjm9KIA0BaXWOI6c5IxTQJqFG3c56XzRHFqxHHYCd/USVMNOj7g@lists.infradead.org
X-Gm-Message-State: APuU4Z8lHv8RDs3INw0m2Wvsuts1GHSrQhT4dJdiLoyF4MCw/sPMasQ0
	W4ye4OPVZ67TTEwLvtzWxcqJDIDLfidLkoAVngna2XMVFLm0uoBi/Ubgr4vARvmF7D6wLZB1i7S
	KRDqhbpvfKiUW0b2/lzsy643Ysw3NOsnIH6TSi8ZoMCy8cAhcJJYTV0i6f6mJouJkWgX4wRmV3C
	SB
X-Gm-Gg: AZFdTZdaTr4dtVE1C6P299+5DcJh+H89DFDGFkF9xePmOZgo032sf5g1/77rz7N3lK9
	TC7p9CTmaJdAlqTCzDL/YO+svDyrfjXPNERtYMdazh0ir7CZzFQM3WFSnSBzSlcN/jrqgOfODWi
	dLe8i7mLgsu1kHqg4WD8cfYPf6CuRp+Mmr0IjTbx9FbcoOGYeVK5wpW/xZQoCxv4NTosidOWoDT
	Ee7fxTSk8zL4ZdRCJGG+ReAC1TjjPgxYx8HtNl+NuYMWxiBUWN9CkbWag+Aj5UehAMdx/SnW49n
	K+UrUxGph2zQvFETDSwj4jXZgE6vw39STt2zT9ypbABqyY1ccIY0Awvi7ceSfne7hr/Qrpct04f
	fJSQuWU2LHBRRJvhHt1icR11EcUt/5du3Lb2fDc7yxPz/qkX2WjRS/+J6CA8er70BhNcBe8KWPf
	5s1+ldU0mm2BMi3cMsyqMvx+jdNfaziJae9rX4cDE=
X-Received: by 2002:a05:600d:118:b0:4bc:3a74:5ccc with SMTP id 5b1f17b1804b1-4bc3a745e5bmr53722325e9.14.1797242844959;
        Mon, 14 Dec 2026 02:07:24 -0800 (PST)
X-Received: by 2002:a05:600d:118:b0:4bc:3a74:5ccc with SMTP id 5b1f17b1804b1-4bc3a745e5bmr53721665e9.14.1797242844300;
        Mon, 14 Dec 2026 02:07:24 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8681acd0sm33289535e9.14.2026.12.14.02.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:07:23 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: "Thakkar, Devarsh" <devarsht@ti.com>, Maxime Ripard <mripard@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Thomas Zimmermann
 <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Menon,
 Nishanth" <nm@ti.com>, "Raghavendra, Vignesh" <vigneshr@ti.com>, Tero
 Kristo <kristo@kernel.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "devicetree@vger.kernel.org"
 <devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>, LiangCheng Wang
 <zaq14760@gmail.com>, "SAHU, JEEVAN KUMAR" <j-sahu@ti.com>, "Hegde,
 Yogesh" <y-hegde@ti.com>, "Sadik, Shaik Mahammed" <s-sadik@ti.com>,
 "Bajjuri, Praneeth" <praneeth@ti.com>
Subject: Re: [PATCH v3 00/14] Add DRM driver for Solomon SSD16xx e-paper
 display controllers
In-Reply-To: <ff738606-0ca7-44d9-8389-43bafd624b9e@ti.com>
References: <20261019213726.4145532-1-devarsht@ti.com>
 <xlv1o6bweu88.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
 <avMWcdpHuf8CX41p@houat> <ff738606-0ca7-44d9-8389-43bafd624b9e@ti.com>
Date: Mon, 14 Dec 2026 11:07:22 +0100
Message-ID: <xlv15wwwp44l.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: PX_yS9fOmelFZHQL8cAOR8hZ8h2_OVemmp6kZaVGB2g_1797242845
X-Mimecast-Originator: redhat.com
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_020730_654048_68220017 
X-CRM114-Status: GOOD (  38.50  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Thakkar, Devarsh" <devarsht@ti.com> writes:

Hello Devarsh,

> Hi Maxime, Javier,
>
> On 11/10/2026 6:35 PM, Maxime Ripard wrote:
>> On Tue, Nov 10, 2026 at 01:39:19PM +0100, Javier Martinez Canillas wrote:
>>> Devarsh Thakkar <devarsht@ti.com> writes:
>>>
>>> Hello Devarsh,
>
> [...]
>
>>>
>>> [...]
>>>
>>>>   drm/solomon: ssd16xx: Expose refresh mode as plane property
>>>>   drm/solomon: ssd16xx: Expose color mode as plane property
>>>>   drm/solomon: ssd16xx: Expose session management as plane properties
>>>
>>> There is a fundmental issue with these 3 patches. They are adding custom
>>> device-specific plane properties, but the KMS/DRM subsystem requires all
>>> KMS properties to be generic and standardized:
>>>
>>> https://docs.kernel.org/gpu/drm-kms.html#requirements
>> 
>> And with an established open-source project using it.
>> 
>
> Thanks for the review, and agreed on the requirements. I will drop
> the three property patches from v4 and use fixed per-panel defaults,
> so v4 adds no new uAPI.
>

Thanks, I think that would be better to get things moving and allow
the rest of the patches to land.

> I would also like your guidance on how to make these properties generic,
> in particular on the open-source user-space requirement.
>
> To my knowledge, no display server or compositor targets e-paper today.
> Users write standalone applications that drive the panel through KMS,
> and ours are being built on LVGL [1], an MIT-licensed embedded GUI
> library. I see that its upstream DRM backend already uses atomic commits
> and sets plane and CRTC properties, so supporting a generic e-paper
> property there should be feasible.
>
>   1. Would support in the upstream LVGL DRM backend be an acceptable
>      open-source user?
>
>   2. Would a generic e-paper refresh mode property, created by a
>      core helper and decoded by the core, be acceptable in principle?
>      I would start with the refresh mode alone.
>
>   3. Would a CRTC property be the right object? A refresh drives
>      the whole panel with one waveform after the planes are composed,
>      so with more than one plane a per-plane mode could conflict
>      within one commit? Though in general i have seen single plane
> epaper panels only.
>
> Some background: I should have mentioned in the commit messages that
> we brought up this topic at this year's Display Next Hackfest too, where
> I presented on e-paper refresh modes and how parts of them could be
> generalized in a common helper.
>
> Similar to drm_crtc_create_scaling_filter_property(), we can create
> a helper the driver passes a default and the modes its panel supports,
>
>         drm_crtc_create_epaper_refresh_property(crtc,
>                         DRM_EPAPER_REFRESH_PARTIAL,  /* default */
>                         BIT(DRM_EPAPER_REFRESH_PARTIAL) |
>                         BIT(DRM_EPAPER_REFRESH_FULL) |
>                         BIT(DRM_EPAPER_REFRESH_FAST));
>
> and the core creates an "epaper_refresh" enum property limited to
> those modes, and decodes it into the CRTC state, as it does for
> the scaling filter property today.
>
> I have since written up an update of those slides in [2]. It goes
> through each v3 property and its use cases, and covers which ones we
> think can be generic and which should stay driver internal at least for
> now. To summarize, for now the generic candidates are as below:
>
>   - refresh mode per update (partial / full / fast); the driver
>     declares the subset its panel supports
>   - refresh mode for the first frame of a new DRM master
>   - clearing the panel when a new master opens, when it closes
>     (including a crash), and on CRTC disable. A bistable panel
>     otherwise keeps the last image.
>
> These depend on the application rather than the panel. For example,
> a boarding-pass kiosk must erase the passenger's details on exit,
> while a conference badge should keep the name shown.
>
> I see similar choices exist outside SSD16xx, so in future if new epaper
> drivers are added they may benefit with these generic properties too.
>
> For e.g., The Waveshare reference drivers have separate full / fast /
> partial update calls [3], and NXP's downstream EPDC driver takes a
> waveform and a partial / full mode with each update [4]. The out-of-tree
> rockchip_ebc driver uses partial updates for each frame and a global
> refresh otherwise, and the PineNote tree adds a private ioctl to request
> one global refresh [5].
>
> Could you please share your opinion on this ?
>
> Once the direction is clear, I will work on the generic properties as
> a separate RFC, so that they do not block the driver.
>

I think that Maxime or the other DRM maintainers can have a more
authoritative answer than me on how to allow the KMS properties
to be accepted.

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat

