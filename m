Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D889606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 21:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZbR8Qm3k;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvugDLt9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xOsIdjUbmCASkQmVt/nUOEYMM0MXdEf2q4aJBjBQEz4=; b=ZbR8Qm3k+CJOFaOSwJdpqZkcny
	WsArTJDaFtxC10+UGlpcPu5jggEfYU85gR0KAMLshMSNZQo3tPvGcHhJ3ERc/hKJk2excDZV3wVON
	pWSXP7SsOKOyJHQPc50ZslpQaf/euhQ9WZeEshta6hijw2A3kBlarpQhZz8pBcrYEFBDbLB13uEGV
	oEHZ9Q7xOqztFByV7LqXVR2LFVN5i7XIThe0RSYc555OO+KP1CBZE3njv0TIiUnPOLtzNMUgvrvDX
	swAJBuSjMx2pfbyoCQ43RAfXFaM84i/iJqn9qTMvyD5xsPJLSZC1yfJP5Gd0pAcwCR4YM9eFPT1W4
	vgtI6Ecw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmrz-00000002WgY-3IAl;
	Sun, 29 Nov 2026 21:55:50 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmrs-00000002Wf2-0rCR
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 21:55:38 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so103184785e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 13:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795989329; x=1796594129; darn=lists.infradead.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOsIdjUbmCASkQmVt/nUOEYMM0MXdEf2q4aJBjBQEz4=;
        b=mvugDLt9+ZpgQRWLNEPjYezaUoN+KIbw7aPaB0zCUbj9lYmN2BfBJYso3fhyOivfdv
         09bGfSDyD4pH9laX0wBF/DklGek1GQiSTrZaOUd1dT4tIiUYlcRnLTZHxs4M6TBkcZdf
         Riw0oF/re/ljJwFcexwupIGGXVjTGyCJJgyGl3tDXyJxOumC1sld5Mq6JgpL2T7IldY3
         yVXkt6VrtuaqSdornFDlw4w9k/ae9xblJDQw8e2Fw9Kfne+y8zK0KD2/vSm7YWnPjR+D
         FDmXrA/2dsNbvOF9mFO8Fe4tdIpgfCYCPvkrk2Cs0DFBAAnmj0povQ071MaVC4khmC0R
         i87w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795989329; x=1796594129;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xOsIdjUbmCASkQmVt/nUOEYMM0MXdEf2q4aJBjBQEz4=;
        b=1TPjPqEll29V5NXBpscHv1QZy2fX9sOidRVE+UBf8Hx0hlBVBbvBgn0mn8CHkSWQ3r
         kUper8n0gg3M6yLUK6wZeqTlidz99yTJgzQ2uzeDk0FqaJV+JGrUSUB+aA/TUZe44pRF
         GCSyQFTvDIcHw7KDKL6l84wJv5TisyHKI0frbwouyFTpOHRyJy7Pce4h/N7bQVWLcHcM
         OVFbpQYkiYMEIY0n8EEtw+EvvjUp8+NFT7BfrlWHz7Ab8EzWTc7d5sWKMdP4zAOd4ICk
         5XeGuyHsQlrxPkMEaJsJPljnjXQlo/JWsahTuCFr7EsMxJh/EbuFB/5oc5NbLLO3YMek
         8iOA==
X-Gm-Message-State: APuU4Z/3XX6iZpFFiUV1hATKrHOjWEWQTED4bTyWlJ4rDOpv0owJl3mi
	Brtd3G6e3LQ4KmVbVmGiNrzCFJT+NkTOlIzQBBH8ptclXzjq8xv/ijVB
X-Gm-Gg: AZFdTZc9aLZFLYM8n/o+cD8WjOwQdeuvBGLjBXBlMIVIfa2vjh/7r8rGv+ZUwdToZhG
	gMd/L3Z/nMPpoLGRR4yX9S3CColUGkeol5NecJAgK4HN5IgFz4bJspzNHZTCtdC0Og87GeA49Fh
	QihUHjQfZg+1hP2wO0SI0ECiFHLHWx0mFjoJYKOLeTZK4Dbr/ps8pyNueiSTSBg5lLybF6Bpysa
	3gQZ5et+GSmP742hqhDrdIreonqkfeNDIsc3sAv2BQ6p1idUZZyiX9+1RfbolcXiZaDWhWbu246
	xE8jJqrml+nvUEwMwowReX70cVnIhPejcSHlMJkoIVkyYV/fz7F52Xqyr7XWLzfmJyQJ55aVrzK
	b++7tZ5E+ARbBfFrshNwP59umxZsK+Wk3ofP4+Oo895J2R6X8DG6LV1ZdDep4y0//GjRJ33/0AJ
	BmDDpjYjrdDIKLPjkT5KvR1qVbtriFiLBqzN8Q0WunEIjpSB1EQtVFhBGoy6uaBmvzj6OhF2vxZ
	PMVNCXjoz/4pELnD3ZnKLpX+E8cj0lIofbAbajsfk/VuciiqfZMgjUUj3tjqKoo32b9NABgHDMc
	4PRkK5fd2uN/jDjOUOuxS20Dfu3OaVvpPILAl3riGYUTJDZfaHxmcnNvyUg0TgUi1Q==
X-Received: by 2002:a05:600c:5246:b0:4bb:6de4:2f7c with SMTP id 5b1f17b1804b1-4bb8881c5bdmr646615225e9.20.1795989329268;
        Sun, 29 Nov 2026 13:55:29 -0800 (PST)
Received: from silicon.doe.home ([197.250.160.208])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849247asm900047355e9.7.2026.11.29.13.55.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:55:28 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Arnd Bergmann <arnd@arndb.de>, Rob Herring <robh@kernel.org>,
 Navid Ghahremani <ghahramani.navid@gmail.com>,
 Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v3] ARM: l2c: honour status = "disabled" on the L2 cache node
Date: Mon, 30 Nov 2026 00:55:19 +0300
Message-ID: <WL7WQU0STBiX270NzP56bw@gmail.com>
In-Reply-To: <20261119100922.2722103-1-isasmendi.agus@gmail.com>
References: <20261119100922.2722103-1-isasmendi.agus@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartew_0gPviTKiHBlMgvhePdA";
 micalg="pgp-sha256"; protocol="application/pgp-signature"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_135533_938220_97E3268B 
X-CRM114-Status: GOOD (  13.51  )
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--nextPartew_0gPviTKiHBlMgvhePdA
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
Date: Mon, 30 Nov 2026 00:55:19 +0300
Message-ID: <WL7WQU0STBiX270NzP56bw@gmail.com>
In-Reply-To: <20261119100922.2722103-1-isasmendi.agus@gmail.com>
References: <20261119100922.2722103-1-isasmendi.agus@gmail.com>
MIME-Version: 1.0

Am Donnerstag, 19. November 2026, 13:09:22 Ostafrikanische Zeit schrieb=20
Agustin Santiago Isasmendi:
> l2x0_of_init() looks the L2 cache node up by compatible and enables the
> cache whatever its status property says, so a device tree cannot keep
> the L2 cache off.
>=20
> On the ZTE ZX279128S (dual Cortex-A9, L2C-310 r3p3) a PCIe read on one
> CPU deadlocks against an L2C-310 line operation by physical address or a
> Cache Sync on the other CPU, and the board hangs within seconds of WiFi
> traffic.  Running with the L2 cache off avoids the deadlock, so a board
> needs a way to say so.

To give this patch a nudge, and in case someone was waiting for me:

Acked-by: Stefan D=C3=B6singer <stefandoesinger@gmail.com> # as ZTE ZX main=
tainer

I can't say too much as my ZTE ZX SoC has no PCI at all, but the explanatio=
n=20
of the hardware problem and choice of workaround makes sense to me.

--nextPartew_0gPviTKiHBlMgvhePdA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsMn0cbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMywyAAoJED0TvMhUTxoiFzwP/3tTVCCGI1sDcHsA1Rhm
F598IuxXPt2OEbyDGKrIAGcvVTdqctSRP3iMrw57B/H2pgu2P2ytnGsP29gTGRzK
1+pIS8nJtVcbo/g2Wn6IFd4WqyMh956JYYZd4IebOU3OqkXIFqnmR56MKmN8H+/h
AM/aI920XTyTFpwXhekHVrCWHzKmwISkkwpHuiZwFd8S7YYDd/MzFE7qmaDzS/W9
YZNgJWqAkkwz6+W6UQPpuow8oe3VxtctHQwRElqHnD4bvZ6YiFke4ldtINAQ3ycd
PH4V4c172nQp0nT/5bJP2vXO5tcjAe/fcVAJf2Nk+F49/syEOrfUsa8MW2Wd77ke
nFrrLXqnR4x6OkIq3NAmLah9OBu8MTPSgPKVocV10NbGW/6z7i/xAoZ1hREcWOL+
TqddK5rO2pxTOmcdZAjj58GpCmV5fRIEjdRkJVHNhbnEktnz1kBnbQil7NcCVE/W
KDunJbT/qWUfmkE7NSgdXGwTHlcJR6bVUmRB4E0jlGGg17xS+F5bKSyUZFnAko6h
AWKDbW6JO2Lni3Z5Fu1ZvOPfmubuw9t9NRobpAXjVWVG4lNeyGMziIyQrCbMQ6jW
9yRitCImBO4PXZ8X4/oI3WOQM24N4x6elWA9vizaWtd/Pxh+b4Kfj+pGnodRNQhq
rTmCVaYLqvVnwxHaiPlq5XE7
=A7PD
-----END PGP SIGNATURE-----

--nextPartew_0gPviTKiHBlMgvhePdA--




