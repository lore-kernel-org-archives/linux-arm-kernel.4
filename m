Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B08606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 23:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MgGZxVFc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQciSJ5p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XjSrta+hNGxPNpHMyMaKTgiS2gN7yz9eY4vHEO5TZOI=; b=MgGZxVFcihSETo
	CspyCK3mMkhmh3oYqo/I6aOz8ebDz46D2qzMFjSStMtd/m8cKP+KKiu3bgRA2NegM8UTROGv2ME1/
	vLdC3debHdYlJaefxMJqaFNaUAJUKwbtoow2OBa1hmm3ch/qKdD4cFfpczvXCqrOu4eQZ8/JXYthU
	6SCiYH0szyf91jFSMtUQlggePm6b3fd4hoq/mvCN/o9Be9avXZpLQd2/xXt9Ty+2FNKaTQR6yW3gc
	3yq0wlL4Gx16S+ZVIOsmKcoow2LvXwT4tFF5EuLEcXcfiMMYzObj5G18oD4aeqYMs0wLmwV6XRzqv
	fdIEZwznjLZ84np+YkHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYu8E-0000000D1yX-2Tjg;
	Wed, 02 Dec 2026 23:53:02 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYu89-0000000D1xV-0NVp
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 23:53:01 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so21149707a12.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 15:52:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796255575; cv=none;
        d=google.com; s=arc-20260327;
        b=n7Jpbexul3Kzfdd1xkzEuhtTciNAwvNI1tIHAYljaTWIIaxSMn8sRWshklrmm7gK0O
         iTMO9MBaWkapUiTaWrBML2Va4txbvpWKfIyQcmO/26/Eon9Hcb6lZLIGtpHMzG0oXylu
         kJ2i7fXuP6PDMouVuwXbqW4ghuw3F3NQiMq8Qc4l1e2t7IcJvjFw7hGDbsO4xRsE/ytk
         DRmLlygSgIl8/B9p7pjDLwBeRz/MdmFjF0MVSA4wZrD5vbyFItPSnwcGQ7f2wIbu/Wu3
         d+RcRjQdUIV8FNCnX0ZoaNdXRTRufyfY/9eODXjBK/Jnt0B5vmIrNeNCp6GQXNMUM8n3
         GEfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XjSrta+hNGxPNpHMyMaKTgiS2gN7yz9eY4vHEO5TZOI=;
        fh=Z9SnkvipzLsLGtv+lNmg5iNUxL19lMohVCqA6//YX6k=;
        b=Uoez7cTji20sVZ91K4h6CishwCG+vwep4LqB3hok6NohHl99rqzpErxdr8rQs1eKPO
         SHtQEcBQcj9WwQzRi9wICalo/5PtH9UJS+CyIm1mf4RZP6GCsT2eY3NzcSLZZZSOtbzg
         R1ORlsRZIQqNhBzNZAExsYLPRMR0wHmMLBWWVRQ1gmyw6XF6KWpvqM3izlklEGGNbLqC
         d08SZPBTaaO1IN3lXk+UgkAED59zuQDI3xnhd85EMWBE7/cmFFiYKVu7gDng3cQ84dB9
         vPGCuKb7VMLkrEPLtbDRZkGb6ryBawoo6bBuYixLBqSy/RZmjLWMoG5CRhlEpMWSUNox
         U18g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255575; x=1796860375; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XjSrta+hNGxPNpHMyMaKTgiS2gN7yz9eY4vHEO5TZOI=;
        b=UQciSJ5pSY2lBatXYMM0JDHzKdSQ8S4ZtXw7duM3C+x03kESvaLzI//8Gt3cO3KJpf
         KKJY6MK3wuESwD3SHaLPLLgdcvWY7j3fu6CVpZyiGbewNUC4D2ldWmScd6qu0wTMN0Mz
         oVgp6YIdJoCd8K4TkEHiEW72cuJU1KLgEGmws+/T6JJYa7HK01OjH5zmPZjD2RrBRZ0X
         orw/93obxswRuKLJzJP5TUn/puNOtPpcrMv6Uk3aOgzieOjoD4mD/AUtg6BwHAjdJfA0
         Og3cglhQlxYTagRd83m4oBG5sm1Kk/ezWBIlCx2FPdXzryRXZwZv9V1h0GFv0vHkYEGB
         UpUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255575; x=1796860375;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XjSrta+hNGxPNpHMyMaKTgiS2gN7yz9eY4vHEO5TZOI=;
        b=E6Bb1VfqKUz348UD1uW7UR/iya9ah7zjJrTgP9txclJsNA0C4l0AkOywQKF7vQtq4O
         etbHqIlULth8J0/c3mM2u6LMYOV6q/DnRbwt/+/p7X956LnzXm/+VMtim7Pls2bSmBi3
         BEzec4gd/DqrJrX5JkrX8gyBzADWE48QHoLH0N9Kwnl/M3/ufDHrizNMjABNrvLMsp9B
         aX1mtDp0AdzrGpgWd7SC1LyXRfVqpw/PVVFNvFe9rwo1OkMx2M5dkEvAIzBEH21VrUV+
         JKx4dSAEd5eAPufER+eqZ/FS5lKQr0k53V2OLI87xfZLDhJgIevmZHTRlDexaEl1pe0u
         olmA==
X-Forwarded-Encrypted: i=1; AL+hErFlCsfnXU6f57xkAjtjUYs7/wmIQ79xlbgyDy1ZsV2mASqOS5wS+f2G1kX002tY+JKDlChbuXNXSV/jqN0tsMKN@lists.infradead.org
X-Gm-Message-State: APuU4Z9ZB/gU1RvQUCMEa9dOo4TcSvXQ7mg6CQSHDa+5wWx6wL94VcAo
	ddjZd/1Zid15SqVLZXbe9/9qXOF5SY7x39l04okB8P8BOWWh4c9Su57+cWyFAg/J3yJUYKPiA58
	RSYsuSIwm/YtsCxmdPM+VKihbNJGWJLE=
X-Gm-Gg: AZFdTZebiKL63BBum3AI7hPAqK3azI4WnDJJ6nf2Tjs0yAHOnMU54Yh9pq6Yrrw5t4k
	aXkuTHNncbNJ+oZop+g0mv5okfgKSEbnmNK3gnG5EPpmw2yXT1qMMBmrFy6h/aI+5RQTwnvFGo6
	HfnbKqUjUj0UrU3Hahi3GSRt+Ri2mhNmnNsNYAMXdUoluK47Eby+D3lUjmo7aU5VruWjDdyi7GR
	rE8lRSgzxRnsKguq1UPMkJ9dX6T513Lie66ZdJRbhRVn58xod69j3ZWWtWEuhPHZUMhC9H7E6+b
	nrgMXVtBuRhUoQqWxmWlFT7+MmAwKMwX6rdlMIW23GT9bSPw1XxvELt9hLl51b9U27du7hZguWS
	fiscVMqAvpNNFelDPVCMEYL8EOOez3VW765rgGz3ZtZXMV3uvZV2z92SssKu8U0ZKINUt86Nn8B
	zGFbI4lVaKqjGCLco1zTD16ZMhk/+KDmlRxn/93sznR5B6vYz9Kvyt2HfokWztSGIfHIDKpOWDr
	5ff71idkkTMX/+iDbnxkx2CsT5NVkFohDMr7J+oMVO+nfVHOQ==
X-Received: by 2002:a05:6402:280e:b0:6b5:875a:c2a0 with SMTP id
 4fb4d7f45d1cf-6ba37d4d344mr26828757a12.24.1796255575130; Wed, 02 Dec 2026
 15:52:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-22-rosenp@gmail.com>
 <9c2f7724-292e-4b55-b900-419baa8b3d3a@gmail.com>
In-Reply-To: <9c2f7724-292e-4b55-b900-419baa8b3d3a@gmail.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 2 Dec 2026 15:52:44 -0800
X-Gm-Features: Aa3M54qPzedvgI6E1krAPE7ICAlD43lvfWSnjijEn8TwhyGsT3dDyayp0F3Dgnk
Message-ID: <CAKxU2N_aQaEZHyAkVg_zJYWE+BqhNV4GeLgY24sJenXeD0vG3g@mail.gmail.com>
Subject: Re: [PATCH v3 21/22] ARM: dts: BCM5301X: use gmac2 as the CPU port
To: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Hauke Mehrtens <hauke@hauke-m.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_155257_295187_D2071CCE 
X-CRM114-Status: GOOD (  20.83  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 1:26=E2=80=AFAM Rafa=C5=82 Mi=C5=82ecki <zajec5@gmai=
l.com> wrote:
>
> W dniu 21.11.2026 o 01:26, Rosen Penev pisze:
> > Port 8 is the switch's IMP port and connects to gmac2, which is present
> > on all Northstar SoCs. Several boards with a single CPU port use port 5
> > (gmac0) or port 7 (gmac1) instead. Switch them to port 8 and assign the
> > nvram MAC address to gmac2:
> >
> > - AC87U: the MAC address is assigned to gmac0, but port 5 is disabled
> >    and port 7 (gmac1) is the CPU port, so the interface that carries th=
e
> >    traffic never gets it.
> > - SR400AC, Luxul, R6250 and Meraki MR26/MR32: port 5 is the CPU port.
> >    R6250 had no nvram node, so add one. gmac0 got et0macaddr through th=
e
> >    SPROM fallback, which gmac2 (et2macaddr) would not.
> >
> > The Meraki port 5 fixed-link only repeated the bcm-ns.dtsi default, and
> > bcm-ns.dtsi already describes the port 8 fixed-link and links port 8 to
> > gmac2, so drop it.
> >
> > Boards that use several CPU ports, and boards whose MAC address is only
> > known from the SPROM fallback (Buffalo WZR-600DHP2/WZR-1166DHP/
> > WZR-1166DHP2, BCM953012ER), are left unchanged.
>
> It's some huge mess with all those
> label =3D "cpu";
That's true
> and
> status =3D "disabled";
Matter of preference. They can go away once port8 + others are
supported by b53. We already know from git history which GMACs are
supported.
>
> We really should not have any of those. Just drop all of them.

