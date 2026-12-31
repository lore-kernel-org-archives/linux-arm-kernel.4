Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A98606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 17:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X6Yh7nAs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIZuNBTE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:
	Content-Transfer-Encoding:Cc:Date:In-Reply-To:From:Subject:Mime-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NjINkmy3+C5EV/X+6kaOxu4VRj24xRM/kls+yzkW5g4=; b=X6Yh7nAsDQ6v08
	rcvOOBQDAfbCi+yfcWCGtu62gPhJZQOOVMauZCorQB+tEjfkOzY3FEp4r1UT/0U/aIBtkC++1fku9
	WTQhDpkXqk/JEF4+6Bcby7qay29Q3HrG4VQxBLXv8cT4lxLYhNxyDmHyEYU84u4jQotyGupBQyt12
	GgEprF9cSdDb2hFxHk1mCCNiOpMaxz6JPJHa4zFxhOciM9zmrTXC3IA4XVbGzgKjXvnwOStSrkkUs
	tSDSsuC2pFXWXuOrzCO6hw7GSu4MkQv/juxDwTNmPNb6r36hdMo40FTw5PtlK4S0SEfYerVbq0/5Z
	a35YhyVU6E0NCWE110hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJxp-00000000LlG-2aij;
	Thu, 31 Dec 2026 17:29:21 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJxn-00000000LkT-0w0L
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 17:29:20 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4eff4679153so7084190f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 09:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798738157; x=1799342957; darn=lists.infradead.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NjINkmy3+C5EV/X+6kaOxu4VRj24xRM/kls+yzkW5g4=;
        b=sIZuNBTEtXAJZAISpWIvoF3G7G3zwLJVw0sZPHy9EYVi08WQWjclV57XQMle+lQF9a
         wq93vbbX91RevnnMBpkFvRLx96eVxwmFIHX7RSvkqovgCu3vSXTDTe2m6sNfiFr+n+J/
         vO526//0p9v0dBZiS9r9G4NvzC6PPECcnlmSc2hsPFBZn0+dplySyD+MwRsfzVRGEoY+
         JRjmduvdu8vjzyxbVg2KRi81W07zZlKtMO7ms3NUZC0IjJSwjFH5pRhWKQPQROl1g5mR
         JsHRWgdRsH8hKCKGFYRG5EjBDF7ob0nOR1mOF7ukK3nvkqgqMsx7WOV4DO7R9RS9662z
         FRiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798738157; x=1799342957;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NjINkmy3+C5EV/X+6kaOxu4VRj24xRM/kls+yzkW5g4=;
        b=ANqCm0x6b2aJlfODVFijK1BBnI3AZ2SlBYS5lmSiRKYiMTS2rd60ZN40+vEIdtBi9y
         1gF3sUmSKL4gb4jnhuQ6B1m/kVKEjPm4+GYpNe5ODkuJlxDnhkOLIKNd5bH27Mmmh1sO
         ikngFl2B1BVnCmUrUUzOE12Z8DlkLTOpGqpp2UUT0kprWukx9OA078BY9uaaVwdR9NKD
         W90jMvPBGxVz7MYJqnopzfKWKbxEwyaSRgBolxqLfFlANBTMK23UKo+IBHrkFk3Jcn+R
         /9Lhn3//VN9MhO/G0ocoug3ACbkMxXU1I8xxgqcKFbP8BVANfNPd+pWv68iabvBgiibl
         tlMA==
X-Forwarded-Encrypted: i=1; AL+hErG6+98Yr/jye8+dhwIbjTrG6XsRjYiqEitVevOgKNtDaTcRpSfRB2yR7YRzufWVCeYSpdI4AKLgLcV+6ZszhR/d@lists.infradead.org
X-Gm-Message-State: AB4q+uEdB1wCi9LiIAuHGsvpCiK4mql6Ou2UqY/9gykPHcmNqxkIE6Yu
	5Nto35lOzQobZfVeXux7CG7HDZ7fdCdnGpdO0B1u8gafWT+JQOQmxU0=
X-Gm-Gg: AZFdTZcD+fCb6uNe6hEZcgfN5hHW1w4OXmmtR7W/DbfjG1wDVdkwitf+B5New029rOg
	QKz0wlEysb9BNhs7C+I4XiDFN1VkUf4qIvUqg/wy020ichVakPvAzN7LZg5grk51czG+NHYrgUc
	IzZLxzfISyj7H/klSPdVaxUt+f7sUUzPF8VFfUbfG0EAwd8nuT4ASGNMDkw3BYYMA/SKghbcqDc
	/DoVvXubIExYwW5+03VfvHNEp10xoDM0+kxh0TZjlbRQvkE7HSdAHSehjdMVN57VwK6xj8l3kQh
	Y/Nr2ewm+SN8l2Os04u65uqGIN9F5juQrwIvssae+/WdS1GvuGtpQTBpJk01j4Nbyf7nlOznSjb
	V4zHsa3HRcbrCoo2PEG25EBFTqQQrBvNzh2sMkeoUgBEjHjUgnjgEvOmPzLq4w0lMsWESMJClqT
	1TdyIlX5P0TDBu9T/9ofLlxjNB5oaFB4a7BNrpXTWrFaWQdC/cG026aGpaQNtDLUW2hEeZ2iZEb
	KawSSSa1X+Mb3Hp4PlNezBS6kUeQzxFYnBw9vDqheBbxQEB9uExqm0SV5sGZ1OVsBm0fi7H02k0
	4uCLYcKSK6GvO7x2xbF1gNHQDdtS0ezz5813lQMsx6MRfT+/t2fvY+cNvtTmBmo+zvGSYPaqyds
	lisdhn8YbH3dvoQEOoawfwTEEVksibZk=
X-Received: by 2002:a05:6000:41d1:b0:4ef:d9c8:f7b2 with SMTP id ffacd0b85a97d-4f00e1d673bmr47348881f8f.49.1798738157230;
        Thu, 31 Dec 2026 09:29:17 -0800 (PST)
Received: from smtpclient.apple ([151.57.14.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm60620856f8f.33.2026.12.31.09.29.14
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 31 Dec 2026 09:29:15 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] media: rkvdec: Do not keep the clocks enabled from
 probe
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <2AA04ED1-75C6-4187-B18A-AB8F6245384C@gmail.com>
Date: Thu, 31 Dec 2026 18:29:03 +0100
Cc: Jiaxing Hu <gahing@gahingwoo.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Detlev Casanova <detlev.casanova@collabora.com>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Hans Verkuil <hverkuil+cisco@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>,
 Diederik de Haas <diederik@cknow-tech.com>,
 Jonas Karlman <jonas@kwiboo.se>,
 linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <44C8C556-DFFA-49A1-AA8A-903E732E157E@gmail.com>
References: <20261030-rkvdec-runtime-pm-clocks-v2-1-8ff510a231de@iav.lv>
 <179606297701.348956.13811482124364500509.b4-ty@collabora.com>
 <20261230041724.3140293-1-gahing@gahingwoo.com>
 <20261230-062009-re-ef6aebf6@iav.lv>
 <2AA04ED1-75C6-4187-B18A-AB8F6245384C@gmail.com>
To: Igor Velkov <iav@iav.lv>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_092919_331323_60B64C58 
X-CRM114-Status: GOOD (  17.71  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sorry, wrong thread.


> Il giorno 31 dic 2026, alle ore 18:00, Francesco Saverio Pavone =
<pavone.lawyer@gmail.com> ha scritto:
>=20
> You're right, I missed that path. If the committed state has =
scrambling or FRL, the reconnect already does the modeset, so my hunk =
isn't needed for the case I described.
> The only gap I still see is a mode that runs on TMDS at 340 MHz or =
less, without scrambling. drm_connector_hdmi_sync_scdc() returns early =
there. If the new sink supports FRL and its max TMDS clock is below that =
rate, the next commit with the same mode switches the config to FRL =
without a modeset. This is again from reading the code, and I don't know =
of a display like that, so it probably belongs with your theoretical =
cases.
> I can test the next version on my ROCK 5B+ with an LG C1.
>=20
> Happy new year!
>=20
> Sav
>=20
>> Il giorno 30 dic 2026, alle ore 05:26, Igor Velkov <iav@iav.lv> ha =
scritto:
>>=20
>> On Wed, Dec 30, 2026 at 17:17 +1300, Jiaxing Hu wrote:
>>> The patch itself is fine, but it uncovers a missing clock: vdec_mmu =
in
>>> rk3576.dtsi also needs ACLK_RKVDEC_ROOT_BAK.
>>=20
>> Thanks for tracking this down. Please send the DTS and binding =
change, and
>> mark the DTS part for stable too.
>>=20
>>> Since this is marked for stable,
>>> could you hold it until that is in, or keep the clocks on from probe =
for
>>> the RK3576?
>>=20
>> Holding it is fine with me: it should not reach a release or stable =
before
>> the DTS change.
>>=20
>> Igor
>=20


