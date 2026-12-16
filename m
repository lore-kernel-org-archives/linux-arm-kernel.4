Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58E3606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 22:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x00WmQKJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qjka3rzy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=spoWmpsEoH02UuvpXBYUr/kgxesJ/oumSnla4isGOow=; b=x00WmQKJhIyuXj
	BpTbrA5zkSc+F41sQQQuQbmmK09+7KwYRCf6/kf23jPe630t8oT8h9FUn/jX5f8+Y/3LezmIyv9zp
	upoCB4+l7mOVmfCyCclC6G9/31sO6G8GFdMRrc9PEeEwaJ3paQ4UqBtGLOTqKDNOO3WKVVPDG7IRi
	brG/EQNn5V5PkqjmNczhTMbAVjBeUGfE+OfR2WmxFw7FT9VdeiFAv7Vr0Sq5PDf084d/gCMnU+xA6
	a9qGbF1elVCHNWjmBlKq2cin5Su3thpw0zPRDY+gGDXoqoRzdxvQMiC5Xw9pYfEmCnM6wyaLyYSvy
	l4AIWPCdZowweea6lgsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdxOe-0000000FHaa-1nUH;
	Wed, 16 Dec 2026 22:22:52 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdxOc-0000000FHZx-0O5Z
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 22:22:51 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6c93c3accdaso90124a12.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 14:22:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797459768; cv=none;
        d=google.com; s=arc-20260327;
        b=TVH3F7evzHcIWJm5EUnQ2gbaupnyNoLhfK1NuSmR8fgRXGgmL0FksmamUSPBzZ3gSm
         lordTJgAJoRpRq6HM7VyHqLxnNB1LuynY10zxaHcelgkV5HbnCnVTTkHDy0jll6cLScz
         khsRpSs8yqZruyY6TxHEgaug7xKJgBcsqrYVOFUWqJgOveIp0x8H2Umllsf7wjhVZXEd
         8h2Thc/VKZ375HLp6uWTBDG+Ms06k6wwRiG7S3M7W/3WD18XrPfjM7iAlDG7dfIpEfhA
         Kh35H8BnUdzJi9Xs/4bG1SQgKRKm80T00scFY3ocaTomFy9x4A/4K+L4sVpgmpR8xxlN
         ZnIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=spoWmpsEoH02UuvpXBYUr/kgxesJ/oumSnla4isGOow=;
        fh=iCzjXI12IEHuRVrWlcGRszq1Q/sV5xQjolBOZK9DgLE=;
        b=BoydaAI/GCsHIDaGhbVzC7LoyYwCZvRfqWkIRPGLC0vsiOhghn6r5JiIy4rLKUBj32
         OpF/vfQc8FqVm94DSz5fFH1jAMHYNhj14TnZIX4dMKnzIQtP4hS2PmFiDzInLusA+LCn
         0GYD5e/N1iIJX/gNaBx7e7h13IHEQP9ZrdJxOqZft0rccQ6PIODNYFcDSVoZXzU/UrOG
         Vk5E7V5koEEmd4JnpJBhIF8QqheJM2gsuU4ilB1OfBMmx/Ii4QlO6u2M434ttbOhFteI
         eS5VWcBrehsjbASpI2Rk2Yazz+PuEzQIE3wmFF8dE1W7PCxqmpK4Q8sQx2CY9p/oOJ7m
         Uguw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797459768; x=1798064568; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=spoWmpsEoH02UuvpXBYUr/kgxesJ/oumSnla4isGOow=;
        b=Qjka3rzyG3KX35Av3fZlAyOFBThq2iUGaYwPMZV8f2jkuDydRWVIIzc08t0pXHY8rk
         fcv7igIbjiv6gyjT860R8sCf2HlpMtsWKDZNWtpw+BhRcl39DWyLR6UJugBiZ7XIME/D
         bXZnRE/7RS1GDi9XpRGEvPq8XgLNdC6hdAF5BdsgEAHOtcYnhRBmF+8/X2bMl4GIqyya
         iamOLPtDeCfTqSgXLPc/UfsgwX29vY8G/3C2NinpZkiG33D2Jtgny7J/GEkeYiKJw7GM
         48+w60X6tMDJCzNtIN4/RDXrbd3zMO+Gk5qElPipKn76D+jvoWPa6+cP46bpCOK0Qnzz
         g8hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797459768; x=1798064568;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=spoWmpsEoH02UuvpXBYUr/kgxesJ/oumSnla4isGOow=;
        b=VhZOePp5WdmcuMgb6UQKg55Cps7uN8GgD5G+j1ERoWCkY3Oc/+ukfTIfANEkk/GcZ2
         0o0tqBRtKd95pNnkKA7XKwt5iUNoa8mejSRBuBGLIrS/vFRcnzAQWpl2PYV/MZf/MLXT
         JSHiKfko72Hy+9A0pYCeAIAJugmiuW7jXaXqK7uPNpyY+wBP2U3+5ZGYh0Tqf/nm48nX
         tWoqozvYHaPazMa+cULbVHU3/cyBtEuW1rWR+PYyH1GgRhVBB+/YiuKr3U5ooJeYjA3i
         guFSZCGlHf7+qiqc45yjHZCT7F257tIXvWADsRlgWnmQI8U6gbrezaqNGuIZS/VifyCe
         F/Cw==
X-Forwarded-Encrypted: i=1; AL+hErG2ScJQTQKG+WMWXRU8sydRMUYBG7epq+2RpI0XoSWLo1th/Ljeq0rAK1Lh5eJt60uhOsdbulB3WMfm+VYfPtjy@lists.infradead.org
X-Gm-Message-State: AB4q+uF8m0ODuZWJY+DVYxxMxBTCZYdz2FZd2wj7kqyZN72GUZ7bocC+
	0+GLYhLTG6wkf6Bfm+R2Zh1KrPfOOn0/Zat804kQWFJ0PpTHBr3feug3NkWOzJOkcyjvKJfYdE+
	fdijeV/YZAVUrkgLtxAXlOwk2tZZNbgg=
X-Gm-Gg: AZFdTZeVASe0t1lWx96TwnCTIFl7auGtbCIL4DgYMfANa4QIjt4pRGB0gJsT8ZAsqjp
	ykHH7Ypy6buGyShADA6sDIZAeSVkT2+VMjETkOZ4qEYO/vxYbtG3gJLMbOcTQsprR8A4xDtvoLf
	iltH5wKo42F6YVQT23vHDfZcpkzbqD2KXlajzbuprM0sAe6Y6wvHlbRCzWKAlO8w/p4Leel6+8g
	dSyzHmTJ2u31nvU5GSeGu9KgSpAAg6m98Oq0NNnV49FkGAAlFgcdkumYFfLTMsx9rIqI/NAjo0v
	tz2+zwAZLTLTtZNLTEDpFbZcHV5bxDs4SIkkpgJq/ZE9lXWhfT4xCi5huNGnA1BdzhNnD+qRgDg
	exBM125V+NdMv4xis8xB4gDVWBi+TxVhjf5TmW8KkZ+wXir1l5DXrABjsy9B308g9PAPbbZKKn0
	24l2Zxny1UgwoUPOabYudhsbbqOoIHvTd2frqUcHzsUNRdSgUGzh2mhVDtNBq9j+Dak9NOjBv8c
	zg4RlcRC1f8+5ki9pq+Dw0lr6AMc2HDLlsj5OvUOo6kEliqS9UbvBj+luGjyTDi1S0WMYiZXlwU
	4Rb8kXr6UHx+TtKhq+pHu7CBMg5vdHc=
X-Received: by 2002:a05:6402:438b:b0:6c8:2c89:5c1a with SMTP id
 4fb4d7f45d1cf-6ca905b89f9mr779679a12.5.1797459768012; Wed, 16 Dec 2026
 14:22:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216020641.12973-1-rosenp@gmail.com> <CAD++jLmEsFYZLYgyR0ibMv+oD=5AUUokrOVRscBtqFu6ZqUucQ@mail.gmail.com>
In-Reply-To: <CAD++jLmEsFYZLYgyR0ibMv+oD=5AUUokrOVRscBtqFu6ZqUucQ@mail.gmail.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 16 Dec 2026 14:22:35 -0800
X-Gm-Features: Aa3M54qMqMXs_eM7YE2yxULnGxL3906qUNGwS14DuT_YxhLkTC8lBtPc0duhxsA
Message-ID: <CAKxU2N-GZxyxLb7QJmwOD9+gY20pfK4ji6Mx54HEEOqLtoVLNQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] pinctrl: armada-xp: fix and move MPP suspend/resume
To: Linus Walleij <linusw@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Gregory Clement <gregory.clement@bootlin.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_142250_319411_1A494772 
X-CRM114-Status: GOOD (  13.37  )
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

On Wed, Dec 16, 2026 at 1:33=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Wed, Dec 16, 2026 at 3:06=E2=80=AFAM Rosen Penev <rosenp@gmail.com> wr=
ote:
>
> > Patch 1 fixes the soc info lookup in the Armada XP MPP suspend/resume
> > callbacks. They read the driver data, which is the struct mvebu_pinctrl=
,
> > not the soc info. On the usual 32-bit split this makes nregs negative,
> > so the MPP registers have never been saved or restored.
> >
> > Patch 2 moves the callbacks to the noirq phase, as was done for Armada
> > 37xx. Today the pins are still muxed as reset left them when
> > resume_device_irqs() unmasks the GPIO interrupts. This came up in
> > review of a gpio-mvebu patch that moves its line configuration restore
> > to the noirq phase [1].
>
> Looking good and Sashikos ramblings are on the low so patches applied!
The Fixes: tag seems useful. Sasha Levin's bot will probably backport
it anyways but might as well add it.
>
> Thanks for fixing this Rosen.
>
> Yours,
> Linus Walleij

