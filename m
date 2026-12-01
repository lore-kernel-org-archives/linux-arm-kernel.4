Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10222606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=shcg3cOH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCqdzqPh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IYeKsSdmEqHS/0KUPsKDK9aFdjOt8ztcD1HvRtkstOQ=; b=shcg3cOHNHS2Ln
	EQS/+bbKLRtDwaUAQvertq/huzy60zJV39ShlRz24Zn1pRqhQM4CJ9wnl83eQ988OqNaBQxapVeCr
	qDZz9XSOpsR8d+Q2g1ZaUhwDG7cisEih91fTLBV+AV0/afHw4b1F0kHFSo60GOKb8XNNWapHRy7I+
	DFKujo2OdQsrOnF0mQniq7W7knMjZJADIaLA7ckAqCxX9A2qzKvfOoDCyPsR3eI6jMcjJEdo41p12
	1butFeSh2l4QUn4Ijsjcucc/ckDwt1nlHkY3s2oWjjv0d3WKjyvAOBqvrTK2ncwKCWAFoRaz48HKs
	5Nm1VtRRd57IljjGXNeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLPv-00000007SIH-0kIC;
	Tue, 01 Dec 2026 10:48:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLPs-00000007SI8-2JUd
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:48:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 287864422B
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 10:48:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 098261F0089A
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 10:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122136;
	bh=IYeKsSdmEqHS/0KUPsKDK9aFdjOt8ztcD1HvRtkstOQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hCqdzqPh00mApDNLCrWGqTQuYONMVvotT+3lMEdUBPBp08/Xg0lNce1oN0gqK8+i2
	 nG/Yit8AOAca53Ieg1mbgBSuQ8EbPgTdkic2p4jgtTOwtibge00mTtiBlPLBgF6bMR
	 ah7+4xr9al+aMoxzL3YUOpIKj4qPIiw0hRINhd2vDjKU+tML3OcIiCJIspxbveb7Dz
	 824RlDVfMYIxSgLGvNO1NnjdqiX10ssLbeIVDytyMyBGB45oNBrraBIP7cQQyOIqGh
	 j+gUL3AK+KMPPV/XQaD8tBV9VxC3md5X4RxgXhnVIy3SOmH6HU5mIkDw3XEFH8vWn3
	 9XVA711e/WJNA==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae22dcfdc3so100383171fa.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 02:48:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF3SlYEtks8CUq53WTMyaX0NahIik/pF9V/kKV9mYittA+7P3EFqxLyEumt36Pt9v2vVkH+cT20C7Ij9kPEEjNQ@lists.infradead.org
X-Gm-Message-State: APuU4Z/lii3Mw7+avd5koNSwN0+SHm3qfAWsJ2IuCxlvjM+xi2Y8tmVi
	n76Itf6Q975obo2KZaaUp9z1iLf6aXFKCRSl3L1WkRGRysbdgRwcJM1J0F8ynRp8kL/7WdkZsFP
	zo2xwlM7I6LU6Nu7pCEWEJibjMQgBml8=
X-Received: by 2002:a05:6512:1301:b0:5c1:4a64:ca27 with SMTP id
 2adb3069b0e04-5c1bc660898mr11280978e87.6.1796122134866; Tue, 01 Dec 2026
 02:48:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com> <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
In-Reply-To: <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 11:48:41 +0100
X-Gmail-Original-Message-ID: <CAD++jLnmjgrm7vsYxxHtdPGyWBEbaJsqA91Vqr66DJjgFwy1=g@mail.gmail.com>
X-Gm-Features: Aa3M54rcSmZqabuHuGFZLRR1BF0_H6P94vq4Z-_Q9RMPWo2HQ1koem5DYN-ega4
Message-ID: <CAD++jLnmjgrm7vsYxxHtdPGyWBEbaJsqA91Vqr66DJjgFwy1=g@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 11:47=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:
> On Tue, Nov 24, 2026 at 10:51=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.co=
m> wrote:
>
> > The DT pinctrl helper numbers the IRQ banks from PA, even when PA has
> > none. The A523 got a DT interrupt for its unimplemented PA bank to work
> > around that, the A733 would need the same, and on both PK is written
> > past the end of irq_array.
> >
> > Number the IRQ banks like the static drivers do, with irq_bank_map for
> > the A523 and A733, and drop the PA interrupt from the binding and the
> > A523 DT. The B288 (IRQ banks on PB, PD, PF and PG) then needs no
> > made-up interrupt.
>
> Patches 1+2 applied for pinctrl fixes.

Uh rather this goes for-next because it doesn't apply for fixes.
I guess depends on stuff merged for -next.

Yours,
Linus Walleij

