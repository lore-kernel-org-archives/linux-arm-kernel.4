Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAED6606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 21:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bbkGNnzE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9G3qvm4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sh7WmChQJG2mM3lVo9g81wrWVANKX0XXvmifxdKgAJI=; b=bbkGNnzEfEVev/
	wLn02t5pUG4zcenChIi21hwy4Ro5B436pke+gvtvvEBtDn1pNPlsngUmN2Vt9Kaa9Gs/TMr8JxFFj
	9N+KtogpbdNZ+xh/7TRhc0yroM7/qPEOUtJ9OEVVphEzVIsErspH+vde2EcIejn/9vanmi2+hiZcO
	+0dXICnq7b79IWjAkqzkZpX8TfFyDGAOXkj3vmNZTqUBUSIOaqNdFKJChh1KQu7MZcng93Z22A+bS
	4QupgVJ2rBj8beNXHRrNdasj/XfYNNhbmwLJZCSQJJm962pUQQ9mQDYt8mxOQxUTFxxJcsnHUCSrP
	nXWUI1ww0MadzavV/qBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrWp-0000000Cnjx-38Vr;
	Wed, 02 Dec 2026 21:06:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrWo-0000000CnjZ-1lwu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:06:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7939C624BA
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 21:06:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F1051F00935
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 21:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796245573;
	bh=sh7WmChQJG2mM3lVo9g81wrWVANKX0XXvmifxdKgAJI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Z9G3qvm4a52YqXuh5um1SDctqOXN6aMhQ/0LSvnKu/L4uEcARapRE3OT3p3WzsJZP
	 Znx80L9q8VZCXVHquklewktx//JuY+cEqdkMF1i/6ptiT8lJIi6GJwCG9LjUVbjcJp
	 AJfNSA0DY5OaZrj/ooRpx1WVHTrYAHkgPP0jvoyU/XooHJuveqzfx/Vqpzdt4LQYdS
	 LPq6pNH6fSgCFj/wf6vRwa2Y6MfPo82hqkqfV5Z+JnaXJjzHuoy0Xhkoy3rZ6LqRhj
	 cq6Mp4ReldHM9AzvliRZBuQYUdMYez0AN6k+Afu10nada/0rqy68zvJznP1lzi92A+
	 /LfejwU1SsiaA==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c07c7306e1so11121117e87.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 13:06:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEba767k1NoVUobdmgyzth7ZqvvHNQE7yksyBSzhBuYwi4+UW+ZzW4QVtomV1cD6wyl+eaRpRKNZfTa03gBySNt@lists.infradead.org
X-Gm-Message-State: APuU4Z9T7tFs4O/TCY60kM7RKuOZW0XbeLoonR/BNc1qXdm4P6Jkkt2I
	HiTyXb8XxHuP7lv5x0a1gXRRojOhHV35DyIYctzDWKLvN5FBhmC0auoJ+GWFDX20AUx7hAXjCiG
	UcdT9ld46+cWJaGn+1DEymixv+XSRRnk=
X-Received: by 2002:a05:6512:238a:b0:5bf:a6e9:4cc with SMTP id
 2adb3069b0e04-5c1bc680e91mr11385883e87.1.1796245571867; Wed, 02 Dec 2026
 13:06:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-bcmbca-smp-gicv2-v1-1-782c02982a7c@kernel.org> <CABOQOSW_HWxfOYxc+cY2kwZX7f+QHOtVLETXGype5-fUxfHpYQ@mail.gmail.com>
In-Reply-To: <CABOQOSW_HWxfOYxc+cY2kwZX7f+QHOtVLETXGype5-fUxfHpYQ@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 2 Dec 2026 22:05:58 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Pb=rEFnKonRPAzDEurtF7aMbc+Am6DqQf=ye8f21p1w@mail.gmail.com>
X-Gm-Features: Aa3M54pF8mB-k7CvAmbZmHfLKVks-IsbzXnwiiHSSTrNLzRNmX5jh7lgujRPI3E
Message-ID: <CAD++jL=Pb=rEFnKonRPAzDEurtF7aMbc+Am6DqQf=ye8f21p1w@mail.gmail.com>
Subject: Re: [PATCH] ARM: bcm: Send the BCMBCA CFE wakeup SGI directly
To: Jie Feng <hjf3108@gmail.com>
Cc: Marc Zyngier <maz@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 5:50=E2=80=AFPM Jie Feng <hjf3108@gmail.com> wrote:
> On Wed, 2 Dec 2026 at 21:22, Linus Walleij <linusw@kernel.org> wrote:

> >         /* CFE has already powered up CPU1 and left it waiting in WFI. =
*/
> > -       if (cpu_logical_map(cpu) !=3D 1)
> > +       if (hwid !=3D 1)
> >                 return -EINVAL;

> This still prevents CPU2 and CPU3 from booting up.

Oops random AI slop.


> Tested on BCM6755. All secondary cores are brought up without the hwid
> !=3D 1 check.

Yes! :D

> You can put this after removing the if (hwid !=3D 1) check:
> Tested-by: Ho Jie Feng <hjf3108@gmail.com>

Thanks!

I'll respin the patch.

Yours,
Linus Walleij

