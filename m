Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B8E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NcOTbQF5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=YzQhodoX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cU61ArUT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZSgmvmBu6o0MYwXACC7/7PU4wrVhhp4Q91fNhYf77gE=; b=NcOTbQF5I1VFYD
	qowZ3YFMsL44HeS4iKlbh6NNNX3GtO6cx8TUbUyY9Rm/nRTFr2XlAUCAVJAu3LIlwkPZOK/nJ5CG8
	f0UyFrMm9544pxu5HtZb/DlSRG5J9K3qVl2S6G12GKD0a8MHidJl9CH+6PlFadeqJ6X4eOZQTwYXi
	IIP7Ih5zywWtiqroq3V8X0Qc4b8bAvDL7YBCoSYV+XfmXn00KhJWS6D4FJJPOcWVdfjGaKDhD/zNd
	bHcD4bNOGxPKDc7WvYzZWe5aUMDwW1iQyZq0DFnW7ZRHYCBEkQtqG1iNHbDGkt3L2oP8P4eqGCDER
	GtW8ffcXxs+uBlaEU4WA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwsf-00000000DOc-04pR;
	Fri, 11 Dec 2026 09:25:33 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwsd-00000000DOG-0Ujr
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 11 Dec 2026 09:25:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=ZSgmvmBu6o0MYwXACC7/7PU4wrVhhp4Q91fNhYf77gE=; b=YzQhodoX4JDg3NLCEj4j25OMNO
	+UD2myIQm5GhK5AIkoDsiJpQcq6RO4XdhJR2F7+Eru/nXQn3v2CoyuStmIWq5eSYf/1N4i/kcBDuB
	9VyHbqgv3y8U0/DLTAJHZMUy4go9gbCgJf9EVmOrtkdQKXSPfDf37MjhSI6A8gfa4ErWiXnHQXgDf
	xT/5RW0HMx9ddP4yDLu5J0dL29eBe29QqxCAiX/Z/XBiHUEklnALguZ9dy3x+0dV1qsiM7UAbOuD4
	vI1ZQOklKXeDA9pUdlVRHiSunnUMld54ExbVYjE+Cum+Sabds1Qlz1pzOcrOHeWvMdgWEbFD8v6MK
	AV0IkgAA==;
Received: from mail-qv1-xf2a.google.com ([2607:f8b0:4864:20::f2a])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwsY-00000002T2V-3WPq
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 09:25:29 +0000
Received: by mail-qv1-xf2a.google.com with SMTP id 6a1803df08f44-921d1820958so3610796d6.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 01:25:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796981124; cv=none;
        d=google.com; s=arc-20260327;
        b=cO+Wbg/14+PeDoKqF0BZiR+WBZRVmXqmweCdrtCq/Z9Cf9CNgCGyFyMryXmvLCyx5O
         /SgTCXv2Mcrr0ctrpsA8eF+VyJrTZ2QP4er1Z+mUT4Y5waHxrGL1ZCtU8g28RDHmAdU6
         T8sH+jRku7/SsGg0FAnGeDlvNHcSHb+0i3qgW6xAKKbCEGlwlenlWoX+zfN55rLIEauL
         TAegEM4KJGkjWvI72cks0ZSZID+1Y/xVT4O8nOjSpdxDrEUNi+6OTp0O2ruSdYmRqJfQ
         KmoqJw78xtgZ3gJ64jzZztc/ZUPV8s8MbiM8rZjqTeaxiMkRNn2E03O8I3FTCVT39M2V
         Veww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZSgmvmBu6o0MYwXACC7/7PU4wrVhhp4Q91fNhYf77gE=;
        fh=QK0s/iw/aPLKN2IbqNIyGLFwVpE3vN/xmRr9553MhAI=;
        b=DH8v0BIMKN3xHOhDo1n1rOdT48hdBnvVufdz0KFlcAzTbPTt5SwCaB9G8Dj846/Yw7
         J0R49SYG+rJjeRp+LCtT4gm6Um/hY3UHI8TlAiXky9XOjoynRaOVOIiPFL++gm84ypxW
         CKWZS6M6KsH+43tnx1Y/gt1uRpZwAIlJaN5x3c8q6PE7n4ylbPvirTjNgHrDQAXkzuVO
         tc4bCRcBomvy2JjjIUCImJxYPxVQQMlMa82XepQjVAw62gO5tqPMhZBGJuKh+Jsad5e8
         VgCa5YST0+VS9Azeo7pAl4UQnaKWDdzN+iKnEvY+icIuGyEMZqp5tdJ4hFSEiwqLEYCx
         9fqw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981124; x=1797585924; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZSgmvmBu6o0MYwXACC7/7PU4wrVhhp4Q91fNhYf77gE=;
        b=cU61ArUTa/0eUbmc9c9AGbtW1Vm9yLhxIp0623qpvcf0/cb294VIjKG7DaQNdhO/1A
         7p7fYYni+5NXtqVfaDmWmrT2YsWce4P3toED+ks+Sa6tRudIs2kZ6ryhtCIkbEtPR6TR
         5D5/yQoMxBHksB3fwaYSFDuscGT6vu2sS8fx+UBGvNmr8IPgPRQq0WnUmX/m2pK/JCl1
         rlFURZWvjHWjUW9jXR/nYlkD/sDp2MK0dEf9fc6Bl5158TBxueBEH8E4CvS4jAIQIlgN
         yXycpWMvh2OCANj1jLjMDyM2x3zB7muNvWklhy+1PSw2GYMMx5n3NEU1lpdGlNBndoZG
         LZ7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981124; x=1797585924;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSgmvmBu6o0MYwXACC7/7PU4wrVhhp4Q91fNhYf77gE=;
        b=OY/ucjZMyV8g/PNYTLpM10AKyUFg7dCDq/A4wHe0hFdDJZ1z18unpKyBuL9Jytrwr1
         vnWadrZPgHzkPpo8cojpE270w8rt/Nd4JK3/qkp4d2ch5NqeNSlGfUpBRAjNycxC7w8c
         U5DMHeEjsZ7UN3qygAy1wYL2ubR8w5RSDH0/hgQOBrFC0aqzX1gunKYZ0V7VCU6rqnud
         UimEd6If1z4bZKh6S7XNu4Ms+3guG5386nRJj0t2hlRw5EviccEgLo+AClgGz1SZ+KG9
         bwQW8iIOQp1bHCBFOm1jumQ9Wa3Ya4aa5N6ydvhWNTYb7NzbTW3vV4rtj/7J6jLMDVvZ
         foiQ==
X-Forwarded-Encrypted: i=1; AL+hErHxfV+vwOtOOKdBnesNxAena+WzDjcDCsnnGxcYLW5cE5zy2/+EgUgHwqD18lMPCSZvTYxSdz6WDXHj1Cw3pTki@lists.infradead.org
X-Gm-Message-State: APuU4Z/mdrXCFpQA0XKKXjZZYA501D2SmKfTr/ThHA1J3ayax9/71ssb
	/M4E7f8NvbRbgZFGxPsLtpi92nSdTlKxB77XIfs+XDBLcXG1/D6eK94Ps+SByOiMViUNOG5/Qp3
	uAJvzCIRTt71cGzFl7EMshuoeexxhOKs=
X-Gm-Gg: AZFdTZej1vzphjuKC9mDCzIi22E6ZWU9FOPmriiHxDUE5f3rTbra50GdTR+3i2uLKwq
	NBSSFN9hp+KfPtdG62b8u8iuWGna9WTxfxBtKMU+B1G2PLeq3GAESdjLMlYVFT3t4vA1iYENh5u
	+RIb37H4laC7U6JUzt4NQ02uWgM8M1eFq73WGOeAJiMoHXP7juRHDi5gX3L7baj7zxkURmGMQsf
	xMN5bH3uLZ+vIJOdbhVO9qVXKQ1q0HIl2A9BNUnK5ByafVg5iPdv08joH4bqx3vYH1hC+XGkhnT
	5fZmG8i/YSUhsZGSCbUYKSYthWSyIBsVXxSTtesUhMhwOqJr4dhCUixuhuS8WnVU1Go00FElTpL
	IdKP8EK6RlhOdNqPCSIVTupiGGDMg5OVDFM3A13c=
X-Received: by 2002:a05:6214:4012:b0:91f:2374:9b65 with SMTP id
 6a1803df08f44-923eb44b090mr7886236d6.21.1796981123809; Fri, 11 Dec 2026
 01:25:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260730-upstream-sanmiguel-remove-hsc-nodes-v1-1-f0308eb8a00c@gmail.com>
 <cc9214efabf9b4c8b1fde7d5db79af57db2d7fc4.camel@codeconstruct.com.au>
In-Reply-To: <cc9214efabf9b4c8b1fde7d5db79af57db2d7fc4.camel@codeconstruct.com.au>
From: Potin Lai <potin.lai.pt@gmail.com>
Date: Fri, 11 Dec 2026 17:19:20 +0800
X-Gm-Features: Aa3M54ozQMUWywE2d6uwh8kTC28sCDPOOTvgAiOmO_iBOCcBVbwvVdwlSLyNBng
Message-ID: <CAGfYmwW3sZ4O8F9LGrEuEnEL04DPpz-DkF3i-6yHOzyCWiz5Fw@mail.gmail.com>
Subject: Re: [PATCH] ARM: dts: aspeed: sanmiguel: Remove HSC nodes
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Patrick Williams <patrick@stwcx.xyz>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Cosmo Chou <cosmo.chou@quantatw.com>, 
	Mike Hsieh <Mike_Hsieh@quantatw.com>, Mik Lin <Mik.Lin@quantatw.com>, 
	Potin Lai <potin.lai@quantatw.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_092527_237760_C08F0AB9 
X-CRM114-Status: GOOD (  20.56  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 8:37=E2=80=AFAM Andrew Jeffery
<andrew@codeconstruct.com.au> wrote:
>
> On Thu, 2026-07-30 at 21:11 +0800, Potin Lai wrote:
> > Remove Hot-Swap Controller (HSC) power monitor nodes from the DTS.
> >
> > Due to design requirements, the HSC driver probing is moved to userspac=
e.
>
> Can you please elaborate on these design requirements?
>
Hi Andrew,

We received a requirement from another team that both the MPS and TI
HSCs need to use the same I2C address. Since these two HSCs cannot
share the same driver and their I2C addresses conflict, we are unable
to define DTS nodes for both HSC sources simultaneously.

Therefore, we have decided to remove (or disable) the HSC nodes from the DT=
S.

Thanks,
Potin

> > Removing these nodes from the device tree prevents kernel-level automat=
ic
> > driver probing and allows userspace to handle HSC device instantiation.
> >
> > Signed-off-by: Potin Lai <potin.lai.pt@gmail.com>
> > ---
> >  .../dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts   | 44 --------------=
--------
> >  1 file changed, 44 deletions(-)
> >
> > diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts=
 b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> > index 3cc6e772cc8c..98f224d2c091 100644
> > --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> > +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> > @@ -442,50 +442,6 @@ &i2c8 {
> >  &i2c9 {
> >       status =3D "okay";
> >
> > -     pdb_mps_hsc1: power-monitor@10 {
> > -             compatible =3D "mps,mp5926";
> > -             reg =3D <0x10>;
> > -     };
> > -
> > -     pdb_ti_hsc1: power-monitor@11 {
> > -             compatible =3D "ti,lm5066i";
> > -             reg =3D <0x11>;
> > -             shunt-resistor-micro-ohms =3D <1000>;
> > -     };
> > -
> > -     pdb_mps_hsc2: power-monitor@12 {
> > -             compatible =3D "mps,mp5926";
> > -             reg =3D <0x12>;
> > -     };
> > -
> > -     pdb_ti_hsc2: power-monitor@13 {
> > -             compatible =3D "ti,lm5066i";
> > -             reg =3D <0x13>;
> > -             shunt-resistor-micro-ohms =3D <321>;
> > -     };
> > -
> > -     pdb_mps_hsc3: power-monitor@14 {
> > -             compatible =3D "mps,mp5926";
> > -             reg =3D <0x14>;
> > -     };
> > -
> > -     pdb_ti_hsc3: power-monitor@15 {
> > -             compatible =3D "ti,lm5066i";
> > -             reg =3D <0x15>;
> > -             shunt-resistor-micro-ohms =3D <321>;
> > -     };
> > -
> > -     pdb_mps_hsc4: power-monitor@16 {
> > -             compatible =3D "mps,mp5926";
> > -             reg =3D <0x16>;
> > -     };
> > -
> > -     pdb_ti_hsc4: power-monitor@17 {
> > -             compatible =3D "ti,lm5066i";
> > -             reg =3D <0x17>;
> > -             shunt-resistor-micro-ohms =3D <500>;
> > -     };
> > -
> >       pdb_ioexp_20: gpio@20 {
> >               compatible =3D "nxp,pca9555";
> >               reg =3D <0x20>;
> >
> > ---
> > base-commit: c2b9fc3f7091157518a3ac2282a0a8bc797c227a
> > change-id: 20260730-upstream-sanmiguel-remove-hsc-nodes-b99c93ec0d9b
> >
> > Best regards,
> > --
> > Potin Lai <potin.lai.pt@gmail.com>

